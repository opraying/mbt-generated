/// Docs: <https://developer.android.com/reference/javax/crypto/KeyAgreement>
/// java: javax.crypto.KeyAgreement
pub struct KeyAgreement(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for KeyAgreement with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for KeyAgreement with from_jobject(obj) {
  KeyAgreement(obj)
}

pub impl @JniRuntime.JavaObject for KeyAgreement with static_class_name() {
  Some(b"javax/crypto/KeyAgreement")
}

pub impl Eq for KeyAgreement with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for KeyAgreement with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for KeyAgreement with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend KeyAgreement with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend KeyAgreement with Eq::{equal, not_equal}

pub extend KeyAgreement with Hash::{hash_combine, hash}

pub extend KeyAgreement with Show::{output, to_string}

pub impl @debug.Debug for KeyAgreement with to_repr(self) {
  @debug.Repr::opaque_("KeyAgreement", @debug.Repr::literal(self.0.to_string()))
}

pub extend KeyAgreement with @debug.Debug::{to_repr}

pub(open) trait IsKeyAgreement {
  as_key_agreement(Self) -> KeyAgreement
}

pub impl IsKeyAgreement for KeyAgreement with as_key_agreement(self) {
  self
}

pub extend KeyAgreement with IsKeyAgreement::{as_key_agreement}

pub impl @JavaLang.IsObject for KeyAgreement with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend KeyAgreement with @JavaLang.IsObject::{as_object}

let m_key_agreement__algorithm : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"javax/crypto/KeyAgreement", b"getAlgorithm", b"()Ljava/lang/String;", false)
/// Docs: <https://developer.android.com/reference/javax/crypto/KeyAgreement#getAlgorithm()>
pub fn KeyAgreement::algorithm(self : KeyAgreement) -> String? {
  let value = m_key_agreement__algorithm.invoke_string_0(self.0)
  value
}

let m_key_agreement__do_phase : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"javax/crypto/KeyAgreement", b"doPhase", b"(Ljava/security/Key;Z)Ljava/security/Key;", false)
/// Docs: <https://developer.android.com/reference/javax/crypto/KeyAgreement#doPhase(java.security.Key,%20boolean)>
pub fn[T : @JavaSecurity.IsKey] KeyAgreement::do_phase(self : KeyAgreement, key : T, last_phase : Bool) -> @JavaSecurity.Key? raise @JniRuntime.JniError {
  let args = m_key_agreement__do_phase.borrow_args(2)
  let held0 = key.as_key().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, last_phase)
  let value = m_key_agreement__do_phase.invoke_obj(self.0, args)
  m_key_agreement__do_phase.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaSecurity.Key::from_jobject(obj))
  }
}

let m_key_agreement__generate_secret : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"javax/crypto/KeyAgreement", b"generateSecret", b"()[B", false)
/// Docs: <https://developer.android.com/reference/javax/crypto/KeyAgreement#generateSecret()>
pub fn KeyAgreement::generate_secret(self : KeyAgreement) -> @JniRuntime.JByteArray? {
  let value = m_key_agreement__generate_secret.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

let m_key_agreement__generate_secret_array_byte_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"javax/crypto/KeyAgreement", b"generateSecret", b"([BI)I", false)
/// Docs: <https://developer.android.com/reference/javax/crypto/KeyAgreement#generateSecret(byte[],%20int)>
pub fn KeyAgreement::generate_secret_array_byte_int(self : KeyAgreement, shared_secret : @JniRuntime.JByteArray, offset : Int) -> Int raise @JniRuntime.JniError {
  let args = m_key_agreement__generate_secret_array_byte_int.borrow_args(2)
  let held0 = shared_secret.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  let value = m_key_agreement__generate_secret_array_byte_int.invoke_i32(self.0, args)
  m_key_agreement__generate_secret_array_byte_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  value
}

let m_key_agreement__generate_secret_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"javax/crypto/KeyAgreement", b"generateSecret", b"(Ljava/lang/String;)Ljavax/crypto/SecretKey;", false)
/// Docs: <https://developer.android.com/reference/javax/crypto/KeyAgreement#generateSecret(java.lang.String)>
pub fn KeyAgreement::generate_secret_string(self : KeyAgreement, algorithm : String) -> SecretKey? raise @JniRuntime.JniError {
  let args = m_key_agreement__generate_secret_string.borrow_args(1)
  args.set_string(0, algorithm)
  let value = m_key_agreement__generate_secret_string.invoke_obj(self.0, args)
  args.drop_locals()
  m_key_agreement__generate_secret_string.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(SecretKey::from_jobject(obj))
  }
}

