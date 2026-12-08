///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/CaptioningManager.CaptioningChangeListener>
/// java: android.view.accessibility.CaptioningManager$CaptioningChangeListener
pub struct CaptioningManager_CaptioningChangeListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CaptioningManager_CaptioningChangeListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CaptioningManager_CaptioningChangeListener with fn from_jobject(
  obj,
) {
  CaptioningManager_CaptioningChangeListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for CaptioningManager_CaptioningChangeListener with fn static_class_name() {
  Some(b"android/view/accessibility/CaptioningManager$CaptioningChangeListener")
}

///|
pub impl Eq for CaptioningManager_CaptioningChangeListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for CaptioningManager_CaptioningChangeListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CaptioningManager_CaptioningChangeListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CaptioningManager_CaptioningChangeListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CaptioningManager_CaptioningChangeListener with Eq::{
  equal,
  not_equal,
}

///|
pub extend CaptioningManager_CaptioningChangeListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend CaptioningManager_CaptioningChangeListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for CaptioningManager_CaptioningChangeListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "CaptioningManager_CaptioningChangeListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CaptioningManager_CaptioningChangeListener with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsCaptioningManager_CaptioningChangeListener {
  fn as_captioning_manager_captioning_change_listener(Self) -> CaptioningManager_CaptioningChangeListener
}

///|
pub impl IsCaptioningManager_CaptioningChangeListener for CaptioningManager_CaptioningChangeListener with fn as_captioning_manager_captioning_change_listener(
  self,
) {
  self
}

///|
pub extend CaptioningManager_CaptioningChangeListener with IsCaptioningManager_CaptioningChangeListener::{
  as_captioning_manager_captioning_change_listener,
}

///|
pub impl @JavaLang.IsObject for CaptioningManager_CaptioningChangeListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CaptioningManager_CaptioningChangeListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_captioning_manager_captioning_change_listener__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/CaptioningManager$CaptioningChangeListener", b"<init>",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/CaptioningManager.CaptioningChangeListener#CaptioningChangeListener()>
pub fn CaptioningManager_CaptioningChangeListener::new() -> CaptioningManager_CaptioningChangeListener {
  let made = m_captioning_manager_captioning_change_listener__new.invoke_new_0()
  match made {
    Some(obj) => CaptioningManager_CaptioningChangeListener::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CaptioningManager_CaptioningChangeListener::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_captioning_manager_captioning_change_listener__on_enabled_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/CaptioningManager$CaptioningChangeListener", b"onEnabledChanged",
  b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/CaptioningManager.CaptioningChangeListener#onEnabledChanged(boolean)>
pub fn CaptioningManager_CaptioningChangeListener::on_enabled_changed(
  self : CaptioningManager_CaptioningChangeListener,
  enabled : Bool,
) -> Unit {
  m_captioning_manager_captioning_change_listener__on_enabled_changed.invoke_void_bool(
    self.0,
    enabled,
  )
}

///|
let m_captioning_manager_captioning_change_listener__on_font_scale_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/CaptioningManager$CaptioningChangeListener", b"onFontScaleChanged",
  b"(F)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/CaptioningManager.CaptioningChangeListener#onFontScaleChanged(float)>
pub fn CaptioningManager_CaptioningChangeListener::on_font_scale_changed(
  self : CaptioningManager_CaptioningChangeListener,
  font_scale : Float,
) -> Unit {
  m_captioning_manager_captioning_change_listener__on_font_scale_changed.invoke_void_f32(
    self.0,
    font_scale,
  )
}

///|
let m_captioning_manager_captioning_change_listener__on_locale_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/CaptioningManager$CaptioningChangeListener", b"onLocaleChanged",
  b"(Ljava/util/Locale;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/CaptioningManager.CaptioningChangeListener#onLocaleChanged(java.util.Locale)>
pub fn[T : @JavaUtil.IsLocale] CaptioningManager_CaptioningChangeListener::on_locale_changed(
  self : CaptioningManager_CaptioningChangeListener,
  locale : T?,
) -> Unit {
  let held0 = match locale {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_locale().as_jobject()
  }
  m_captioning_manager_captioning_change_listener__on_locale_changed.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
let m_captioning_manager_captioning_change_listener__on_system_audio_captioning_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/CaptioningManager$CaptioningChangeListener", b"onSystemAudioCaptioningChanged",
  b"(Z)V", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/CaptioningManager.CaptioningChangeListener#onSystemAudioCaptioningChanged(boolean)>
pub fn CaptioningManager_CaptioningChangeListener::on_system_audio_captioning_changed(
  self : CaptioningManager_CaptioningChangeListener,
  enabled : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_captioning_manager_captioning_change_listener__on_system_audio_captioning_changed.invoke_void_bool(
    self.0,
    enabled,
  )
}

///|
pub fn CaptioningManager_CaptioningChangeListener::on_system_audio_captioning_changed_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_captioning_manager_captioning_change_listener__on_system_audio_captioning_ui_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/CaptioningManager$CaptioningChangeListener", b"onSystemAudioCaptioningUiChanged",
  b"(Z)V", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/CaptioningManager.CaptioningChangeListener#onSystemAudioCaptioningUiChanged(boolean)>
pub fn CaptioningManager_CaptioningChangeListener::on_system_audio_captioning_ui_changed(
  self : CaptioningManager_CaptioningChangeListener,
  enabled : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_captioning_manager_captioning_change_listener__on_system_audio_captioning_ui_changed.invoke_void_bool(
    self.0,
    enabled,
  )
}

///|
pub fn CaptioningManager_CaptioningChangeListener::on_system_audio_captioning_ui_changed_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_captioning_manager_captioning_change_listener__on_user_style_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/CaptioningManager$CaptioningChangeListener", b"onUserStyleChanged",
  b"(Landroid/view/accessibility/CaptioningManager$CaptionStyle;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/CaptioningManager.CaptioningChangeListener#onUserStyleChanged(android.view.accessibility.CaptioningManager.CaptionStyle)>
pub fn[T : IsCaptioningManager_CaptionStyle] CaptioningManager_CaptioningChangeListener::on_user_style_changed(
  self : CaptioningManager_CaptioningChangeListener,
  user_style : T,
) -> Unit {
  m_captioning_manager_captioning_change_listener__on_user_style_changed.invoke_void_obj(
    self.0,
    user_style.as_captioning_manager_caption_style().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] CaptioningManager_CaptioningChangeListener::cast(
  obj : T,
) -> CaptioningManager_CaptioningChangeListener? {
  @JniRuntime.cast(obj.as_jobject())
}
