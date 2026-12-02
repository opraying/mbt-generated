// Generated FFI declarations by scripts/gen-effect.mjs for Crypto. Do not edit.

///|
#module("effect/crypto/Aead")
extern "js" fn ffi_aead_is_key(u : @ffi.Js) -> Bool = "isKey"

///|
#module("effect/crypto/Aead")
extern "js" fn ffi_aead_layer_web_crypto_with(
  options : AeadOptionsHandle,
) -> @ffi.Js = "layerWebCryptoWith"

///|
extern "js" fn ffi_aead_layer_web_crypto() -> @ffi.Js =
  #| () => import("effect/crypto/Aead").then((m) => m.layerWebCrypto)

///|
extern "js" fn ffi_opts_aead_algorithm(
  name : @ffi.Js,
  key_length : @ffi.Js,
  nonce_length : @ffi.Js,
) -> @ffi.Js =
  #| (name, keyLength, nonceLength) => {
  #|   const _o = {};
  #|   if (name !== undefined) _o["name"] = name;
  #|   if (keyLength !== undefined) _o["keyLength"] = keyLength;
  #|   if (nonceLength !== undefined) _o["nonceLength"] = nonceLength;
  #|   return _o;
  #| }

///|
#module("effect/crypto/Aead")
extern "js" fn ffi_aead_key(algorithm : @ffi.Js, bytes : Bytes) -> @ffi.Js = "key"

///|
#module("effect/crypto/Aead")
extern "js" fn ffi_aead_from_crypto_key(
  algorithm : @ffi.Js,
  crypto_key : CryptoKey,
) -> @ffi.Js = "fromCryptoKey"

///|
#module("effect/crypto/Aead")
extern "js" fn ffi_aead_to_bytes(key : Key) -> @ffi.Js = "toBytes"

///|
extern "js" fn ffi_opts_kdf_options(
  memory : @ffi.Js,
  passes : @ffi.Js,
  parallelism : @ffi.Js,
) -> @ffi.Js =
  #| (memory, passes, parallelism) => {
  #|   const _o = {};
  #|   if (memory !== undefined) _o["memory"] = memory;
  #|   if (passes !== undefined) _o["passes"] = passes;
  #|   if (parallelism !== undefined) _o["parallelism"] = parallelism;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/crypto/Kdf")
extern "js" fn ffi_kdf_argon2id(options : @ffi.Js) -> Argon2id = "argon2id"

///|
extern "js" fn ffi_kdf_layer_web_crypto() -> @ffi.Js =
  #| () => import("effect/crypto/Kdf").then((m) => m.layerWebCrypto)

///|
#module("effect/crypto/KeyAgreement")
extern "js" fn ffi_key_agreement_is_private_key(u : @ffi.Js) -> Bool = "isPrivateKey"

///|
#module("effect/crypto/KeyAgreement")
extern "js" fn ffi_key_agreement_is_public_key(u : @ffi.Js) -> Bool = "isPublicKey"

///|
extern "js" fn ffi_opts_key_agreement_algorithm(
  tag : @ffi.Js,
  name : @ffi.Js,
) -> @ffi.Js =
  #| (_tag, name) => {
  #|   const _o = {};
  #|   if (_tag !== undefined) _o["_tag"] = _tag;
  #|   if (name !== undefined) _o["name"] = name;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_svc_key_agreement_generate_key_pair(
  self_ : KeyAgreement,
  algorithm : @ffi.Js,
) -> @ffi.Js =
  #| (self_, algorithm) => self_.generateKeyPair(algorithm)

///|
extern "js" fn ffi_svc_key_agreement_derive_shared_secret(
  self_ : KeyAgreement,
  private_key : PrivateKey,
  public_key : PublicKey,
) -> @ffi.Js =
  #| (self_, privateKey, publicKey) => self_.deriveSharedSecret(privateKey, publicKey)

///|
extern "js" fn ffi_svc_key_agreement_public_key_of(
  self_ : KeyAgreement,
  private_key : PrivateKey,
) -> @ffi.Js =
  #| (self_, privateKey) => self_.publicKeyOf(privateKey)

///|
extern "js" fn ffi_key_agreement_layer_web_crypto() -> @ffi.Js =
  #| () => import("effect/crypto/KeyAgreement").then((m) => m.layerWebCrypto)

