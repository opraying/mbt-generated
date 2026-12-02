/// Docs: <https://developer.android.com/reference/javax/crypto/ExemptionMechanismSpi>
/// java: javax.crypto.ExemptionMechanismSpi
pub struct ExemptionMechanismSpi(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for ExemptionMechanismSpi with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for ExemptionMechanismSpi with from_jobject(obj) {
  ExemptionMechanismSpi(obj)
}

pub impl @JniRuntime.JavaObject for ExemptionMechanismSpi with static_class_name() {
  Some(b"javax/crypto/ExemptionMechanismSpi")
}

pub impl Eq for ExemptionMechanismSpi with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for ExemptionMechanismSpi with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for ExemptionMechanismSpi with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend ExemptionMechanismSpi with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend ExemptionMechanismSpi with Eq::{equal, not_equal}

pub extend ExemptionMechanismSpi with Hash::{hash_combine, hash}

pub extend ExemptionMechanismSpi with Show::{output, to_string}

pub impl @debug.Debug for ExemptionMechanismSpi with to_repr(self) {
  @debug.Repr::opaque_("ExemptionMechanismSpi", @debug.Repr::literal(self.0.to_string()))
}

pub extend ExemptionMechanismSpi with @debug.Debug::{to_repr}

pub(open) trait IsExemptionMechanismSpi {
  as_exemption_mechanism_spi(Self) -> ExemptionMechanismSpi
}

pub impl IsExemptionMechanismSpi for ExemptionMechanismSpi with as_exemption_mechanism_spi(self) {
  self
}

pub extend ExemptionMechanismSpi with IsExemptionMechanismSpi::{as_exemption_mechanism_spi}

pub impl @JavaLang.IsObject for ExemptionMechanismSpi with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend ExemptionMechanismSpi with @JavaLang.IsObject::{as_object}

let m_exemption_mechanism_spi__engine_gen_exemption_blob : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"javax/crypto/ExemptionMechanismSpi", b"engineGenExemptionBlob", b"()[B", false)
/// Docs: <https://developer.android.com/reference/javax/crypto/ExemptionMechanismSpi#engineGenExemptionBlob()>
pub fn ExemptionMechanismSpi::engine_gen_exemption_blob(self : ExemptionMechanismSpi) -> @JniRuntime.JByteArray? raise @JniRuntime.JniError {
  let value = m_exemption_mechanism_spi__engine_gen_exemption_blob.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

let m_exemption_mechanism_spi__engine_gen_exemption_blob_array_byte_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"javax/crypto/ExemptionMechanismSpi", b"engineGenExemptionBlob", b"([BI)I", false)
/// Docs: <https://developer.android.com/reference/javax/crypto/ExemptionMechanismSpi#engineGenExemptionBlob(byte[],%20int)>
pub fn ExemptionMechanismSpi::engine_gen_exemption_blob_array_byte_int(self : ExemptionMechanismSpi, arg0 : @JniRuntime.JByteArray, arg1 : Int) -> Int raise @JniRuntime.JniError {
  let args = m_exemption_mechanism_spi__engine_gen_exemption_blob_array_byte_int.borrow_args(2)
  let held0 = arg0.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, arg1)
  let value = m_exemption_mechanism_spi__engine_gen_exemption_blob_array_byte_int.invoke_i32(self.0, args)
  m_exemption_mechanism_spi__engine_gen_exemption_blob_array_byte_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  value
}

let m_exemption_mechanism_spi__engine_get_output_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"javax/crypto/ExemptionMechanismSpi", b"engineGetOutputSize", b"(I)I", false)
/// Docs: <https://developer.android.com/reference/javax/crypto/ExemptionMechanismSpi#engineGetOutputSize(int)>
pub fn ExemptionMechanismSpi::engine_get_output_size(self : ExemptionMechanismSpi, arg0 : Int) -> Int {
  let value = m_exemption_mechanism_spi__engine_get_output_size.invoke_i32_i32(self.0, arg0)
  value
}

