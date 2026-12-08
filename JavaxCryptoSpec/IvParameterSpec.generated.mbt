///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/IvParameterSpec>
/// java: javax.crypto.spec.IvParameterSpec
pub struct IvParameterSpec(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for IvParameterSpec with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for IvParameterSpec with fn from_jobject(obj) {
  IvParameterSpec(obj)
}

///|
pub impl @JniRuntime.JavaObject for IvParameterSpec with fn static_class_name() {
  Some(b"javax/crypto/spec/IvParameterSpec")
}

///|
pub impl Eq for IvParameterSpec with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for IvParameterSpec with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for IvParameterSpec with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend IvParameterSpec with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend IvParameterSpec with Eq::{equal, not_equal}

///|
pub extend IvParameterSpec with Hash::{hash_combine, hash}

///|
pub extend IvParameterSpec with Show::{output, to_string}

///|
pub impl @debug.Debug for IvParameterSpec with fn to_repr(self) {
  @debug.Repr::opaque_(
    "IvParameterSpec",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend IvParameterSpec with @debug.Debug::{to_repr}

///|
pub(open) trait IsIvParameterSpec {
  fn as_iv_parameter_spec(Self) -> IvParameterSpec
}

///|
pub impl IsIvParameterSpec for IvParameterSpec with fn as_iv_parameter_spec(
  self,
) {
  self
}

///|
pub extend IvParameterSpec with IsIvParameterSpec::{as_iv_parameter_spec}

///|
pub impl @JavaLang.IsObject for IvParameterSpec with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend IvParameterSpec with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaSecuritySpec.IsAlgorithmParameterSpec for IvParameterSpec with fn as_algorithm_parameter_spec(
  self,
) {
  @JavaSecuritySpec.AlgorithmParameterSpec::from_jobject(self.0)
}

///|
pub extend IvParameterSpec with @JavaSecuritySpec.IsAlgorithmParameterSpec::{
  as_algorithm_parameter_spec,
}

///|
let m_iv_parameter_spec__iv : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/spec/IvParameterSpec", b"getIV", b"()[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/IvParameterSpec#getIV()>
pub fn IvParameterSpec::iv(self : IvParameterSpec) -> @JniRuntime.JByteArray? {
  let value = m_iv_parameter_spec__iv.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_iv_parameter_spec__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/spec/IvParameterSpec", b"<init>", b"([B)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/IvParameterSpec#IvParameterSpec(byte[])>
pub fn IvParameterSpec::new(iv : @JniRuntime.JByteArray) -> IvParameterSpec {
  let made = m_iv_parameter_spec__new.invoke_new_obj(iv.as_jobject())
  match made {
    Some(obj) => IvParameterSpec::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      IvParameterSpec::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_iv_parameter_spec__new_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/spec/IvParameterSpec", b"<init>", b"([BII)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/IvParameterSpec#IvParameterSpec(byte[],%20int,%20int)>
pub fn IvParameterSpec::new_int_int(
  iv : @JniRuntime.JByteArray,
  offset : Int32,
  len : Int32,
) -> IvParameterSpec {
  let args = m_iv_parameter_spec__new_int_int.borrow_args(3)
  let held0 = iv.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  args.set_i32(2, len)
  let made = m_iv_parameter_spec__new_int_int.invoke_new(args)
  m_iv_parameter_spec__new_int_int.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => IvParameterSpec::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      IvParameterSpec::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] IvParameterSpec::cast(
  obj : T,
) -> IvParameterSpec? {
  @JniRuntime.cast(obj.as_jobject())
}
