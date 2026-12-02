/// Docs: <https://developer.android.com/reference/javax/crypto/KeyAgreementSpi>
/// java: javax.crypto.KeyAgreementSpi
pub struct KeyAgreementSpi(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for KeyAgreementSpi with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for KeyAgreementSpi with from_jobject(obj) {
  KeyAgreementSpi(obj)
}

pub impl @JniRuntime.JavaObject for KeyAgreementSpi with static_class_name() {
  Some(b"javax/crypto/KeyAgreementSpi")
}

pub impl Eq for KeyAgreementSpi with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for KeyAgreementSpi with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for KeyAgreementSpi with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend KeyAgreementSpi with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend KeyAgreementSpi with Eq::{equal, not_equal}

pub extend KeyAgreementSpi with Hash::{hash_combine, hash}

pub extend KeyAgreementSpi with Show::{output, to_string}

pub impl @debug.Debug for KeyAgreementSpi with to_repr(self) {
  @debug.Repr::opaque_("KeyAgreementSpi", @debug.Repr::literal(self.0.to_string()))
}

pub extend KeyAgreementSpi with @debug.Debug::{to_repr}

pub(open) trait IsKeyAgreementSpi {
  as_key_agreement_spi(Self) -> KeyAgreementSpi
}

pub impl IsKeyAgreementSpi for KeyAgreementSpi with as_key_agreement_spi(self) {
  self
}

pub extend KeyAgreementSpi with IsKeyAgreementSpi::{as_key_agreement_spi}

pub impl @JavaLang.IsObject for KeyAgreementSpi with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend KeyAgreementSpi with @JavaLang.IsObject::{as_object}

let m_key_agreement_spi__engine_do_phase : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"javax/crypto/KeyAgreementSpi", b"engineDoPhase", b"(Ljava/security/Key;Z)Ljava/security/Key;", false)
/// Docs: <https://developer.android.com/reference/javax/crypto/KeyAgreementSpi#engineDoPhase(java.security.Key,%20boolean)>
pub fn[T : @JavaSecurity.IsKey] KeyAgreementSpi::engine_do_phase(self : KeyAgreementSpi, arg0 : T, arg1 : Bool) -> @JavaSecurity.Key? raise @JniRuntime.JniError {
  let args = m_key_agreement_spi__engine_do_phase.borrow_args(2)
  let held0 = arg0.as_key().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, arg1)
  let value = m_key_agreement_spi__engine_do_phase.invoke_obj(self.0, args)
  m_key_agreement_spi__engine_do_phase.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaSecurity.Key::from_jobject(obj))
  }
}

let m_key_agreement_spi__engine_generate_secret : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"javax/crypto/KeyAgreementSpi", b"engineGenerateSecret", b"()[B", false)
/// Docs: <https://developer.android.com/reference/javax/crypto/KeyAgreementSpi#engineGenerateSecret()>
pub fn KeyAgreementSpi::engine_generate_secret(self : KeyAgreementSpi) -> @JniRuntime.JByteArray? {
  let value = m_key_agreement_spi__engine_generate_secret.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

let m_key_agreement_spi__engine_generate_secret_array_byte_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"javax/crypto/KeyAgreementSpi", b"engineGenerateSecret", b"([BI)I", false)
/// Docs: <https://developer.android.com/reference/javax/crypto/KeyAgreementSpi#engineGenerateSecret(byte[],%20int)>
pub fn KeyAgreementSpi::engine_generate_secret_array_byte_int(self : KeyAgreementSpi, arg0 : @JniRuntime.JByteArray, arg1 : Int) -> Int raise @JniRuntime.JniError {
  let args = m_key_agreement_spi__engine_generate_secret_array_byte_int.borrow_args(2)
  let held0 = arg0.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, arg1)
  let value = m_key_agreement_spi__engine_generate_secret_array_byte_int.invoke_i32(self.0, args)
  m_key_agreement_spi__engine_generate_secret_array_byte_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  value
}

