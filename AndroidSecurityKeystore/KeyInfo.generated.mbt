///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyInfo>
/// java: android.security.keystore.KeyInfo
pub struct KeyInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for KeyInfo with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for KeyInfo with fn from_jobject(obj) {
  KeyInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for KeyInfo with fn static_class_name() {
  Some(b"android/security/keystore/KeyInfo")
}

///|
pub impl Eq for KeyInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for KeyInfo with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for KeyInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend KeyInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend KeyInfo with Eq::{equal, not_equal}

///|
pub extend KeyInfo with Hash::{hash_combine, hash}

///|
pub extend KeyInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for KeyInfo with fn to_repr(self) {
  @debug.Repr::opaque_("KeyInfo", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend KeyInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsKeyInfo {
  fn as_key_info(Self) -> KeyInfo
}

///|
pub impl IsKeyInfo for KeyInfo with fn as_key_info(self) {
  self
}

///|
pub extend KeyInfo with IsKeyInfo::{as_key_info}

///|
pub impl @JavaLang.IsObject for KeyInfo with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend KeyInfo with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaSecuritySpec.IsKeySpec for KeyInfo with fn as_key_spec(self) {
  @JavaSecuritySpec.KeySpec::from_jobject(self.0)
}

///|
pub extend KeyInfo with @JavaSecuritySpec.IsKeySpec::{as_key_spec}

///|
let m_key_info__block_modes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyInfo", b"getBlockModes", b"()[Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyInfo#getBlockModes()>
pub fn KeyInfo::block_modes(
  self : KeyInfo,
) -> @JniRuntime.JObjectArray[@JavaLang.JString] {
  let value = m_key_info__block_modes.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObjectArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObjectArray::from_jobject(obj)
  }
}

///|
let m_key_info__digests : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyInfo", b"getDigests", b"()[Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyInfo#getDigests()>
pub fn KeyInfo::digests(
  self : KeyInfo,
) -> @JniRuntime.JObjectArray[@JavaLang.JString] {
  let value = m_key_info__digests.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObjectArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObjectArray::from_jobject(obj)
  }
}

///|
let m_key_info__encryption_paddings : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyInfo", b"getEncryptionPaddings", b"()[Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyInfo#getEncryptionPaddings()>
pub fn KeyInfo::encryption_paddings(
  self : KeyInfo,
) -> @JniRuntime.JObjectArray[@JavaLang.JString] {
  let value = m_key_info__encryption_paddings.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObjectArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObjectArray::from_jobject(obj)
  }
}

///|
let m_key_info__is_inside_secure_hardware : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyInfo", b"isInsideSecureHardware", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyInfo#isInsideSecureHardware()>
pub fn KeyInfo::is_inside_secure_hardware(self : KeyInfo) -> Bool {
  let value = m_key_info__is_inside_secure_hardware.invoke_bool_0(self.0)
  value
}

///|
let m_key_info__is_invalidated_by_biometric_enrollment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyInfo", b"isInvalidatedByBiometricEnrollment", b"()Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyInfo#isInvalidatedByBiometricEnrollment()>
pub fn KeyInfo::is_invalidated_by_biometric_enrollment(self : KeyInfo) -> Bool {
  let value = m_key_info__is_invalidated_by_biometric_enrollment.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_key_info__is_trusted_user_presence_required : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyInfo", b"isTrustedUserPresenceRequired", b"()Z",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyInfo#isTrustedUserPresenceRequired()>
pub fn KeyInfo::is_trusted_user_presence_required(
  self : KeyInfo,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_key_info__is_trusted_user_presence_required.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn KeyInfo::is_trusted_user_presence_required_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_key_info__is_user_authentication_required : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyInfo", b"isUserAuthenticationRequired", b"()Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyInfo#isUserAuthenticationRequired()>
pub fn KeyInfo::is_user_authentication_required(self : KeyInfo) -> Bool {
  let value = m_key_info__is_user_authentication_required.invoke_bool_0(self.0)
  value
}

///|
let m_key_info__is_user_authentication_requirement_enforced_by_secure_hardware : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyInfo", b"isUserAuthenticationRequirementEnforcedBySecureHardware",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyInfo#isUserAuthenticationRequirementEnforcedBySecureHardware()>
pub fn KeyInfo::is_user_authentication_requirement_enforced_by_secure_hardware(
  self : KeyInfo,
) -> Bool {
  let value = m_key_info__is_user_authentication_requirement_enforced_by_secure_hardware.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_key_info__is_user_authentication_valid_while_on_body : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyInfo", b"isUserAuthenticationValidWhileOnBody",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyInfo#isUserAuthenticationValidWhileOnBody()>
pub fn KeyInfo::is_user_authentication_valid_while_on_body(
  self : KeyInfo,
) -> Bool {
  let value = m_key_info__is_user_authentication_valid_while_on_body.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_key_info__is_user_confirmation_required : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyInfo", b"isUserConfirmationRequired", b"()Z", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyInfo#isUserConfirmationRequired()>
pub fn KeyInfo::is_user_confirmation_required(
  self : KeyInfo,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_key_info__is_user_confirmation_required.invoke_bool_0(self.0)
  value
}

///|
pub fn KeyInfo::is_user_confirmation_required_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_key_info__key_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyInfo", b"getKeySize", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyInfo#getKeySize()>
pub fn KeyInfo::key_size(self : KeyInfo) -> Int32 {
  let value = m_key_info__key_size.invoke_i32_0(self.0)
  value
}

///|
let m_key_info__key_validity_for_consumption_end : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyInfo", b"getKeyValidityForConsumptionEnd", b"()Ljava/util/Date;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyInfo#getKeyValidityForConsumptionEnd()>
pub fn KeyInfo::key_validity_for_consumption_end(
  self : KeyInfo,
) -> @JavaUtil.Date? {
  let value = m_key_info__key_validity_for_consumption_end.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Date::from_jobject(obj))
  }
}

///|
let m_key_info__key_validity_for_origination_end : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyInfo", b"getKeyValidityForOriginationEnd", b"()Ljava/util/Date;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyInfo#getKeyValidityForOriginationEnd()>
pub fn KeyInfo::key_validity_for_origination_end(
  self : KeyInfo,
) -> @JavaUtil.Date? {
  let value = m_key_info__key_validity_for_origination_end.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Date::from_jobject(obj))
  }
}

///|
let m_key_info__key_validity_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyInfo", b"getKeyValidityStart", b"()Ljava/util/Date;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyInfo#getKeyValidityStart()>
pub fn KeyInfo::key_validity_start(self : KeyInfo) -> @JavaUtil.Date? {
  let value = m_key_info__key_validity_start.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Date::from_jobject(obj))
  }
}

///|
let m_key_info__keystore_alias : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyInfo", b"getKeystoreAlias", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyInfo#getKeystoreAlias()>
pub fn KeyInfo::keystore_alias(self : KeyInfo) -> String? {
  let value = m_key_info__keystore_alias.invoke_string_0(self.0)
  value
}

///|
let m_key_info__origin : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyInfo", b"getOrigin", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyInfo#getOrigin()>
pub fn KeyInfo::origin(self : KeyInfo) -> Int32 {
  let value = m_key_info__origin.invoke_i32_0(self.0)
  value
}

///|
let m_key_info__purposes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyInfo", b"getPurposes", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyInfo#getPurposes()>
pub fn KeyInfo::purposes(self : KeyInfo) -> Int32 {
  let value = m_key_info__purposes.invoke_i32_0(self.0)
  value
}

///|
let m_key_info__remaining_usage_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyInfo", b"getRemainingUsageCount", b"()I", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyInfo#getRemainingUsageCount()>
pub fn KeyInfo::remaining_usage_count(
  self : KeyInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_key_info__remaining_usage_count.invoke_i32_0(self.0)
  value
}

///|
pub fn KeyInfo::remaining_usage_count_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_key_info__security_level : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyInfo", b"getSecurityLevel", b"()I", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyInfo#getSecurityLevel()>
pub fn KeyInfo::security_level(
  self : KeyInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_key_info__security_level.invoke_i32_0(self.0)
  value
}

///|
pub fn KeyInfo::security_level_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_key_info__signature_paddings : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyInfo", b"getSignaturePaddings", b"()[Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyInfo#getSignaturePaddings()>
pub fn KeyInfo::signature_paddings(
  self : KeyInfo,
) -> @JniRuntime.JObjectArray[@JavaLang.JString] {
  let value = m_key_info__signature_paddings.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObjectArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObjectArray::from_jobject(obj)
  }
}

///|
let m_key_info__user_authentication_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyInfo", b"getUserAuthenticationType", b"()I", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyInfo#getUserAuthenticationType()>
pub fn KeyInfo::user_authentication_type(
  self : KeyInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_key_info__user_authentication_type.invoke_i32_0(self.0)
  value
}

///|
pub fn KeyInfo::user_authentication_type_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_key_info__user_authentication_validity_duration_seconds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyInfo", b"getUserAuthenticationValidityDurationSeconds",
  b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyInfo#getUserAuthenticationValidityDurationSeconds()>
pub fn KeyInfo::user_authentication_validity_duration_seconds(
  self : KeyInfo,
) -> Int32 {
  let value = m_key_info__user_authentication_validity_duration_seconds.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] KeyInfo::cast(obj : T) -> KeyInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