///|
#module("effect/crypto/KeyAgreement")
extern "js" fn ffi_key_agreement_private_key(
  algorithm : @ffi.Js,
  bytes : Bytes,
) -> @ffi.Js = "privateKey"

///|
#module("effect/crypto/KeyAgreement")
extern "js" fn ffi_key_agreement_public_key(
  algorithm : @ffi.Js,
  bytes : Bytes,
) -> @ffi.Js = "publicKey"

///|
#module("effect/crypto/KeyAgreement")
extern "js" fn ffi_key_agreement_private_key_from_crypto_key(
  algorithm : @ffi.Js,
  crypto_key : CryptoKey,
) -> @ffi.Js = "privateKeyFromCryptoKey"

///|
#module("effect/crypto/KeyAgreement")
extern "js" fn ffi_key_agreement_public_key_from_crypto_key(
  algorithm : @ffi.Js,
  crypto_key : CryptoKey,
) -> @ffi.Js = "publicKeyFromCryptoKey"

///|
#module("effect/crypto/KeyAgreement")
extern "js" fn ffi_key_agreement_to_bytes(key : PrivateKey) -> @ffi.Js = "toBytes"

///|
#module("effect/crypto/KeyWrap")
extern "js" fn ffi_key_wrap_is_key(u : @ffi.Js) -> Bool = "isKey"

///|
#module("effect/crypto/KeyWrap")
extern "js" fn ffi_key_wrap_is_private_key(u : @ffi.Js) -> Bool = "isPrivateKey"

///|
#module("effect/crypto/KeyWrap")
extern "js" fn ffi_key_wrap_is_public_key(u : @ffi.Js) -> Bool = "isPublicKey"

///|
extern "js" fn ffi_opts_key_wrap_algorithm(
  tag : @ffi.Js,
  name : @ffi.Js,
  key_length : @ffi.Js,
) -> @ffi.Js =
  #| (_tag, name, keyLength) => {
  #|   const _o = {};
  #|   if (_tag !== undefined) _o["_tag"] = _tag;
  #|   if (name !== undefined) _o["name"] = name;
  #|   if (keyLength !== undefined) _o["keyLength"] = keyLength;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_svc_key_wrap_generate_key(
  self_ : KeyWrap,
  algorithm : @ffi.Js,
) -> @ffi.Js =
  #| (self_, algorithm) => self_.generateKey(algorithm)

///|
extern "js" fn ffi_opts_key_wrap_algorithm_2(
  tag : @ffi.Js,
  name : @ffi.Js,
  hash : @ffi.Js,
  modulus_length : @ffi.Js,
) -> @ffi.Js =
  #| (_tag, name, hash, modulusLength) => {
  #|   const _o = {};
  #|   if (_tag !== undefined) _o["_tag"] = _tag;
  #|   if (name !== undefined) _o["name"] = name;
  #|   if (hash !== undefined) _o["hash"] = hash;
  #|   if (modulusLength !== undefined) _o["modulusLength"] = modulusLength;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_svc_key_wrap_generate_key_pair(
  self_ : KeyWrap,
  algorithm : @ffi.Js,
) -> @ffi.Js =
  #| (self_, algorithm) => self_.generateKeyPair(algorithm)

///|
extern "js" fn ffi_svc_key_wrap_wrap(
  self_ : KeyWrap,
  wrap_key : WrapKey,
  key : Key,
) -> @ffi.Js =
  #| (self_, wrapKey, key) => self_.wrap(wrapKey, key)

///|
extern "js" fn ffi_opts_key_wrap_algorithm_3(name : @ffi.Js) -> @ffi.Js =
  #| (name) => {
  #|   const _o = {};
  #|   if (name !== undefined) _o["name"] = name;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_svc_key_wrap_unwrap(
  self_ : KeyWrap,
  unwrap_key : UnwrapKey,
  algorithm : @ffi.Js,
  wrapped : Bytes,
) -> @ffi.Js =
  #| (self_, unwrapKey, algorithm, wrapped) => self_.unwrap(unwrapKey, algorithm, wrapped)

