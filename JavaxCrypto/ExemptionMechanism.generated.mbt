/// Docs: <https://developer.android.com/reference/javax/crypto/ExemptionMechanism>
/// java: javax.crypto.ExemptionMechanism
pub struct ExemptionMechanism(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for ExemptionMechanism with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for ExemptionMechanism with from_jobject(obj) {
  ExemptionMechanism(obj)
}

pub impl @JniRuntime.JavaObject for ExemptionMechanism with static_class_name() {
  Some(b"javax/crypto/ExemptionMechanism")
}

pub impl Eq for ExemptionMechanism with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for ExemptionMechanism with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for ExemptionMechanism with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend ExemptionMechanism with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend ExemptionMechanism with Eq::{equal, not_equal}

pub extend ExemptionMechanism with Hash::{hash_combine, hash}

pub extend ExemptionMechanism with Show::{output, to_string}

pub impl @debug.Debug for ExemptionMechanism with to_repr(self) {
  @debug.Repr::opaque_("ExemptionMechanism", @debug.Repr::literal(self.0.to_string()))
}

pub extend ExemptionMechanism with @debug.Debug::{to_repr}

pub(open) trait IsExemptionMechanism {
  as_exemption_mechanism(Self) -> ExemptionMechanism
}

pub impl IsExemptionMechanism for ExemptionMechanism with as_exemption_mechanism(self) {
  self
}

pub extend ExemptionMechanism with IsExemptionMechanism::{as_exemption_mechanism}

pub impl @JavaLang.IsObject for ExemptionMechanism with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend ExemptionMechanism with @JavaLang.IsObject::{as_object}

let m_exemption_mechanism__gen_exemption_blob : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"javax/crypto/ExemptionMechanism", b"genExemptionBlob", b"()[B", false)
/// Docs: <https://developer.android.com/reference/javax/crypto/ExemptionMechanism#genExemptionBlob()>
pub fn ExemptionMechanism::gen_exemption_blob(self : ExemptionMechanism) -> @JniRuntime.JByteArray? raise @JniRuntime.JniError {
  let value = m_exemption_mechanism__gen_exemption_blob.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

let m_exemption_mechanism__gen_exemption_blob_array_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"javax/crypto/ExemptionMechanism", b"genExemptionBlob", b"([B)I", false)
/// Docs: <https://developer.android.com/reference/javax/crypto/ExemptionMechanism#genExemptionBlob(byte[])>
pub fn ExemptionMechanism::gen_exemption_blob_array_byte(self : ExemptionMechanism, output_ : @JniRuntime.JByteArray) -> Int raise @JniRuntime.JniError {
  let value = m_exemption_mechanism__gen_exemption_blob_array_byte.invoke_i32_obj(self.0, output_.as_jobject())
  @JniRuntime.check_jni()
  value
}

let m_exemption_mechanism__gen_exemption_blob_array_byte_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"javax/crypto/ExemptionMechanism", b"genExemptionBlob", b"([BI)I", false)
/// Docs: <https://developer.android.com/reference/javax/crypto/ExemptionMechanism#genExemptionBlob(byte[],%20int)>
pub fn ExemptionMechanism::gen_exemption_blob_array_byte_int(self : ExemptionMechanism, output_ : @JniRuntime.JByteArray, output_offset : Int) -> Int raise @JniRuntime.JniError {
  let args = m_exemption_mechanism__gen_exemption_blob_array_byte_int.borrow_args(2)
  let held0 = output_.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, output_offset)
  let value = m_exemption_mechanism__gen_exemption_blob_array_byte_int.invoke_i32(self.0, args)
  m_exemption_mechanism__gen_exemption_blob_array_byte_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  value
}

let m_exemption_mechanism__get_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"javax/crypto/ExemptionMechanism", b"getInstance", b"(Ljava/lang/String;)Ljavax/crypto/ExemptionMechanism;", true)
/// Docs: <https://developer.android.com/reference/javax/crypto/ExemptionMechanism#getInstance(java.lang.String)>
pub fn ExemptionMechanism::get_instance(algorithm : String) -> ExemptionMechanism? raise @JniRuntime.JniError {
  let args = m_exemption_mechanism__get_instance.borrow_args(1)
  args.set_string(0, algorithm)
  let value = m_exemption_mechanism__get_instance.invoke_static_obj(args)
  args.drop_locals()
  m_exemption_mechanism__get_instance.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(ExemptionMechanism::from_jobject(obj))
  }
}

