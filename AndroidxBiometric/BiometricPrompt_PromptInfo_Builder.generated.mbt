///|
/// A builder used to set individual options for the `PromptInfo` class.
/// Docs: <https://developer.android.com/reference/androidx/biometric/BiometricPrompt.PromptInfo.Builder>
/// java: androidx.biometric.BiometricPrompt$PromptInfo$Builder
pub struct BiometricPrompt_PromptInfo_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BiometricPrompt_PromptInfo_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BiometricPrompt_PromptInfo_Builder with fn from_jobject(
  obj,
) {
  BiometricPrompt_PromptInfo_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for BiometricPrompt_PromptInfo_Builder with fn static_class_name() {
  Some(b"androidx/biometric/BiometricPrompt$PromptInfo$Builder")
}

///|
pub impl Eq for BiometricPrompt_PromptInfo_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BiometricPrompt_PromptInfo_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BiometricPrompt_PromptInfo_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BiometricPrompt_PromptInfo_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BiometricPrompt_PromptInfo_Builder with Eq::{equal, not_equal}

///|
pub extend BiometricPrompt_PromptInfo_Builder with Hash::{hash_combine, hash}

///|
pub extend BiometricPrompt_PromptInfo_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for BiometricPrompt_PromptInfo_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "BiometricPrompt_PromptInfo_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BiometricPrompt_PromptInfo_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsBiometricPrompt_PromptInfo_Builder {
  fn as_biometric_prompt_prompt_info_builder(Self) -> BiometricPrompt_PromptInfo_Builder
}

///|
pub impl IsBiometricPrompt_PromptInfo_Builder for BiometricPrompt_PromptInfo_Builder with fn as_biometric_prompt_prompt_info_builder(
  self,
) {
  self
}

///|
pub extend BiometricPrompt_PromptInfo_Builder with IsBiometricPrompt_PromptInfo_Builder::{
  as_biometric_prompt_prompt_info_builder,
}

///|
pub impl @JavaLang.IsObject for BiometricPrompt_PromptInfo_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BiometricPrompt_PromptInfo_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_biometric_prompt_prompt_info_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/biometric/BiometricPrompt$PromptInfo$Builder", b"build", b"()Landroidx/biometric/BiometricPrompt$PromptInfo;",
  false,
)

///|
/// Creates a `PromptInfo` object with the specified options.
/// Docs: <https://developer.android.com/reference/androidx/biometric/BiometricPrompt.PromptInfo.Builder#build()>
pub fn BiometricPrompt_PromptInfo_Builder::build(
  self : BiometricPrompt_PromptInfo_Builder,
) -> BiometricPrompt_PromptInfo {
  let value = m_biometric_prompt_prompt_info_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      BiometricPrompt_PromptInfo::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BiometricPrompt_PromptInfo::from_jobject(obj)
  }
}

///|
let m_biometric_prompt_prompt_info_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/biometric/BiometricPrompt$PromptInfo$Builder", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/biometric/BiometricPrompt.PromptInfo.Builder#Builder()>
pub fn BiometricPrompt_PromptInfo_Builder::new() -> BiometricPrompt_PromptInfo_Builder {
  let made = m_biometric_prompt_prompt_info_builder__new.invoke_new_0()
  match made {
    Some(obj) => BiometricPrompt_PromptInfo_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BiometricPrompt_PromptInfo_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_biometric_prompt_prompt_info_builder__set_allowed_authenticators : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/biometric/BiometricPrompt$PromptInfo$Builder", b"setAllowedAuthenticators",
  b"(I)Landroidx/biometric/BiometricPrompt$PromptInfo$Builder;", false,
)

///|
/// Optional: Specifies the type(s) of authenticators that may be invoked by `BiometricPrompt` to authenticate the user.
/// Docs: <https://developer.android.com/reference/androidx/biometric/BiometricPrompt.PromptInfo.Builder#setAllowedAuthenticators(int)>
pub fn BiometricPrompt_PromptInfo_Builder::set_allowed_authenticators(
  self : BiometricPrompt_PromptInfo_Builder,
  allowed_authenticators : Int32,
) -> BiometricPrompt_PromptInfo_Builder {
  let value = m_biometric_prompt_prompt_info_builder__set_allowed_authenticators.invoke_obj_i32(
    self.0,
    allowed_authenticators,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      BiometricPrompt_PromptInfo_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => BiometricPrompt_PromptInfo_Builder::from_jobject(obj)
  }
}

///|
let m_biometric_prompt_prompt_info_builder__set_confirmation_required : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/biometric/BiometricPrompt$PromptInfo$Builder", b"setConfirmationRequired",
  b"(Z)Landroidx/biometric/BiometricPrompt$PromptInfo$Builder;", false,
)

///|
/// Optional: Sets a system hint for whether to require explicit user confirmation after a passive biometric (e.g.
/// Docs: <https://developer.android.com/reference/androidx/biometric/BiometricPrompt.PromptInfo.Builder#setConfirmationRequired(boolean)>
pub fn BiometricPrompt_PromptInfo_Builder::set_confirmation_required(
  self : BiometricPrompt_PromptInfo_Builder,
  confirmation_required : Bool,
) -> BiometricPrompt_PromptInfo_Builder {
  let args = m_biometric_prompt_prompt_info_builder__set_confirmation_required.borrow_args(
    1,
  )
  args.set_bool(0, confirmation_required)
  let value = m_biometric_prompt_prompt_info_builder__set_confirmation_required.invoke_obj(
    self.0,
    args,
  )
  m_biometric_prompt_prompt_info_builder__set_confirmation_required.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      BiometricPrompt_PromptInfo_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => BiometricPrompt_PromptInfo_Builder::from_jobject(obj)
  }
}

