///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/security/DrbgParameters.NextBytes>
/// java: java.security.DrbgParameters$NextBytes
pub struct DrbgParameters_NextBytes(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DrbgParameters_NextBytes with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DrbgParameters_NextBytes with fn from_jobject(
  obj,
) {
  DrbgParameters_NextBytes(obj)
}

///|
pub impl @JniRuntime.JavaObject for DrbgParameters_NextBytes with fn static_class_name() {
  Some(b"java/security/DrbgParameters$NextBytes")
}

///|
pub impl Eq for DrbgParameters_NextBytes with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DrbgParameters_NextBytes with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DrbgParameters_NextBytes with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DrbgParameters_NextBytes with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DrbgParameters_NextBytes with Eq::{equal, not_equal}

///|
pub extend DrbgParameters_NextBytes with Hash::{hash_combine, hash}

///|
pub extend DrbgParameters_NextBytes with Show::{output, to_string}

///|
pub impl @debug.Debug for DrbgParameters_NextBytes with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DrbgParameters_NextBytes",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DrbgParameters_NextBytes with @debug.Debug::{to_repr}

///|
pub(open) trait IsDrbgParameters_NextBytes {
  fn as_drbg_parameters_next_bytes(Self) -> DrbgParameters_NextBytes
}

///|
pub impl IsDrbgParameters_NextBytes for DrbgParameters_NextBytes with fn as_drbg_parameters_next_bytes(
  self,
) {
  self
}

///|
pub extend DrbgParameters_NextBytes with IsDrbgParameters_NextBytes::{
  as_drbg_parameters_next_bytes,
}

///|
pub fn DrbgParameters_NextBytes::as_object(
  self : DrbgParameters_NextBytes,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl IsSecureRandomParameters for DrbgParameters_NextBytes with fn as_secure_random_parameters(
  self,
) {
  SecureRandomParameters::from_jobject(self.0)
}

///|
pub extend DrbgParameters_NextBytes with IsSecureRandomParameters::{
  as_secure_random_parameters,
}

///|
let m_drbg_parameters_next_bytes__additional_input : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/DrbgParameters$NextBytes", b"getAdditionalInput", b"()[B", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/security/DrbgParameters.NextBytes#getAdditionalInput()>
pub fn DrbgParameters_NextBytes::additional_input(
  self : DrbgParameters_NextBytes,
) -> @JniRuntime.JByteArray? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_drbg_parameters_next_bytes__additional_input.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
pub fn DrbgParameters_NextBytes::additional_input_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_drbg_parameters_next_bytes__prediction_resistance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/DrbgParameters$NextBytes", b"getPredictionResistance", b"()Z",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/security/DrbgParameters.NextBytes#getPredictionResistance()>
pub fn DrbgParameters_NextBytes::prediction_resistance(
  self : DrbgParameters_NextBytes,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_drbg_parameters_next_bytes__prediction_resistance.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn DrbgParameters_NextBytes::prediction_resistance_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_drbg_parameters_next_bytes__strength : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/DrbgParameters$NextBytes", b"getStrength", b"()I", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/security/DrbgParameters.NextBytes#getStrength()>
pub fn DrbgParameters_NextBytes::strength(
  self : DrbgParameters_NextBytes,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_drbg_parameters_next_bytes__strength.invoke_i32_0(self.0)
  value
}

///|
pub fn DrbgParameters_NextBytes::strength_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
pub fn[T : @JniRuntime.JavaObject] DrbgParameters_NextBytes::cast(
  obj : T,
) -> DrbgParameters_NextBytes? {
  @JniRuntime.cast(obj.as_jobject())
}
