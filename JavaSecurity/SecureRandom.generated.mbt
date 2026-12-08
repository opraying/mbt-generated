///|
/// Docs: <https://developer.android.com/reference/java/security/SecureRandom>
/// java: java.security.SecureRandom
pub struct SecureRandom(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SecureRandom with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SecureRandom with fn from_jobject(obj) {
  SecureRandom(obj)
}

///|
pub impl @JniRuntime.JavaObject for SecureRandom with fn static_class_name() {
  Some(b"java/security/SecureRandom")
}

///|
pub impl Eq for SecureRandom with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SecureRandom with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SecureRandom with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SecureRandom with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SecureRandom with Eq::{equal, not_equal}

///|
pub extend SecureRandom with Hash::{hash_combine, hash}

///|
pub extend SecureRandom with Show::{output, to_string}

///|
pub impl @debug.Debug for SecureRandom with fn to_repr(self) {
  @debug.Repr::opaque_("SecureRandom", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend SecureRandom with @debug.Debug::{to_repr}

///|
pub(open) trait IsSecureRandom {
  fn as_secure_random(Self) -> SecureRandom
}

///|
pub impl IsSecureRandom for SecureRandom with fn as_secure_random(self) {
  self
}

///|
pub extend SecureRandom with IsSecureRandom::{as_secure_random}

///|
pub fn SecureRandom::as_serializable(
  self : SecureRandom,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn SecureRandom::as_object(self : SecureRandom) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn SecureRandom::as_random(self : SecureRandom) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl @JavaUtilRandom.IsRandomGenerator for SecureRandom with fn as_random_generator(
  self,
) {
  @JavaUtilRandom.RandomGenerator::from_jobject(self.0)
}

///|
pub extend SecureRandom with @JavaUtilRandom.IsRandomGenerator::{
  as_random_generator,
}

///|
let m_secure_random__algorithm : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/SecureRandom", b"getAlgorithm", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/SecureRandom#getAlgorithm()>
pub fn SecureRandom::algorithm(self : SecureRandom) -> String? {
  let value = m_secure_random__algorithm.invoke_string_0(self.0)
  value
}

///|
let m_secure_random__generate_seed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/SecureRandom", b"generateSeed", b"(I)[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/SecureRandom#generateSeed(int)>
pub fn SecureRandom::generate_seed(
  self : SecureRandom,
  num_bytes : Int32,
) -> @JniRuntime.JByteArray? {
  let value = m_secure_random__generate_seed.invoke_obj_i32(self.0, num_bytes)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_secure_random__get_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/SecureRandom", b"getInstance", b"(Ljava/lang/String;)Ljava/security/SecureRandom;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/SecureRandom#getInstance(java.lang.String)>
pub fn SecureRandom::get_instance(
  algorithm : String,
) -> SecureRandom? raise @JniRuntime.JniError {
  let args = m_secure_random__get_instance.borrow_args(1)
  args.set_string(0, algorithm)
  let value = m_secure_random__get_instance.invoke_static_obj(args)
  args.drop_locals()
  m_secure_random__get_instance.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(SecureRandom::from_jobject(obj))
  }
}

///|
let m_secure_random__get_instance_provider : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/SecureRandom", b"getInstance", b"(Ljava/lang/String;Ljava/security/Provider;)Ljava/security/SecureRandom;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/SecureRandom#getInstance(java.lang.String,%20java.security.Provider)>
pub fn[T : IsProvider] SecureRandom::get_instance_provider(
  algorithm : String,
  provider : T,
) -> SecureRandom? raise @JniRuntime.JniError {
  let args = m_secure_random__get_instance_provider.borrow_args(2)
  args.set_string(0, algorithm)
  let held1 = provider.as_provider().as_jobject()
  args.set_obj(1, held1)
  let value = m_secure_random__get_instance_provider.invoke_static_obj(args)
  args.drop_locals()
  m_secure_random__get_instance_provider.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(SecureRandom::from_jobject(obj))
  }
}

///|
let m_secure_random__get_instance_secure_random_parameters : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/SecureRandom", b"getInstance", b"(Ljava/lang/String;Ljava/security/SecureRandomParameters;)Ljava/security/SecureRandom;",
  true,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/security/SecureRandom#getInstance(java.lang.String,%20java.security.SecureRandomParameters)>
pub fn[T : IsSecureRandomParameters] SecureRandom::get_instance_secure_random_parameters(
  algorithm : String,
  params : T,
) -> SecureRandom? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_secure_random__get_instance_secure_random_parameters.borrow_args(
    2,
  )
  args.set_string(0, algorithm)
  let held1 = params.as_secure_random_parameters().as_jobject()
  args.set_obj(1, held1)
  let value = m_secure_random__get_instance_secure_random_parameters.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_secure_random__get_instance_secure_random_parameters.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(SecureRandom::from_jobject(obj))
  }
}

///|
pub fn SecureRandom::get_instance_secure_random_parameters_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_secure_random__get_instance_secure_random_parameters_provider : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/SecureRandom", b"getInstance", b"(Ljava/lang/String;Ljava/security/SecureRandomParameters;Ljava/security/Provider;)Ljava/security/SecureRandom;",
  true,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/security/SecureRandom#getInstance(java.lang.String,%20java.security.SecureRandomParameters,%20java.security.Provider)>
pub fn[T1 : IsSecureRandomParameters, T2 : IsProvider] SecureRandom::get_instance_secure_random_parameters_provider(
  algorithm : String,
  params : T1,
  provider : T2,
) -> SecureRandom? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_secure_random__get_instance_secure_random_parameters_provider.borrow_args(
    3,
  )
  args.set_string(0, algorithm)
  let held1 = params.as_secure_random_parameters().as_jobject()
  args.set_obj(1, held1)
  let held2 = provider.as_provider().as_jobject()
  args.set_obj(2, held2)
  let value = m_secure_random__get_instance_secure_random_parameters_provider.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_secure_random__get_instance_secure_random_parameters_provider.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(SecureRandom::from_jobject(obj))
  }
}

