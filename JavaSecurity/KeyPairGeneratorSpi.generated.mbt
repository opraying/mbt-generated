///|
/// Docs: <https://developer.android.com/reference/java/security/KeyPairGeneratorSpi>
/// java: java.security.KeyPairGeneratorSpi
pub struct KeyPairGeneratorSpi(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for KeyPairGeneratorSpi with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for KeyPairGeneratorSpi with fn from_jobject(
  obj,
) {
  KeyPairGeneratorSpi(obj)
}

///|
pub impl @JniRuntime.JavaObject for KeyPairGeneratorSpi with fn static_class_name() {
  Some(b"java/security/KeyPairGeneratorSpi")
}

///|
pub impl Eq for KeyPairGeneratorSpi with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for KeyPairGeneratorSpi with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for KeyPairGeneratorSpi with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend KeyPairGeneratorSpi with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend KeyPairGeneratorSpi with Eq::{equal, not_equal}

///|
pub extend KeyPairGeneratorSpi with Hash::{hash_combine, hash}

///|
pub extend KeyPairGeneratorSpi with Show::{output, to_string}

///|
pub impl @debug.Debug for KeyPairGeneratorSpi with fn to_repr(self) {
  @debug.Repr::opaque_(
    "KeyPairGeneratorSpi",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend KeyPairGeneratorSpi with @debug.Debug::{to_repr}

///|
pub(open) trait IsKeyPairGeneratorSpi {
  fn as_key_pair_generator_spi(Self) -> KeyPairGeneratorSpi
}

///|
pub impl IsKeyPairGeneratorSpi for KeyPairGeneratorSpi with fn as_key_pair_generator_spi(
  self,
) {
  self
}

///|
pub extend KeyPairGeneratorSpi with IsKeyPairGeneratorSpi::{
  as_key_pair_generator_spi,
}

///|
pub fn KeyPairGeneratorSpi::as_object(
  self : KeyPairGeneratorSpi,
) -> @JniRuntime.JObject {
  self.0
}

///|
let m_key_pair_generator_spi__generate_key_pair : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyPairGeneratorSpi", b"generateKeyPair", b"()Ljava/security/KeyPair;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyPairGeneratorSpi#generateKeyPair()>
pub fn KeyPairGeneratorSpi::generate_key_pair(
  self : KeyPairGeneratorSpi,
) -> KeyPair? {
  let value = m_key_pair_generator_spi__generate_key_pair.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(KeyPair::from_jobject(obj))
  }
}

///|
let m_key_pair_generator_spi__initialize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyPairGeneratorSpi", b"initialize", b"(Ljava/security/spec/AlgorithmParameterSpec;Ljava/security/SecureRandom;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyPairGeneratorSpi#initialize(java.security.spec.AlgorithmParameterSpec,%20java.security.SecureRandom)>
pub fn[T0 : @JavaSecuritySpec.IsAlgorithmParameterSpec, T1 : IsSecureRandom] KeyPairGeneratorSpi::initialize(
  self : KeyPairGeneratorSpi,
  params : T0,
  random : T1,
) -> Unit raise @JniRuntime.JniError {
  m_key_pair_generator_spi__initialize.invoke_void_obj_obj(
    self.0,
    params.as_algorithm_parameter_spec().as_jobject(),
    random.as_secure_random().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_key_pair_generator_spi__initialize_int_secure_random : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyPairGeneratorSpi", b"initialize", b"(ILjava/security/SecureRandom;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyPairGeneratorSpi#initialize(int,%20java.security.SecureRandom)>
pub fn[T : IsSecureRandom] KeyPairGeneratorSpi::initialize_int_secure_random(
  self : KeyPairGeneratorSpi,
  arg0 : Int32,
  arg1 : T,
) -> Unit {
  m_key_pair_generator_spi__initialize_int_secure_random.invoke_void_i32_obj(
    self.0,
    arg0,
    arg1.as_secure_random().as_jobject(),
  )
}

///|
let m_key_pair_generator_spi__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyPairGeneratorSpi", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyPairGeneratorSpi#KeyPairGeneratorSpi()>
pub fn KeyPairGeneratorSpi::new() -> KeyPairGeneratorSpi {
  let made = m_key_pair_generator_spi__new.invoke_new_0()
  match made {
    Some(obj) => KeyPairGeneratorSpi::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      KeyPairGeneratorSpi::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] KeyPairGeneratorSpi::cast(
  obj : T,
) -> KeyPairGeneratorSpi? {
  @JniRuntime.cast(obj.as_jobject())
}