let m_exemption_mechanism__get_instance_provider : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"javax/crypto/ExemptionMechanism", b"getInstance", b"(Ljava/lang/String;Ljava/security/Provider;)Ljavax/crypto/ExemptionMechanism;", true)
/// Docs: <https://developer.android.com/reference/javax/crypto/ExemptionMechanism#getInstance(java.lang.String,%20java.security.Provider)>
pub fn[T : @JavaSecurity.IsProvider] ExemptionMechanism::get_instance_provider(algorithm : String, provider : T) -> ExemptionMechanism? raise @JniRuntime.JniError {
  let args = m_exemption_mechanism__get_instance_provider.borrow_args(2)
  args.set_string(0, algorithm)
  let held1 = provider.as_provider().as_jobject()
  args.set_obj(1, held1)
  let value = m_exemption_mechanism__get_instance_provider.invoke_static_obj(args)
  args.drop_locals()
  m_exemption_mechanism__get_instance_provider.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(ExemptionMechanism::from_jobject(obj))
  }
}

let m_exemption_mechanism__get_instance_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"javax/crypto/ExemptionMechanism", b"getInstance", b"(Ljava/lang/String;Ljava/lang/String;)Ljavax/crypto/ExemptionMechanism;", true)
/// Docs: <https://developer.android.com/reference/javax/crypto/ExemptionMechanism#getInstance(java.lang.String,%20java.lang.String)>
pub fn ExemptionMechanism::get_instance_string(algorithm : String, provider : String) -> ExemptionMechanism? raise @JniRuntime.JniError {
  let args = m_exemption_mechanism__get_instance_string.borrow_args(2)
  args.set_string(0, algorithm)
  args.set_string(1, provider)
  let value = m_exemption_mechanism__get_instance_string.invoke_static_obj(args)
  args.drop_locals()
  m_exemption_mechanism__get_instance_string.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(ExemptionMechanism::from_jobject(obj))
  }
}

let m_exemption_mechanism__get_output_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"javax/crypto/ExemptionMechanism", b"getOutputSize", b"(I)I", false)
/// Docs: <https://developer.android.com/reference/javax/crypto/ExemptionMechanism#getOutputSize(int)>
pub fn ExemptionMechanism::get_output_size(self : ExemptionMechanism, input_len : Int) -> Int {
  let value = m_exemption_mechanism__get_output_size.invoke_i32_i32(self.0, input_len)
  value
}

let m_exemption_mechanism__init : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"javax/crypto/ExemptionMechanism", b"init", b"(Ljava/security/Key;)V", false)
/// Docs: <https://developer.android.com/reference/javax/crypto/ExemptionMechanism#init(java.security.Key)>
pub fn[T : @JavaSecurity.IsKey] ExemptionMechanism::init(self : ExemptionMechanism, key : T) -> Unit raise @JniRuntime.JniError {
  m_exemption_mechanism__init.invoke_void_obj(self.0, key.as_key().as_jobject())
  @JniRuntime.check_jni()
}

let m_exemption_mechanism__init_algorithm_parameter_spec : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"javax/crypto/ExemptionMechanism", b"init", b"(Ljava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V", false)
/// Docs: <https://developer.android.com/reference/javax/crypto/ExemptionMechanism#init(java.security.Key,%20java.security.spec.AlgorithmParameterSpec)>
pub fn[T0 : @JavaSecurity.IsKey, T1 : @JavaSecuritySpec.IsAlgorithmParameterSpec] ExemptionMechanism::init_algorithm_parameter_spec(self : ExemptionMechanism, key : T0, params : T1) -> Unit raise @JniRuntime.JniError {
  let args = m_exemption_mechanism__init_algorithm_parameter_spec.borrow_args(2)
  let held0 = key.as_key().as_jobject()
  args.set_obj(0, held0)
  let held1 = params.as_algorithm_parameter_spec().as_jobject()
  args.set_obj(1, held1)
  m_exemption_mechanism__init_algorithm_parameter_spec.invoke_void(self.0, args)
  m_exemption_mechanism__init_algorithm_parameter_spec.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
}

