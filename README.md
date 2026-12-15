# tigr_yescrypt

Yescrypt for Tigr: create and verify the `$y$` password strings used in Linux `/etc/shadow`, derive yescrypt keys, and derive keys with classic scrypt or PBKDF2-HMAC-SHA256. Single lane only. Tested on Windows x64 and Linux x64.

## Install

```
daomai install tigr_yescrypt
```

## Quick start

```tigr
from yescrypt_lib import yescrypt_hash_password, yescrypt_verify

def main() -> None:
    # use 16 fresh random bytes for every password; this library has no random source
    salt: list[int] = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16]
    stored: str = yescrypt_hash_password("hunter2", 12, 32, 0, salt)
    print(stored)                                 # $y$j9T$<salt>$<hash>
    print(yescrypt_verify("hunter2", stored))     # True

main()
```

Build it natively (`daomai build -o app.exe app.tg`): this cost is very slow under `daomai run`.

## Imports

| Import | Gives | Page |
|---|---|---|
| `yescrypt_lib` | `yescrypt_hash_password`, `yescrypt_verify`, `yescrypt_kdf` | [Password strings](yescrypt/docs/passwords.md), [KDF](yescrypt/docs/kdf.md) |
| `crypt_string` | the whole `$y$` layer: parse, check with status, `crypt(3)` style | [Password strings](yescrypt/docs/passwords.md) |
| `yescrypt` | `yescrypt_kdf` and the steps it is built from | [KDF](yescrypt/docs/kdf.md) |
| `romix_classic` | classic scrypt | [scrypt, PBKDF2, HMAC](yescrypt/docs/scrypt-pbkdf2.md) |
| `hmac_pbkdf2` | HMAC-SHA256 and PBKDF2 | [scrypt, PBKDF2, HMAC](yescrypt/docs/scrypt-pbkdf2.md) |
| `yescrypt_mcf_params`, `romix_rw`, `pwxform`, `salsa20` | building blocks | [Building blocks](yescrypt/docs/internals.md) |

Full index: [yescrypt/docs/README.md](yescrypt/docs/README.md). Licence: MIT or Apache-2.0.
