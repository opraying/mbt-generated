///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/BiometricPrompt.Builder>
/// java: android.hardware.biometrics.BiometricPrompt$Builder
pub struct BiometricPrompt_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BiometricPrompt_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BiometricPrompt_Builder with fn from_jobject(
  obj,
) {
  BiometricPrompt_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for BiometricPrompt_Builder with fn static_class_name() {
  Some(b"android/hardware/biometrics/BiometricPrompt$Builder")
}

///|
pub impl Eq for BiometricPrompt_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BiometricPrompt_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BiometricPrompt_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BiometricPrompt_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BiometricPrompt_Builder with Eq::{equal, not_equal}

///|
pub extend BiometricPrompt_Builder with Hash::{hash_combine, hash}

///|
pub extend BiometricPrompt_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for BiometricPrompt_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BiometricPrompt_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BiometricPrompt_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsBiometricPrompt_Builder {
  fn as_biometric_prompt_builder(Self) -> BiometricPrompt_Builder
}

///|
pub impl IsBiometricPrompt_Builder for BiometricPrompt_Builder with fn as_biometric_prompt_builder(
  self,
) {
  self
}

///|
pub extend BiometricPrompt_Builder with IsBiometricPrompt_Builder::{
  as_biometric_prompt_builder,
}

///|
pub impl @JavaLang.IsObject for BiometricPrompt_Builder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BiometricPrompt_Builder with @JavaLang.IsObject::{as_object}

///|
let m_biometric_prompt_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/biometrics/BiometricPrompt$Builder", b"build", b"()Landroid/hardware/biometrics/BiometricPrompt;",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/BiometricPrompt.Builder#build()>
pub fn BiometricPrompt_Builder::build(
  self : BiometricPrompt_Builder,
) -> BiometricPrompt raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_biometric_prompt_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      BiometricPrompt::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BiometricPrompt::from_jobject(obj)
  }
}

///|
pub fn BiometricPrompt_Builder::build_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_biometric_prompt_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/biometrics/BiometricPrompt$Builder", b"<init>", b"(Landroid/content/Context;)V",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/BiometricPrompt.Builder#Builder(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] BiometricPrompt_Builder::new(
  context : T,
) -> BiometricPrompt_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let made = m_biometric_prompt_builder__new.invoke_new_obj(
    context.as_context().as_jobject(),
  )
  match made {
    Some(obj) => BiometricPrompt_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BiometricPrompt_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn BiometricPrompt_Builder::new_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_biometric_prompt_builder__set_allowed_authenticators : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/biometrics/BiometricPrompt$Builder", b"setAllowedAuthenticators",
  b"(I)Landroid/hardware/biometrics/BiometricPrompt$Builder;", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/BiometricPrompt.Builder#setAllowedAuthenticators(int)>
pub fn BiometricPrompt_Builder::set_allowed_authenticators(
  self : BiometricPrompt_Builder,
  authenticators : Int32,
) -> BiometricPrompt_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_biometric_prompt_builder__set_allowed_authenticators.invoke_obj_i32(
    self.0,
    authenticators,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      BiometricPrompt_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BiometricPrompt_Builder::from_jobject(obj)
  }
}

///|
pub fn BiometricPrompt_Builder::set_allowed_authenticators_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_biometric_prompt_builder__set_confirmation_required : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/biometrics/BiometricPrompt$Builder", b"setConfirmationRequired",
  b"(Z)Landroid/hardware/biometrics/BiometricPrompt$Builder;", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/BiometricPrompt.Builder#setConfirmationRequired(boolean)>
pub fn BiometricPrompt_Builder::set_confirmation_required(
  self : BiometricPrompt_Builder,
  require_confirmation : Bool,
) -> BiometricPrompt_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_biometric_prompt_builder__set_confirmation_required.borrow_args(
    1,
  )
  args.set_bool(0, require_confirmation)
  let value = m_biometric_prompt_builder__set_confirmation_required.invoke_obj(
    self.0,
    args,
  )
  m_biometric_prompt_builder__set_confirmation_required.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      BiometricPrompt_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BiometricPrompt_Builder::from_jobject(obj)
  }
}

