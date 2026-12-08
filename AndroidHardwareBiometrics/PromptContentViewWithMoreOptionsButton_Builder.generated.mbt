///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/PromptContentViewWithMoreOptionsButton.Builder>
/// java: android.hardware.biometrics.PromptContentViewWithMoreOptionsButton$Builder
pub struct PromptContentViewWithMoreOptionsButton_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PromptContentViewWithMoreOptionsButton_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PromptContentViewWithMoreOptionsButton_Builder with fn from_jobject(
  obj,
) {
  PromptContentViewWithMoreOptionsButton_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for PromptContentViewWithMoreOptionsButton_Builder with fn static_class_name() {
  Some(
    b"android/hardware/biometrics/PromptContentViewWithMoreOptionsButton$Builder",
  )
}

///|
pub impl Eq for PromptContentViewWithMoreOptionsButton_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for PromptContentViewWithMoreOptionsButton_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PromptContentViewWithMoreOptionsButton_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PromptContentViewWithMoreOptionsButton_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PromptContentViewWithMoreOptionsButton_Builder with Eq::{
  equal,
  not_equal,
}

///|
pub extend PromptContentViewWithMoreOptionsButton_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend PromptContentViewWithMoreOptionsButton_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for PromptContentViewWithMoreOptionsButton_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "PromptContentViewWithMoreOptionsButton_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PromptContentViewWithMoreOptionsButton_Builder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsPromptContentViewWithMoreOptionsButton_Builder {
  fn as_prompt_content_view_with_more_options_button_builder(Self) -> PromptContentViewWithMoreOptionsButton_Builder
}

///|
pub impl IsPromptContentViewWithMoreOptionsButton_Builder for PromptContentViewWithMoreOptionsButton_Builder with fn as_prompt_content_view_with_more_options_button_builder(
  self,
) {
  self
}

///|
pub extend PromptContentViewWithMoreOptionsButton_Builder with IsPromptContentViewWithMoreOptionsButton_Builder::{
  as_prompt_content_view_with_more_options_button_builder,
}

///|
pub impl @JavaLang.IsObject for PromptContentViewWithMoreOptionsButton_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PromptContentViewWithMoreOptionsButton_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_prompt_content_view_with_more_options_button_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/biometrics/PromptContentViewWithMoreOptionsButton$Builder",
  b"build", b"()Landroid/hardware/biometrics/PromptContentViewWithMoreOptionsButton;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/PromptContentViewWithMoreOptionsButton.Builder#build()>
pub fn PromptContentViewWithMoreOptionsButton_Builder::build(
  self : PromptContentViewWithMoreOptionsButton_Builder,
) -> PromptContentViewWithMoreOptionsButton raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_prompt_content_view_with_more_options_button_builder__build.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      PromptContentViewWithMoreOptionsButton::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => PromptContentViewWithMoreOptionsButton::from_jobject(obj)
  }
}

///|
pub fn PromptContentViewWithMoreOptionsButton_Builder::build_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_prompt_content_view_with_more_options_button_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/biometrics/PromptContentViewWithMoreOptionsButton$Builder",
  b"<init>", b"()V", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/PromptContentViewWithMoreOptionsButton.Builder#Builder()>
pub fn PromptContentViewWithMoreOptionsButton_Builder::new() -> PromptContentViewWithMoreOptionsButton_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let made = m_prompt_content_view_with_more_options_button_builder__new.invoke_new_0()
  match made {
    Some(obj) =>
      PromptContentViewWithMoreOptionsButton_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PromptContentViewWithMoreOptionsButton_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn PromptContentViewWithMoreOptionsButton_Builder::new_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_prompt_content_view_with_more_options_button_builder__set_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/biometrics/PromptContentViewWithMoreOptionsButton$Builder",
  b"setDescription", b"(Ljava/lang/String;)Landroid/hardware/biometrics/PromptContentViewWithMoreOptionsButton$Builder;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/PromptContentViewWithMoreOptionsButton.Builder#setDescription(java.lang.String)>
pub fn PromptContentViewWithMoreOptionsButton_Builder::set_description(
  self : PromptContentViewWithMoreOptionsButton_Builder,
  description : String,
) -> PromptContentViewWithMoreOptionsButton_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_prompt_content_view_with_more_options_button_builder__set_description.borrow_args(
    1,
  )
  args.set_string(0, description)
  let value = m_prompt_content_view_with_more_options_button_builder__set_description.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_prompt_content_view_with_more_options_button_builder__set_description.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      PromptContentViewWithMoreOptionsButton_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      PromptContentViewWithMoreOptionsButton_Builder::from_jobject(obj)
  }
}

///|
pub fn PromptContentViewWithMoreOptionsButton_Builder::set_description_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_prompt_content_view_with_more_options_button_builder__set_more_options_button_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/biometrics/PromptContentViewWithMoreOptionsButton$Builder",
  b"setMoreOptionsButtonListener", b"(Ljava/util/concurrent/Executor;Landroid/content/DialogInterface$OnClickListener;)Landroid/hardware/biometrics/PromptContentViewWithMoreOptionsButton$Builder;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/PromptContentViewWithMoreOptionsButton.Builder#setMoreOptionsButtonListener(java.util.concurrent.Executor,%20android.content.DialogInterface.OnClickListener)>
pub fn[
  T0 : @JavaUtilConcurrent.IsExecutor,
  T1 : @AndroidContent.IsDialogInterface_OnClickListener,
] PromptContentViewWithMoreOptionsButton_Builder::set_more_options_button_listener(
  self : PromptContentViewWithMoreOptionsButton_Builder,
  executor : T0,
  listener : T1,
) -> PromptContentViewWithMoreOptionsButton_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_prompt_content_view_with_more_options_button_builder__set_more_options_button_listener.invoke_obj_obj_obj(
    self.0,
    executor.as_executor().as_jobject(),
    listener.as_dialog_interface_on_click_listener().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      PromptContentViewWithMoreOptionsButton_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      PromptContentViewWithMoreOptionsButton_Builder::from_jobject(obj)
  }
}

///|
pub fn PromptContentViewWithMoreOptionsButton_Builder::set_more_options_button_listener_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
pub fn[T : @JniRuntime.JavaObject] PromptContentViewWithMoreOptionsButton_Builder::cast(
  obj : T,
) -> PromptContentViewWithMoreOptionsButton_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
