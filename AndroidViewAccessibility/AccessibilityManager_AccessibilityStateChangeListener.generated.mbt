///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityManager.AccessibilityStateChangeListener>
/// java: android.view.accessibility.AccessibilityManager$AccessibilityStateChangeListener
pub struct AccessibilityManager_AccessibilityStateChangeListener(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for AccessibilityManager_AccessibilityStateChangeListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AccessibilityManager_AccessibilityStateChangeListener with fn from_jobject(
  obj,
) {
  AccessibilityManager_AccessibilityStateChangeListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for AccessibilityManager_AccessibilityStateChangeListener with fn static_class_name() {
  Some(
    b"android/view/accessibility/AccessibilityManager$AccessibilityStateChangeListener",
  )
}

///|
pub impl Eq for AccessibilityManager_AccessibilityStateChangeListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for AccessibilityManager_AccessibilityStateChangeListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AccessibilityManager_AccessibilityStateChangeListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AccessibilityManager_AccessibilityStateChangeListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AccessibilityManager_AccessibilityStateChangeListener with Eq::{
  equal,
  not_equal,
}

///|
pub extend AccessibilityManager_AccessibilityStateChangeListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend AccessibilityManager_AccessibilityStateChangeListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for AccessibilityManager_AccessibilityStateChangeListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "AccessibilityManager_AccessibilityStateChangeListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AccessibilityManager_AccessibilityStateChangeListener with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsAccessibilityManager_AccessibilityStateChangeListener {
  fn as_accessibility_manager_accessibility_state_change_listener(Self) -> AccessibilityManager_AccessibilityStateChangeListener
}

///|
pub impl IsAccessibilityManager_AccessibilityStateChangeListener for AccessibilityManager_AccessibilityStateChangeListener with fn as_accessibility_manager_accessibility_state_change_listener(
  self,
) {
  self
}

///|
pub extend AccessibilityManager_AccessibilityStateChangeListener with IsAccessibilityManager_AccessibilityStateChangeListener::{
  as_accessibility_manager_accessibility_state_change_listener,
}

///|
pub impl @JavaLang.IsObject for AccessibilityManager_AccessibilityStateChangeListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AccessibilityManager_AccessibilityStateChangeListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_accessibility_manager_accessibility_state_change_listener__on_accessibility_state_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityManager$AccessibilityStateChangeListener",
  b"onAccessibilityStateChanged", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityManager.AccessibilityStateChangeListener#onAccessibilityStateChanged(boolean)>
pub fn AccessibilityManager_AccessibilityStateChangeListener::on_accessibility_state_changed(
  self : AccessibilityManager_AccessibilityStateChangeListener,
  arg0 : Bool,
) -> Unit {
  m_accessibility_manager_accessibility_state_change_listener__on_accessibility_state_changed.invoke_void_bool(
    self.0,
    arg0,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] AccessibilityManager_AccessibilityStateChangeListener::cast(
  obj : T,
) -> AccessibilityManager_AccessibilityStateChangeListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.view.accessibility.AccessibilityManager$AccessibilityStateChangeListener.onAccessibilityStateChanged`.
pub fn AccessibilityManager_AccessibilityStateChangeListener::implement(
  on_accessibility_state_changed : (Bool) -> Unit raise?,
) -> AccessibilityManager_AccessibilityStateChangeListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [
      b"android/view/accessibility/AccessibilityManager$AccessibilityStateChangeListener",
    ],
    (__sig, __args) => {
      if __sig == "onAccessibilityStateChanged(Z)V" && __args.length() >= 1 {
        let __a0 = @JniRuntime.unbox_bool(__args[0])
        on_accessibility_state_changed(__a0)
        None
      } else {
        None
      }
    },
  )
  AccessibilityManager_AccessibilityStateChangeListener::from_jobject(__proxy)
}