///|
extern "js" fn ffi_key_wrap_layer_web_crypto() -> @ffi.Js =
  #| () => import("effect/crypto/KeyWrap").then((m) => m.layerWebCrypto)

///|
#module("effect/crypto/KeyWrap")
extern "js" fn ffi_key_wrap_key(algorithm : @ffi.Js, bytes : Bytes) -> @ffi.Js = "key"

///|
#module("effect/crypto/KeyWrap")
extern "js" fn ffi_key_wrap_from_crypto_key(
  algorithm : @ffi.Js,
  crypto_key : CryptoKey,
) -> @ffi.Js = "fromCryptoKey"

///|
#module("effect/crypto/KeyWrap")
extern "js" fn ffi_key_wrap_private_key_from_crypto_key(
  algorithm : @ffi.Js,
  crypto_key : CryptoKey,
) -> @ffi.Js = "privateKeyFromCryptoKey"

///|
#module("effect/crypto/KeyWrap")
extern "js" fn ffi_key_wrap_public_key_from_crypto_key(
  algorithm : @ffi.Js,
  crypto_key : CryptoKey,
) -> @ffi.Js = "publicKeyFromCryptoKey"

///|
#module("effect/crypto/KeyWrap")
extern "js" fn ffi_key_wrap_to_bytes(key : Key) -> @ffi.Js = "toBytes"

///|
#module("effect/crypto/Mac")
extern "js" fn ffi_mac_is_key(u : @ffi.Js) -> Bool = "isKey"

///|
#module("effect/crypto/Mac")
extern "js" fn ffi_mac_layer_web_crypto_with(
  options : MacOptionsHandle,
) -> @ffi.Js = "layerWebCryptoWith"

///|
extern "js" fn ffi_mac_layer_web_crypto() -> @ffi.Js =
  #| () => import("effect/crypto/Mac").then((m) => m.layerWebCrypto)

///|
extern "js" fn ffi_opts_mac_algorithm(
  name : @ffi.Js,
  hash : @ffi.Js,
) -> @ffi.Js =
  #| (name, hash) => {
  #|   const _o = {};
  #|   if (name !== undefined) _o["name"] = name;
  #|   if (hash !== undefined) _o["hash"] = hash;
  #|   return _o;
  #| }

///|
#module("effect/crypto/Mac")
extern "js" fn ffi_mac_key(algorithm : @ffi.Js, bytes : Bytes) -> @ffi.Js = "key"

///|
#module("effect/crypto/Mac")
extern "js" fn ffi_mac_from_crypto_key(
  algorithm : @ffi.Js,
  crypto_key : CryptoKey,
) -> @ffi.Js = "fromCryptoKey"

///|
#module("effect/crypto/Mac")
extern "js" fn ffi_mac_to_bytes(key : Key) -> @ffi.Js = "toBytes"

///|
#module("effect/crypto/Mac")
extern "js" fn ffi_mac_timing_safe_equal(a : Bytes, b : Bytes) -> Bool = "timingSafeEqual"

///|
#module("effect/crypto/Password")
extern "js" fn ffi_password_decode(phc : String) -> @ffi.Js = "decode"

///|
extern "js" fn ffi_opts_password_hash(
  algorithm : @ffi.Js,
  salt : @ffi.Js,
  hash : @ffi.Js,
) -> @ffi.Js =
  #| (algorithm, salt, hash) => {
  #|   const _o = {};
  #|   if (algorithm !== undefined) _o["algorithm"] = algorithm;
  #|   if (salt !== undefined) _o["salt"] = salt;
  #|   if (hash !== undefined) _o["hash"] = hash;
  #|   return _o;
  #| }

///|
#module("effect/crypto/Password")
extern "js" fn ffi_password_encode(hash_ : @ffi.Js) -> String = "encode"

///|
extern "js" fn ffi_svc_password_hash(
  self_ : Password,
  password : @ffi.Js,
) -> @ffi.Js =
  #| (self_, password) => self_.hash(password)

///|
extern "js" fn ffi_svc_password_verify(
  self_ : Password,
  password : @ffi.Js,
  hash : String,
) -> @ffi.Js =
  #| (self_, password, hash) => self_.verify(password, hash)

