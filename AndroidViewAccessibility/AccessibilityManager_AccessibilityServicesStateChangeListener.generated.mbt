///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityManager.AccessibilityServicesStateChangeListener>
/// java: android.view.accessibility.AccessibilityManager$AccessibilityServicesStateChangeListener
pub struct AccessibilityManager_AccessibilityServicesStateChangeListener(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for AccessibilityManager_AccessibilityServicesStateChangeListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AccessibilityManager_AccessibilityServicesStateChangeListener with fn from_jobject(
  obj,
) {
  AccessibilityManager_AccessibilityServicesStateChangeListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for AccessibilityManager_AccessibilityServicesStateChangeListener with fn static_class_name() {
  Some(
    b"android/view/accessibility/AccessibilityManager$AccessibilityServicesStateChangeListener",
  )
}

///|
pub impl Eq for AccessibilityManager_AccessibilityServicesStateChangeListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for AccessibilityManager_AccessibilityServicesStateChangeListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AccessibilityManager_AccessibilityServicesStateChangeListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AccessibilityManager_AccessibilityServicesStateChangeListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AccessibilityManager_AccessibilityServicesStateChangeListener with Eq::{
  equal,
  not_equal,
}

///|
pub extend AccessibilityManager_AccessibilityServicesStateChangeListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend AccessibilityManager_AccessibilityServicesStateChangeListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for AccessibilityManager_AccessibilityServicesStateChangeListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "AccessibilityManager_AccessibilityServicesStateChangeListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AccessibilityManager_AccessibilityServicesStateChangeListener with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsAccessibilityManager_AccessibilityServicesStateChangeListener {
  fn as_accessibility_manager_accessibility_services_state_change_listener(Self) -> AccessibilityManager_AccessibilityServicesStateChangeListener
}

///|
pub impl IsAccessibilityManager_AccessibilityServicesStateChangeListener for AccessibilityManager_AccessibilityServicesStateChangeListener with fn as_accessibility_manager_accessibility_services_state_change_listener(
  self,
) {
  self
}

///|
pub extend AccessibilityManager_AccessibilityServicesStateChangeListener with IsAccessibilityManager_AccessibilityServicesStateChangeListener::{
  as_accessibility_manager_accessibility_services_state_change_listener,
}

///|
pub impl @JavaLang.IsObject for AccessibilityManager_AccessibilityServicesStateChangeListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AccessibilityManager_AccessibilityServicesStateChangeListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_accessibility_manager_accessibility_services_state_change_listener__on_accessibility_services_state_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityManager$AccessibilityServicesStateChangeListener",
  b"onAccessibilityServicesStateChanged", b"(Landroid/view/accessibility/AccessibilityManager;)V",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityManager.AccessibilityServicesStateChangeListener#onAccessibilityServicesStateChanged(android.view.accessibility.AccessibilityManager)>
pub fn[T : IsAccessibilityManager] AccessibilityManager_AccessibilityServicesStateChangeListener::on_accessibility_services_state_changed(
  self : AccessibilityManager_AccessibilityServicesStateChangeListener,
  arg0 : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_accessibility_manager_accessibility_services_state_change_listener__on_accessibility_services_state_changed.invoke_void_obj(
    self.0,
    arg0.as_accessibility_manager().as_jobject(),
  )
}

///|
pub fn AccessibilityManager_AccessibilityServicesStateChangeListener::on_accessibility_services_state_changed_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject] AccessibilityManager_AccessibilityServicesStateChangeListener::cast(
  obj : T,
) -> AccessibilityManager_AccessibilityServicesStateChangeListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.view.accessibility.AccessibilityManager$AccessibilityServicesStateChangeListener.onAccessibilityServicesStateChanged`.
pub fn AccessibilityManager_AccessibilityServicesStateChangeListener::implement(
  on_accessibility_services_state_changed : (AccessibilityManager) -> Unit raise?,
) -> AccessibilityManager_AccessibilityServicesStateChangeListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [
      b"android/view/accessibility/AccessibilityManager$AccessibilityServicesStateChangeListener",
    ],
    (__sig, __args) => {
      if __sig ==
        "onAccessibilityServicesStateChanged(Landroid/view/accessibility/AccessibilityManager;)V" &&
        __args.length() >= 1 {
        let __a0 : AccessibilityManager = match __args[0] {
          None => {
            @JniRuntime.abort_null()
            AccessibilityManager::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => AccessibilityManager::from_jobject(obj)
        }
        on_accessibility_services_state_changed(__a0)
        None
      } else {
        None
      }
    },
  )
  AccessibilityManager_AccessibilityServicesStateChangeListener::from_jobject(
    __proxy,
  )
}
