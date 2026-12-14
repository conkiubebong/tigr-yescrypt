# scrypt, PBKDF2, HMAC

| Import | Function |
|---|---|
| `romix_classic` | `scrypt_classic(passwd: list[int], salt: list[int], n: int, r: int, p: int, dklen: int) -> list[int]` |
| `hmac_pbkdf2` | `pbkdf2_hmac_sha256(password: list[int], salt: list[int], iterations: int, dklen: int) -> list[int]` |
| `hmac_pbkdf2` | `hmac_sha256(key: list[int], message: list[int]) -> list[int]` |

`scrypt_classic` is scrypt (RFC 7914); here `p` may be more than 1, and the lanes run one after another. `n` must be a power of two. None of these functions check their arguments.

```tigr
from romix_classic import scrypt_classic
from hmac_pbkdf2 import hmac_sha256, pbkdf2_hmac_sha256

def main() -> None:
    password: list[int] = [112, 97, 115, 115]
    salt: list[int] = [115, 97, 108, 116]
    print(scrypt_classic(password, salt, 16, 1, 1, 32))
    print(pbkdf2_hmac_sha256(password, salt, 1000, 32))
    print(hmac_sha256(password, salt))

main()
```

`hmac_pbkdf2` also has `hmac_sha256_into` and `pbkdf2_hmac_sha256_into`, which write into a list the caller has already sized.
