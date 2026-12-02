// Generated auxiliary types and named string-union enums by scripts/gen-effect.mjs for Crypto. Do not edit.

///|
/// - **Extension**: Generated opaque handle for `Crypto`.
#external
pub type AeadOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `Crypto`.
#external
pub type Argon2id

///|
/// Read the `_tag` field of `Argon2id`.
///
/// - **Upstream**: `effect/crypto/Kdf.Argon2id._tag`
/// - **TS Signature**: `_tag: "Argon2id"`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/crypto/Kdf#Argon2id
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/crypto/Kdf.ts#L39
pub fn Argon2id::tag(self : Argon2id) -> String {
  ffi_get_argon2id_tag(self)
}

///|
/// Read the `name` field of `Argon2id`.
///
/// - **Upstream**: `effect/crypto/Kdf.Argon2id.name`
/// - **TS Signature**: `name: string`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/crypto/Kdf#Argon2id
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/crypto/Kdf.ts#L40
pub fn Argon2id::name(self : Argon2id) -> String {
  ffi_get_argon2id_name(self)
}

///|
/// Read the `memory` field of `Argon2id`.
///
/// - **Upstream**: `effect/crypto/Kdf.Argon2id.memory`
/// - **TS Signature**: `memory: number`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/crypto/Kdf#Argon2id
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/crypto/Kdf.ts#L73
pub fn Argon2id::memory(self : Argon2id) -> Int32 {
  @ffi.ffi_to_int32(ffi_get_argon2id_memory(self))
}

///|
/// Read the `passes` field of `Argon2id`.
///
/// - **Upstream**: `effect/crypto/Kdf.Argon2id.passes`
/// - **TS Signature**: `passes: number`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/crypto/Kdf#Argon2id
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/crypto/Kdf.ts#L74
pub fn Argon2id::passes(self : Argon2id) -> Int32 {
  @ffi.ffi_to_int32(ffi_get_argon2id_passes(self))
}

///|
/// Read the `parallelism` field of `Argon2id`.
///
/// - **Upstream**: `effect/crypto/Kdf.Argon2id.parallelism`
/// - **TS Signature**: `parallelism: number`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/crypto/Kdf#Argon2id
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/crypto/Kdf.ts#L75
pub fn Argon2id::parallelism(self : Argon2id) -> Int32 {
  @ffi.ffi_to_int32(ffi_get_argon2id_parallelism(self))
}

///|
/// - **Extension**: Generated opaque handle for `Crypto`.
#external
pub type CryptoHandle

///|
/// - **Extension**: Generated opaque handle for `Crypto`.
#external
pub type CryptoKey

///|
/// Construct a `CryptoKey` option/configuration handle.
///
/// - **Allowed `type_`**: `"private"` | `"public"` | `"secret"`
///
/// - **Extension**: Generated typed constructor for opaque handle `CryptoKey`.
pub fn CryptoKey::make(
  algorithm~ : Json,
  extractable~ : Bool,
  type_~ : String,
  usages~ : ArrayView[String],
) -> CryptoKey {
  ffi_make_crypto_key(
    @ffi.ffi_json_to_js(algorithm),
    @ffi.js(extractable),
    @ffi.js(type_),
    @ffi.js(FixedArray::from_array(usages)),
  ).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Crypto`.
#external
pub type Key

///|
/// - **Extension**: Generated opaque handle for `Crypto`.
#external
pub type KeyPair

///|
/// - **Extension**: Generated opaque handle for `Crypto`.
#external
pub type MacOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `Crypto`.
#external
pub type PasswordHash

///|
/// Read the `salt` field of `PasswordHash`.
///
/// - **Upstream**: `effect/crypto/Password.PasswordHash.salt`
/// - **TS Signature**: `salt: Uint8Array<ArrayBufferLike>`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/crypto/Password#PasswordHash
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/crypto/Password.ts#L58
pub fn PasswordHash::salt(self : PasswordHash) -> Bytes {
  ffi_get_password_hash_salt(self)
}

///|
/// Read the `hash` field of `PasswordHash`.
///
/// - **Upstream**: `effect/crypto/Password.PasswordHash.hash`
/// - **TS Signature**: `hash: Uint8Array<ArrayBufferLike>`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/crypto/Password#PasswordHash
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/crypto/Password.ts#L59
pub fn PasswordHash::hash(self : PasswordHash) -> Bytes {
  ffi_get_password_hash_hash(self)
}

///|
/// - **Extension**: Generated opaque handle for `Crypto`.
#external
pub type PrivateKey

///|
/// - **Extension**: Generated opaque handle for `Crypto`.
#external
pub type PublicKey

///|
/// - **Extension**: Generated opaque handle for `Crypto`.
#external
pub type SecretKey

///|
/// - **Extension**: Generated opaque handle for `Crypto`.
#external
pub type SecureRandomMakeOut

///|
/// - **Extension**: Generated opaque handle for `Crypto`.
#external
pub type UnwrapKey

///|
/// - **Extension**: Generated opaque handle for `Crypto`.
#external
pub type WrapKey