let m_key_agreement_spi__engine_generate_secret_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"javax/crypto/KeyAgreementSpi", b"engineGenerateSecret", b"(Ljava/lang/String;)Ljavax/crypto/SecretKey;", false)
/// Docs: <https://developer.android.com/reference/javax/crypto/KeyAgreementSpi#engineGenerateSecret(java.lang.String)>
pub fn KeyAgreementSpi::engine_generate_secret_string(self : KeyAgreementSpi, arg0 : String) -> SecretKey? raise @JniRuntime.JniError {
  let args = m_key_agreement_spi__engine_generate_secret_string.borrow_args(1)
  args.set_string(0, arg0)
  let value = m_key_agreement_spi__engine_generate_secret_string.invoke_obj(self.0, args)
  args.drop_locals()
  m_key_agreement_spi__engine_generate_secret_string.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(SecretKey::from_jobject(obj))
  }
}

let m_key_agreement_spi__engine_init : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"javax/crypto/KeyAgreementSpi", b"engineInit", b"(Ljava/security/Key;Ljava/security/SecureRandom;)V", false)
/// Docs: <https://developer.android.com/reference/javax/crypto/KeyAgreementSpi#engineInit(java.security.Key,%20java.security.SecureRandom)>
pub fn[T0 : @JavaSecurity.IsKey, T1 : @JavaSecurity.IsSecureRandom] KeyAgreementSpi::engine_init(self : KeyAgreementSpi, arg0 : T0, arg1 : T1) -> Unit raise @JniRuntime.JniError {
  let args = m_key_agreement_spi__engine_init.borrow_args(2)
  let held0 = arg0.as_key().as_jobject()
  args.set_obj(0, held0)
  let held1 = arg1.as_secure_random().as_jobject()
  args.set_obj(1, held1)
  m_key_agreement_spi__engine_init.invoke_void(self.0, args)
  m_key_agreement_spi__engine_init.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
}

let m_key_agreement_spi__engine_init_algorithm_parameter_spec_secure_random : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"javax/crypto/KeyAgreementSpi", b"engineInit", b"(Ljava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;Ljava/security/SecureRandom;)V", false)
/// Docs: <https://developer.android.com/reference/javax/crypto/KeyAgreementSpi#engineInit(java.security.Key,%20java.security.spec.AlgorithmParameterSpec,%20java.security.SecureRandom)>
pub fn[T0 : @JavaSecurity.IsKey, T1 : @JavaSecuritySpec.IsAlgorithmParameterSpec, T2 : @JavaSecurity.IsSecureRandom] KeyAgreementSpi::engine_init_algorithm_parameter_spec_secure_random(self : KeyAgreementSpi, arg0 : T0, arg1 : T1, arg2 : T2) -> Unit raise @JniRuntime.JniError {
  let args = m_key_agreement_spi__engine_init_algorithm_parameter_spec_secure_random.borrow_args(3)
  let held0 = arg0.as_key().as_jobject()
  args.set_obj(0, held0)
  let held1 = arg1.as_algorithm_parameter_spec().as_jobject()
  args.set_obj(1, held1)
  let held2 = arg2.as_secure_random().as_jobject()
  args.set_obj(2, held2)
  m_key_agreement_spi__engine_init_algorithm_parameter_spec_secure_random.invoke_void(self.0, args)
  m_key_agreement_spi__engine_init_algorithm_parameter_spec_secure_random.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
}

let m_key_agreement_spi__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"javax/crypto/KeyAgreementSpi", b"<init>", b"()V", false)
/// Docs: <https://developer.android.com/reference/javax/crypto/KeyAgreementSpi#KeyAgreementSpi()>
pub fn KeyAgreementSpi::new() -> KeyAgreementSpi {
  let made = m_key_agreement_spi__new.invoke_new_0()
  match made {
    Some(obj) => KeyAgreementSpi::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      KeyAgreementSpi::from_jobject(@JniRuntime.null_object())
    }
  }
}

pub fn[T : @JniRuntime.JavaObject] KeyAgreementSpi::cast(obj : T) -> KeyAgreementSpi? {
  @JniRuntime.cast(obj.as_jobject())
}

