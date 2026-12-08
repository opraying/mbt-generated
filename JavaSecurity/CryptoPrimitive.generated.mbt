///|
/// signature: Ljava/lang/Enum<Ljava/security/CryptoPrimitive;>;
/// Docs: <https://developer.android.com/reference/java/security/CryptoPrimitive>
/// java: java.security.CryptoPrimitive
pub struct CryptoPrimitive(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CryptoPrimitive with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CryptoPrimitive with fn from_jobject(obj) {
  CryptoPrimitive(obj)
}

///|
pub impl @JniRuntime.JavaObject for CryptoPrimitive with fn static_class_name() {
  Some(b"java/security/CryptoPrimitive")
}

///|
pub impl Eq for CryptoPrimitive with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CryptoPrimitive with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CryptoPrimitive with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CryptoPrimitive with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CryptoPrimitive with Eq::{equal, not_equal}

///|
pub extend CryptoPrimitive with Hash::{hash_combine, hash}

///|
pub extend CryptoPrimitive with Show::{output, to_string}

///|
pub impl @debug.Debug for CryptoPrimitive with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CryptoPrimitive",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CryptoPrimitive with @debug.Debug::{to_repr}

///|
pub(open) trait IsCryptoPrimitive {
  fn as_crypto_primitive(Self) -> CryptoPrimitive
}

///|
pub impl IsCryptoPrimitive for CryptoPrimitive with fn as_crypto_primitive(self) {
  self
}

///|
pub extend CryptoPrimitive with IsCryptoPrimitive::{as_crypto_primitive}

///|
pub fn CryptoPrimitive::as_serializable(
  self : CryptoPrimitive,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn CryptoPrimitive::as_comparable(
  self : CryptoPrimitive,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn CryptoPrimitive::as_enum(self : CryptoPrimitive) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn CryptoPrimitive::as_object(
  self : CryptoPrimitive,
) -> @JniRuntime.JObject {
  self.0
}

///|
let f_crypto_primitive__block_cipher : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/security/CryptoPrimitive", b"BLOCK_CIPHER", b"Ljava/security/CryptoPrimitive;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/CryptoPrimitive#BLOCK_CIPHER>
pub fn CryptoPrimitive::get_block_cipher() -> CryptoPrimitive {
  match f_crypto_primitive__block_cipher.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CryptoPrimitive::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CryptoPrimitive::from_jobject(obj)
  }
}

///|
let f_crypto_primitive__key_agreement : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/security/CryptoPrimitive", b"KEY_AGREEMENT", b"Ljava/security/CryptoPrimitive;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/CryptoPrimitive#KEY_AGREEMENT>
pub fn CryptoPrimitive::get_key_agreement() -> CryptoPrimitive {
  match f_crypto_primitive__key_agreement.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CryptoPrimitive::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CryptoPrimitive::from_jobject(obj)
  }
}

///|
let f_crypto_primitive__key_encapsulation : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/security/CryptoPrimitive", b"KEY_ENCAPSULATION", b"Ljava/security/CryptoPrimitive;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/CryptoPrimitive#KEY_ENCAPSULATION>
pub fn CryptoPrimitive::get_key_encapsulation() -> CryptoPrimitive {
  match f_crypto_primitive__key_encapsulation.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CryptoPrimitive::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CryptoPrimitive::from_jobject(obj)
  }
}

///|
let f_crypto_primitive__key_wrap : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/security/CryptoPrimitive", b"KEY_WRAP", b"Ljava/security/CryptoPrimitive;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/CryptoPrimitive#KEY_WRAP>
pub fn CryptoPrimitive::get_key_wrap() -> CryptoPrimitive {
  match f_crypto_primitive__key_wrap.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CryptoPrimitive::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CryptoPrimitive::from_jobject(obj)
  }
}

///|
let f_crypto_primitive__mac : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/security/CryptoPrimitive", b"MAC", b"Ljava/security/CryptoPrimitive;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/CryptoPrimitive#MAC>
pub fn CryptoPrimitive::get_mac() -> CryptoPrimitive {
  match f_crypto_primitive__mac.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CryptoPrimitive::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CryptoPrimitive::from_jobject(obj)
  }
}

///|
let f_crypto_primitive__message_digest : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/security/CryptoPrimitive", b"MESSAGE_DIGEST", b"Ljava/security/CryptoPrimitive;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/CryptoPrimitive#MESSAGE_DIGEST>
pub fn CryptoPrimitive::get_message_digest() -> CryptoPrimitive {
  match f_crypto_primitive__message_digest.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CryptoPrimitive::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CryptoPrimitive::from_jobject(obj)
  }
}

///|
let f_crypto_primitive__public_key_encryption : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/security/CryptoPrimitive", b"PUBLIC_KEY_ENCRYPTION", b"Ljava/security/CryptoPrimitive;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/CryptoPrimitive#PUBLIC_KEY_ENCRYPTION>
pub fn CryptoPrimitive::get_public_key_encryption() -> CryptoPrimitive {
  match f_crypto_primitive__public_key_encryption.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CryptoPrimitive::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CryptoPrimitive::from_jobject(obj)
  }
}

///|
let f_crypto_primitive__secure_random : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/security/CryptoPrimitive", b"SECURE_RANDOM", b"Ljava/security/CryptoPrimitive;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/CryptoPrimitive#SECURE_RANDOM>
pub fn CryptoPrimitive::get_secure_random() -> CryptoPrimitive {
  match f_crypto_primitive__secure_random.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CryptoPrimitive::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CryptoPrimitive::from_jobject(obj)
  }
}

///|
let f_crypto_primitive__signature : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/security/CryptoPrimitive", b"SIGNATURE", b"Ljava/security/CryptoPrimitive;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/CryptoPrimitive#SIGNATURE>
pub fn CryptoPrimitive::get_signature() -> CryptoPrimitive {
  match f_crypto_primitive__signature.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CryptoPrimitive::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CryptoPrimitive::from_jobject(obj)
  }
}

///|
let f_crypto_primitive__stream_cipher : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/security/CryptoPrimitive", b"STREAM_CIPHER", b"Ljava/security/CryptoPrimitive;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/CryptoPrimitive#STREAM_CIPHER>
pub fn CryptoPrimitive::get_stream_cipher() -> CryptoPrimitive {
  match f_crypto_primitive__stream_cipher.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CryptoPrimitive::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CryptoPrimitive::from_jobject(obj)
  }
}

///|
let m_crypto_primitive__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/CryptoPrimitive", b"valueOf", b"(Ljava/lang/String;)Ljava/security/CryptoPrimitive;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/CryptoPrimitive#valueOf(java.lang.String)>
pub fn CryptoPrimitive::value_of(name : String) -> CryptoPrimitive? {
  let args = m_crypto_primitive__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_crypto_primitive__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_crypto_primitive__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(CryptoPrimitive::from_jobject(obj))
  }
}

///|
let m_crypto_primitive__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/CryptoPrimitive", b"values", b"()[Ljava/security/CryptoPrimitive;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/CryptoPrimitive#values()>
pub fn CryptoPrimitive::values() -> @JniRuntime.JObjectArray[CryptoPrimitive]? {
  let value = m_crypto_primitive__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] CryptoPrimitive::cast(
  obj : T,
) -> CryptoPrimitive? {
  @JniRuntime.cast(obj.as_jobject())
}
