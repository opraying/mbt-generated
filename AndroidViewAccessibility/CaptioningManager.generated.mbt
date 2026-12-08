///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/CaptioningManager>
/// java: android.view.accessibility.CaptioningManager
pub struct CaptioningManager(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CaptioningManager with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CaptioningManager with fn from_jobject(obj) {
  CaptioningManager(obj)
}

///|
pub impl @JniRuntime.JavaObject for CaptioningManager with fn static_class_name() {
  Some(b"android/view/accessibility/CaptioningManager")
}

///|
pub impl Eq for CaptioningManager with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CaptioningManager with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CaptioningManager with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CaptioningManager with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CaptioningManager with Eq::{equal, not_equal}

///|
pub extend CaptioningManager with Hash::{hash_combine, hash}

///|
pub extend CaptioningManager with Show::{output, to_string}

///|
pub impl @debug.Debug for CaptioningManager with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CaptioningManager",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CaptioningManager with @debug.Debug::{to_repr}

///|
pub(open) trait IsCaptioningManager {
  fn as_captioning_manager(Self) -> CaptioningManager
}

///|
pub impl IsCaptioningManager for CaptioningManager with fn as_captioning_manager(
  self,
) {
  self
}

///|
pub extend CaptioningManager with IsCaptioningManager::{as_captioning_manager}

///|
pub impl @JavaLang.IsObject for CaptioningManager with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CaptioningManager with @JavaLang.IsObject::{as_object}

///|
let m_captioning_manager__add_captioning_change_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/CaptioningManager", b"addCaptioningChangeListener",
  b"(Landroid/view/accessibility/CaptioningManager$CaptioningChangeListener;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/CaptioningManager#addCaptioningChangeListener(android.view.accessibility.CaptioningManager.CaptioningChangeListener)>
pub fn[T : IsCaptioningManager_CaptioningChangeListener] CaptioningManager::add_captioning_change_listener(
  self : CaptioningManager,
  listener : T,
) -> Unit {
  m_captioning_manager__add_captioning_change_listener.invoke_void_obj(
    self.0,
    listener.as_captioning_manager_captioning_change_listener().as_jobject(),
  )
}

///|
let m_captioning_manager__font_scale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/CaptioningManager", b"getFontScale", b"()F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/CaptioningManager#getFontScale()>
pub fn CaptioningManager::font_scale(self : CaptioningManager) -> Float {
  let value = m_captioning_manager__font_scale.invoke_f32_0(self.0)
  value
}

///|
let m_captioning_manager__is_call_captioning_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/CaptioningManager", b"isCallCaptioningEnabled", b"()Z",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/CaptioningManager#isCallCaptioningEnabled()>
pub fn CaptioningManager::is_call_captioning_enabled(
  self : CaptioningManager,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_captioning_manager__is_call_captioning_enabled.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn CaptioningManager::is_call_captioning_enabled_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_captioning_manager__is_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/CaptioningManager", b"isEnabled", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/CaptioningManager#isEnabled()>
pub fn CaptioningManager::is_enabled(self : CaptioningManager) -> Bool {
  let value = m_captioning_manager__is_enabled.invoke_bool_0(self.0)
  value
}

///|
let m_captioning_manager__is_system_audio_captioning_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/CaptioningManager", b"isSystemAudioCaptioningEnabled",
  b"()Z", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/CaptioningManager#isSystemAudioCaptioningEnabled()>
pub fn CaptioningManager::is_system_audio_captioning_enabled(
  self : CaptioningManager,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_captioning_manager__is_system_audio_captioning_enabled.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn CaptioningManager::is_system_audio_captioning_enabled_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_captioning_manager__is_system_audio_captioning_ui_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/CaptioningManager", b"isSystemAudioCaptioningUiEnabled",
  b"()Z", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/CaptioningManager#isSystemAudioCaptioningUiEnabled()>
pub fn CaptioningManager::is_system_audio_captioning_ui_enabled(
  self : CaptioningManager,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_captioning_manager__is_system_audio_captioning_ui_enabled.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn CaptioningManager::is_system_audio_captioning_ui_enabled_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_captioning_manager__locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/CaptioningManager", b"getLocale", b"()Ljava/util/Locale;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/CaptioningManager#getLocale()>
pub fn CaptioningManager::locale(self : CaptioningManager) -> @JavaUtil.Locale? {
  let value = m_captioning_manager__locale.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Locale::from_jobject(obj))
  }
}

///|
let m_captioning_manager__remove_captioning_change_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/CaptioningManager", b"removeCaptioningChangeListener",
  b"(Landroid/view/accessibility/CaptioningManager$CaptioningChangeListener;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/CaptioningManager#removeCaptioningChangeListener(android.view.accessibility.CaptioningManager.CaptioningChangeListener)>
pub fn[T : IsCaptioningManager_CaptioningChangeListener] CaptioningManager::remove_captioning_change_listener(
  self : CaptioningManager,
  listener : T,
) -> Unit {
  m_captioning_manager__remove_captioning_change_listener.invoke_void_obj(
    self.0,
    listener.as_captioning_manager_captioning_change_listener().as_jobject(),
  )
}

///|
let m_captioning_manager__user_style : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/CaptioningManager", b"getUserStyle", b"()Landroid/view/accessibility/CaptioningManager$CaptionStyle;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/CaptioningManager#getUserStyle()>
pub fn CaptioningManager::user_style(
  self : CaptioningManager,
) -> CaptioningManager_CaptionStyle {
  let value = m_captioning_manager__user_style.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      CaptioningManager_CaptionStyle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptioningManager_CaptionStyle::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] CaptioningManager::cast(
  obj : T,
) -> CaptioningManager? {
  @JniRuntime.cast(obj.as_jobject())
}
