/// Docs: <https://developer.android.com/reference/javax/crypto/KeyGeneratorSpi>
/// java: javax.crypto.KeyGeneratorSpi
pub struct KeyGeneratorSpi(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for KeyGeneratorSpi with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for KeyGeneratorSpi with from_jobject(obj) {
  KeyGeneratorSpi(obj)
}

pub impl @JniRuntime.JavaObject for KeyGeneratorSpi with static_class_name() {
  Some(b"javax/crypto/KeyGeneratorSpi")
}

pub impl Eq for KeyGeneratorSpi with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for KeyGeneratorSpi with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for KeyGeneratorSpi with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend KeyGeneratorSpi with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend KeyGeneratorSpi with Eq::{equal, not_equal}

pub extend KeyGeneratorSpi with Hash::{hash_combine, hash}

pub extend KeyGeneratorSpi with Show::{output, to_string}

pub impl @debug.Debug for KeyGeneratorSpi with to_repr(self) {
  @debug.Repr::opaque_("KeyGeneratorSpi", @debug.Repr::literal(self.0.to_string()))
}

pub extend KeyGeneratorSpi with @debug.Debug::{to_repr}

pub(open) trait IsKeyGeneratorSpi {
  as_key_generator_spi(Self) -> KeyGeneratorSpi
}

pub impl IsKeyGeneratorSpi for KeyGeneratorSpi with as_key_generator_spi(self) {
  self
}

pub extend KeyGeneratorSpi with IsKeyGeneratorSpi::{as_key_generator_spi}

pub impl @JavaLang.IsObject for KeyGeneratorSpi with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend KeyGeneratorSpi with @JavaLang.IsObject::{as_object}

let m_key_generator_spi__engine_generate_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"javax/crypto/KeyGeneratorSpi", b"engineGenerateKey", b"()Ljavax/crypto/SecretKey;", false)
/// Docs: <https://developer.android.com/reference/javax/crypto/KeyGeneratorSpi#engineGenerateKey()>
pub fn KeyGeneratorSpi::engine_generate_key(self : KeyGeneratorSpi) -> SecretKey? {
  let value = m_key_generator_spi__engine_generate_key.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(SecretKey::from_jobject(obj))
  }
}

let m_key_generator_spi__engine_init : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"javax/crypto/KeyGeneratorSpi", b"engineInit", b"(Ljava/security/SecureRandom;)V", false)
/// Docs: <https://developer.android.com/reference/javax/crypto/KeyGeneratorSpi#engineInit(java.security.SecureRandom)>
pub fn[T : @JavaSecurity.IsSecureRandom] KeyGeneratorSpi::engine_init(self : KeyGeneratorSpi, arg0 : T) -> Unit {
  m_key_generator_spi__engine_init.invoke_void_obj(self.0, arg0.as_secure_random().as_jobject())
}

let m_key_generator_spi__engine_init_algorithm_parameter_spec_secure_random : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"javax/crypto/KeyGeneratorSpi", b"engineInit", b"(Ljava/security/spec/AlgorithmParameterSpec;Ljava/security/SecureRandom;)V", false)
/// Docs: <https://developer.android.com/reference/javax/crypto/KeyGeneratorSpi#engineInit(java.security.spec.AlgorithmParameterSpec,%20java.security.SecureRandom)>
pub fn[T0 : @JavaSecuritySpec.IsAlgorithmParameterSpec, T1 : @JavaSecurity.IsSecureRandom] KeyGeneratorSpi::engine_init_algorithm_parameter_spec_secure_random(self : KeyGeneratorSpi, arg0 : T0, arg1 : T1) -> Unit raise @JniRuntime.JniError {
  let args = m_key_generator_spi__engine_init_algorithm_parameter_spec_secure_random.borrow_args(2)
  let held0 = arg0.as_algorithm_parameter_spec().as_jobject()
  args.set_obj(0, held0)
  let held1 = arg1.as_secure_random().as_jobject()
  args.set_obj(1, held1)
  m_key_generator_spi__engine_init_algorithm_parameter_spec_secure_random.invoke_void(self.0, args)
  m_key_generator_spi__engine_init_algorithm_parameter_spec_secure_random.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
}

let m_key_generator_spi__engine_init_int_secure_random : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"javax/crypto/KeyGeneratorSpi", b"engineInit", b"(ILjava/security/SecureRandom;)V", false)
/// Docs: <https://developer.android.com/reference/javax/crypto/KeyGeneratorSpi#engineInit(int,%20java.security.SecureRandom)>
pub fn[T : @JavaSecurity.IsSecureRandom] KeyGeneratorSpi::engine_init_int_secure_random(self : KeyGeneratorSpi, arg0 : Int, arg1 : T) -> Unit {
  let args = m_key_generator_spi__engine_init_int_secure_random.borrow_args(2)
  args.set_i32(0, arg0)
  let held1 = arg1.as_secure_random().as_jobject()
  args.set_obj(1, held1)
  m_key_generator_spi__engine_init_int_secure_random.invoke_void(self.0, args)
  m_key_generator_spi__engine_init_int_secure_random.release_args()
  @JniRuntime.keepalive(held1)
}

let m_key_generator_spi__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"javax/crypto/KeyGeneratorSpi", b"<init>", b"()V", false)
/// Docs: <https://developer.android.com/reference/javax/crypto/KeyGeneratorSpi#KeyGeneratorSpi()>
pub fn KeyGeneratorSpi::new() -> KeyGeneratorSpi {
  let made = m_key_generator_spi__new.invoke_new_0()
  match made {
    Some(obj) => KeyGeneratorSpi::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      KeyGeneratorSpi::from_jobject(@JniRuntime.null_object())
    }
  }
}

pub fn[T : @JniRuntime.JavaObject] KeyGeneratorSpi::cast(obj : T) -> KeyGeneratorSpi? {
  @JniRuntime.cast(obj.as_jobject())
}