///|
let m_biometric_prompt_prompt_info_builder__set_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/biometric/BiometricPrompt$PromptInfo$Builder", b"setDescription", b"(Ljava/lang/CharSequence;)Landroidx/biometric/BiometricPrompt$PromptInfo$Builder;",
  false,
)

///|
/// Optional: Sets the description for the prompt.
/// Docs: <https://developer.android.com/reference/androidx/biometric/BiometricPrompt.PromptInfo.Builder#setDescription(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] BiometricPrompt_PromptInfo_Builder::set_description(
  self : BiometricPrompt_PromptInfo_Builder,
  description : T,
) -> BiometricPrompt_PromptInfo_Builder {
  let value = m_biometric_prompt_prompt_info_builder__set_description.invoke_obj_obj(
    self.0,
    description.to_char_sequence(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      BiometricPrompt_PromptInfo_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => BiometricPrompt_PromptInfo_Builder::from_jobject(obj)
  }
}

///|
let m_biometric_prompt_prompt_info_builder__set_device_credential_allowed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/biometric/BiometricPrompt$PromptInfo$Builder", b"setDeviceCredentialAllowed",
  b"(Z)Landroidx/biometric/BiometricPrompt$PromptInfo$Builder;", false,
)

///|
/// Optional: Sets whether the user should be given the option to authenticate with their device PIN, pattern, or password instead of a biometric.
/// Docs: <https://developer.android.com/reference/androidx/biometric/BiometricPrompt.PromptInfo.Builder#setDeviceCredentialAllowed(boolean)>
pub fn BiometricPrompt_PromptInfo_Builder::set_device_credential_allowed(
  self : BiometricPrompt_PromptInfo_Builder,
  device_credential_allowed : Bool,
) -> BiometricPrompt_PromptInfo_Builder {
  let args = m_biometric_prompt_prompt_info_builder__set_device_credential_allowed.borrow_args(
    1,
  )
  args.set_bool(0, device_credential_allowed)
  let value = m_biometric_prompt_prompt_info_builder__set_device_credential_allowed.invoke_obj(
    self.0,
    args,
  )
  m_biometric_prompt_prompt_info_builder__set_device_credential_allowed.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      BiometricPrompt_PromptInfo_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => BiometricPrompt_PromptInfo_Builder::from_jobject(obj)
  }
}

///|
let m_biometric_prompt_prompt_info_builder__set_negative_button_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/biometric/BiometricPrompt$PromptInfo$Builder", b"setNegativeButtonText",
  b"(Ljava/lang/CharSequence;)Landroidx/biometric/BiometricPrompt$PromptInfo$Builder;",
  false,
)

///|
/// Required: Sets the text for the negative button on the prompt.
/// Docs: <https://developer.android.com/reference/androidx/biometric/BiometricPrompt.PromptInfo.Builder#setNegativeButtonText(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] BiometricPrompt_PromptInfo_Builder::set_negative_button_text(
  self : BiometricPrompt_PromptInfo_Builder,
  negative_button_text : T,
) -> BiometricPrompt_PromptInfo_Builder {
  let value = m_biometric_prompt_prompt_info_builder__set_negative_button_text.invoke_obj_obj(
    self.0,
    negative_button_text.to_char_sequence(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      BiometricPrompt_PromptInfo_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => BiometricPrompt_PromptInfo_Builder::from_jobject(obj)
  }
}

///|
let m_biometric_prompt_prompt_info_builder__set_subtitle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/biometric/BiometricPrompt$PromptInfo$Builder", b"setSubtitle", b"(Ljava/lang/CharSequence;)Landroidx/biometric/BiometricPrompt$PromptInfo$Builder;",
  false,
)

///|
/// Optional: Sets the subtitle for the prompt.
/// Docs: <https://developer.android.com/reference/androidx/biometric/BiometricPrompt.PromptInfo.Builder#setSubtitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] BiometricPrompt_PromptInfo_Builder::set_subtitle(
  self : BiometricPrompt_PromptInfo_Builder,
  subtitle : T,
) -> BiometricPrompt_PromptInfo_Builder {
  let value = m_biometric_prompt_prompt_info_builder__set_subtitle.invoke_obj_obj(
    self.0,
    subtitle.to_char_sequence(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      BiometricPrompt_PromptInfo_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => BiometricPrompt_PromptInfo_Builder::from_jobject(obj)
  }
}

///|
let m_biometric_prompt_prompt_info_builder__set_title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/biometric/BiometricPrompt$PromptInfo$Builder", b"setTitle", b"(Ljava/lang/CharSequence;)Landroidx/biometric/BiometricPrompt$PromptInfo$Builder;",
  false,
)

///|
/// Required: Sets the title for the prompt.
/// Docs: <https://developer.android.com/reference/androidx/biometric/BiometricPrompt.PromptInfo.Builder#setTitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] BiometricPrompt_PromptInfo_Builder::set_title(
  self : BiometricPrompt_PromptInfo_Builder,
  title : T,
) -> BiometricPrompt_PromptInfo_Builder {
  let value = m_biometric_prompt_prompt_info_builder__set_title.invoke_obj_obj(
    self.0,
    title.to_char_sequence(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      BiometricPrompt_PromptInfo_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => BiometricPrompt_PromptInfo_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] BiometricPrompt_PromptInfo_Builder::cast(
  obj : T,
) -> BiometricPrompt_PromptInfo_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
