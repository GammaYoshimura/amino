package password

import (
	"strings"
	"testing"
)

func TestHashAndVerify(t *testing.T) {
	a, err := Hash("contraseña de prueba")
	if err != nil {
		t.Fatal(err)
	}
	b, err := Hash("contraseña de prueba")
	if err != nil {
		t.Fatal(err)
	}
	if a == b {
		t.Fatal("salt must be random")
	}
	if !Verify("contraseña de prueba", a) || Verify("incorrecta", a) {
		t.Fatal("incorrect verification")
	}
	for _, bad := range []string{"", a + "$extra", strings.Replace(a, "m=19456", "m=999999999", 1), prefix + "AA$AA"} {
		if Verify("contraseña de prueba", bad) {
			t.Fatal("accepted malformed hash")
		}
	}
	if _, err := Hash(strings.Repeat("x", maxPasswordBytes+1)); err == nil {
		t.Fatal("accepted oversized password")
	}
}
