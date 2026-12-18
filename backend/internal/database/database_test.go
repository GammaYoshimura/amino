package database

import (
	"context"
	"os"
	"testing"
	"time"
)

func TestLocalPoolLimitAndCancellation(t *testing.T) {
	if os.Getenv("AMINO_DATABASE_TEST") != "1" {
		t.Skip("requires local peer-authenticated test account")
	}
	ctx := context.Background()
	pool, err := Open(ctx)
	if err != nil {
		t.Fatal(err)
	}
	defer pool.Close()
	if err := Ping(ctx, pool); err != nil {
		t.Fatal(err)
	}
	connections := make([]interface{ Release() }, 0, 8)
	for i := 0; i < 8; i++ {
		c, err := pool.Acquire(ctx)
		if err != nil {
			t.Fatal(err)
		}
		connections = append(connections, c)
	}
	defer func() {
		for _, c := range connections {
			c.Release()
		}
	}()
	timeout, cancel := context.WithTimeout(ctx, 100*time.Millisecond)
	defer cancel()
	if c, err := pool.Acquire(timeout); err == nil {
		c.Release()
		t.Fatal("pool exceeded its limit")
	}
	if pool.Stat().TotalConns() > 8 {
		t.Fatal("too many connections")
	}
}
