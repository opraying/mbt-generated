///|
/// Docs: <https://developer.android.com/reference/java/security/SecureRandomSpi>
/// java: java.security.SecureRandomSpi
pub struct SecureRandomSpi(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SecureRandomSpi with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SecureRandomSpi with fn from_jobject(obj) {
  SecureRandomSpi(obj)
}

///|
pub impl @JniRuntime.JavaObject for SecureRandomSpi with fn static_class_name() {
  Some(b"java/security/SecureRandomSpi")
}

///|
pub impl Eq for SecureRandomSpi with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SecureRandomSpi with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SecureRandomSpi with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SecureRandomSpi with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SecureRandomSpi with Eq::{equal, not_equal}

///|
pub extend SecureRandomSpi with Hash::{hash_combine, hash}

///|
pub extend SecureRandomSpi with Show::{output, to_string}

///|
pub impl @debug.Debug for SecureRandomSpi with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SecureRandomSpi",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SecureRandomSpi with @debug.Debug::{to_repr}

///|
pub(open) trait IsSecureRandomSpi {
  fn as_secure_random_spi(Self) -> SecureRandomSpi
}

///|
pub impl IsSecureRandomSpi for SecureRandomSpi with fn as_secure_random_spi(
  self,
) {
  self
}

///|
pub extend SecureRandomSpi with IsSecureRandomSpi::{as_secure_random_spi}

///|
pub fn SecureRandomSpi::as_serializable(
  self : SecureRandomSpi,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn SecureRandomSpi::as_object(
  self : SecureRandomSpi,
) -> @JniRuntime.JObject {
  self.0
}

///|
let m_secure_random_spi__engine_generate_seed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/SecureRandomSpi", b"engineGenerateSeed", b"(I)[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/SecureRandomSpi#engineGenerateSeed(int)>
pub fn SecureRandomSpi::engine_generate_seed(
  self : SecureRandomSpi,
  arg0 : Int32,
) -> @JniRuntime.JByteArray? {
  let value = m_secure_random_spi__engine_generate_seed.invoke_obj_i32(
    self.0,
    arg0,
  )
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_secure_random_spi__engine_get_parameters : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/SecureRandomSpi", b"engineGetParameters", b"()Ljava/security/SecureRandomParameters;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/security/SecureRandomSpi#engineGetParameters()>
pub fn SecureRandomSpi::engine_get_parameters(
  self : SecureRandomSpi,
) -> SecureRandomParameters? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_secure_random_spi__engine_get_parameters.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(SecureRandomParameters::from_jobject(obj))
  }
}

///|
pub fn SecureRandomSpi::engine_get_parameters_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_secure_random_spi__engine_next_bytes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/SecureRandomSpi", b"engineNextBytes", b"([B)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/SecureRandomSpi#engineNextBytes(byte[])>
pub fn SecureRandomSpi::engine_next_bytes(
  self : SecureRandomSpi,
  arg0 : @JniRuntime.JByteArray,
) -> Unit {
  m_secure_random_spi__engine_next_bytes.invoke_void_obj(
    self.0,
    arg0.as_jobject(),
  )
}

///|
let m_secure_random_spi__engine_next_bytes_secure_random_parameters : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/SecureRandomSpi", b"engineNextBytes", b"([BLjava/security/SecureRandomParameters;)V",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/security/SecureRandomSpi#engineNextBytes(byte[],%20java.security.SecureRandomParameters)>
pub fn[T : IsSecureRandomParameters] SecureRandomSpi::engine_next_bytes_secure_random_parameters(
  self : SecureRandomSpi,
  bytes : @JniRuntime.JByteArray,
  params : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_secure_random_spi__engine_next_bytes_secure_random_parameters.invoke_void_obj_obj(
    self.0,
    bytes.as_jobject(),
    params.as_secure_random_parameters().as_jobject(),
  )
}

///|
pub fn SecureRandomSpi::engine_next_bytes_secure_random_parameters_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_secure_random_spi__engine_reseed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/SecureRandomSpi", b"engineReseed", b"(Ljava/security/SecureRandomParameters;)V",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/security/SecureRandomSpi#engineReseed(java.security.SecureRandomParameters)>
pub fn[T : IsSecureRandomParameters] SecureRandomSpi::engine_reseed(
  self : SecureRandomSpi,
  params : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_secure_random_spi__engine_reseed.invoke_void_obj(
    self.0,
    params.as_secure_random_parameters().as_jobject(),
  )
}

///|
pub fn SecureRandomSpi::engine_reseed_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_secure_random_spi__engine_set_seed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/SecureRandomSpi", b"engineSetSeed", b"([B)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/SecureRandomSpi#engineSetSeed(byte[])>
pub fn SecureRandomSpi::engine_set_seed(
  self : SecureRandomSpi,
  arg0 : @JniRuntime.JByteArray,
) -> Unit {
  m_secure_random_spi__engine_set_seed.invoke_void_obj(
    self.0,
    arg0.as_jobject(),
  )
}

///|
let m_secure_random_spi__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/SecureRandomSpi", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/SecureRandomSpi#SecureRandomSpi()>
pub fn SecureRandomSpi::new() -> SecureRandomSpi {
  let made = m_secure_random_spi__new.invoke_new_0()
  match made {
    Some(obj) => SecureRandomSpi::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SecureRandomSpi::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_secure_random_spi__new_secure_random_parameters : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/SecureRandomSpi", b"<init>", b"(Ljava/security/SecureRandomParameters;)V",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/security/SecureRandomSpi#SecureRandomSpi(java.security.SecureRandomParameters)>
pub fn[T : IsSecureRandomParameters] SecureRandomSpi::new_secure_random_parameters(
  params : T,
) -> SecureRandomSpi raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let made = m_secure_random_spi__new_secure_random_parameters.invoke_new_obj(
    params.as_secure_random_parameters().as_jobject(),
  )
  match made {
    Some(obj) => SecureRandomSpi::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SecureRandomSpi::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn SecureRandomSpi::new_secure_random_parameters_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_secure_random_spi__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/SecureRandomSpi", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/SecureRandomSpi#toString()>
pub fn SecureRandomSpi::to_string_(self : SecureRandomSpi) -> String? {
  let value = m_secure_random_spi__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] SecureRandomSpi::cast(
  obj : T,
) -> SecureRandomSpi? {
  @JniRuntime.cast(obj.as_jobject())
}
