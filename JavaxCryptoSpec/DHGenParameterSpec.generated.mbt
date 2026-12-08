///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/DHGenParameterSpec>
/// java: javax.crypto.spec.DHGenParameterSpec
pub struct DHGenParameterSpec(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DHGenParameterSpec with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DHGenParameterSpec with fn from_jobject(obj) {
  DHGenParameterSpec(obj)
}

///|
pub impl @JniRuntime.JavaObject for DHGenParameterSpec with fn static_class_name() {
  Some(b"javax/crypto/spec/DHGenParameterSpec")
}

///|
pub impl Eq for DHGenParameterSpec with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DHGenParameterSpec with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DHGenParameterSpec with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DHGenParameterSpec with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DHGenParameterSpec with Eq::{equal, not_equal}

///|
pub extend DHGenParameterSpec with Hash::{hash_combine, hash}

///|
pub extend DHGenParameterSpec with Show::{output, to_string}

///|
pub impl @debug.Debug for DHGenParameterSpec with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DHGenParameterSpec",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DHGenParameterSpec with @debug.Debug::{to_repr}

///|
pub(open) trait IsDHGenParameterSpec {
  fn as_dh_gen_parameter_spec(Self) -> DHGenParameterSpec
}

///|
pub impl IsDHGenParameterSpec for DHGenParameterSpec with fn as_dh_gen_parameter_spec(
  self,
) {
  self
}

///|
pub extend DHGenParameterSpec with IsDHGenParameterSpec::{
  as_dh_gen_parameter_spec,
}

///|
pub impl @JavaLang.IsObject for DHGenParameterSpec with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DHGenParameterSpec with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaSecuritySpec.IsAlgorithmParameterSpec for DHGenParameterSpec with fn as_algorithm_parameter_spec(
  self,
) {
  @JavaSecuritySpec.AlgorithmParameterSpec::from_jobject(self.0)
}

///|
pub extend DHGenParameterSpec with @JavaSecuritySpec.IsAlgorithmParameterSpec::{
  as_algorithm_parameter_spec,
}

///|
let m_dh_gen_parameter_spec__exponent_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/spec/DHGenParameterSpec", b"getExponentSize", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/DHGenParameterSpec#getExponentSize()>
pub fn DHGenParameterSpec::exponent_size(self : DHGenParameterSpec) -> Int32 {
  let value = m_dh_gen_parameter_spec__exponent_size.invoke_i32_0(self.0)
  value
}

///|
let m_dh_gen_parameter_spec__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/spec/DHGenParameterSpec", b"<init>", b"(II)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/DHGenParameterSpec#DHGenParameterSpec(int,%20int)>
pub fn DHGenParameterSpec::new(
  prime_size : Int32,
  exponent_size : Int32,
) -> DHGenParameterSpec {
  let args = m_dh_gen_parameter_spec__new.borrow_args(2)
  args.set_i32(0, prime_size)
  args.set_i32(1, exponent_size)
  let made = m_dh_gen_parameter_spec__new.invoke_new(args)
  m_dh_gen_parameter_spec__new.release_args()
  match made {
    Some(obj) => DHGenParameterSpec::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DHGenParameterSpec::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_dh_gen_parameter_spec__prime_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/spec/DHGenParameterSpec", b"getPrimeSize", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/DHGenParameterSpec#getPrimeSize()>
pub fn DHGenParameterSpec::prime_size(self : DHGenParameterSpec) -> Int32 {
  let value = m_dh_gen_parameter_spec__prime_size.invoke_i32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] DHGenParameterSpec::cast(
  obj : T,
) -> DHGenParameterSpec? {
  @JniRuntime.cast(obj.as_jobject())
}