let m_exemption_mechanism__init_algorithm_parameters : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"javax/crypto/ExemptionMechanism", b"init", b"(Ljava/security/Key;Ljava/security/AlgorithmParameters;)V", false)
/// Docs: <https://developer.android.com/reference/javax/crypto/ExemptionMechanism#init(java.security.Key,%20java.security.AlgorithmParameters)>
pub fn[T0 : @JavaSecurity.IsKey, T1 : @JavaSecurity.IsAlgorithmParameters] ExemptionMechanism::init_algorithm_parameters(self : ExemptionMechanism, key : T0, params : T1) -> Unit raise @JniRuntime.JniError {
  let args = m_exemption_mechanism__init_algorithm_parameters.borrow_args(2)
  let held0 = key.as_key().as_jobject()
  args.set_obj(0, held0)
  let held1 = params.as_algorithm_parameters().as_jobject()
  args.set_obj(1, held1)
  m_exemption_mechanism__init_algorithm_parameters.invoke_void(self.0, args)
  m_exemption_mechanism__init_algorithm_parameters.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
}

let m_exemption_mechanism__is_crypto_allowed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"javax/crypto/ExemptionMechanism", b"isCryptoAllowed", b"(Ljava/security/Key;)Z", false)
/// Docs: <https://developer.android.com/reference/javax/crypto/ExemptionMechanism#isCryptoAllowed(java.security.Key)>
pub fn[T : @JavaSecurity.IsKey] ExemptionMechanism::is_crypto_allowed(self : ExemptionMechanism, key : T) -> Bool raise @JniRuntime.JniError {
  let value = m_exemption_mechanism__is_crypto_allowed.invoke_bool_obj(self.0, key.as_key().as_jobject())
  @JniRuntime.check_jni()
  value
}

let m_exemption_mechanism__name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"javax/crypto/ExemptionMechanism", b"getName", b"()Ljava/lang/String;", false)
/// Docs: <https://developer.android.com/reference/javax/crypto/ExemptionMechanism#getName()>
pub fn ExemptionMechanism::name(self : ExemptionMechanism) -> String? {
  let value = m_exemption_mechanism__name.invoke_string_0(self.0)
  value
}

let m_exemption_mechanism__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"javax/crypto/ExemptionMechanism", b"<init>", b"(Ljavax/crypto/ExemptionMechanismSpi;Ljava/security/Provider;Ljava/lang/String;)V", false)
/// Docs: <https://developer.android.com/reference/javax/crypto/ExemptionMechanism#ExemptionMechanism(javax.crypto.ExemptionMechanismSpi,%20java.security.Provider,%20java.lang.String)>
pub fn[T0 : IsExemptionMechanismSpi, T1 : @JavaSecurity.IsProvider] ExemptionMechanism::new(exmech_spi : T0, provider : T1, mechanism : String) -> ExemptionMechanism {
  let args = m_exemption_mechanism__new.borrow_args(3)
  let held0 = exmech_spi.as_exemption_mechanism_spi().as_jobject()
  args.set_obj(0, held0)
  let held1 = provider.as_provider().as_jobject()
  args.set_obj(1, held1)
  args.set_string(2, mechanism)
  let made = m_exemption_mechanism__new.invoke_new(args)
  args.drop_locals()
  m_exemption_mechanism__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => ExemptionMechanism::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ExemptionMechanism::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_exemption_mechanism__provider : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"javax/crypto/ExemptionMechanism", b"getProvider", b"()Ljava/security/Provider;", false)
/// Docs: <https://developer.android.com/reference/javax/crypto/ExemptionMechanism#getProvider()>
pub fn ExemptionMechanism::provider(self : ExemptionMechanism) -> @JavaSecurity.Provider? {
  let value = m_exemption_mechanism__provider.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaSecurity.Provider::from_jobject(obj))
  }
}

pub fn[T : @JniRuntime.JavaObject] ExemptionMechanism::cast(obj : T) -> ExemptionMechanism? {
  @JniRuntime.cast(obj.as_jobject())
}

