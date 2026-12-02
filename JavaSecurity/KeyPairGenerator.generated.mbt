/// Docs: <https://developer.android.com/reference/java/security/KeyPairGenerator>
/// java: java.security.KeyPairGenerator
pub struct KeyPairGenerator(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for KeyPairGenerator with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for KeyPairGenerator with from_jobject(obj) {
  KeyPairGenerator(obj)
}

pub impl @JniRuntime.JavaObject for KeyPairGenerator with static_class_name() {
  Some(b"java/security/KeyPairGenerator")
}

pub impl Eq for KeyPairGenerator with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for KeyPairGenerator with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for KeyPairGenerator with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend KeyPairGenerator with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend KeyPairGenerator with Eq::{equal, not_equal}

pub extend KeyPairGenerator with Hash::{hash_combine, hash}

pub extend KeyPairGenerator with Show::{output, to_string}

pub impl @debug.Debug for KeyPairGenerator with to_repr(self) {
  @debug.Repr::opaque_("KeyPairGenerator", @debug.Repr::literal(self.0.to_string()))
}

pub extend KeyPairGenerator with @debug.Debug::{to_repr}

pub(open) trait IsKeyPairGenerator {
  as_key_pair_generator(Self) -> KeyPairGenerator
}

pub impl IsKeyPairGenerator for KeyPairGenerator with as_key_pair_generator(self) {
  self
}

pub extend KeyPairGenerator with IsKeyPairGenerator::{as_key_pair_generator}

pub fn KeyPairGenerator::as_object(self : KeyPairGenerator) -> @JniRuntime.JObject {
  self.0
}

pub impl IsKeyPairGeneratorSpi for KeyPairGenerator with as_key_pair_generator_spi(self) {
  KeyPairGeneratorSpi::from_jobject(self.0)
}

pub extend KeyPairGenerator with IsKeyPairGeneratorSpi::{as_key_pair_generator_spi}

let m_key_pair_generator__algorithm : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/security/KeyPairGenerator", b"getAlgorithm", b"()Ljava/lang/String;", false)
/// Docs: <https://developer.android.com/reference/java/security/KeyPairGenerator#getAlgorithm()>
pub fn KeyPairGenerator::algorithm(self : KeyPairGenerator) -> String? {
  let value = m_key_pair_generator__algorithm.invoke_string_0(self.0)
  value
}

let m_key_pair_generator__gen_key_pair : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/security/KeyPairGenerator", b"genKeyPair", b"()Ljava/security/KeyPair;", false)
/// Docs: <https://developer.android.com/reference/java/security/KeyPairGenerator#genKeyPair()>
pub fn KeyPairGenerator::gen_key_pair(self : KeyPairGenerator) -> KeyPair? {
  let value = m_key_pair_generator__gen_key_pair.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(KeyPair::from_jobject(obj))
  }
}

let m_key_pair_generator__generate_key_pair : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/security/KeyPairGenerator", b"generateKeyPair", b"()Ljava/security/KeyPair;", false)
/// Docs: <https://developer.android.com/reference/java/security/KeyPairGenerator#generateKeyPair()>
pub fn KeyPairGenerator::generate_key_pair(self : KeyPairGenerator) -> KeyPair? {
  let value = m_key_pair_generator__generate_key_pair.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(KeyPair::from_jobject(obj))
  }
}

let m_key_pair_generator__get_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/security/KeyPairGenerator", b"getInstance", b"(Ljava/lang/String;)Ljava/security/KeyPairGenerator;", true)
/// Docs: <https://developer.android.com/reference/java/security/KeyPairGenerator#getInstance(java.lang.String)>
pub fn KeyPairGenerator::get_instance(algorithm : String) -> KeyPairGenerator? raise @JniRuntime.JniError {
  let args = m_key_pair_generator__get_instance.borrow_args(1)
  args.set_string(0, algorithm)
  let value = m_key_pair_generator__get_instance.invoke_static_obj(args)
  args.drop_locals()
  m_key_pair_generator__get_instance.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(KeyPairGenerator::from_jobject(obj))
  }
}

let m_key_pair_generator__get_instance_provider : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/security/KeyPairGenerator", b"getInstance", b"(Ljava/lang/String;Ljava/security/Provider;)Ljava/security/KeyPairGenerator;", true)
/// Docs: <https://developer.android.com/reference/java/security/KeyPairGenerator#getInstance(java.lang.String,%20java.security.Provider)>
pub fn[T : IsProvider] KeyPairGenerator::get_instance_provider(algorithm : String, provider : T) -> KeyPairGenerator? raise @JniRuntime.JniError {
  let args = m_key_pair_generator__get_instance_provider.borrow_args(2)
  args.set_string(0, algorithm)
  let held1 = provider.as_provider().as_jobject()
  args.set_obj(1, held1)
  let value = m_key_pair_generator__get_instance_provider.invoke_static_obj(args)
  args.drop_locals()
  m_key_pair_generator__get_instance_provider.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(KeyPairGenerator::from_jobject(obj))
  }
}

