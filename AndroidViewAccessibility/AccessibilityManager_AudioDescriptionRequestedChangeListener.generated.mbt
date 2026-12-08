///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityManager.AudioDescriptionRequestedChangeListener>
/// java: android.view.accessibility.AccessibilityManager$AudioDescriptionRequestedChangeListener
pub struct AccessibilityManager_AudioDescriptionRequestedChangeListener(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for AccessibilityManager_AudioDescriptionRequestedChangeListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AccessibilityManager_AudioDescriptionRequestedChangeListener with fn from_jobject(
  obj,
) {
  AccessibilityManager_AudioDescriptionRequestedChangeListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for AccessibilityManager_AudioDescriptionRequestedChangeListener with fn static_class_name() {
  Some(
    b"android/view/accessibility/AccessibilityManager$AudioDescriptionRequestedChangeListener",
  )
}

///|
pub impl Eq for AccessibilityManager_AudioDescriptionRequestedChangeListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for AccessibilityManager_AudioDescriptionRequestedChangeListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AccessibilityManager_AudioDescriptionRequestedChangeListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AccessibilityManager_AudioDescriptionRequestedChangeListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AccessibilityManager_AudioDescriptionRequestedChangeListener with Eq::{
  equal,
  not_equal,
}

///|
pub extend AccessibilityManager_AudioDescriptionRequestedChangeListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend AccessibilityManager_AudioDescriptionRequestedChangeListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for AccessibilityManager_AudioDescriptionRequestedChangeListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "AccessibilityManager_AudioDescriptionRequestedChangeListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AccessibilityManager_AudioDescriptionRequestedChangeListener with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsAccessibilityManager_AudioDescriptionRequestedChangeListener {
  fn as_accessibility_manager_audio_description_requested_change_listener(Self) -> AccessibilityManager_AudioDescriptionRequestedChangeListener
}

///|
pub impl IsAccessibilityManager_AudioDescriptionRequestedChangeListener for AccessibilityManager_AudioDescriptionRequestedChangeListener with fn as_accessibility_manager_audio_description_requested_change_listener(
  self,
) {
  self
}

///|
pub extend AccessibilityManager_AudioDescriptionRequestedChangeListener with IsAccessibilityManager_AudioDescriptionRequestedChangeListener::{
  as_accessibility_manager_audio_description_requested_change_listener,
}

///|
pub impl @JavaLang.IsObject for AccessibilityManager_AudioDescriptionRequestedChangeListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AccessibilityManager_AudioDescriptionRequestedChangeListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_accessibility_manager_audio_description_requested_change_listener__on_audio_description_requested_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityManager$AudioDescriptionRequestedChangeListener",
  b"onAudioDescriptionRequestedChanged", b"(Z)V", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityManager.AudioDescriptionRequestedChangeListener#onAudioDescriptionRequestedChanged(boolean)>
pub fn AccessibilityManager_AudioDescriptionRequestedChangeListener::on_audio_description_requested_changed(
  self : AccessibilityManager_AudioDescriptionRequestedChangeListener,
  arg0 : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_accessibility_manager_audio_description_requested_change_listener__on_audio_description_requested_changed.invoke_void_bool(
    self.0,
    arg0,
  )
}

///|
pub fn AccessibilityManager_AudioDescriptionRequestedChangeListener::on_audio_description_requested_changed_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject] AccessibilityManager_AudioDescriptionRequestedChangeListener::cast(
  obj : T,
) -> AccessibilityManager_AudioDescriptionRequestedChangeListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.view.accessibility.AccessibilityManager$AudioDescriptionRequestedChangeListener.onAudioDescriptionRequestedChanged`.
pub fn AccessibilityManager_AudioDescriptionRequestedChangeListener::implement(
  on_audio_description_requested_changed : (Bool) -> Unit raise?,
) -> AccessibilityManager_AudioDescriptionRequestedChangeListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [
      b"android/view/accessibility/AccessibilityManager$AudioDescriptionRequestedChangeListener",
    ],
    (__sig, __args) => {
      if __sig == "onAudioDescriptionRequestedChanged(Z)V" &&
        __args.length() >= 1 {
        let __a0 = @JniRuntime.unbox_bool(__args[0])
        on_audio_description_requested_changed(__a0)
        None
      } else {
        None
      }
    },
  )
  AccessibilityManager_AudioDescriptionRequestedChangeListener::from_jobject(
    __proxy,
  )
}
