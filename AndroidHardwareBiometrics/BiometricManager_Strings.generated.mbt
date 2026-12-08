///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/BiometricManager.Strings>
/// java: android.hardware.biometrics.BiometricManager$Strings
pub struct BiometricManager_Strings(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BiometricManager_Strings with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BiometricManager_Strings with fn from_jobject(
  obj,
) {
  BiometricManager_Strings(obj)
}

///|
pub impl @JniRuntime.JavaObject for BiometricManager_Strings with fn static_class_name() {
  Some(b"android/hardware/biometrics/BiometricManager$Strings")
}

///|
pub impl Eq for BiometricManager_Strings with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BiometricManager_Strings with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BiometricManager_Strings with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BiometricManager_Strings with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BiometricManager_Strings with Eq::{equal, not_equal}

///|
pub extend BiometricManager_Strings with Hash::{hash_combine, hash}

///|
pub extend BiometricManager_Strings with Show::{output, to_string}

///|
pub impl @debug.Debug for BiometricManager_Strings with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BiometricManager_Strings",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BiometricManager_Strings with @debug.Debug::{to_repr}

///|
pub(open) trait IsBiometricManager_Strings {
  fn as_biometric_manager_strings(Self) -> BiometricManager_Strings
}

///|
pub impl IsBiometricManager_Strings for BiometricManager_Strings with fn as_biometric_manager_strings(
  self,
) {
  self
}

///|
pub extend BiometricManager_Strings with IsBiometricManager_Strings::{
  as_biometric_manager_strings,
}

///|
pub impl @JavaLang.IsObject for BiometricManager_Strings with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BiometricManager_Strings with @JavaLang.IsObject::{as_object}

///|
let m_biometric_manager_strings__button_label : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/biometrics/BiometricManager$Strings", b"getButtonLabel", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/BiometricManager.Strings#getButtonLabel()>
pub fn BiometricManager_Strings::button_label(
  self : BiometricManager_Strings,
) -> @JavaLang.CharSequence? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_biometric_manager_strings__button_label.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
pub fn BiometricManager_Strings::button_label_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_biometric_manager_strings__prompt_message : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/biometrics/BiometricManager$Strings", b"getPromptMessage", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/BiometricManager.Strings#getPromptMessage()>
pub fn BiometricManager_Strings::prompt_message(
  self : BiometricManager_Strings,
) -> @JavaLang.CharSequence? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_biometric_manager_strings__prompt_message.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
pub fn BiometricManager_Strings::prompt_message_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_biometric_manager_strings__setting_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/biometrics/BiometricManager$Strings", b"getSettingName", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/BiometricManager.Strings#getSettingName()>
pub fn BiometricManager_Strings::setting_name(
  self : BiometricManager_Strings,
) -> @JavaLang.CharSequence? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_biometric_manager_strings__setting_name.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
pub fn BiometricManager_Strings::setting_name_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
pub fn[T : @JniRuntime.JavaObject] BiometricManager_Strings::cast(
  obj : T,
) -> BiometricManager_Strings? {
  @JniRuntime.cast(obj.as_jobject())
}