let m_exemption_mechanism_spi__engine_init : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"javax/crypto/ExemptionMechanismSpi", b"engineInit", b"(Ljava/security/Key;)V", false)
/// Docs: <https://developer.android.com/reference/javax/crypto/ExemptionMechanismSpi#engineInit(java.security.Key)>
pub fn[T : @JavaSecurity.IsKey] ExemptionMechanismSpi::engine_init(self : ExemptionMechanismSpi, arg0 : T) -> Unit raise @JniRuntime.JniError {
  m_exemption_mechanism_spi__engine_init.invoke_void_obj(self.0, arg0.as_key().as_jobject())
  @JniRuntime.check_jni()
}

let m_exemption_mechanism_spi__engine_init_algorithm_parameter_spec : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"javax/crypto/ExemptionMechanismSpi", b"engineInit", b"(Ljava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V", false)
/// Docs: <https://developer.android.com/reference/javax/crypto/ExemptionMechanismSpi#engineInit(java.security.Key,%20java.security.spec.AlgorithmParameterSpec)>
pub fn[T0 : @JavaSecurity.IsKey, T1 : @JavaSecuritySpec.IsAlgorithmParameterSpec] ExemptionMechanismSpi::engine_init_algorithm_parameter_spec(self : ExemptionMechanismSpi, arg0 : T0, arg1 : T1) -> Unit raise @JniRuntime.JniError {
  let args = m_exemption_mechanism_spi__engine_init_algorithm_parameter_spec.borrow_args(2)
  let held0 = arg0.as_key().as_jobject()
  args.set_obj(0, held0)
  let held1 = arg1.as_algorithm_parameter_spec().as_jobject()
  args.set_obj(1, held1)
  m_exemption_mechanism_spi__engine_init_algorithm_parameter_spec.invoke_void(self.0, args)
  m_exemption_mechanism_spi__engine_init_algorithm_parameter_spec.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
}

let m_exemption_mechanism_spi__engine_init_algorithm_parameters : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"javax/crypto/ExemptionMechanismSpi", b"engineInit", b"(Ljava/security/Key;Ljava/security/AlgorithmParameters;)V", false)
/// Docs: <https://developer.android.com/reference/javax/crypto/ExemptionMechanismSpi#engineInit(java.security.Key,%20java.security.AlgorithmParameters)>
pub fn[T0 : @JavaSecurity.IsKey, T1 : @JavaSecurity.IsAlgorithmParameters] ExemptionMechanismSpi::engine_init_algorithm_parameters(self : ExemptionMechanismSpi, arg0 : T0, arg1 : T1) -> Unit raise @JniRuntime.JniError {
  let args = m_exemption_mechanism_spi__engine_init_algorithm_parameters.borrow_args(2)
  let held0 = arg0.as_key().as_jobject()
  args.set_obj(0, held0)
  let held1 = arg1.as_algorithm_parameters().as_jobject()
  args.set_obj(1, held1)
  m_exemption_mechanism_spi__engine_init_algorithm_parameters.invoke_void(self.0, args)
  m_exemption_mechanism_spi__engine_init_algorithm_parameters.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
}

let m_exemption_mechanism_spi__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"javax/crypto/ExemptionMechanismSpi", b"<init>", b"()V", false)
/// Docs: <https://developer.android.com/reference/javax/crypto/ExemptionMechanismSpi#ExemptionMechanismSpi()>
pub fn ExemptionMechanismSpi::new() -> ExemptionMechanismSpi {
  let made = m_exemption_mechanism_spi__new.invoke_new_0()
  match made {
    Some(obj) => ExemptionMechanismSpi::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ExemptionMechanismSpi::from_jobject(@JniRuntime.null_object())
    }
  }
}

pub fn[T : @JniRuntime.JavaObject] ExemptionMechanismSpi::cast(obj : T) -> ExemptionMechanismSpi? {
  @JniRuntime.cast(obj.as_jobject())
}

