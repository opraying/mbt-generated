///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/security/DrbgParameters.Reseed>
/// java: java.security.DrbgParameters$Reseed
pub struct DrbgParameters_Reseed(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DrbgParameters_Reseed with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DrbgParameters_Reseed with fn from_jobject(
  obj,
) {
  DrbgParameters_Reseed(obj)
}

///|
pub impl @JniRuntime.JavaObject for DrbgParameters_Reseed with fn static_class_name() {
  Some(b"java/security/DrbgParameters$Reseed")
}

///|
pub impl Eq for DrbgParameters_Reseed with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DrbgParameters_Reseed with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DrbgParameters_Reseed with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DrbgParameters_Reseed with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DrbgParameters_Reseed with Eq::{equal, not_equal}

///|
pub extend DrbgParameters_Reseed with Hash::{hash_combine, hash}

///|
pub extend DrbgParameters_Reseed with Show::{output, to_string}

///|
pub impl @debug.Debug for DrbgParameters_Reseed with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DrbgParameters_Reseed",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DrbgParameters_Reseed with @debug.Debug::{to_repr}

///|
pub(open) trait IsDrbgParameters_Reseed {
  fn as_drbg_parameters_reseed(Self) -> DrbgParameters_Reseed
}

///|
pub impl IsDrbgParameters_Reseed for DrbgParameters_Reseed with fn as_drbg_parameters_reseed(
  self,
) {
  self
}

///|
pub extend DrbgParameters_Reseed with IsDrbgParameters_Reseed::{
  as_drbg_parameters_reseed,
}

///|
pub fn DrbgParameters_Reseed::as_object(
  self : DrbgParameters_Reseed,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl IsSecureRandomParameters for DrbgParameters_Reseed with fn as_secure_random_parameters(
  self,
) {
  SecureRandomParameters::from_jobject(self.0)
}

///|
pub extend DrbgParameters_Reseed with IsSecureRandomParameters::{
  as_secure_random_parameters,
}

///|
let m_drbg_parameters_reseed__additional_input : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/DrbgParameters$Reseed", b"getAdditionalInput", b"()[B", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/security/DrbgParameters.Reseed#getAdditionalInput()>
pub fn DrbgParameters_Reseed::additional_input(
  self : DrbgParameters_Reseed,
) -> @JniRuntime.JByteArray? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_drbg_parameters_reseed__additional_input.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
pub fn DrbgParameters_Reseed::additional_input_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_drbg_parameters_reseed__prediction_resistance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/DrbgParameters$Reseed", b"getPredictionResistance", b"()Z", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/security/DrbgParameters.Reseed#getPredictionResistance()>
pub fn DrbgParameters_Reseed::prediction_resistance(
  self : DrbgParameters_Reseed,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_drbg_parameters_reseed__prediction_resistance.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn DrbgParameters_Reseed::prediction_resistance_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
pub fn[T : @JniRuntime.JavaObject] DrbgParameters_Reseed::cast(
  obj : T,
) -> DrbgParameters_Reseed? {
  @JniRuntime.cast(obj.as_jobject())
}
