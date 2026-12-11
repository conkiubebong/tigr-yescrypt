# Module map

Generated from the current .tg source tree for **tigr-yescrypt**.

- Distribution/import identifiers: `crypt_string, hmac_pbkdf2, pwxform, romix_classic, romix_rw, salsa20, yescrypt, yescrypt_mcf_params`

## Capabilities

Install with `daomai install tigr-yescrypt`. Imports: `yescrypt_lib` and the [compatibility imports](#package-entry-points). Dependencies: `tigr-sha256` v0.3.0 or newer (`tigr-bytesutil` is no longer needed). Verified targets: Windows x64 and Linux x64 (native build with `--target linux-x64`, run in WSL Debian). See the [install commands and example](README.md#import).

| Task | Public API | Source owner |
| --- | --- | --- |
| Create and verify stored yescrypt password hashes | `yescrypt_hash_password`, `yescrypt_verify`, `yescrypt_parse`, `yescrypt_check` | `yescrypt_lib/format/crypt_string.tg` |
| Derive a single-lane yescrypt key | `yescrypt_kdf` | `yescrypt_lib/kdf/yescrypt.tg` |
| Derive a key with classic scrypt | `scrypt_classic` from `romix_classic` | `yescrypt_lib/mix/romix_classic.tg` |
| Compute HMAC-SHA256 or derive a key with PBKDF2 | `hmac_sha256`, `pbkdf2_hmac_sha256` | `yescrypt_lib/kdf/hmac_pbkdf2.tg` |

The password-string API supports `$y$` RW flavor `j`, one lane and no ROM or hash upgrades. The final comparison ORs all byte differences with no early exit, but the compiler gives no timing guarantee. Hashes match Go `yescrypt-go` v1.0.0 and glibc/libxcrypt `crypt_r` byte for byte.

## Source ownership

- `yescrypt_lib/format/crypt_string.tg`
- `yescrypt_lib/kdf/hmac_pbkdf2.tg`
- `yescrypt_lib/mix/pwxform.tg`
- `yescrypt_lib/mix/romix_classic.tg`
- `yescrypt_lib/mix/romix_rw.tg`
- `yescrypt_lib/mix/salsa20.tg`
- `yescrypt_lib/format/yescrypt_mcf_params.tg`
- `yescrypt_lib/kdf/yescrypt.tg`

- `yescrypt_lib/__init__.tg`
- `yescrypt_lib/exports/crypt_string.tg`
- `yescrypt_lib/exports/yescrypt_mcf_params.tg`
- `yescrypt_lib/exports/yescrypt.tg`
- `yescrypt_lib/exports/hmac_pbkdf2.tg`
- `yescrypt_lib/exports/pwxform.tg`
- `yescrypt_lib/exports/romix_classic.tg`
- `yescrypt_lib/exports/romix_rw.tg`
- `yescrypt_lib/exports/salsa20.tg`

## Public API

- `yescrypt_lib/format/crypt_string.tg` — `bytes_diff_count(a: list[int], b: list[int])`
- `yescrypt_lib/format/crypt_string.tg` — `crypt64_decode_hex(s: str, max_len: int)`
- `yescrypt_lib/format/crypt_string.tg` — `crypt64_decode(s: str, max_len: int)`
- `yescrypt_lib/format/crypt_string.tg` — `crypt64_encode(data: list[int])`
- `yescrypt_lib/format/crypt_string.tg` — `crypt64_failed(decoded: list[int])`
- `yescrypt_lib/format/crypt_string.tg` — `find_dollar(s: str, start: int)`
- `yescrypt_lib/format/crypt_string.tg` — `param_field_len(s: str, pos: int)`
- `yescrypt_lib/format/crypt_string.tg` — `read_param(s: str, cur: list[int], min_v: int)`
- `yescrypt_lib/format/crypt_string.tg` — `utf8_bytes(s: str)`
- `yescrypt_lib/format/crypt_string.tg` — `yescrypt_check_bytes(password: list[int], stored: str)`
- `yescrypt_lib/format/crypt_string.tg` — `yescrypt_check(password: str, stored: str)`
- `yescrypt_lib/format/crypt_string.tg` — `yescrypt_crypt_bytes(password: list[int], setting: str)`
- `yescrypt_lib/format/crypt_string.tg` — `yescrypt_crypt(password: str, setting: str)`
- `yescrypt_lib/format/crypt_string.tg` — `yescrypt_hash_password_debian_default(password: str, salt: list[int])`
- `yescrypt_lib/format/crypt_string.tg` — `yescrypt_hash_password(password: str, n_log2: int, r: int, t: int, salt: list[int])`
- `yescrypt_lib/format/crypt_string.tg` — `yescrypt_make_setting(n_log2: int, r: int, t: int, salt: list[int])`
- `yescrypt_lib/format/crypt_string.tg` — `yescrypt_parse(stored: str)`
- `yescrypt_lib/format/crypt_string.tg` — `yescrypt_raw_hash_hex(password: list[int], salt_hex: str, n_log2: int, r: int, t: int)`
- `yescrypt_lib/format/crypt_string.tg` — `yescrypt_status_name(status: int)`
- `yescrypt_lib/format/crypt_string.tg` — `yescrypt_unsupported_reason(flavor: int, n_log2: int, r: int, p: int, t: int, g: int, nrom_log2: int)`
- `yescrypt_lib/format/crypt_string.tg` — `yescrypt_verify(password: str, stored: str)`
- `yescrypt_lib/kdf/hmac_pbkdf2.tg` — `be32_append(v: int, out: list[int])`
- `yescrypt_lib/kdf/hmac_pbkdf2.tg` — `hmac_sha256_into(key: list[int], message: list[int], out: list[int])`
- `yescrypt_lib/kdf/hmac_pbkdf2.tg` — `hmac_sha256(key: list[int], message: list[int])`
- `yescrypt_lib/kdf/hmac_pbkdf2.tg` — `pbkdf2_hmac_sha256_into(password: list[int], salt: list[int], iterations: int, dklen: int, out: list[int])`
- `yescrypt_lib/kdf/hmac_pbkdf2.tg` — `pbkdf2_hmac_sha256(password: list[int], salt: list[int], iterations: int, dklen: int)`
- `yescrypt_lib/kdf/hmac_pbkdf2.tg` — `sha256_into(data: list[int], out: list[int])`
- `yescrypt_lib/mix/pwxform.tg` — `block64_to_u64_8(data: list[int], offset: int)`
- `yescrypt_lib/mix/pwxform.tg` — `blockmix_pwxform_into(s: list[u64], t: int, buf: list[int], offset: int, r: int)`
- `yescrypt_lib/mix/pwxform.tg` — `bytes_to_u64_le(data: list[int], offset: int)`
- `yescrypt_lib/mix/pwxform.tg` — `pwxform(s: list[u64], t: int, block_in: Array[u64, 8])`
- `yescrypt_lib/mix/pwxform.tg` — `u32_pair_to_u64(lo: u32, hi: u32)`
- `yescrypt_lib/mix/pwxform.tg` — `u64_8_to_block_into(words: Array[u64, 8], out: list[int], offset: int)`
- `yescrypt_lib/mix/pwxform.tg` — `u64_to_le_bytes_into(v: u64, out: list[int], offset: int)`
- `yescrypt_lib/mix/pwxform.tg` — `xor_u64_8(a: Array[u64, 8], b: Array[u64, 8])`
- `yescrypt_lib/mix/romix_classic.tg` — `integerify_mod_classic(x: list[int], r: int, n: int)`
- `yescrypt_lib/mix/romix_classic.tg` — `scrypt_classic(passwd: list[int], salt: list[int], n: int, r: int, p: int, dklen: int)`
- `yescrypt_lib/mix/romix_classic.tg` — `smix_classic_into(buf: list[int], offset: int, r: int, n: int)`
- `yescrypt_lib/mix/romix_classic.tg` — `smix_classic_nloop_into(buf: list[int], offset: int, r: int, n: int, nloop: int)`
- `yescrypt_lib/mix/romix_rw.tg` — `ceil_div(a: int, b: int)`
- `yescrypt_lib/mix/romix_rw.tg` — `compute_nloop_all_rw(n: int, t_cost: int)`
- `yescrypt_lib/mix/romix_rw.tg` — `hmac_rekey_sha(buf: list[int], r: int, sha_inout: list[int])`
- `yescrypt_lib/mix/romix_rw.tg` — `integerify_mod(x: list[int], r: int, modulus: int)`
- `yescrypt_lib/mix/romix_rw.tg` — `prev_pow2(i: int)`
- `yescrypt_lib/mix/romix_rw.tg` — `round_up_even(x: int)`
- `yescrypt_lib/mix/romix_rw.tg` — `seed_sbox_from_lane(buf: list[int], s: list[u64])`
- `yescrypt_lib/mix/romix_rw.tg` — `smix_rw_single_lane(buf: list[int], r: int, n: int, t_cost: int, sha_inout: list[int])`
- `yescrypt_lib/mix/romix_rw.tg` — `smix1_rw_into(buf: list[int], r: int, n: int, s: list[u64], t_in: int, v: list[int])`
- `yescrypt_lib/mix/romix_rw.tg` — `smix2_rw_into(buf: list[int], r: int, n: int, nloop: int, s: list[u64], t_in: int, v: list[int], write_back: bool)`
- `yescrypt_lib/mix/salsa20.tg` — `block_to_words(data: list[int], offset: int)`
- `yescrypt_lib/mix/salsa20.tg` — `blockmix_salsa8_into(b: list[int], r: int, out: list[int])`
- `yescrypt_lib/mix/salsa20.tg` — `double_round(v_in: Array[u32, 16])`
- `yescrypt_lib/mix/salsa20.tg` — `le32_from_bytes(data: list[int], offset: int)`
- `yescrypt_lib/mix/salsa20.tg` — `quarter_round(v: Array[u32, 16], ia: int, ib: int, ic: int, id_: int)`
- `yescrypt_lib/mix/salsa20.tg` — `rotl32(x: u32, n: int)`
- `yescrypt_lib/mix/salsa20.tg` — `salsa_core(x_in: Array[u32, 16], double_rounds: int)`
- `yescrypt_lib/mix/salsa20.tg` — `u32_to_le_bytes_into(v: u32, out: list[int], offset: int)`
- `yescrypt_lib/mix/salsa20.tg` — `words_to_block_into(words: Array[u32, 16], out: list[int], offset: int)`
- `yescrypt_lib/mix/salsa20.tg` — `xor_block_words(a: Array[u32, 16], b: Array[u32, 16])`
- `yescrypt_lib/format/yescrypt_mcf_params.tg` — `atoi64_val(c: str)`
- `yescrypt_lib/format/yescrypt_mcf_params.tg` — `decode_u32_param(s: str, pos: int, min_v: int)`
- `yescrypt_lib/format/yescrypt_mcf_params.tg` — `encode_u32_param(v_raw: int, min_v: int)`
- `yescrypt_lib/format/yescrypt_mcf_params.tg` — `itoa64_char(v: int)`
- `yescrypt_lib/format/yescrypt_mcf_params.tg` — `param_char_count(s: str, pos: int)`
- `yescrypt_lib/kdf/yescrypt.tg` — `apply_scram_into(dklen: int, dk: list[int], out: list[int])`
- `yescrypt_lib/kdf/yescrypt.tg` — `yescrypt_ascii_bytes(s: str)`
- `yescrypt_lib/kdf/yescrypt.tg` — `yescrypt_body_rw(passwd_in: list[int], salt: list[int], n: int, r: int, t_cost: int, prehash: bool, dklen: int)`
- `yescrypt_lib/kdf/yescrypt.tg` — `yescrypt_kdf(passwd: list[int], salt: list[int], n: int, r: int, t_cost: int, dklen: int)`

## Package entry points

- `yescrypt_lib` → `yescrypt_lib/__init__.tg`
- `crypt_string` → `yescrypt_lib/exports/crypt_string.tg`
- `yescrypt_mcf_params` → `yescrypt_lib/exports/yescrypt_mcf_params.tg`
- `yescrypt` → `yescrypt_lib/exports/yescrypt.tg`
- `hmac_pbkdf2` → `yescrypt_lib/exports/hmac_pbkdf2.tg`
- `pwxform` → `yescrypt_lib/exports/pwxform.tg`
- `romix_classic` → `yescrypt_lib/exports/romix_classic.tg`
- `romix_rw` → `yescrypt_lib/exports/romix_rw.tg`
- `salsa20` → `yescrypt_lib/exports/salsa20.tg`

## Dependencies

- `yescrypt_lib/format/crypt_string.tg` → `hexcodec`
- `yescrypt_lib/format/crypt_string.tg` → `yescrypt_mcf_params`
- `yescrypt_lib/format/crypt_string.tg` → `yescrypt`
- `yescrypt_lib/kdf/hmac_pbkdf2.tg` → `sha256`
- `yescrypt_lib/mix/pwxform.tg` → `salsa20`
- `yescrypt_lib/mix/romix_classic.tg` → `hmac_pbkdf2`
- `yescrypt_lib/mix/romix_classic.tg` → `salsa20`
- `yescrypt_lib/mix/romix_rw.tg` → `hmac_pbkdf2`
- `yescrypt_lib/mix/romix_rw.tg` → `pwxform`
- `yescrypt_lib/mix/romix_rw.tg` → `salsa20`
- `yescrypt_lib/kdf/yescrypt.tg` → `hmac_pbkdf2`
- `yescrypt_lib/kdf/yescrypt.tg` → `romix_rw`
- `yescrypt_lib/kdf/yescrypt.tg` → `sha256`
- `yescrypt_lib/exports/crypt_string.tg` → `hexcodec`
- `yescrypt_lib/exports/crypt_string.tg` → `yescrypt`
- `yescrypt_lib/exports/crypt_string.tg` → `yescrypt_mcf_params`
- `yescrypt_lib/exports/crypt_string.tg` → `yescrypt_lib.format.crypt_string`
- `yescrypt_lib/exports/yescrypt_mcf_params.tg` → `yescrypt_lib.format.yescrypt_mcf_params`
- `yescrypt_lib/exports/yescrypt.tg` → `sha256`
- `yescrypt_lib/exports/yescrypt.tg` → `hmac_pbkdf2`
- `yescrypt_lib/exports/yescrypt.tg` → `romix_rw`
- `yescrypt_lib/exports/yescrypt.tg` → `yescrypt_lib.kdf.yescrypt`
- `yescrypt_lib/exports/hmac_pbkdf2.tg` → `sha256`
- `yescrypt_lib/exports/hmac_pbkdf2.tg` → `yescrypt_lib.kdf.hmac_pbkdf2`
- `yescrypt_lib/exports/pwxform.tg` → `salsa20`
- `yescrypt_lib/exports/pwxform.tg` → `yescrypt_lib.mix.pwxform`
- `yescrypt_lib/exports/romix_classic.tg` → `salsa20`
- `yescrypt_lib/exports/romix_classic.tg` → `hmac_pbkdf2`
- `yescrypt_lib/exports/romix_classic.tg` → `yescrypt_lib.mix.romix_classic`
- `yescrypt_lib/exports/romix_rw.tg` → `salsa20`
- `yescrypt_lib/exports/romix_rw.tg` → `hmac_pbkdf2`
- `yescrypt_lib/exports/romix_rw.tg` → `pwxform`
- `yescrypt_lib/exports/romix_rw.tg` → `yescrypt_lib.mix.romix_rw`
- `yescrypt_lib/exports/salsa20.tg` → `yescrypt_lib.mix.salsa20`
- `yescrypt_lib/__init__.tg` → `yescrypt_lib.kdf.yescrypt`
- `yescrypt_lib/__init__.tg` → `yescrypt_lib.format.crypt_string`
