///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/ChaCha20ParameterSpec>
/// java: javax.crypto.spec.ChaCha20ParameterSpec
pub struct ChaCha20ParameterSpec(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ChaCha20ParameterSpec with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ChaCha20ParameterSpec with fn from_jobject(
  obj,
) {
  ChaCha20ParameterSpec(obj)
}

///|
pub impl @JniRuntime.JavaObject for ChaCha20ParameterSpec with fn static_class_name() {
  Some(b"javax/crypto/spec/ChaCha20ParameterSpec")
}

///|
pub impl Eq for ChaCha20ParameterSpec with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ChaCha20ParameterSpec with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ChaCha20ParameterSpec with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ChaCha20ParameterSpec with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ChaCha20ParameterSpec with Eq::{equal, not_equal}

///|
pub extend ChaCha20ParameterSpec with Hash::{hash_combine, hash}

///|
pub extend ChaCha20ParameterSpec with Show::{output, to_string}

///|
pub impl @debug.Debug for ChaCha20ParameterSpec with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ChaCha20ParameterSpec",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ChaCha20ParameterSpec with @debug.Debug::{to_repr}

///|
pub(open) trait IsChaCha20ParameterSpec {
  fn as_cha_cha20parameter_spec(Self) -> ChaCha20ParameterSpec
}

///|
pub impl IsChaCha20ParameterSpec for ChaCha20ParameterSpec with fn as_cha_cha20parameter_spec(
  self,
) {
  self
}

///|
pub extend ChaCha20ParameterSpec with IsChaCha20ParameterSpec::{
  as_cha_cha20parameter_spec,
}

///|
pub impl @JavaLang.IsObject for ChaCha20ParameterSpec with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ChaCha20ParameterSpec with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaSecuritySpec.IsAlgorithmParameterSpec for ChaCha20ParameterSpec with fn as_algorithm_parameter_spec(
  self,
) {
  @JavaSecuritySpec.AlgorithmParameterSpec::from_jobject(self.0)
}

///|
pub extend ChaCha20ParameterSpec with @JavaSecuritySpec.IsAlgorithmParameterSpec::{
  as_algorithm_parameter_spec,
}

///|
let m_cha_cha20parameter_spec__counter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/spec/ChaCha20ParameterSpec", b"getCounter", b"()I", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/ChaCha20ParameterSpec#getCounter()>
pub fn ChaCha20ParameterSpec::counter(
  self : ChaCha20ParameterSpec,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_cha_cha20parameter_spec__counter.invoke_i32_0(self.0)
  value
}

///|
pub fn ChaCha20ParameterSpec::counter_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_cha_cha20parameter_spec__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/spec/ChaCha20ParameterSpec", b"<init>", b"([BI)V", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/ChaCha20ParameterSpec#ChaCha20ParameterSpec(byte[],%20int)>
pub fn ChaCha20ParameterSpec::new(
  nonce : @JniRuntime.JByteArray,
  counter : Int32,
) -> ChaCha20ParameterSpec raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_cha_cha20parameter_spec__new.borrow_args(2)
  let held0 = nonce.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, counter)
  let made = m_cha_cha20parameter_spec__new.invoke_new(args)
  m_cha_cha20parameter_spec__new.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => ChaCha20ParameterSpec::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ChaCha20ParameterSpec::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn ChaCha20ParameterSpec::new_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_cha_cha20parameter_spec__nonce : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/spec/ChaCha20ParameterSpec", b"getNonce", b"()[B", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/ChaCha20ParameterSpec#getNonce()>
pub fn ChaCha20ParameterSpec::nonce(
  self : ChaCha20ParameterSpec,
) -> @JniRuntime.JByteArray? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_cha_cha20parameter_spec__nonce.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
pub fn ChaCha20ParameterSpec::nonce_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
pub fn[T : @JniRuntime.JavaObject] ChaCha20ParameterSpec::cast(
  obj : T,
) -> ChaCha20ParameterSpec? {
  @JniRuntime.cast(obj.as_jobject())
}
