# tigr-yescrypt

Compute and verify single-lane yescrypt password hashes and derive keys with classic scrypt or PBKDF2-HMAC-SHA256.

## Capabilities

Install with `daomai install tigr-yescrypt`. Imports: `yescrypt_lib` and the [compatibility imports](MODULE_MAP.md#package-entry-points). Dependencies: `tigr-bytesutil`, `tigr-sha256`. Verified targets: Windows x64. See the [install commands and example](#import).

| Task | Public API | Source owner |
| --- | --- | --- |
| Create and verify stored yescrypt password hashes | `yescrypt_hash_password`, `yescrypt_verify`, `yescrypt_parse`, `yescrypt_check` | `yescrypt_lib/format/crypt_string.tg` |
| Derive a single-lane yescrypt key | `yescrypt_kdf` | `yescrypt_lib/kdf/yescrypt.tg` |
| Derive a key with classic scrypt | `scrypt_classic` from `romix_classic` | `yescrypt_lib/mix/romix_classic.tg` |
| Compute HMAC-SHA256 or derive a key with PBKDF2 | `hmac_sha256`, `pbkdf2_hmac_sha256` | `yescrypt_lib/kdf/hmac_pbkdf2.tg` |

The password-string API supports `$y$` RW flavor `j`, one lane and no ROM or hash upgrades. Comparison has no constant-time guarantee. The tested Linux x64 native compiler lacks the required unsigned rotate.

## Install

Run from the consumer project directory.

```sh
daomai install tigr-bytesutil-0.1.5
daomai install tigr-sha256-0.1.2
daomai install tigr-yescrypt
```

## Source layout

The main package is `yescrypt_lib`. Use `from yescrypt_lib import yescrypt_kdf` for the package entry point. The implementation is grouped under `yescrypt_lib/format/`, `yescrypt_lib/kdf/`, `yescrypt_lib/mix/`. The ZIP preserves existing import names through the compatibility entries in `yescrypt_lib/exports/`. For a source checkout, include the repo root and that exports directory in the search paths.

## Import

Save as `app.tg` and run `daomai run app.tg`.

```tigr
from crypt_string import yescrypt_check, yescrypt_hash_password, yescrypt_verify, yescrypt_parse

salt: list[int] = [1, 2, 3, 4]
stored = yescrypt_hash_password("demo", 2, 1, 0, salt)
print(yescrypt_parse(stored).status)
print(yescrypt_verify("demo", stored))
print(yescrypt_check("wrong", stored))
print(yescrypt_check("demo", "invalid"))
```

This prints `0`, `True`, `1` and `2` on separate lines. The example uses a fixed salt and low cost for testing. Applications supply a unique random salt and select a suitable cost. The string helpers support the `$y$` RW flavor `j` with one lane and no ROM or hash upgrades. The comparison has no constant-time guarantee, and the implementation does not wipe key or password buffers.

Build with `daomai build app.tg -o app.exe` on Windows x64. The Linux x64 native backend tested for this release cannot emit the required unsigned 32-bit rotate operation.

## API reference

Each heading is an import name. See the [module map](MODULE_MAP.md) for source paths and dependencies.

`YescryptSetting`, returned by `yescrypt_parse` in `crypt_string`, contains `status` and `reason`, the costs in `flavor`, `n_log2`, `r`, `p`, `t`, `g` and `nrom_log2`, plus `setting`, `salt_hex` and `hash_hex`. Verification returns `YC_OK` (0), `YC_MISMATCH` (1), `YC_MALFORMED` (2) or `YC_UNSUPPORTED` (3).

### `crypt_string`

- `yescrypt_status_name(status: int) -> str` — Convert a status code to a readable name.
- `utf8_bytes(s: str) -> list[int]` — Encode text as UTF-8 bytes.
- `crypt64_encode(data: list[int]) -> str` — Encode bytes with the crypt alphabet.
- `crypt64_decode(s: str, max_len: int) -> list[int]` — Decode crypt base64 with an output length limit.
- `crypt64_failed(decoded: list[int]) -> bool` — Detect the decoder's error marker.
- `crypt64_decode_hex(s: str, max_len: int) -> str` — Decode crypt base64 to hexadecimal or return `!` on failure.
- `param_field_len(s: str, pos: int) -> int` — Find the length of an encoded parameter at an offset.
- `read_param(s: str, cur: list[int], min_v: int) -> int` — Read a parameter and advance the supplied cursor.
- `find_dollar(s: str, start: int) -> int` — Find the next dollar separator or return `-1`.
- `yescrypt_unsupported_reason(flavor: int, n_log2: int, r: int, p: int, t: int, g: int, nrom_log2: int) -> str` — Explain why a decoded cost or flavor is unsupported.
- `yescrypt_parse(stored: str) -> YescryptSetting` — Parse a setting or hash into a `YescryptSetting` record.
- `yescrypt_raw_hash_hex(password: list[int], salt_hex: str, n_log2: int, r: int, t: int) -> str` — Derive the raw 32-byte hash and return it as hexadecimal.
- `yescrypt_crypt_bytes(password: list[int], setting: str) -> str` — Create a `$y$` hash from password bytes and a setting.
- `yescrypt_crypt(password: str, setting: str) -> str` — Create a `$y$` hash from UTF-8 text and a setting.
- `yescrypt_make_setting(n_log2: int, r: int, t: int, salt: list[int]) -> str` — Build a `$y$` setting using caller-supplied salt bytes.
- `yescrypt_hash_password(password: str, n_log2: int, r: int, t: int, salt: list[int]) -> str` — Create a stored hash with explicit cost and salt.
- `yescrypt_hash_password_debian_default(password: str, salt: list[int]) -> str` — Create a stored hash with Debian's default cost and caller-supplied salt.
- `bytes_diff_count(a: list[int], b: list[int]) -> int` — Accumulate byte differences or return `-1` for unequal lengths.
- `yescrypt_check_bytes(password: list[int], stored: str) -> int` — Verify password bytes and return a status code.
- `yescrypt_check(password: str, stored: str) -> int` — Verify UTF-8 password text and return a status code.
- `yescrypt_verify(password: str, stored: str) -> bool` — Return true only if the password matches the stored hash.

### `hmac_pbkdf2`

- `sha256_into(data: list[int], out: list[int]) -> None` — Write a SHA-256 digest into the supplied buffer.
- `hmac_sha256(key: list[int], message: list[int]) -> list[int]` — Compute HMAC-SHA256.
- `be32_append(v: int, out: list[int]) -> None` — Append a 32-bit big-endian value.
- `hmac_sha256_into(key: list[int], message: list[int], out: list[int]) -> None` — Write HMAC-SHA256 into the supplied buffer.
- `pbkdf2_hmac_sha256(password: list[int], salt: list[int], iterations: int, dklen: int) -> list[int]` — Derive a key of the requested length with PBKDF2-HMAC-SHA256.
- `pbkdf2_hmac_sha256_into(password: list[int], salt: list[int], iterations: int, dklen: int, out: list[int]) -> None` — Write the PBKDF2-derived key into the supplied buffer.

### `pwxform`

- `bytes_to_u64_le(data: list[int], offset: int) -> u64` — Read a little-endian 64-bit word.
- `u64_to_le_bytes_into(v: u64, out: list[int], offset: int) -> None` — Write a little-endian 64-bit word at an offset.
- `u32_pair_to_u64(lo: u32, hi: u32) -> u64` — Pack two 32-bit halves into one word.
- `block64_to_u64_8(data: list[int], offset: int) -> Array[u64, 8]` — Decode a 64-byte block into eight words.
- `u64_8_to_block_into(words: Array[u64, 8], out: list[int], offset: int) -> None` — Write eight words back to a byte block.
- `xor_u64_8(a: Array[u64, 8], b: Array[u64, 8]) -> Array[u64, 8]` — XOR corresponding words in two blocks.
- `pwxform(s: list[u64], t: int, block_in: Array[u64, 8]) -> Array[u64, 8]` — Transform a block using the supplied S-box and cursor.
- `blockmix_pwxform_into(s: list[u64], t: int, buf: list[int], offset: int, r: int) -> None` — Mix a region in place with the PWX transform.

### `romix_classic`

- `integerify_mod_classic(x: list[int], r: int, n: int) -> int` — Read the classic ROMix integer selector modulo N.
- `smix_classic_into(buf: list[int], offset: int, r: int, n: int) -> None` — Apply classic ROMix in place.
- `smix_classic_nloop_into(buf: list[int], offset: int, r: int, n: int, nloop: int) -> None` — Apply classic ROMix with an explicit second-pass iteration count.
- `scrypt_classic(passwd: list[int], salt: list[int], n: int, r: int, p: int, dklen: int) -> list[int]` — Derive bytes using classic scrypt.

### `romix_rw`

- `prev_pow2(i: int) -> int` — Find the greatest power of two at or below the input.
- `ceil_div(a: int, b: int) -> int` — Divide positive integers and round up.
- `round_up_even(x: int) -> int` — Round up to an even integer.
- `compute_nloop_all_rw(n: int, t_cost: int) -> int` — Calculate the RW mixing iteration count.
- `integerify_mod(x: list[int], r: int, modulus: int) -> int` — Read the RW integer selector modulo the supplied value.
- `seed_sbox_from_lane(buf: list[int], s: list[u64]) -> None` — Initialize the S-box from a lane buffer.
- `hmac_rekey_sha(buf: list[int], r: int, sha_inout: list[int]) -> None` — Update the key material from a lane buffer.
- `smix1_rw_into(buf: list[int], r: int, n: int, s: list[u64], t_in: int, v: list[int]) -> int` — Populate the RW working memory and return the updated cursor.
- `smix2_rw_into(buf: list[int], r: int, n: int, nloop: int, s: list[u64], t_in: int, v: list[int], write_back: bool) -> int` — Run the RW lookup phase with optional write-back.
- `smix_rw_single_lane(buf: list[int], r: int, n: int, t_cost: int, sha_inout: list[int]) -> None` — Apply RW mixing to one lane in place.

### `salsa20`

- `rotl32(x: u32, n: int) -> u32` — Rotate a 32-bit word left.
- `le32_from_bytes(data: list[int], offset: int) -> u32` — Read a little-endian 32-bit word.
- `u32_to_le_bytes_into(v: u32, out: list[int], offset: int) -> None` — Write a little-endian 32-bit word at an offset.
- `block_to_words(data: list[int], offset: int) -> Array[u32, 16]` — Decode a 64-byte block into 16 words.
- `words_to_block_into(words: Array[u32, 16], out: list[int], offset: int) -> None` — Write 16 words back to a byte block.
- `quarter_round(v: Array[u32, 16], ia: int, ib: int, ic: int, id_: int) -> Array[u32, 16]` — Apply a Salsa quarter-round to four indexed words.
- `double_round(v_in: Array[u32, 16]) -> Array[u32, 16]` — Apply a Salsa double round.
- `salsa_core(x_in: Array[u32, 16], double_rounds: int) -> Array[u32, 16]` — Apply the Salsa core for the requested number of double rounds.
- `xor_block_words(a: Array[u32, 16], b: Array[u32, 16]) -> Array[u32, 16]` — XOR corresponding words in two Salsa blocks.
- `blockmix_salsa8_into(b: list[int], r: int, out: list[int]) -> None` — Apply Salsa20/8 BlockMix and write the result.

### `yescrypt_mcf_params`

- `itoa64_char(v: int) -> str` — Convert a crypt alphabet index to its character.
- `atoi64_val(c: str) -> int` — Convert a crypt character to its alphabet index.
- `encode_u32_param(v_raw: int, min_v: int) -> str` — Encode a parameter relative to its minimum value.
- `param_char_count(s: str, pos: int) -> int` — Get the encoded parameter length at an offset.
- `decode_u32_param(s: str, pos: int, min_v: int) -> int` — Decode a parameter from an offset.

### `yescrypt`

- `yescrypt_ascii_bytes(s: str) -> list[int]` — Convert ASCII labels into byte values.
- `yescrypt_body_rw(passwd_in: list[int], salt: list[int], n: int, r: int, t_cost: int, prehash: bool, dklen: int) -> list[int]` — Compute the RW body with explicit prehash selection.
- `apply_scram_into(dklen: int, dk: list[int], out: list[int]) -> None` — Write the SCRAM-style derivation output.
- `yescrypt_kdf(passwd: list[int], salt: list[int], n: int, r: int, t_cost: int, dklen: int) -> list[int]` — Derive a key of the requested length using single-lane RW yescrypt.

## Verification

`tests/test_kdf_vectors.tg` covers HMAC-SHA256, PBKDF2, classic scrypt and yescrypt reference vectors. The WORM cases exercise a test-only implementation. From an installation project, copy the test beside `app.tg` and build it using `daomai build test_kdf_vectors.tg -o vectors.exe`. The successful test prints `20 passed, 0 failed`.

The source documents its references to the [Openwall yescrypt implementation](https://github.com/openwall/yescrypt) and the [RustCrypto yescrypt crate](https://github.com/RustCrypto/password-hashes/tree/master/yescrypt). See [MIT](LICENSE-MIT) and [Apache 2.0](LICENSE-APACHE) for the distribution licenses.

