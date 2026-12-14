# Password strings

A `$y$` string has the form `$y$<params>$<salt>$<hash>`. `yescrypt_lib` gives the two common functions; `crypt_string` gives the whole layer. The tests compare against hashes made by Go `yescrypt-go` v1.0.0 and two values from glibc/libxcrypt `crypt_r`.

```tigr
from crypt_string import yescrypt_hash_password, yescrypt_check, yescrypt_parse, yescrypt_status_name, YescryptSetting

def main() -> None:
    salt: list[int] = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16]
    # N = 2^4, r = 1: small costs for the example, not for real passwords
    stored: str = yescrypt_hash_password("hunter2", 4, 1, 0, salt)
    print(yescrypt_status_name(yescrypt_check("hunter2", stored)))    # ok
    print(yescrypt_status_name(yescrypt_check("wrong", stored)))      # mismatch
    s: YescryptSetting = yescrypt_parse(stored)
    print(s.n_log2)    # 4
    print(s.r)         # 1

main()
```

## Supported strings

Only the RW flavor `j`, one lane (`p = 1`), no hash upgrades (`g = 0`) and no ROM. `128 * r * N` must not exceed 67108864 (64 MiB), 4 times what `j9T` needs; a stored string is untrusted input, so larger requests are refused. Valid yescrypt strings outside these limits are reported as unsupported and never hashed.

## Creating

| Function | Result |
|---|---|
| `yescrypt_hash_password(password: str, n_log2: int, r: int, t: int, salt: list[int]) -> str` | full string; `n_log2` is `log2(N)` |
| `yescrypt_hash_password_debian_default(password: str, salt: list[int]) -> str` | `j9T`: N=4096, r=32, t=0 |
| `yescrypt_make_setting(n_log2: int, r: int, t: int, salt: list[int]) -> str` | `$y$<params>$<salt>` without hashing |
| `yescrypt_crypt(password: str, setting: str) -> str` | like `crypt(3)`: `setting` is a setting or a full stored string |

All return `""` on parameters they cannot use. The salt may be up to 64 bytes; Debian uses 16. Text passwords are hashed as their UTF-8 bytes. `yescrypt_crypt_bytes` and `yescrypt_check_bytes` take the password as bytes instead.

## Verifying

- `yescrypt_verify(password: str, stored: str) -> bool` is `True` only for a well-formed, supported string that matches.
- `yescrypt_check(password: str, stored: str) -> int` tells the cases apart: `YC_OK` (0), `YC_MISMATCH` (1), `YC_MALFORMED` (2), `YC_UNSUPPORTED` (3). `yescrypt_status_name` names them.

The final comparison looks at all 32 bytes with no early exit, but the compiler gives no timing guarantee, and nothing wipes the password or derived key from memory.

## Parsing

`yescrypt_parse(stored: str) -> YescryptSetting` reads a string (with or without the hash part) and does not hash.

Fields: `status`, `reason` (why it was refused), `flavor`, `n_log2`, `r`, `p`, `t`, `g`, `nrom_log2`, `setting` (everything before the hash), `salt_hex`, `hash_hex` (`""` when there is no hash part). Check `status` first.

## Salt and hash encoding

The salt and hash fields use the `./0-9A-Za-z` alphabet, least significant bits first. This is not RFC 4648 Base64. `crypt64_encode`, `crypt64_decode` and `crypt64_failed` expose it: `crypt64_decode(s, max_len)` returns a list ending in -1 on bad input.