let m_key_pair_generator__get_instance_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/security/KeyPairGenerator", b"getInstance", b"(Ljava/lang/String;Ljava/lang/String;)Ljava/security/KeyPairGenerator;", true)
/// Docs: <https://developer.android.com/reference/java/security/KeyPairGenerator#getInstance(java.lang.String,%20java.lang.String)>
pub fn KeyPairGenerator::get_instance_string(algorithm : String, provider : String) -> KeyPairGenerator? raise @JniRuntime.JniError {
  let args = m_key_pair_generator__get_instance_string.borrow_args(2)
  args.set_string(0, algorithm)
  args.set_string(1, provider)
  let value = m_key_pair_generator__get_instance_string.invoke_static_obj(args)
  args.drop_locals()
  m_key_pair_generator__get_instance_string.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(KeyPairGenerator::from_jobject(obj))
  }
}

let m_key_pair_generator__initialize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/security/KeyPairGenerator", b"initialize", b"(Ljava/security/spec/AlgorithmParameterSpec;)V", false)
/// Docs: <https://developer.android.com/reference/java/security/KeyPairGenerator#initialize(java.security.spec.AlgorithmParameterSpec)>
pub fn[T : @JavaSecuritySpec.IsAlgorithmParameterSpec] KeyPairGenerator::initialize(self : KeyPairGenerator, params : T) -> Unit raise @JniRuntime.JniError {
  m_key_pair_generator__initialize.invoke_void_obj(self.0, params.as_algorithm_parameter_spec().as_jobject())
  @JniRuntime.check_jni()
}

let m_key_pair_generator__initialize_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/security/KeyPairGenerator", b"initialize", b"(I)V", false)
/// Docs: <https://developer.android.com/reference/java/security/KeyPairGenerator#initialize(int)>
pub fn KeyPairGenerator::initialize_int(self : KeyPairGenerator, keysize : Int) -> Unit {
  m_key_pair_generator__initialize_int.invoke_void_i32(self.0, keysize)
}

let m_key_pair_generator__initialize_int_secure_random : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/security/KeyPairGenerator", b"initialize", b"(ILjava/security/SecureRandom;)V", false)
/// Docs: <https://developer.android.com/reference/java/security/KeyPairGenerator#initialize(int,%20java.security.SecureRandom)>
pub fn[T : IsSecureRandom] KeyPairGenerator::initialize_int_secure_random(self : KeyPairGenerator, keysize : Int, random : T) -> Unit {
  let args = m_key_pair_generator__initialize_int_secure_random.borrow_args(2)
  args.set_i32(0, keysize)
  let held1 = random.as_secure_random().as_jobject()
  args.set_obj(1, held1)
  m_key_pair_generator__initialize_int_secure_random.invoke_void(self.0, args)
  m_key_pair_generator__initialize_int_secure_random.release_args()
  @JniRuntime.keepalive(held1)
}

let m_key_pair_generator__initialize_secure_random : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/security/KeyPairGenerator", b"initialize", b"(Ljava/security/spec/AlgorithmParameterSpec;Ljava/security/SecureRandom;)V", false)
/// Docs: <https://developer.android.com/reference/java/security/KeyPairGenerator#initialize(java.security.spec.AlgorithmParameterSpec,%20java.security.SecureRandom)>
pub fn[T0 : @JavaSecuritySpec.IsAlgorithmParameterSpec, T1 : IsSecureRandom] KeyPairGenerator::initialize_secure_random(self : KeyPairGenerator, params : T0, random : T1) -> Unit raise @JniRuntime.JniError {
  let args = m_key_pair_generator__initialize_secure_random.borrow_args(2)
  let held0 = params.as_algorithm_parameter_spec().as_jobject()
  args.set_obj(0, held0)
  let held1 = random.as_secure_random().as_jobject()
  args.set_obj(1, held1)
  m_key_pair_generator__initialize_secure_random.invoke_void(self.0, args)
  m_key_pair_generator__initialize_secure_random.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
}

let m_key_pair_generator__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/security/KeyPairGenerator", b"<init>", b"(Ljava/lang/String;)V", false)
/// Docs: <https://developer.android.com/reference/java/security/KeyPairGenerator#KeyPairGenerator(java.lang.String)>
pub fn KeyPairGenerator::new(algorithm : String) -> KeyPairGenerator {
  let args = m_key_pair_generator__new.borrow_args(1)
  args.set_string(0, algorithm)
  let made = m_key_pair_generator__new.invoke_new(args)
  args.drop_locals()
  m_key_pair_generator__new.release_args()
  match made {
    Some(obj) => KeyPairGenerator::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      KeyPairGenerator::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_key_pair_generator__provider : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/security/KeyPairGenerator", b"getProvider", b"()Ljava/security/Provider;", false)
/// Docs: <https://developer.android.com/reference/java/security/KeyPairGenerator#getProvider()>
pub fn KeyPairGenerator::provider(self : KeyPairGenerator) -> Provider? {
  let value = m_key_pair_generator__provider.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Provider::from_jobject(obj))
  }
}

pub fn[T : @JniRuntime.JavaObject] KeyPairGenerator::cast(obj : T) -> KeyPairGenerator? {
  @JniRuntime.cast(obj.as_jobject())
}

