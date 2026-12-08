///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityManager.TouchExplorationStateChangeListener>
/// java: android.view.accessibility.AccessibilityManager$TouchExplorationStateChangeListener
pub struct AccessibilityManager_TouchExplorationStateChangeListener(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for AccessibilityManager_TouchExplorationStateChangeListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AccessibilityManager_TouchExplorationStateChangeListener with fn from_jobject(
  obj,
) {
  AccessibilityManager_TouchExplorationStateChangeListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for AccessibilityManager_TouchExplorationStateChangeListener with fn static_class_name() {
  Some(
    b"android/view/accessibility/AccessibilityManager$TouchExplorationStateChangeListener",
  )
}

///|
pub impl Eq for AccessibilityManager_TouchExplorationStateChangeListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for AccessibilityManager_TouchExplorationStateChangeListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AccessibilityManager_TouchExplorationStateChangeListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AccessibilityManager_TouchExplorationStateChangeListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AccessibilityManager_TouchExplorationStateChangeListener with Eq::{
  equal,
  not_equal,
}

///|
pub extend AccessibilityManager_TouchExplorationStateChangeListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend AccessibilityManager_TouchExplorationStateChangeListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for AccessibilityManager_TouchExplorationStateChangeListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "AccessibilityManager_TouchExplorationStateChangeListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AccessibilityManager_TouchExplorationStateChangeListener with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsAccessibilityManager_TouchExplorationStateChangeListener {
  fn as_accessibility_manager_touch_exploration_state_change_listener(Self) -> AccessibilityManager_TouchExplorationStateChangeListener
}

///|
pub impl IsAccessibilityManager_TouchExplorationStateChangeListener for AccessibilityManager_TouchExplorationStateChangeListener with fn as_accessibility_manager_touch_exploration_state_change_listener(
  self,
) {
  self
}

///|
pub extend AccessibilityManager_TouchExplorationStateChangeListener with IsAccessibilityManager_TouchExplorationStateChangeListener::{
  as_accessibility_manager_touch_exploration_state_change_listener,
}

///|
pub impl @JavaLang.IsObject for AccessibilityManager_TouchExplorationStateChangeListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AccessibilityManager_TouchExplorationStateChangeListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_accessibility_manager_touch_exploration_state_change_listener__on_touch_exploration_state_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityManager$TouchExplorationStateChangeListener",
  b"onTouchExplorationStateChanged", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityManager.TouchExplorationStateChangeListener#onTouchExplorationStateChanged(boolean)>
pub fn AccessibilityManager_TouchExplorationStateChangeListener::on_touch_exploration_state_changed(
  self : AccessibilityManager_TouchExplorationStateChangeListener,
  arg0 : Bool,
) -> Unit {
  m_accessibility_manager_touch_exploration_state_change_listener__on_touch_exploration_state_changed.invoke_void_bool(
    self.0,
    arg0,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] AccessibilityManager_TouchExplorationStateChangeListener::cast(
  obj : T,
) -> AccessibilityManager_TouchExplorationStateChangeListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.view.accessibility.AccessibilityManager$TouchExplorationStateChangeListener.onTouchExplorationStateChanged`.
pub fn AccessibilityManager_TouchExplorationStateChangeListener::implement(
  on_touch_exploration_state_changed : (Bool) -> Unit raise?,
) -> AccessibilityManager_TouchExplorationStateChangeListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [
      b"android/view/accessibility/AccessibilityManager$TouchExplorationStateChangeListener",
    ],
    (__sig, __args) => {
      if __sig == "onTouchExplorationStateChanged(Z)V" && __args.length() >= 1 {
        let __a0 = @JniRuntime.unbox_bool(__args[0])
        on_touch_exploration_state_changed(__a0)
        None
      } else {
        None
      }
    },
  )
  AccessibilityManager_TouchExplorationStateChangeListener::from_jobject(
    __proxy,
  )
}
