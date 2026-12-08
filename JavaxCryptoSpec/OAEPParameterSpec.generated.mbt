///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/OAEPParameterSpec>
/// java: javax.crypto.spec.OAEPParameterSpec
pub struct OAEPParameterSpec(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for OAEPParameterSpec with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for OAEPParameterSpec with fn from_jobject(obj) {
  OAEPParameterSpec(obj)
}

///|
pub impl @JniRuntime.JavaObject for OAEPParameterSpec with fn static_class_name() {
  Some(b"javax/crypto/spec/OAEPParameterSpec")
}

///|
pub impl Eq for OAEPParameterSpec with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for OAEPParameterSpec with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for OAEPParameterSpec with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend OAEPParameterSpec with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend OAEPParameterSpec with Eq::{equal, not_equal}

///|
pub extend OAEPParameterSpec with Hash::{hash_combine, hash}

///|
pub extend OAEPParameterSpec with Show::{output, to_string}

///|
pub impl @debug.Debug for OAEPParameterSpec with fn to_repr(self) {
  @debug.Repr::opaque_(
    "OAEPParameterSpec",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend OAEPParameterSpec with @debug.Debug::{to_repr}

///|
pub(open) trait IsOAEPParameterSpec {
  fn as_oaep_parameter_spec(Self) -> OAEPParameterSpec
}

///|
pub impl IsOAEPParameterSpec for OAEPParameterSpec with fn as_oaep_parameter_spec(
  self,
) {
  self
}

///|
pub extend OAEPParameterSpec with IsOAEPParameterSpec::{as_oaep_parameter_spec}

///|
pub impl @JavaLang.IsObject for OAEPParameterSpec with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend OAEPParameterSpec with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaSecuritySpec.IsAlgorithmParameterSpec for OAEPParameterSpec with fn as_algorithm_parameter_spec(
  self,
) {
  @JavaSecuritySpec.AlgorithmParameterSpec::from_jobject(self.0)
}

///|
pub extend OAEPParameterSpec with @JavaSecuritySpec.IsAlgorithmParameterSpec::{
  as_algorithm_parameter_spec,
}

///|
let f_oaep_parameter_spec__default : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"javax/crypto/spec/OAEPParameterSpec", b"DEFAULT", b"Ljavax/crypto/spec/OAEPParameterSpec;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/OAEPParameterSpec#DEFAULT>
pub fn OAEPParameterSpec::get_default() -> OAEPParameterSpec? {
  match f_oaep_parameter_spec__default.get_static_obj() {
    None => None
    Some(obj) => Some(OAEPParameterSpec::from_jobject(obj))
  }
}

///|
let m_oaep_parameter_spec__digest_algorithm : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/spec/OAEPParameterSpec", b"getDigestAlgorithm", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/OAEPParameterSpec#getDigestAlgorithm()>
pub fn OAEPParameterSpec::digest_algorithm(self : OAEPParameterSpec) -> String? {
  let value = m_oaep_parameter_spec__digest_algorithm.invoke_string_0(self.0)
  value
}

///|
let m_oaep_parameter_spec__mgf_algorithm : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/spec/OAEPParameterSpec", b"getMGFAlgorithm", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/OAEPParameterSpec#getMGFAlgorithm()>
pub fn OAEPParameterSpec::mgf_algorithm(self : OAEPParameterSpec) -> String? {
  let value = m_oaep_parameter_spec__mgf_algorithm.invoke_string_0(self.0)
  value
}

///|
let m_oaep_parameter_spec__mgf_parameters : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/spec/OAEPParameterSpec", b"getMGFParameters", b"()Ljava/security/spec/AlgorithmParameterSpec;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/OAEPParameterSpec#getMGFParameters()>
pub fn OAEPParameterSpec::mgf_parameters(
  self : OAEPParameterSpec,
) -> @JavaSecuritySpec.AlgorithmParameterSpec? {
  let value = m_oaep_parameter_spec__mgf_parameters.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) =>
      Some(@JavaSecuritySpec.AlgorithmParameterSpec::from_jobject(obj))
  }
}

///|
let m_oaep_parameter_spec__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/spec/OAEPParameterSpec", b"<init>", b"(Ljava/lang/String;Ljava/lang/String;Ljava/security/spec/AlgorithmParameterSpec;Ljavax/crypto/spec/PSource;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/OAEPParameterSpec#OAEPParameterSpec(java.lang.String,%20java.lang.String,%20java.security.spec.AlgorithmParameterSpec,%20javax.crypto.spec.PSource)>
pub fn[T2 : @JavaSecuritySpec.IsAlgorithmParameterSpec, T3 : IsPSource] OAEPParameterSpec::new(
  md_name : String,
  mgf_name : String,
  mgf_spec : T2,
  p_src : T3,
) -> OAEPParameterSpec {
  let args = m_oaep_parameter_spec__new.borrow_args(4)
  args.set_string(0, md_name)
  args.set_string(1, mgf_name)
  let held2 = mgf_spec.as_algorithm_parameter_spec().as_jobject()
  args.set_obj(2, held2)
  let held3 = p_src.as_p_source().as_jobject()
  args.set_obj(3, held3)
  let made = m_oaep_parameter_spec__new.invoke_new(args)
  args.drop_locals()
  m_oaep_parameter_spec__new.release_args()
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  match made {
    Some(obj) => OAEPParameterSpec::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      OAEPParameterSpec::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_oaep_parameter_spec__p_source : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/spec/OAEPParameterSpec", b"getPSource", b"()Ljavax/crypto/spec/PSource;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/OAEPParameterSpec#getPSource()>
pub fn OAEPParameterSpec::p_source(self : OAEPParameterSpec) -> PSource? {
  let value = m_oaep_parameter_spec__p_source.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(PSource::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] OAEPParameterSpec::cast(
  obj : T,
) -> OAEPParameterSpec? {
  @JniRuntime.cast(obj.as_jobject())
}
