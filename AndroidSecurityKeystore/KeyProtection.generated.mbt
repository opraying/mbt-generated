///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyProtection>
/// java: android.security.keystore.KeyProtection
pub struct KeyProtection(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for KeyProtection with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for KeyProtection with fn from_jobject(obj) {
  KeyProtection(obj)
}

///|
pub impl @JniRuntime.JavaObject for KeyProtection with fn static_class_name() {
  Some(b"android/security/keystore/KeyProtection")
}

///|
pub impl Eq for KeyProtection with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for KeyProtection with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for KeyProtection with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend KeyProtection with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend KeyProtection with Eq::{equal, not_equal}

///|
pub extend KeyProtection with Hash::{hash_combine, hash}

///|
pub extend KeyProtection with Show::{output, to_string}

///|
pub impl @debug.Debug for KeyProtection with fn to_repr(self) {
  @debug.Repr::opaque_(
    "KeyProtection",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend KeyProtection with @debug.Debug::{to_repr}

///|
pub(open) trait IsKeyProtection {
  fn as_key_protection(Self) -> KeyProtection
}

///|
pub impl IsKeyProtection for KeyProtection with fn as_key_protection(self) {
  self
}

///|
pub extend KeyProtection with IsKeyProtection::{as_key_protection}

///|
pub impl @JavaLang.IsObject for KeyProtection with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend KeyProtection with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaSecurity.IsKeyStore_ProtectionParameter for KeyProtection with fn as_key_store_protection_parameter(
  self,
) {
  @JavaSecurity.KeyStore_ProtectionParameter::from_jobject(self.0)
}

///|
pub extend KeyProtection with @JavaSecurity.IsKeyStore_ProtectionParameter::{
  as_key_store_protection_parameter,
}

///|
let m_key_protection__block_modes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyProtection", b"getBlockModes", b"()[Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyProtection#getBlockModes()>
pub fn KeyProtection::block_modes(
  self : KeyProtection,
) -> @JniRuntime.JObjectArray[@JavaLang.JString] {
  let value = m_key_protection__block_modes.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObjectArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObjectArray::from_jobject(obj)
  }
}

///|
let m_key_protection__digests : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyProtection", b"getDigests", b"()[Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyProtection#getDigests()>
pub fn KeyProtection::digests(
  self : KeyProtection,
) -> @JniRuntime.JObjectArray[@JavaLang.JString] {
  let value = m_key_protection__digests.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObjectArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObjectArray::from_jobject(obj)
  }
}

///|
let m_key_protection__encryption_paddings : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyProtection", b"getEncryptionPaddings", b"()[Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyProtection#getEncryptionPaddings()>
pub fn KeyProtection::encryption_paddings(
  self : KeyProtection,
) -> @JniRuntime.JObjectArray[@JavaLang.JString] {
  let value = m_key_protection__encryption_paddings.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObjectArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObjectArray::from_jobject(obj)
  }
}

///|
let m_key_protection__is_digests_specified : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyProtection", b"isDigestsSpecified", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyProtection#isDigestsSpecified()>
pub fn KeyProtection::is_digests_specified(self : KeyProtection) -> Bool {
  let value = m_key_protection__is_digests_specified.invoke_bool_0(self.0)
  value
}

///|
let m_key_protection__is_invalidated_by_biometric_enrollment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyProtection", b"isInvalidatedByBiometricEnrollment",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyProtection#isInvalidatedByBiometricEnrollment()>
pub fn KeyProtection::is_invalidated_by_biometric_enrollment(
  self : KeyProtection,
) -> Bool {
  let value = m_key_protection__is_invalidated_by_biometric_enrollment.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_key_protection__is_mgf1digests_specified : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyProtection", b"isMgf1DigestsSpecified", b"()Z",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyProtection#isMgf1DigestsSpecified()>
pub fn KeyProtection::is_mgf1digests_specified(
  self : KeyProtection,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_key_protection__is_mgf1digests_specified.invoke_bool_0(self.0)
  value
}

///|
pub fn KeyProtection::is_mgf1digests_specified_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_key_protection__is_randomized_encryption_required : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyProtection", b"isRandomizedEncryptionRequired",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyProtection#isRandomizedEncryptionRequired()>
pub fn KeyProtection::is_randomized_encryption_required(
  self : KeyProtection,
) -> Bool {
  let value = m_key_protection__is_randomized_encryption_required.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_key_protection__is_unlocked_device_required : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyProtection", b"isUnlockedDeviceRequired", b"()Z",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyProtection#isUnlockedDeviceRequired()>
pub fn KeyProtection::is_unlocked_device_required(
  self : KeyProtection,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_key_protection__is_unlocked_device_required.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn KeyProtection::is_unlocked_device_required_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_key_protection__is_user_authentication_required : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyProtection", b"isUserAuthenticationRequired", b"()Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyProtection#isUserAuthenticationRequired()>
pub fn KeyProtection::is_user_authentication_required(
  self : KeyProtection,
) -> Bool {
  let value = m_key_protection__is_user_authentication_required.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_key_protection__is_user_authentication_valid_while_on_body : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyProtection", b"isUserAuthenticationValidWhileOnBody",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyProtection#isUserAuthenticationValidWhileOnBody()>
pub fn KeyProtection::is_user_authentication_valid_while_on_body(
  self : KeyProtection,
) -> Bool {
  let value = m_key_protection__is_user_authentication_valid_while_on_body.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_key_protection__is_user_confirmation_required : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyProtection", b"isUserConfirmationRequired", b"()Z",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyProtection#isUserConfirmationRequired()>
pub fn KeyProtection::is_user_confirmation_required(
  self : KeyProtection,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_key_protection__is_user_confirmation_required.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn KeyProtection::is_user_confirmation_required_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_key_protection__is_user_presence_required : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyProtection", b"isUserPresenceRequired", b"()Z",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyProtection#isUserPresenceRequired()>
pub fn KeyProtection::is_user_presence_required(
  self : KeyProtection,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_key_protection__is_user_presence_required.invoke_bool_0(self.0)
  value
}

///|
pub fn KeyProtection::is_user_presence_required_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_key_protection__key_validity_for_consumption_end : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyProtection", b"getKeyValidityForConsumptionEnd",
  b"()Ljava/util/Date;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyProtection#getKeyValidityForConsumptionEnd()>
pub fn KeyProtection::key_validity_for_consumption_end(
  self : KeyProtection,
) -> @JavaUtil.Date? {
  let value = m_key_protection__key_validity_for_consumption_end.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Date::from_jobject(obj))
  }
}

///|
let m_key_protection__key_validity_for_origination_end : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyProtection", b"getKeyValidityForOriginationEnd",
  b"()Ljava/util/Date;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyProtection#getKeyValidityForOriginationEnd()>
pub fn KeyProtection::key_validity_for_origination_end(
  self : KeyProtection,
) -> @JavaUtil.Date? {
  let value = m_key_protection__key_validity_for_origination_end.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Date::from_jobject(obj))
  }
}

///|
let m_key_protection__key_validity_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyProtection", b"getKeyValidityStart", b"()Ljava/util/Date;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyProtection#getKeyValidityStart()>
pub fn KeyProtection::key_validity_start(
  self : KeyProtection,
) -> @JavaUtil.Date? {
  let value = m_key_protection__key_validity_start.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Date::from_jobject(obj))
  }
}

///|
let m_key_protection__max_usage_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyProtection", b"getMaxUsageCount", b"()I", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyProtection#getMaxUsageCount()>
pub fn KeyProtection::max_usage_count(
  self : KeyProtection,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_key_protection__max_usage_count.invoke_i32_0(self.0)
  value
}

///|
pub fn KeyProtection::max_usage_count_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_key_protection__mgf1digests : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyProtection", b"getMgf1Digests", b"()Ljava/util/Set;",
  false,
)

///|
/// signature: ()Ljava/util/Set<Ljava/lang/String;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyProtection#getMgf1Digests()>
pub fn KeyProtection::mgf1digests(
  self : KeyProtection,
) -> @JavaUtil.Set[@JavaLang.JString] raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_key_protection__mgf1digests.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Set::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Set::from_jobject(obj)
  }
}

