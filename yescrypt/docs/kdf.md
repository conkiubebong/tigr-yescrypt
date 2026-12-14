# Key derivation

`yescrypt_kdf(passwd: list[int], salt: list[int], n: int, r: int, t_cost: int, dklen: int) -> list[int]`

The yescrypt KDF in RW mode (the `$y$` flavor), one lane. Import it from `yescrypt_lib` or `yescrypt`.

| Argument | Meaning |
|---|---|
| `n` | CPU and memory cost, a power of two |
| `r` | block size factor |
| `t_cost` | extra time cost, 0 by default |
| `dklen` | output length in bytes |

The function does not check its arguments, and has no memory limit of its own. `p` is always 1; `g` and ROM are not supported. When `n >= 256` and `n * r >= 131072` it first runs the smaller pre-hash pass, as the reference does.

```tigr
from yescrypt_lib import yescrypt_kdf

def main() -> None:
    password: list[int] = [112, 97, 115, 115]
    salt: list[int] = [1, 2, 3, 4, 5, 6, 7, 8]
    # N = 16, r = 8: small costs for the example
    key: list[int] = yescrypt_kdf(password, salt, 16, 8, 0, 32)
    print(len(key))    # 32

main()
```

The tests check it against vectors from the Openwall reference implementation's `TESTS-OK` file.

The `yescrypt` import also exposes `yescrypt_body_rw`, `apply_scram_into` and `yescrypt_ascii_bytes`. The last one returns code points, which equals the bytes only for ASCII text.

For password storage use [password strings](passwords.md), which check the parameters and encode the result.
