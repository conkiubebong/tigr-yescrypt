# tigr-yescrypt

Yescrypt password hashing and key derivation for Tigr: produces and verifies the `$y$` crypt-string format used by Debian and other Linux systems. Also exposes the raw `yescrypt_kdf` for direct key derivation. Works on Windows and Linux.

## Install

```
daomai install tigr-yescrypt
```

## Quick start

```tigr
import yescrypt_lib

# Hash a password (supply 16 random salt bytes)
salt: list[int] = get_random_bytes(16)
stored: str = yescrypt_lib.yescrypt_hash_password("hunter2", 12, 32, 0, salt)
# stored looks like: $y$j9T$<salt>$<hash>

# Verify a password against a stored string
ok: bool = yescrypt_lib.yescrypt_verify("hunter2", stored)

# Low-level KDF
password_bytes: list[int] = [104, 117, 110, 116, 101, 114, 50]
key: list[int] = yescrypt_lib.yescrypt_kdf(password_bytes, salt, 4096, 32, 0, 32)
```

## API

### `yescrypt_kdf(passwd: list[int], salt: list[int], n: int, r: int, t_cost: int, dklen: int) -> list[int]`
Raw yescrypt KDF. `n` is the CPU/memory cost (must be a power of two), `r` the block size factor, `t_cost` the time cost multiplier, `dklen` the output length in bytes. `p` is always 1; `g` and NROM are not supported.

### `yescrypt_hash_password(password: str, n_log2: int, r: int, t: int, salt: list[int]) -> str`
Hash `password` and return the full `$y$` crypt string. `n_log2` is `log2(N)`, e.g. `12` for `N=4096`. Returns `""` on unsupported parameters.

### `yescrypt_hash_password_debian_default(password: str, salt: list[int]) -> str`
Hash with Debian's default parameters (`$y$j9T$…`: N=4096, r=32, t=0).

### `yescrypt_verify(password: str, stored: str) -> bool`
Return `True` only when `stored` is a well-formed, supported `$y$` string and `password` matches it. Malformed or unsupported input returns `False`.

### `yescrypt_check(password: str, stored: str) -> int`
Like `yescrypt_verify` but returns a status code: `YC_OK` (0), `YC_MISMATCH` (1), `YC_MALFORMED` (2), or `YC_UNSUPPORTED` (3).

### `yescrypt_parse(stored: str) -> YescryptSetting`
Parse a `$y$` crypt string without hashing. Inspect `.status`, `.reason`, and the decoded parameters.

### `yescrypt_crypt(password: str, setting: str) -> str`
`crypt(3)`-style interface: `setting` is `$y$<params>$<salt>` or a full stored string; returns the full `$y$` string or `""` on error.

### `YescryptSetting`
Result of `yescrypt_parse`: `status`, `reason`, `flavor`, `n_log2`, `r`, `p`, `t`, `g`, `nrom_log2`, `setting`, `salt_hex`, `hash_hex`.

### Status constants
`YC_OK`, `YC_MISMATCH`, `YC_MALFORMED`, `YC_UNSUPPORTED`.

## Platform support

| Platform | Status |
|----------|--------|
| Windows x64 | ✅ |
| Linux x64 | ✅ |
| Android ARM64 | ❌ |

## License
MIT or Apache-2.0 — see LICENSE files.