///|
pub fn BiometricPrompt_Builder::set_confirmation_required_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_biometric_prompt_builder__set_content_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/biometrics/BiometricPrompt$Builder", b"setContentView", b"(Landroid/hardware/biometrics/PromptContentView;)Landroid/hardware/biometrics/BiometricPrompt$Builder;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/BiometricPrompt.Builder#setContentView(android.hardware.biometrics.PromptContentView)>
pub fn[T : IsPromptContentView] BiometricPrompt_Builder::set_content_view(
  self : BiometricPrompt_Builder,
  view : T,
) -> BiometricPrompt_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_biometric_prompt_builder__set_content_view.invoke_obj_obj(
    self.0,
    view.as_prompt_content_view().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      BiometricPrompt_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BiometricPrompt_Builder::from_jobject(obj)
  }
}

///|
pub fn BiometricPrompt_Builder::set_content_view_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_biometric_prompt_builder__set_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/biometrics/BiometricPrompt$Builder", b"setDescription", b"(Ljava/lang/CharSequence;)Landroid/hardware/biometrics/BiometricPrompt$Builder;",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/BiometricPrompt.Builder#setDescription(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] BiometricPrompt_Builder::set_description(
  self : BiometricPrompt_Builder,
  description : T,
) -> BiometricPrompt_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_biometric_prompt_builder__set_description.invoke_obj_obj(
    self.0,
    description.to_char_sequence(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      BiometricPrompt_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BiometricPrompt_Builder::from_jobject(obj)
  }
}

///|
pub fn BiometricPrompt_Builder::set_description_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_biometric_prompt_builder__set_device_credential_allowed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/biometrics/BiometricPrompt$Builder", b"setDeviceCredentialAllowed",
  b"(Z)Landroid/hardware/biometrics/BiometricPrompt$Builder;", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/BiometricPrompt.Builder#setDeviceCredentialAllowed(boolean)>
pub fn BiometricPrompt_Builder::set_device_credential_allowed(
  self : BiometricPrompt_Builder,
  allowed : Bool,
) -> BiometricPrompt_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_biometric_prompt_builder__set_device_credential_allowed.borrow_args(
    1,
  )
  args.set_bool(0, allowed)
  let value = m_biometric_prompt_builder__set_device_credential_allowed.invoke_obj(
    self.0,
    args,
  )
  m_biometric_prompt_builder__set_device_credential_allowed.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      BiometricPrompt_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BiometricPrompt_Builder::from_jobject(obj)
  }
}

///|
pub fn BiometricPrompt_Builder::set_device_credential_allowed_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_biometric_prompt_builder__set_logo_bitmap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/biometrics/BiometricPrompt$Builder", b"setLogoBitmap", b"(Landroid/graphics/Bitmap;)Landroid/hardware/biometrics/BiometricPrompt$Builder;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/BiometricPrompt.Builder#setLogoBitmap(android.graphics.Bitmap)>
pub fn[T : @AndroidGraphics.IsBitmap] BiometricPrompt_Builder::set_logo_bitmap(
  self : BiometricPrompt_Builder,
  logo_bitmap : T,
) -> BiometricPrompt_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_biometric_prompt_builder__set_logo_bitmap.invoke_obj_obj(
    self.0,
    logo_bitmap.as_bitmap().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      BiometricPrompt_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BiometricPrompt_Builder::from_jobject(obj)
  }
}

///|
pub fn BiometricPrompt_Builder::set_logo_bitmap_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_biometric_prompt_builder__set_logo_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/biometrics/BiometricPrompt$Builder", b"setLogoDescription",
  b"(Ljava/lang/String;)Landroid/hardware/biometrics/BiometricPrompt$Builder;", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/BiometricPrompt.Builder#setLogoDescription(java.lang.String)>
pub fn BiometricPrompt_Builder::set_logo_description(
  self : BiometricPrompt_Builder,
  logo_description : String,
) -> BiometricPrompt_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_biometric_prompt_builder__set_logo_description.borrow_args(1)
  args.set_string(0, logo_description)
  let value = m_biometric_prompt_builder__set_logo_description.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_biometric_prompt_builder__set_logo_description.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      BiometricPrompt_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BiometricPrompt_Builder::from_jobject(obj)
  }
}

