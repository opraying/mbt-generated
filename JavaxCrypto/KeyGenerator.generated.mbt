/// Docs: <https://developer.android.com/reference/javax/crypto/KeyGenerator>
/// java: javax.crypto.KeyGenerator
pub struct KeyGenerator(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for KeyGenerator with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for KeyGenerator with from_jobject(obj) {
  KeyGenerator(obj)
}

pub impl @JniRuntime.JavaObject for KeyGenerator with static_class_name() {
  Some(b"javax/crypto/KeyGenerator")
}

pub impl Eq for KeyGenerator with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for KeyGenerator with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for KeyGenerator with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend KeyGenerator with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend KeyGenerator with Eq::{equal, not_equal}

pub extend KeyGenerator with Hash::{hash_combine, hash}

pub extend KeyGenerator with Show::{output, to_string}

pub impl @debug.Debug for KeyGenerator with to_repr(self) {
  @debug.Repr::opaque_("KeyGenerator", @debug.Repr::literal(self.0.to_string()))
}

pub extend KeyGenerator with @debug.Debug::{to_repr}

pub(open) trait IsKeyGenerator {
  as_key_generator(Self) -> KeyGenerator
}

pub impl IsKeyGenerator for KeyGenerator with as_key_generator(self) {
  self
}

pub extend KeyGenerator with IsKeyGenerator::{as_key_generator}

pub impl @JavaLang.IsObject for KeyGenerator with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend KeyGenerator with @JavaLang.IsObject::{as_object}

let m_key_generator__algorithm : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"javax/crypto/KeyGenerator", b"getAlgorithm", b"()Ljava/lang/String;", false)
/// Docs: <https://developer.android.com/reference/javax/crypto/KeyGenerator#getAlgorithm()>
pub fn KeyGenerator::algorithm(self : KeyGenerator) -> String? {
  let value = m_key_generator__algorithm.invoke_string_0(self.0)
  value
}

let m_key_generator__generate_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"javax/crypto/KeyGenerator", b"generateKey", b"()Ljavax/crypto/SecretKey;", false)
/// Docs: <https://developer.android.com/reference/javax/crypto/KeyGenerator#generateKey()>
pub fn KeyGenerator::generate_key(self : KeyGenerator) -> SecretKey? {
  let value = m_key_generator__generate_key.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(SecretKey::from_jobject(obj))
  }
}

let m_key_generator__get_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"javax/crypto/KeyGenerator", b"getInstance", b"(Ljava/lang/String;)Ljavax/crypto/KeyGenerator;", true)
/// Docs: <https://developer.android.com/reference/javax/crypto/KeyGenerator#getInstance(java.lang.String)>
pub fn KeyGenerator::get_instance(algorithm : String) -> KeyGenerator? raise @JniRuntime.JniError {
  let args = m_key_generator__get_instance.borrow_args(1)
  args.set_string(0, algorithm)
  let value = m_key_generator__get_instance.invoke_static_obj(args)
  args.drop_locals()
  m_key_generator__get_instance.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(KeyGenerator::from_jobject(obj))
  }
}

let m_key_generator__get_instance_provider : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"javax/crypto/KeyGenerator", b"getInstance", b"(Ljava/lang/String;Ljava/security/Provider;)Ljavax/crypto/KeyGenerator;", true)
/// Docs: <https://developer.android.com/reference/javax/crypto/KeyGenerator#getInstance(java.lang.String,%20java.security.Provider)>
pub fn[T : @JavaSecurity.IsProvider] KeyGenerator::get_instance_provider(algorithm : String, provider : T) -> KeyGenerator? raise @JniRuntime.JniError {
  let args = m_key_generator__get_instance_provider.borrow_args(2)
  args.set_string(0, algorithm)
  let held1 = provider.as_provider().as_jobject()
  args.set_obj(1, held1)
  let value = m_key_generator__get_instance_provider.invoke_static_obj(args)
  args.drop_locals()
  m_key_generator__get_instance_provider.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(KeyGenerator::from_jobject(obj))
  }
}

let m_key_generator__get_instance_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"javax/crypto/KeyGenerator", b"getInstance", b"(Ljava/lang/String;Ljava/lang/String;)Ljavax/crypto/KeyGenerator;", true)
/// Docs: <https://developer.android.com/reference/javax/crypto/KeyGenerator#getInstance(java.lang.String,%20java.lang.String)>
pub fn KeyGenerator::get_instance_string(algorithm : String, provider : String) -> KeyGenerator? raise @JniRuntime.JniError {
  let args = m_key_generator__get_instance_string.borrow_args(2)
  args.set_string(0, algorithm)
  args.set_string(1, provider)
  let value = m_key_generator__get_instance_string.invoke_static_obj(args)
  args.drop_locals()
  m_key_generator__get_instance_string.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(KeyGenerator::from_jobject(obj))
  }
}

let m_key_generator__init : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"javax/crypto/KeyGenerator", b"init", b"(Ljava/security/SecureRandom;)V", false)
/// Docs: <https://developer.android.com/reference/javax/crypto/KeyGenerator#init(java.security.SecureRandom)>
pub fn[T : @JavaSecurity.IsSecureRandom] KeyGenerator::init(self : KeyGenerator, random : T) -> Unit {
  m_key_generator__init.invoke_void_obj(self.0, random.as_secure_random().as_jobject())
}

