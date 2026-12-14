# tigr-yescrypt documentation

- [Password strings](passwords.md): create, verify and parse `$y$` strings.
- [Key derivation](kdf.md): `yescrypt_kdf`.
- [scrypt, PBKDF2, HMAC](scrypt-pbkdf2.md): the classic functions.
- [Building blocks](internals.md): parameter encoding, ROMix, pwxform, Salsa20.

Binary data is a `list[int]` of bytes (0 to 255). The library has no random source: the caller supplies salts.

## Platforms

Verified on Windows x64 and Linux x64. Other targets have not been verified.

## Speed

Build programs that use real password costs natively with `daomai build`. In one measurement with DaoMai 0.2.7 on Windows x64, hashing once and verifying once at Debian's default cost (`j9T`) took about 3 minutes under `daomai run`, against a few seconds to build and run the same program natively.

## Dependencies

`tigr-sha256` v0.3.0 or newer.

## Where the code is

The [module map](../MODULE_MAP.md) lists each file and its public names.