///|
pub fn SecureRandom::get_instance_secure_random_parameters_provider_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_secure_random__get_instance_secure_random_parameters_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/SecureRandom", b"getInstance", b"(Ljava/lang/String;Ljava/security/SecureRandomParameters;Ljava/lang/String;)Ljava/security/SecureRandom;",
  true,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/security/SecureRandom#getInstance(java.lang.String,%20java.security.SecureRandomParameters,%20java.lang.String)>
pub fn[T : IsSecureRandomParameters] SecureRandom::get_instance_secure_random_parameters_string(
  algorithm : String,
  params : T,
  provider : String,
) -> SecureRandom? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_secure_random__get_instance_secure_random_parameters_string.borrow_args(
    3,
  )
  args.set_string(0, algorithm)
  let held1 = params.as_secure_random_parameters().as_jobject()
  args.set_obj(1, held1)
  args.set_string(2, provider)
  let value = m_secure_random__get_instance_secure_random_parameters_string.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_secure_random__get_instance_secure_random_parameters_string.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(SecureRandom::from_jobject(obj))
  }
}

///|
pub fn SecureRandom::get_instance_secure_random_parameters_string_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_secure_random__get_instance_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/SecureRandom", b"getInstance", b"(Ljava/lang/String;Ljava/lang/String;)Ljava/security/SecureRandom;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/SecureRandom#getInstance(java.lang.String,%20java.lang.String)>
pub fn SecureRandom::get_instance_string(
  algorithm : String,
  provider : String,
) -> SecureRandom? raise @JniRuntime.JniError {
  let args = m_secure_random__get_instance_string.borrow_args(2)
  args.set_string(0, algorithm)
  args.set_string(1, provider)
  let value = m_secure_random__get_instance_string.invoke_static_obj(args)
  args.drop_locals()
  m_secure_random__get_instance_string.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(SecureRandom::from_jobject(obj))
  }
}

