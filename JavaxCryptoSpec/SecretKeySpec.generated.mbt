///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/SecretKeySpec>
/// java: javax.crypto.spec.SecretKeySpec
pub struct SecretKeySpec(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SecretKeySpec with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SecretKeySpec with fn from_jobject(obj) {
  SecretKeySpec(obj)
}

///|
pub impl @JniRuntime.JavaObject for SecretKeySpec with fn static_class_name() {
  Some(b"javax/crypto/spec/SecretKeySpec")
}

///|
pub impl Eq for SecretKeySpec with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SecretKeySpec with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SecretKeySpec with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SecretKeySpec with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SecretKeySpec with Eq::{equal, not_equal}

///|
pub extend SecretKeySpec with Hash::{hash_combine, hash}

///|
pub extend SecretKeySpec with Show::{output, to_string}

///|
pub impl @debug.Debug for SecretKeySpec with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SecretKeySpec",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SecretKeySpec with @debug.Debug::{to_repr}

///|
pub(open) trait IsSecretKeySpec {
  fn as_secret_key_spec(Self) -> SecretKeySpec
}

///|
pub impl IsSecretKeySpec for SecretKeySpec with fn as_secret_key_spec(self) {
  self
}

///|
pub extend SecretKeySpec with IsSecretKeySpec::{as_secret_key_spec}

///|
pub fn SecretKeySpec::as_serializable(
  self : SecretKeySpec,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl @JavaLang.IsObject for SecretKeySpec with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SecretKeySpec with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaSecurity.IsKey for SecretKeySpec with fn as_key(self) {
  @JavaSecurity.Key::from_jobject(self.0)
}

///|
pub extend SecretKeySpec with @JavaSecurity.IsKey::{as_key}

///|
pub impl @JavaSecuritySpec.IsKeySpec for SecretKeySpec with fn as_key_spec(self) {
  @JavaSecuritySpec.KeySpec::from_jobject(self.0)
}

///|
pub extend SecretKeySpec with @JavaSecuritySpec.IsKeySpec::{as_key_spec}

///|
pub fn SecretKeySpec::as_secret_key(
  self : SecretKeySpec,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl @JavaxSecurityAuth.IsDestroyable for SecretKeySpec with fn as_destroyable(
  self,
) {
  @JavaxSecurityAuth.Destroyable::from_jobject(self.0)
}

///|
pub extend SecretKeySpec with @JavaxSecurityAuth.IsDestroyable::{as_destroyable}

///|
let m_secret_key_spec__algorithm : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/spec/SecretKeySpec", b"getAlgorithm", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/SecretKeySpec#getAlgorithm()>
pub fn SecretKeySpec::algorithm(self : SecretKeySpec) -> String? {
  let value = m_secret_key_spec__algorithm.invoke_string_0(self.0)
  value
}

///|
let m_secret_key_spec__encoded : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/spec/SecretKeySpec", b"getEncoded", b"()[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/SecretKeySpec#getEncoded()>
pub fn SecretKeySpec::encoded(self : SecretKeySpec) -> @JniRuntime.JByteArray? {
  let value = m_secret_key_spec__encoded.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_secret_key_spec__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/spec/SecretKeySpec", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/SecretKeySpec#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] SecretKeySpec::equals(
  self : SecretKeySpec,
  obj : T,
) -> Bool {
  let value = m_secret_key_spec__equals.invoke_bool_obj(
    self.0,
    obj.as_object().as_jobject(),
  )
  value
}

///|
let m_secret_key_spec__format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/spec/SecretKeySpec", b"getFormat", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/SecretKeySpec#getFormat()>
pub fn SecretKeySpec::format(self : SecretKeySpec) -> String? {
  let value = m_secret_key_spec__format.invoke_string_0(self.0)
  value
}

///|
let m_secret_key_spec__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/spec/SecretKeySpec", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/SecretKeySpec#hashCode()>
pub fn SecretKeySpec::hash_code(self : SecretKeySpec) -> Int32 {
  let value = m_secret_key_spec__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_secret_key_spec__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/spec/SecretKeySpec", b"<init>", b"([BLjava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/SecretKeySpec#SecretKeySpec(byte[],%20java.lang.String)>
pub fn SecretKeySpec::new(
  key : @JniRuntime.JByteArray,
  algorithm : String,
) -> SecretKeySpec {
  let args = m_secret_key_spec__new.borrow_args(2)
  let held0 = key.as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, algorithm)
  let made = m_secret_key_spec__new.invoke_new(args)
  args.drop_locals()
  m_secret_key_spec__new.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => SecretKeySpec::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SecretKeySpec::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_secret_key_spec__new_int_int_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/spec/SecretKeySpec", b"<init>", b"([BIILjava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/SecretKeySpec#SecretKeySpec(byte[],%20int,%20int,%20java.lang.String)>
pub fn SecretKeySpec::new_int_int_string(
  key : @JniRuntime.JByteArray,
  offset : Int32,
  len : Int32,
  algorithm : String,
) -> SecretKeySpec {
  let args = m_secret_key_spec__new_int_int_string.borrow_args(4)
  let held0 = key.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  args.set_i32(2, len)
  args.set_string(3, algorithm)
  let made = m_secret_key_spec__new_int_int_string.invoke_new(args)
  args.drop_locals()
  m_secret_key_spec__new_int_int_string.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => SecretKeySpec::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SecretKeySpec::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] SecretKeySpec::cast(
  obj : T,
) -> SecretKeySpec? {
  @JniRuntime.cast(obj.as_jobject())
}
