///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/PromptContentViewWithMoreOptionsButton>
/// java: android.hardware.biometrics.PromptContentViewWithMoreOptionsButton
pub struct PromptContentViewWithMoreOptionsButton(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PromptContentViewWithMoreOptionsButton with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PromptContentViewWithMoreOptionsButton with fn from_jobject(
  obj,
) {
  PromptContentViewWithMoreOptionsButton(obj)
}

///|
pub impl @JniRuntime.JavaObject for PromptContentViewWithMoreOptionsButton with fn static_class_name() {
  Some(b"android/hardware/biometrics/PromptContentViewWithMoreOptionsButton")
}

///|
pub impl Eq for PromptContentViewWithMoreOptionsButton with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for PromptContentViewWithMoreOptionsButton with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PromptContentViewWithMoreOptionsButton with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PromptContentViewWithMoreOptionsButton with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PromptContentViewWithMoreOptionsButton with Eq::{equal, not_equal}

///|
pub extend PromptContentViewWithMoreOptionsButton with Hash::{
  hash_combine,
  hash,
}

///|
pub extend PromptContentViewWithMoreOptionsButton with Show::{output, to_string}

///|
pub impl @debug.Debug for PromptContentViewWithMoreOptionsButton with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "PromptContentViewWithMoreOptionsButton",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PromptContentViewWithMoreOptionsButton with @debug.Debug::{to_repr}

///|
pub(open) trait IsPromptContentViewWithMoreOptionsButton {
  fn as_prompt_content_view_with_more_options_button(Self) -> PromptContentViewWithMoreOptionsButton
}

///|
pub impl IsPromptContentViewWithMoreOptionsButton for PromptContentViewWithMoreOptionsButton with fn as_prompt_content_view_with_more_options_button(
  self,
) {
  self
}

///|
pub extend PromptContentViewWithMoreOptionsButton with IsPromptContentViewWithMoreOptionsButton::{
  as_prompt_content_view_with_more_options_button,
}

///|
pub impl IsPromptContentView for PromptContentViewWithMoreOptionsButton with fn as_prompt_content_view(
  self,
) {
  PromptContentView::from_jobject(self.0)
}

///|
pub extend PromptContentViewWithMoreOptionsButton with IsPromptContentView::{
  as_prompt_content_view,
}

///|
pub impl @AndroidOs.IsParcelable for PromptContentViewWithMoreOptionsButton with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend PromptContentViewWithMoreOptionsButton with @AndroidOs.IsParcelable::{
  as_parcelable,
}

///|
pub impl @JavaLang.IsObject for PromptContentViewWithMoreOptionsButton with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PromptContentViewWithMoreOptionsButton with @JavaLang.IsObject::{
  as_object,
}

///|
let f_prompt_content_view_with_more_options_button__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/biometrics/PromptContentViewWithMoreOptionsButton", b"CREATOR",
  b"Landroid/os/Parcelable$Creator;", true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/hardware/biometrics/PromptContentViewWithMoreOptionsButton;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/PromptContentViewWithMoreOptionsButton#CREATOR>
pub fn PromptContentViewWithMoreOptionsButton::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  match
    f_prompt_content_view_with_more_options_button__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn PromptContentViewWithMoreOptionsButton::creator_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_prompt_content_view_with_more_options_button__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/biometrics/PromptContentViewWithMoreOptionsButton", b"describeContents",
  b"()I", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/PromptContentViewWithMoreOptionsButton#describeContents()>
pub fn PromptContentViewWithMoreOptionsButton::describe_contents(
  self : PromptContentViewWithMoreOptionsButton,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_prompt_content_view_with_more_options_button__describe_contents.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn PromptContentViewWithMoreOptionsButton::describe_contents_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_prompt_content_view_with_more_options_button__description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/biometrics/PromptContentViewWithMoreOptionsButton", b"getDescription",
  b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/PromptContentViewWithMoreOptionsButton#getDescription()>
pub fn PromptContentViewWithMoreOptionsButton::description(
  self : PromptContentViewWithMoreOptionsButton,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_prompt_content_view_with_more_options_button__description.invoke_string_0(
    self.0,
  )
  value
}

///|
pub fn PromptContentViewWithMoreOptionsButton::description_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_prompt_content_view_with_more_options_button__more_options_button_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/biometrics/PromptContentViewWithMoreOptionsButton", b"getMoreOptionsButtonListener",
  b"()Landroid/content/DialogInterface$OnClickListener;", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/PromptContentViewWithMoreOptionsButton#getMoreOptionsButtonListener()>
pub fn PromptContentViewWithMoreOptionsButton::more_options_button_listener(
  self : PromptContentViewWithMoreOptionsButton,
) -> @AndroidContent.DialogInterface_OnClickListener raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_prompt_content_view_with_more_options_button__more_options_button_listener.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidContent.DialogInterface_OnClickListener::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidContent.DialogInterface_OnClickListener::from_jobject(obj)
  }
}

///|
pub fn PromptContentViewWithMoreOptionsButton::more_options_button_listener_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_prompt_content_view_with_more_options_button__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/biometrics/PromptContentViewWithMoreOptionsButton", b"writeToParcel",
  b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/PromptContentViewWithMoreOptionsButton#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] PromptContentViewWithMoreOptionsButton::write_to_parcel(
  self : PromptContentViewWithMoreOptionsButton,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_prompt_content_view_with_more_options_button__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn PromptContentViewWithMoreOptionsButton::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
pub fn[T : @JniRuntime.JavaObject] PromptContentViewWithMoreOptionsButton::cast(
  obj : T,
) -> PromptContentViewWithMoreOptionsButton? {
  @JniRuntime.cast(obj.as_jobject())
}