let m_key_agreement__get_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"javax/crypto/KeyAgreement", b"getInstance", b"(Ljava/lang/String;)Ljavax/crypto/KeyAgreement;", true)
/// Docs: <https://developer.android.com/reference/javax/crypto/KeyAgreement#getInstance(java.lang.String)>
pub fn KeyAgreement::get_instance(algorithm : String) -> KeyAgreement? raise @JniRuntime.JniError {
  let args = m_key_agreement__get_instance.borrow_args(1)
  args.set_string(0, algorithm)
  let value = m_key_agreement__get_instance.invoke_static_obj(args)
  args.drop_locals()
  m_key_agreement__get_instance.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(KeyAgreement::from_jobject(obj))
  }
}

let m_key_agreement__get_instance_provider : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"javax/crypto/KeyAgreement", b"getInstance", b"(Ljava/lang/String;Ljava/security/Provider;)Ljavax/crypto/KeyAgreement;", true)
/// Docs: <https://developer.android.com/reference/javax/crypto/KeyAgreement#getInstance(java.lang.String,%20java.security.Provider)>
pub fn[T : @JavaSecurity.IsProvider] KeyAgreement::get_instance_provider(algorithm : String, provider : T) -> KeyAgreement? raise @JniRuntime.JniError {
  let args = m_key_agreement__get_instance_provider.borrow_args(2)
  args.set_string(0, algorithm)
  let held1 = provider.as_provider().as_jobject()
  args.set_obj(1, held1)
  let value = m_key_agreement__get_instance_provider.invoke_static_obj(args)
  args.drop_locals()
  m_key_agreement__get_instance_provider.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(KeyAgreement::from_jobject(obj))
  }
}

let m_key_agreement__get_instance_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"javax/crypto/KeyAgreement", b"getInstance", b"(Ljava/lang/String;Ljava/lang/String;)Ljavax/crypto/KeyAgreement;", true)
/// Docs: <https://developer.android.com/reference/javax/crypto/KeyAgreement#getInstance(java.lang.String,%20java.lang.String)>
pub fn KeyAgreement::get_instance_string(algorithm : String, provider : String) -> KeyAgreement? raise @JniRuntime.JniError {
  let args = m_key_agreement__get_instance_string.borrow_args(2)
  args.set_string(0, algorithm)
  args.set_string(1, provider)
  let value = m_key_agreement__get_instance_string.invoke_static_obj(args)
  args.drop_locals()
  m_key_agreement__get_instance_string.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(KeyAgreement::from_jobject(obj))
  }
}

let m_key_agreement__init : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"javax/crypto/KeyAgreement", b"init", b"(Ljava/security/Key;)V", false)
/// Docs: <https://developer.android.com/reference/javax/crypto/KeyAgreement#init(java.security.Key)>
pub fn[T : @JavaSecurity.IsKey] KeyAgreement::init(self : KeyAgreement, key : T) -> Unit raise @JniRuntime.JniError {
  m_key_agreement__init.invoke_void_obj(self.0, key.as_key().as_jobject())
  @JniRuntime.check_jni()
}

let m_key_agreement__init_algorithm_parameter_spec : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"javax/crypto/KeyAgreement", b"init", b"(Ljava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V", false)
/// Docs: <https://developer.android.com/reference/javax/crypto/KeyAgreement#init(java.security.Key,%20java.security.spec.AlgorithmParameterSpec)>
pub fn[T0 : @JavaSecurity.IsKey, T1 : @JavaSecuritySpec.IsAlgorithmParameterSpec] KeyAgreement::init_algorithm_parameter_spec(self : KeyAgreement, key : T0, params : T1) -> Unit raise @JniRuntime.JniError {
  let args = m_key_agreement__init_algorithm_parameter_spec.borrow_args(2)
  let held0 = key.as_key().as_jobject()
  args.set_obj(0, held0)
  let held1 = params.as_algorithm_parameter_spec().as_jobject()
  args.set_obj(1, held1)
  m_key_agreement__init_algorithm_parameter_spec.invoke_void(self.0, args)
  m_key_agreement__init_algorithm_parameter_spec.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
}