///|
pub fn BiometricPrompt_Builder::set_logo_description_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_biometric_prompt_builder__set_logo_res : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/biometrics/BiometricPrompt$Builder", b"setLogoRes", b"(I)Landroid/hardware/biometrics/BiometricPrompt$Builder;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/BiometricPrompt.Builder#setLogoRes(int)>
pub fn BiometricPrompt_Builder::set_logo_res(
  self : BiometricPrompt_Builder,
  logo_res : Int32,
) -> BiometricPrompt_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_biometric_prompt_builder__set_logo_res.invoke_obj_i32(
    self.0,
    logo_res,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      BiometricPrompt_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BiometricPrompt_Builder::from_jobject(obj)
  }
}

///|
pub fn BiometricPrompt_Builder::set_logo_res_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_biometric_prompt_builder__set_negative_button : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/biometrics/BiometricPrompt$Builder", b"setNegativeButton", b"(Ljava/lang/CharSequence;Ljava/util/concurrent/Executor;Landroid/content/DialogInterface$OnClickListener;)Landroid/hardware/biometrics/BiometricPrompt$Builder;",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/BiometricPrompt.Builder#setNegativeButton(java.lang.CharSequence,%20java.util.concurrent.Executor,%20android.content.DialogInterface.OnClickListener)>
pub fn[
  T0 : @JavaLang.ToCharSequence,
  T1 : @JavaUtilConcurrent.IsExecutor,
  T2 : @AndroidContent.IsDialogInterface_OnClickListener,
] BiometricPrompt_Builder::set_negative_button(
  self : BiometricPrompt_Builder,
  text : T0,
  executor : T1,
  listener : T2,
) -> BiometricPrompt_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_biometric_prompt_builder__set_negative_button.borrow_args(3)
  let held0 = text.to_char_sequence()
  args.set_obj(0, held0)
  let held1 = executor.as_executor().as_jobject()
  args.set_obj(1, held1)
  let held2 = listener.as_dialog_interface_on_click_listener().as_jobject()
  args.set_obj(2, held2)
  let value = m_biometric_prompt_builder__set_negative_button.invoke_obj(
    self.0,
    args,
  )
  m_biometric_prompt_builder__set_negative_button.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      BiometricPrompt_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BiometricPrompt_Builder::from_jobject(obj)
  }
}

///|
pub fn BiometricPrompt_Builder::set_negative_button_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_biometric_prompt_builder__set_subtitle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/biometrics/BiometricPrompt$Builder", b"setSubtitle", b"(Ljava/lang/CharSequence;)Landroid/hardware/biometrics/BiometricPrompt$Builder;",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/BiometricPrompt.Builder#setSubtitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] BiometricPrompt_Builder::set_subtitle(
  self : BiometricPrompt_Builder,
  subtitle : T,
) -> BiometricPrompt_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_biometric_prompt_builder__set_subtitle.invoke_obj_obj(
    self.0,
    subtitle.to_char_sequence(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      BiometricPrompt_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BiometricPrompt_Builder::from_jobject(obj)
  }
}

///|
pub fn BiometricPrompt_Builder::set_subtitle_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_biometric_prompt_builder__set_title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/biometrics/BiometricPrompt$Builder", b"setTitle", b"(Ljava/lang/CharSequence;)Landroid/hardware/biometrics/BiometricPrompt$Builder;",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/BiometricPrompt.Builder#setTitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] BiometricPrompt_Builder::set_title(
  self : BiometricPrompt_Builder,
  title : T,
) -> BiometricPrompt_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_biometric_prompt_builder__set_title.invoke_obj_obj(
    self.0,
    title.to_char_sequence(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      BiometricPrompt_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BiometricPrompt_Builder::from_jobject(obj)
  }
}

///|
pub fn BiometricPrompt_Builder::set_title_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
pub fn[T : @JniRuntime.JavaObject] BiometricPrompt_Builder::cast(
  obj : T,
) -> BiometricPrompt_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
