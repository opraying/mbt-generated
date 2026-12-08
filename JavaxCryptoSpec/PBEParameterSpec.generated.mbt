///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/PBEParameterSpec>
/// java: javax.crypto.spec.PBEParameterSpec
pub struct PBEParameterSpec(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PBEParameterSpec with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PBEParameterSpec with fn from_jobject(obj) {
  PBEParameterSpec(obj)
}

///|
pub impl @JniRuntime.JavaObject for PBEParameterSpec with fn static_class_name() {
  Some(b"javax/crypto/spec/PBEParameterSpec")
}

///|
pub impl Eq for PBEParameterSpec with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PBEParameterSpec with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PBEParameterSpec with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PBEParameterSpec with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PBEParameterSpec with Eq::{equal, not_equal}

///|
pub extend PBEParameterSpec with Hash::{hash_combine, hash}

///|
pub extend PBEParameterSpec with Show::{output, to_string}

///|
pub impl @debug.Debug for PBEParameterSpec with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PBEParameterSpec",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PBEParameterSpec with @debug.Debug::{to_repr}

///|
pub(open) trait IsPBEParameterSpec {
  fn as_pbe_parameter_spec(Self) -> PBEParameterSpec
}

///|
pub impl IsPBEParameterSpec for PBEParameterSpec with fn as_pbe_parameter_spec(
  self,
) {
  self
}

///|
pub extend PBEParameterSpec with IsPBEParameterSpec::{as_pbe_parameter_spec}

///|
pub impl @JavaLang.IsObject for PBEParameterSpec with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PBEParameterSpec with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaSecuritySpec.IsAlgorithmParameterSpec for PBEParameterSpec with fn as_algorithm_parameter_spec(
  self,
) {
  @JavaSecuritySpec.AlgorithmParameterSpec::from_jobject(self.0)
}

///|
pub extend PBEParameterSpec with @JavaSecuritySpec.IsAlgorithmParameterSpec::{
  as_algorithm_parameter_spec,
}

///|
let m_pbe_parameter_spec__iteration_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/spec/PBEParameterSpec", b"getIterationCount", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/PBEParameterSpec#getIterationCount()>
pub fn PBEParameterSpec::iteration_count(self : PBEParameterSpec) -> Int32 {
  let value = m_pbe_parameter_spec__iteration_count.invoke_i32_0(self.0)
  value
}

///|
let m_pbe_parameter_spec__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/spec/PBEParameterSpec", b"<init>", b"([BI)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/PBEParameterSpec#PBEParameterSpec(byte[],%20int)>
pub fn PBEParameterSpec::new(
  salt : @JniRuntime.JByteArray,
  iteration_count : Int32,
) -> PBEParameterSpec {
  let args = m_pbe_parameter_spec__new.borrow_args(2)
  let held0 = salt.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, iteration_count)
  let made = m_pbe_parameter_spec__new.invoke_new(args)
  m_pbe_parameter_spec__new.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => PBEParameterSpec::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PBEParameterSpec::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_pbe_parameter_spec__new_algorithm_parameter_spec : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/spec/PBEParameterSpec", b"<init>", b"([BILjava/security/spec/AlgorithmParameterSpec;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/PBEParameterSpec#PBEParameterSpec(byte[],%20int,%20java.security.spec.AlgorithmParameterSpec)>
pub fn[T : @JavaSecuritySpec.IsAlgorithmParameterSpec] PBEParameterSpec::new_algorithm_parameter_spec(
  salt : @JniRuntime.JByteArray,
  iteration_count : Int32,
  param_spec : T,
) -> PBEParameterSpec {
  let args = m_pbe_parameter_spec__new_algorithm_parameter_spec.borrow_args(3)
  let held0 = salt.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, iteration_count)
  let held2 = param_spec.as_algorithm_parameter_spec().as_jobject()
  args.set_obj(2, held2)
  let made = m_pbe_parameter_spec__new_algorithm_parameter_spec.invoke_new(args)
  m_pbe_parameter_spec__new_algorithm_parameter_spec.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => PBEParameterSpec::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PBEParameterSpec::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_pbe_parameter_spec__parameter_spec : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/spec/PBEParameterSpec", b"getParameterSpec", b"()Ljava/security/spec/AlgorithmParameterSpec;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/PBEParameterSpec#getParameterSpec()>
pub fn PBEParameterSpec::parameter_spec(
  self : PBEParameterSpec,
) -> @JavaSecuritySpec.AlgorithmParameterSpec? {
  let value = m_pbe_parameter_spec__parameter_spec.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) =>
      Some(@JavaSecuritySpec.AlgorithmParameterSpec::from_jobject(obj))
  }
}

///|
let m_pbe_parameter_spec__salt : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/spec/PBEParameterSpec", b"getSalt", b"()[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/PBEParameterSpec#getSalt()>
pub fn PBEParameterSpec::salt(
  self : PBEParameterSpec,
) -> @JniRuntime.JByteArray? {
  let value = m_pbe_parameter_spec__salt.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] PBEParameterSpec::cast(
  obj : T,
) -> PBEParameterSpec? {
  @JniRuntime.cast(obj.as_jobject())
}
