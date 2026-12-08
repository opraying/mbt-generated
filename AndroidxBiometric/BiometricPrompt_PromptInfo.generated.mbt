///|
/// A set of configurable options for how the `BiometricPrompt` should appear and behave.
/// Docs: <https://developer.android.com/reference/androidx/biometric/BiometricPrompt.PromptInfo>
/// java: androidx.biometric.BiometricPrompt$PromptInfo
pub struct BiometricPrompt_PromptInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BiometricPrompt_PromptInfo with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BiometricPrompt_PromptInfo with fn from_jobject(
  obj,
) {
  BiometricPrompt_PromptInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for BiometricPrompt_PromptInfo with fn static_class_name() {
  Some(b"androidx/biometric/BiometricPrompt$PromptInfo")
}

///|
pub impl Eq for BiometricPrompt_PromptInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BiometricPrompt_PromptInfo with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BiometricPrompt_PromptInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BiometricPrompt_PromptInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BiometricPrompt_PromptInfo with Eq::{equal, not_equal}

///|
pub extend BiometricPrompt_PromptInfo with Hash::{hash_combine, hash}

///|
pub extend BiometricPrompt_PromptInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for BiometricPrompt_PromptInfo with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BiometricPrompt_PromptInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BiometricPrompt_PromptInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsBiometricPrompt_PromptInfo {
  fn as_biometric_prompt_prompt_info(Self) -> BiometricPrompt_PromptInfo
}

///|
pub impl IsBiometricPrompt_PromptInfo for BiometricPrompt_PromptInfo with fn as_biometric_prompt_prompt_info(
  self,
) {
  self
}

///|
pub extend BiometricPrompt_PromptInfo with IsBiometricPrompt_PromptInfo::{
  as_biometric_prompt_prompt_info,
}

///|
pub impl @JavaLang.IsObject for BiometricPrompt_PromptInfo with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BiometricPrompt_PromptInfo with @JavaLang.IsObject::{as_object}

///|
let m_biometric_prompt_prompt_info__allowed_authenticators : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/biometric/BiometricPrompt$PromptInfo", b"getAllowedAuthenticators",
  b"()I", false,
)

///|
/// Gets the type(s) of authenticators that may be invoked by the prompt.
/// Docs: <https://developer.android.com/reference/androidx/biometric/BiometricPrompt.PromptInfo#getAllowedAuthenticators()>
pub fn BiometricPrompt_PromptInfo::allowed_authenticators(
  self : BiometricPrompt_PromptInfo,
) -> Int32 {
  let value = m_biometric_prompt_prompt_info__allowed_authenticators.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_biometric_prompt_prompt_info__description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/biometric/BiometricPrompt$PromptInfo", b"getDescription", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Gets the description for the prompt.
/// Docs: <https://developer.android.com/reference/androidx/biometric/BiometricPrompt.PromptInfo#getDescription()>
pub fn BiometricPrompt_PromptInfo::description(
  self : BiometricPrompt_PromptInfo,
) -> @JavaLang.CharSequence? {
  let value = m_biometric_prompt_prompt_info__description.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_biometric_prompt_prompt_info__is_confirmation_required : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/biometric/BiometricPrompt$PromptInfo", b"isConfirmationRequired", b"()Z",
  false,
)

///|
/// Checks if the confirmation required option is enabled for the prompt.
/// Docs: <https://developer.android.com/reference/androidx/biometric/BiometricPrompt.PromptInfo#isConfirmationRequired()>
pub fn BiometricPrompt_PromptInfo::is_confirmation_required(
  self : BiometricPrompt_PromptInfo,
) -> Bool {
  let value = m_biometric_prompt_prompt_info__is_confirmation_required.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_biometric_prompt_prompt_info__is_device_credential_allowed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/biometric/BiometricPrompt$PromptInfo", b"isDeviceCredentialAllowed",
  b"()Z", false,
)

///|
/// Checks if the device credential allowed option is enabled for the prompt.
/// Docs: <https://developer.android.com/reference/androidx/biometric/BiometricPrompt.PromptInfo#isDeviceCredentialAllowed()>
pub fn BiometricPrompt_PromptInfo::is_device_credential_allowed(
  self : BiometricPrompt_PromptInfo,
) -> Bool {
  let value = m_biometric_prompt_prompt_info__is_device_credential_allowed.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_biometric_prompt_prompt_info__negative_button_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/biometric/BiometricPrompt$PromptInfo", b"getNegativeButtonText", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Gets the text for the negative button on the prompt.
/// Docs: <https://developer.android.com/reference/androidx/biometric/BiometricPrompt.PromptInfo#getNegativeButtonText()>
pub fn BiometricPrompt_PromptInfo::negative_button_text(
  self : BiometricPrompt_PromptInfo,
) -> @JavaLang.CharSequence {
  let value = m_biometric_prompt_prompt_info__negative_button_text.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaLang.CharSequence::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaLang.CharSequence::from_jobject(obj)
  }
}

///|
let m_biometric_prompt_prompt_info__subtitle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/biometric/BiometricPrompt$PromptInfo", b"getSubtitle", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Gets the subtitle for the prompt.
/// Docs: <https://developer.android.com/reference/androidx/biometric/BiometricPrompt.PromptInfo#getSubtitle()>
pub fn BiometricPrompt_PromptInfo::subtitle(
  self : BiometricPrompt_PromptInfo,
) -> @JavaLang.CharSequence? {
  let value = m_biometric_prompt_prompt_info__subtitle.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_biometric_prompt_prompt_info__title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/biometric/BiometricPrompt$PromptInfo", b"getTitle", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Gets the title for the prompt.
/// Docs: <https://developer.android.com/reference/androidx/biometric/BiometricPrompt.PromptInfo#getTitle()>
pub fn BiometricPrompt_PromptInfo::title(
  self : BiometricPrompt_PromptInfo,
) -> @JavaLang.CharSequence {
  let value = m_biometric_prompt_prompt_info__title.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaLang.CharSequence::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaLang.CharSequence::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] BiometricPrompt_PromptInfo::cast(
  obj : T,
) -> BiometricPrompt_PromptInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