let m_key_agreement__init_algorithm_parameter_spec_secure_random : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"javax/crypto/KeyAgreement", b"init", b"(Ljava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;Ljava/security/SecureRandom;)V", false)
/// Docs: <https://developer.android.com/reference/javax/crypto/KeyAgreement#init(java.security.Key,%20java.security.spec.AlgorithmParameterSpec,%20java.security.SecureRandom)>
pub fn[T0 : @JavaSecurity.IsKey, T1 : @JavaSecuritySpec.IsAlgorithmParameterSpec, T2 : @JavaSecurity.IsSecureRandom] KeyAgreement::init_algorithm_parameter_spec_secure_random(self : KeyAgreement, key : T0, params : T1, random : T2) -> Unit raise @JniRuntime.JniError {
  let args = m_key_agreement__init_algorithm_parameter_spec_secure_random.borrow_args(3)
  let held0 = key.as_key().as_jobject()
  args.set_obj(0, held0)
  let held1 = params.as_algorithm_parameter_spec().as_jobject()
  args.set_obj(1, held1)
  let held2 = random.as_secure_random().as_jobject()
  args.set_obj(2, held2)
  m_key_agreement__init_algorithm_parameter_spec_secure_random.invoke_void(self.0, args)
  m_key_agreement__init_algorithm_parameter_spec_secure_random.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
}

let m_key_agreement__init_secure_random : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"javax/crypto/KeyAgreement", b"init", b"(Ljava/security/Key;Ljava/security/SecureRandom;)V", false)
/// Docs: <https://developer.android.com/reference/javax/crypto/KeyAgreement#init(java.security.Key,%20java.security.SecureRandom)>
pub fn[T0 : @JavaSecurity.IsKey, T1 : @JavaSecurity.IsSecureRandom] KeyAgreement::init_secure_random(self : KeyAgreement, key : T0, random : T1) -> Unit raise @JniRuntime.JniError {
  let args = m_key_agreement__init_secure_random.borrow_args(2)
  let held0 = key.as_key().as_jobject()
  args.set_obj(0, held0)
  let held1 = random.as_secure_random().as_jobject()
  args.set_obj(1, held1)
  m_key_agreement__init_secure_random.invoke_void(self.0, args)
  m_key_agreement__init_secure_random.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
}

let m_key_agreement__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"javax/crypto/KeyAgreement", b"<init>", b"(Ljavax/crypto/KeyAgreementSpi;Ljava/security/Provider;Ljava/lang/String;)V", false)
/// Docs: <https://developer.android.com/reference/javax/crypto/KeyAgreement#KeyAgreement(javax.crypto.KeyAgreementSpi,%20java.security.Provider,%20java.lang.String)>
pub fn[T0 : IsKeyAgreementSpi, T1 : @JavaSecurity.IsProvider] KeyAgreement::new(key_agree_spi : T0, provider : T1, algorithm : String) -> KeyAgreement {
  let args = m_key_agreement__new.borrow_args(3)
  let held0 = key_agree_spi.as_key_agreement_spi().as_jobject()
  args.set_obj(0, held0)
  let held1 = provider.as_provider().as_jobject()
  args.set_obj(1, held1)
  args.set_string(2, algorithm)
  let made = m_key_agreement__new.invoke_new(args)
  args.drop_locals()
  m_key_agreement__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => KeyAgreement::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      KeyAgreement::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_key_agreement__provider : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"javax/crypto/KeyAgreement", b"getProvider", b"()Ljava/security/Provider;", false)
/// Docs: <https://developer.android.com/reference/javax/crypto/KeyAgreement#getProvider()>
pub fn KeyAgreement::provider(self : KeyAgreement) -> @JavaSecurity.Provider? {
  let value = m_key_agreement__provider.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaSecurity.Provider::from_jobject(obj))
  }
}

pub fn[T : @JniRuntime.JavaObject] KeyAgreement::cast(obj : T) -> KeyAgreement? {
  @JniRuntime.cast(obj.as_jobject())
}

