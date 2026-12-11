// Generates tests/vectors/yescrypt_go.txt with github.com/openwall/yescrypt-go v1.0.0 (BSD-3-Clause).
// Run from this directory: go run . > ../../vectors/yescrypt_go.txt
// Line format: password hex <TAB> setting <TAB> full hash
package main

import (
	"encoding/hex"
	"fmt"

	"github.com/openwall/yescrypt-go"
)

func main() {
	passwords := []string{"", "a", "password", "Hello World!", "p\xc3\xa4ssw\xc3\xb6rd", "0123456789012345678901234567890123456789012345678901234567890123456789012345"}
	settings := []string{"$y$j75$saltsaltsalt", "$y$j76$abcdefgh", "$y$j85$Zy9./Zy9", "$y$jD5$..........", "$y$j9T$Zy9./ABCDEFGHIJKLMNOP/"}
	for _, s := range settings {
		for _, p := range passwords {
			if s == "$y$j9T$Zy9./ABCDEFGHIJKLMNOP/" && len(p) > 20 {
				continue
			}

			h, err := yescrypt.Hash([]byte(p), []byte(s))
			if err != nil {
				panic(err)
			}
			fmt.Printf("%s\t%s\t%s\n", hex.EncodeToString([]byte(p)), s, h)
		}
	}
}
