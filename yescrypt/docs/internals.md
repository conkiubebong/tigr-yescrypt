# Building blocks

These imports are the pieces of the KDF. Most programs do not need them. They check no arguments, and many write into lists the caller has sized in advance. Signatures are in the [module map](../MODULE_MAP.md).

| Import | Contents |
|---|---|
| `yescrypt_mcf_params` | the variable-length integers of the `<params>` field: `encode_u32_param`, `decode_u32_param`, `param_char_count`, `itoa64_char`, `atoi64_val` |
| `romix_rw` | the RW-mode ROMix for one lane: `smix_rw_single_lane` and its two loops |
| `pwxform` | the S-box mixing of RW mode: `pwxform`, `blockmix_pwxform_into` |
| `salsa20` | the Salsa20 core and scrypt's BlockMix: `salsa_core`, `blockmix_salsa8_into` |

```tigr
from yescrypt_mcf_params import encode_u32_param, decode_u32_param

def main() -> None:
    s: str = encode_u32_param(12, 1)
    print(s)                           # 9, the middle character of j9T
    print(decode_u32_param(s, 0, 1))   # 12

main()
```

The decoder does not validate: a character outside the alphabet gives a meaningless value. `yescrypt_parse` in [password strings](passwords.md) validates before decoding.
