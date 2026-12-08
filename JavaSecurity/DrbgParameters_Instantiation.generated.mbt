///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/security/DrbgParameters.Instantiation>
/// java: java.security.DrbgParameters$Instantiation
pub struct DrbgParameters_Instantiation(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DrbgParameters_Instantiation with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DrbgParameters_Instantiation with fn from_jobject(
  obj,
) {
  DrbgParameters_Instantiation(obj)
}

///|
pub impl @JniRuntime.JavaObject for DrbgParameters_Instantiation with fn static_class_name() {
  Some(b"java/security/DrbgParameters$Instantiation")
}

///|
pub impl Eq for DrbgParameters_Instantiation with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DrbgParameters_Instantiation with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DrbgParameters_Instantiation with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DrbgParameters_Instantiation with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DrbgParameters_Instantiation with Eq::{equal, not_equal}

///|
pub extend DrbgParameters_Instantiation with Hash::{hash_combine, hash}

///|
pub extend DrbgParameters_Instantiation with Show::{output, to_string}

///|
pub impl @debug.Debug for DrbgParameters_Instantiation with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DrbgParameters_Instantiation",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DrbgParameters_Instantiation with @debug.Debug::{to_repr}

///|
pub(open) trait IsDrbgParameters_Instantiation {
  fn as_drbg_parameters_instantiation(Self) -> DrbgParameters_Instantiation
}

///|
pub impl IsDrbgParameters_Instantiation for DrbgParameters_Instantiation with fn as_drbg_parameters_instantiation(
  self,
) {
  self
}

///|
pub extend DrbgParameters_Instantiation with IsDrbgParameters_Instantiation::{
  as_drbg_parameters_instantiation,
}

///|
pub fn DrbgParameters_Instantiation::as_object(
  self : DrbgParameters_Instantiation,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl IsSecureRandomParameters for DrbgParameters_Instantiation with fn as_secure_random_parameters(
  self,
) {
  SecureRandomParameters::from_jobject(self.0)
}

///|
pub extend DrbgParameters_Instantiation with IsSecureRandomParameters::{
  as_secure_random_parameters,
}

///|
let m_drbg_parameters_instantiation__capability : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/DrbgParameters$Instantiation", b"getCapability", b"()Ljava/security/DrbgParameters$Capability;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/security/DrbgParameters.Instantiation#getCapability()>
pub fn DrbgParameters_Instantiation::capability(
  self : DrbgParameters_Instantiation,
) -> DrbgParameters_Capability? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_drbg_parameters_instantiation__capability.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(DrbgParameters_Capability::from_jobject(obj))
  }
}

///|
pub fn DrbgParameters_Instantiation::capability_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_drbg_parameters_instantiation__personalization_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/DrbgParameters$Instantiation", b"getPersonalizationString", b"()[B",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/security/DrbgParameters.Instantiation#getPersonalizationString()>
pub fn DrbgParameters_Instantiation::personalization_string(
  self : DrbgParameters_Instantiation,
) -> @JniRuntime.JByteArray? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_drbg_parameters_instantiation__personalization_string.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
pub fn DrbgParameters_Instantiation::personalization_string_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_drbg_parameters_instantiation__strength : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/DrbgParameters$Instantiation", b"getStrength", b"()I", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/security/DrbgParameters.Instantiation#getStrength()>
pub fn DrbgParameters_Instantiation::strength(
  self : DrbgParameters_Instantiation,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_drbg_parameters_instantiation__strength.invoke_i32_0(self.0)
  value
}

///|
pub fn DrbgParameters_Instantiation::strength_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_drbg_parameters_instantiation__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/DrbgParameters$Instantiation", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/security/DrbgParameters.Instantiation#toString()>
pub fn DrbgParameters_Instantiation::to_string_(
  self : DrbgParameters_Instantiation,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_drbg_parameters_instantiation__to_string_.invoke_string_0(
    self.0,
  )
  value
}

///|
pub fn DrbgParameters_Instantiation::to_string__available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
pub fn[T : @JniRuntime.JavaObject] DrbgParameters_Instantiation::cast(
  obj : T,
) -> DrbgParameters_Instantiation? {
  @JniRuntime.cast(obj.as_jobject())
}