let m_key_generator__init_algorithm_parameter_spec : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"javax/crypto/KeyGenerator", b"init", b"(Ljava/security/spec/AlgorithmParameterSpec;)V", false)
/// Docs: <https://developer.android.com/reference/javax/crypto/KeyGenerator#init(java.security.spec.AlgorithmParameterSpec)>
pub fn[T : @JavaSecuritySpec.IsAlgorithmParameterSpec] KeyGenerator::init_algorithm_parameter_spec(self : KeyGenerator, params : T) -> Unit raise @JniRuntime.JniError {
  m_key_generator__init_algorithm_parameter_spec.invoke_void_obj(self.0, params.as_algorithm_parameter_spec().as_jobject())
  @JniRuntime.check_jni()
}

let m_key_generator__init_algorithm_parameter_spec_secure_random : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"javax/crypto/KeyGenerator", b"init", b"(Ljava/security/spec/AlgorithmParameterSpec;Ljava/security/SecureRandom;)V", false)
/// Docs: <https://developer.android.com/reference/javax/crypto/KeyGenerator#init(java.security.spec.AlgorithmParameterSpec,%20java.security.SecureRandom)>
pub fn[T0 : @JavaSecuritySpec.IsAlgorithmParameterSpec, T1 : @JavaSecurity.IsSecureRandom] KeyGenerator::init_algorithm_parameter_spec_secure_random(self : KeyGenerator, params : T0, random : T1) -> Unit raise @JniRuntime.JniError {
  let args = m_key_generator__init_algorithm_parameter_spec_secure_random.borrow_args(2)
  let held0 = params.as_algorithm_parameter_spec().as_jobject()
  args.set_obj(0, held0)
  let held1 = random.as_secure_random().as_jobject()
  args.set_obj(1, held1)
  m_key_generator__init_algorithm_parameter_spec_secure_random.invoke_void(self.0, args)
  m_key_generator__init_algorithm_parameter_spec_secure_random.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
}

let m_key_generator__init_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"javax/crypto/KeyGenerator", b"init", b"(I)V", false)
/// Docs: <https://developer.android.com/reference/javax/crypto/KeyGenerator#init(int)>
pub fn KeyGenerator::init_int(self : KeyGenerator, keysize : Int) -> Unit {
  m_key_generator__init_int.invoke_void_i32(self.0, keysize)
}

let m_key_generator__init_int_secure_random : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"javax/crypto/KeyGenerator", b"init", b"(ILjava/security/SecureRandom;)V", false)
/// Docs: <https://developer.android.com/reference/javax/crypto/KeyGenerator#init(int,%20java.security.SecureRandom)>
pub fn[T : @JavaSecurity.IsSecureRandom] KeyGenerator::init_int_secure_random(self : KeyGenerator, keysize : Int, random : T) -> Unit {
  let args = m_key_generator__init_int_secure_random.borrow_args(2)
  args.set_i32(0, keysize)
  let held1 = random.as_secure_random().as_jobject()
  args.set_obj(1, held1)
  m_key_generator__init_int_secure_random.invoke_void(self.0, args)
  m_key_generator__init_int_secure_random.release_args()
  @JniRuntime.keepalive(held1)
}

let m_key_generator__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"javax/crypto/KeyGenerator", b"<init>", b"(Ljavax/crypto/KeyGeneratorSpi;Ljava/security/Provider;Ljava/lang/String;)V", false)
/// Docs: <https://developer.android.com/reference/javax/crypto/KeyGenerator#KeyGenerator(javax.crypto.KeyGeneratorSpi,%20java.security.Provider,%20java.lang.String)>
pub fn[T0 : IsKeyGeneratorSpi, T1 : @JavaSecurity.IsProvider] KeyGenerator::new(key_gen_spi : T0, provider : T1, algorithm : String) -> KeyGenerator {
  let args = m_key_generator__new.borrow_args(3)
  let held0 = key_gen_spi.as_key_generator_spi().as_jobject()
  args.set_obj(0, held0)
  let held1 = provider.as_provider().as_jobject()
  args.set_obj(1, held1)
  args.set_string(2, algorithm)
  let made = m_key_generator__new.invoke_new(args)
  args.drop_locals()
  m_key_generator__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => KeyGenerator::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      KeyGenerator::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_key_generator__provider : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"javax/crypto/KeyGenerator", b"getProvider", b"()Ljava/security/Provider;", false)
/// Docs: <https://developer.android.com/reference/javax/crypto/KeyGenerator#getProvider()>
pub fn KeyGenerator::provider(self : KeyGenerator) -> @JavaSecurity.Provider? {
  let value = m_key_generator__provider.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaSecurity.Provider::from_jobject(obj))
  }
}

pub fn[T : @JniRuntime.JavaObject] KeyGenerator::cast(obj : T) -> KeyGenerator? {
  @JniRuntime.cast(obj.as_jobject())
}

