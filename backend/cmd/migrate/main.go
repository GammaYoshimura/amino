package main

import (
	"context"
	"crypto/sha256"
	"encoding/hex"
	"fmt"
	"log"
	"os"
	"path/filepath"
	"regexp"
	"sort"

	"github.com/jackc/pgx/v5"
)

var migrationName = regexp.MustCompile("^([0-9]{3})_[a-z0-9_]+[.]sql$")

func migrate(ctx context.Context, db *pgx.Conn, dir string) error {
	tx, err := db.Begin(ctx)
	if err != nil {
		return err
	}
	defer tx.Rollback(ctx)
	if _, err = tx.Exec(ctx, "SELECT pg_advisory_xact_lock(761201)"); err != nil {
		return err
	}
	if _, err = tx.Exec(ctx, "CREATE TABLE IF NOT EXISTS schema_migrations (version text PRIMARY KEY, checksum text NOT NULL)"); err != nil {
		return err
	}
	entries, err := os.ReadDir(dir)
	if err != nil {
		return err
	}
	sort.Slice(entries, func(i, j int) bool { return entries[i].Name() < entries[j].Name() })
	seen := map[string]bool{}
	for _, entry := range entries {
		match := migrationName.FindStringSubmatch(entry.Name())
		if entry.IsDir() || match == nil {
			return fmt.Errorf("invalid migration filename: %s", entry.Name())
		}
		version := match[1]
		if seen[version] {
			return fmt.Errorf("duplicate migration version: %s", version)
		}
		seen[version] = true
		body, err := os.ReadFile(filepath.Join(dir, entry.Name()))
		if err != nil {
			return err
		}
		sum := sha256.Sum256(body)
		checksum := hex.EncodeToString(sum[:])
		var old string
		err = tx.QueryRow(ctx, "SELECT checksum FROM schema_migrations WHERE version=$1", version).Scan(&old)
		if err == nil {
			if old != checksum {
				return fmt.Errorf("migration %s has changed", version)
			}
			continue
		}
		if err != pgx.ErrNoRows {
			return err
		}
		if _, err = tx.Exec(ctx, string(body)); err != nil {
			return fmt.Errorf("migration %s: %w", version, err)
		}
		if _, err = tx.Exec(ctx, "INSERT INTO schema_migrations(version, checksum) VALUES($1,$2)", version, checksum); err != nil {
			return err
		}
	}
	return tx.Commit(ctx)
}

func main() {
	ctx := context.Background()
	db, err := pgx.Connect(ctx, "host=/var/run/postgresql user=amino_migrator dbname=amino")
	if err != nil {
		log.Fatal(err)
	}
	defer db.Close(ctx)
	dir := os.Getenv("AMINO_MIGRATIONS")
	if dir == "" {
		dir = "migrations"
	}
	if err := migrate(ctx, db, dir); err != nil {
		log.Fatal(err)
	}
	log.Print("migrations applied")
}