///|
let m_secure_random__get_seed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/SecureRandom", b"getSeed", b"(I)[B", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/SecureRandom#getSeed(int)>
pub fn SecureRandom::get_seed(num_bytes : Int32) -> @JniRuntime.JByteArray? {
  let value = m_secure_random__get_seed.invoke_static_obj_i32(num_bytes)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_secure_random__instance_strong : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/SecureRandom", b"getInstanceStrong", b"()Ljava/security/SecureRandom;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/SecureRandom#getInstanceStrong()>
pub fn SecureRandom::instance_strong() -> SecureRandom? raise @JniRuntime.JniError {
  let value = m_secure_random__instance_strong.invoke_static_obj_0()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(SecureRandom::from_jobject(obj))
  }
}

///|
let m_secure_random__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/SecureRandom", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/SecureRandom#SecureRandom()>
pub fn SecureRandom::new() -> SecureRandom {
  let made = m_secure_random__new.invoke_new_0()
  match made {
    Some(obj) => SecureRandom::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SecureRandom::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_secure_random__new_array_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/SecureRandom", b"<init>", b"([B)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/SecureRandom#SecureRandom(byte[])>
pub fn SecureRandom::new_array_byte(
  seed : @JniRuntime.JByteArray,
) -> SecureRandom {
  let made = m_secure_random__new_array_byte.invoke_new_obj(seed.as_jobject())
  match made {
    Some(obj) => SecureRandom::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SecureRandom::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_secure_random__new_secure_random_spi_provider : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/SecureRandom", b"<init>", b"(Ljava/security/SecureRandomSpi;Ljava/security/Provider;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/SecureRandom#SecureRandom(java.security.SecureRandomSpi,%20java.security.Provider)>
pub fn[T0 : IsSecureRandomSpi, T1 : IsProvider] SecureRandom::new_secure_random_spi_provider(
  secure_random_spi : T0,
  provider : T1,
) -> SecureRandom {
  let args = m_secure_random__new_secure_random_spi_provider.borrow_args(2)
  let held0 = secure_random_spi.as_secure_random_spi().as_jobject()
  args.set_obj(0, held0)
  let held1 = provider.as_provider().as_jobject()
  args.set_obj(1, held1)
  let made = m_secure_random__new_secure_random_spi_provider.invoke_new(args)
  m_secure_random__new_secure_random_spi_provider.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => SecureRandom::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SecureRandom::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_secure_random__next : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/SecureRandom", b"next", b"(I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/SecureRandom#next(int)>
pub fn SecureRandom::next(self : SecureRandom, num_bits : Int32) -> Int32 {
  let value = m_secure_random__next.invoke_i32_i32(self.0, num_bits)
  value
}

///|
let m_secure_random__next_bytes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/SecureRandom", b"nextBytes", b"([B)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/SecureRandom#nextBytes(byte[])>
pub fn SecureRandom::next_bytes(
  self : SecureRandom,
  bytes : @JniRuntime.JByteArray,
) -> Unit {
  m_secure_random__next_bytes.invoke_void_obj(self.0, bytes.as_jobject())
}

///|
let m_secure_random__next_bytes_secure_random_parameters : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/SecureRandom", b"nextBytes", b"([BLjava/security/SecureRandomParameters;)V",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/security/SecureRandom#nextBytes(byte[],%20java.security.SecureRandomParameters)>
pub fn[T : IsSecureRandomParameters] SecureRandom::next_bytes_secure_random_parameters(
  self : SecureRandom,
  bytes : @JniRuntime.JByteArray,
  params : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_secure_random__next_bytes_secure_random_parameters.invoke_void_obj_obj(
    self.0,
    bytes.as_jobject(),
    params.as_secure_random_parameters().as_jobject(),
  )
}

///|
pub fn SecureRandom::next_bytes_secure_random_parameters_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_secure_random__parameters : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/SecureRandom", b"getParameters", b"()Ljava/security/SecureRandomParameters;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/security/SecureRandom#getParameters()>
pub fn SecureRandom::parameters(
  self : SecureRandom,
) -> SecureRandomParameters? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_secure_random__parameters.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(SecureRandomParameters::from_jobject(obj))
  }
}

///|
pub fn SecureRandom::parameters_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_secure_random__provider : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/SecureRandom", b"getProvider", b"()Ljava/security/Provider;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/SecureRandom#getProvider()>
pub fn SecureRandom::provider(self : SecureRandom) -> Provider? {
  let value = m_secure_random__provider.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Provider::from_jobject(obj))
  }
}

///|
let m_secure_random__reseed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/SecureRandom", b"reseed", b"()V", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/security/SecureRandom#reseed()>
pub fn SecureRandom::reseed(
  self : SecureRandom,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_secure_random__reseed.invoke_void_0(self.0)
}

///|
pub fn SecureRandom::reseed_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_secure_random__reseed_secure_random_parameters : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/SecureRandom", b"reseed", b"(Ljava/security/SecureRandomParameters;)V",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/security/SecureRandom#reseed(java.security.SecureRandomParameters)>
pub fn[T : IsSecureRandomParameters] SecureRandom::reseed_secure_random_parameters(
  self : SecureRandom,
  params : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_secure_random__reseed_secure_random_parameters.invoke_void_obj(
    self.0,
    params.as_secure_random_parameters().as_jobject(),
  )
}

///|
pub fn SecureRandom::reseed_secure_random_parameters_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_secure_random__set_seed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/SecureRandom", b"setSeed", b"([B)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/SecureRandom#setSeed(byte[])>
pub fn SecureRandom::set_seed(
  self : SecureRandom,
  seed : @JniRuntime.JByteArray,
) -> Unit {
  m_secure_random__set_seed.invoke_void_obj(self.0, seed.as_jobject())
}

///|
let m_secure_random__set_seed_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/SecureRandom", b"setSeed", b"(J)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/SecureRandom#setSeed(long)>
pub fn SecureRandom::set_seed_long(self : SecureRandom, seed : Int64) -> Unit {
  m_secure_random__set_seed_long.invoke_void_i64(self.0, seed)
}

///|
let m_secure_random__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/SecureRandom", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/SecureRandom#toString()>
pub fn SecureRandom::to_string_(self : SecureRandom) -> String? {
  let value = m_secure_random__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] SecureRandom::cast(obj : T) -> SecureRandom? {
  @JniRuntime.cast(obj.as_jobject())
}