///|
pub fn KeyProtection::mgf1digests_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_key_protection__purposes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyProtection", b"getPurposes", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyProtection#getPurposes()>
pub fn KeyProtection::purposes(self : KeyProtection) -> Int32 {
  let value = m_key_protection__purposes.invoke_i32_0(self.0)
  value
}

///|
let m_key_protection__signature_paddings : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyProtection", b"getSignaturePaddings", b"()[Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyProtection#getSignaturePaddings()>
pub fn KeyProtection::signature_paddings(
  self : KeyProtection,
) -> @JniRuntime.JObjectArray[@JavaLang.JString] {
  let value = m_key_protection__signature_paddings.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObjectArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObjectArray::from_jobject(obj)
  }
}

///|
let m_key_protection__user_authentication_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyProtection", b"getUserAuthenticationType", b"()I",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyProtection#getUserAuthenticationType()>
pub fn KeyProtection::user_authentication_type(
  self : KeyProtection,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_key_protection__user_authentication_type.invoke_i32_0(self.0)
  value
}

///|
pub fn KeyProtection::user_authentication_type_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_key_protection__user_authentication_validity_duration_seconds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyProtection", b"getUserAuthenticationValidityDurationSeconds",
  b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyProtection#getUserAuthenticationValidityDurationSeconds()>
pub fn KeyProtection::user_authentication_validity_duration_seconds(
  self : KeyProtection,
) -> Int32 {
  let value = m_key_protection__user_authentication_validity_duration_seconds.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] KeyProtection::cast(
  obj : T,
) -> KeyProtection? {
  @JniRuntime.cast(obj.as_jobject())
}