///|
extern "js" fn ffi_svc_password_needs_rehash(
  self_ : Password,
  hash : String,
) -> @ffi.Js =
  #| (self_, hash) => self_.needsRehash(hash)

///|
#module("effect/crypto/SecureRandom")
extern "js" fn ffi_secure_random_make(
  random_bytes : (@ffi.Js) -> @ffi.Js,
) -> SecureRandomMakeOut = "make"

///|
extern "js" fn ffi_secure_random_layer_web_crypto() -> @ffi.Js =
  #| () => import("effect/crypto/SecureRandom").then((m) => m.layerWebCrypto)

///|
#module("effect/crypto/SecureRandom")
extern "js" fn ffi_secure_random_random_bytes_unsafe(size : Int32) -> Bytes = "randomBytesUnsafe"

///|
#module("effect/crypto/SecureRandom")
extern "js" fn ffi_secure_random_ulid_unsafe() -> String = "ulidUnsafe"

///|
#module("effect/crypto/Signature")
extern "js" fn ffi_signature_is_private_key(u : @ffi.Js) -> Bool = "isPrivateKey"

///|
#module("effect/crypto/Signature")
extern "js" fn ffi_signature_is_public_key(u : @ffi.Js) -> Bool = "isPublicKey"

///|
extern "js" fn ffi_signature_layer_web_crypto() -> @ffi.Js =
  #| () => import("effect/crypto/Signature").then((m) => m.layerWebCrypto)

///|
#module("effect/crypto/Signature")
extern "js" fn ffi_signature_private_key(
  algorithm : @ffi.Js,
  bytes : Bytes,
) -> @ffi.Js = "privateKey"

///|
#module("effect/crypto/Signature")
extern "js" fn ffi_signature_public_key(
  algorithm : @ffi.Js,
  bytes : Bytes,
) -> @ffi.Js = "publicKey"

///|
#module("effect/crypto/Signature")
extern "js" fn ffi_signature_private_key_from_crypto_key(
  algorithm : @ffi.Js,
  crypto_key : CryptoKey,
) -> @ffi.Js = "privateKeyFromCryptoKey"

///|
#module("effect/crypto/Signature")
extern "js" fn ffi_signature_public_key_from_crypto_key(
  algorithm : @ffi.Js,
  crypto_key : CryptoKey,
) -> @ffi.Js = "publicKeyFromCryptoKey"

///|
#module("effect/crypto/Signature")
extern "js" fn ffi_signature_to_bytes(key : PrivateKey) -> @ffi.Js = "toBytes"

///|
#module("effect/crypto/WebCrypto")
extern "js" fn ffi_web_crypto_layer(crypto : CryptoHandle) -> @ffi.Js = "layer"

///|
extern "js" fn ffi_make_crypto_key(
  algorithm : @ffi.Js,
  extractable : @ffi.Js,
  type_ : @ffi.Js,
  usages : @ffi.Js,
) -> @ffi.Js =
  #| (algorithm, extractable, opt_type, usages) => {
  #|   const _o = {};
  #|   if (algorithm !== undefined) _o["algorithm"] = algorithm;
  #|   if (extractable !== undefined) _o["extractable"] = extractable;
  #|   if (opt_type !== undefined) _o["type"] = opt_type;
  #|   if (usages !== undefined) _o["usages"] = usages;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_get_argon2id_tag(self_ : Argon2id) -> String =
  #| (self_) => self_._tag

///|
extern "js" fn ffi_get_argon2id_name(self_ : Argon2id) -> String =
  #| (self_) => self_.name

///|
extern "js" fn ffi_get_argon2id_memory(self_ : Argon2id) -> @ffi.Js =
  #| (self_) => self_.memory

///|
extern "js" fn ffi_get_argon2id_passes(self_ : Argon2id) -> @ffi.Js =
  #| (self_) => self_.passes

///|
extern "js" fn ffi_get_argon2id_parallelism(self_ : Argon2id) -> @ffi.Js =
  #| (self_) => self_.parallelism

///|
extern "js" fn ffi_get_password_hash_salt(self_ : PasswordHash) -> Bytes =
  #| (self_) => self_.salt

///|
extern "js" fn ffi_get_password_hash_hash(self_ : PasswordHash) -> Bytes =
  #| (self_) => self_.hash
