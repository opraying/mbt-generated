///|
/// Listener for observing the `AccessibilityEvent` stream.
/// Docs: <https://developer.android.com/reference/android/app/UiAutomation.OnAccessibilityEventListener>
/// java: android.app.UiAutomation$OnAccessibilityEventListener
pub struct UiAutomation_OnAccessibilityEventListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for UiAutomation_OnAccessibilityEventListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UiAutomation_OnAccessibilityEventListener with fn from_jobject(
  obj,
) {
  UiAutomation_OnAccessibilityEventListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for UiAutomation_OnAccessibilityEventListener with fn static_class_name() {
  Some(b"android/app/UiAutomation$OnAccessibilityEventListener")
}

///|
pub impl Eq for UiAutomation_OnAccessibilityEventListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for UiAutomation_OnAccessibilityEventListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UiAutomation_OnAccessibilityEventListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UiAutomation_OnAccessibilityEventListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UiAutomation_OnAccessibilityEventListener with Eq::{equal, not_equal}

///|
pub extend UiAutomation_OnAccessibilityEventListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend UiAutomation_OnAccessibilityEventListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for UiAutomation_OnAccessibilityEventListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "UiAutomation_OnAccessibilityEventListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend UiAutomation_OnAccessibilityEventListener with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsUiAutomation_OnAccessibilityEventListener {
  fn as_ui_automation_on_accessibility_event_listener(Self) -> UiAutomation_OnAccessibilityEventListener
}

///|
pub impl IsUiAutomation_OnAccessibilityEventListener for UiAutomation_OnAccessibilityEventListener with fn as_ui_automation_on_accessibility_event_listener(
  self,
) {
  self
}

///|
pub extend UiAutomation_OnAccessibilityEventListener with IsUiAutomation_OnAccessibilityEventListener::{
  as_ui_automation_on_accessibility_event_listener,
}

///|
pub impl @JavaLang.IsObject for UiAutomation_OnAccessibilityEventListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend UiAutomation_OnAccessibilityEventListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_ui_automation_on_accessibility_event_listener__on_accessibility_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/UiAutomation$OnAccessibilityEventListener", b"onAccessibilityEvent",
  b"(Landroid/view/accessibility/AccessibilityEvent;)V", false,
)

///|
/// Callback for receiving an `AccessibilityEvent`.
/// Docs: <https://developer.android.com/reference/android/app/UiAutomation.OnAccessibilityEventListener#onAccessibilityEvent(android.view.accessibility.AccessibilityEvent)>
pub fn[T : @AndroidViewAccessibility.IsAccessibilityEvent] UiAutomation_OnAccessibilityEventListener::on_accessibility_event(
  self : UiAutomation_OnAccessibilityEventListener,
  event : T,
) -> Unit {
  m_ui_automation_on_accessibility_event_listener__on_accessibility_event.invoke_void_obj(
    self.0,
    event.as_accessibility_event().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] UiAutomation_OnAccessibilityEventListener::cast(
  obj : T,
) -> UiAutomation_OnAccessibilityEventListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.app.UiAutomation$OnAccessibilityEventListener.onAccessibilityEvent`.
pub fn UiAutomation_OnAccessibilityEventListener::implement(
  on_accessibility_event : (@AndroidViewAccessibility.AccessibilityEvent?) -> Unit raise?,
) -> UiAutomation_OnAccessibilityEventListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/app/UiAutomation$OnAccessibilityEventListener"],
    (__sig, __args) => {
      if __sig ==
        "onAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)V" &&
        __args.length() >= 1 {
        let __a0 : @AndroidViewAccessibility.AccessibilityEvent? = match
          __args[0] {
          None => None
          Some(obj) =>
            Some(
              @AndroidViewAccessibility.AccessibilityEvent::from_jobject(obj),
            )
        }
        on_accessibility_event(__a0)
        None
      } else {
        None
      }
    },
  )
  UiAutomation_OnAccessibilityEventListener::from_jobject(__proxy)
}
