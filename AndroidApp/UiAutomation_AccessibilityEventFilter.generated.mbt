///|
/// Listener for filtering accessibility events.
/// Docs: <https://developer.android.com/reference/android/app/UiAutomation.AccessibilityEventFilter>
/// java: android.app.UiAutomation$AccessibilityEventFilter
pub struct UiAutomation_AccessibilityEventFilter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for UiAutomation_AccessibilityEventFilter with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UiAutomation_AccessibilityEventFilter with fn from_jobject(
  obj,
) {
  UiAutomation_AccessibilityEventFilter(obj)
}

///|
pub impl @JniRuntime.JavaObject for UiAutomation_AccessibilityEventFilter with fn static_class_name() {
  Some(b"android/app/UiAutomation$AccessibilityEventFilter")
}

///|
pub impl Eq for UiAutomation_AccessibilityEventFilter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for UiAutomation_AccessibilityEventFilter with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UiAutomation_AccessibilityEventFilter with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UiAutomation_AccessibilityEventFilter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UiAutomation_AccessibilityEventFilter with Eq::{equal, not_equal}

///|
pub extend UiAutomation_AccessibilityEventFilter with Hash::{hash_combine, hash}

///|
pub extend UiAutomation_AccessibilityEventFilter with Show::{output, to_string}

///|
pub impl @debug.Debug for UiAutomation_AccessibilityEventFilter with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "UiAutomation_AccessibilityEventFilter",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend UiAutomation_AccessibilityEventFilter with @debug.Debug::{to_repr}

///|
pub(open) trait IsUiAutomation_AccessibilityEventFilter {
  fn as_ui_automation_accessibility_event_filter(Self) -> UiAutomation_AccessibilityEventFilter
}

///|
pub impl IsUiAutomation_AccessibilityEventFilter for UiAutomation_AccessibilityEventFilter with fn as_ui_automation_accessibility_event_filter(
  self,
) {
  self
}

///|
pub extend UiAutomation_AccessibilityEventFilter with IsUiAutomation_AccessibilityEventFilter::{
  as_ui_automation_accessibility_event_filter,
}

///|
pub impl @JavaLang.IsObject for UiAutomation_AccessibilityEventFilter with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend UiAutomation_AccessibilityEventFilter with @JavaLang.IsObject::{
  as_object,
}

///|
let m_ui_automation_accessibility_event_filter__accept : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/UiAutomation$AccessibilityEventFilter", b"accept", b"(Landroid/view/accessibility/AccessibilityEvent;)Z",
  false,
)

///|
/// Callback for determining whether an event is accepted or it is filtered out.
/// Docs: <https://developer.android.com/reference/android/app/UiAutomation.AccessibilityEventFilter#accept(android.view.accessibility.AccessibilityEvent)>
pub fn[T : @AndroidViewAccessibility.IsAccessibilityEvent] UiAutomation_AccessibilityEventFilter::accept(
  self : UiAutomation_AccessibilityEventFilter,
  event : T,
) -> Bool {
  let value = m_ui_automation_accessibility_event_filter__accept.invoke_bool_obj(
    self.0,
    event.as_accessibility_event().as_jobject(),
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] UiAutomation_AccessibilityEventFilter::cast(
  obj : T,
) -> UiAutomation_AccessibilityEventFilter? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.app.UiAutomation$AccessibilityEventFilter.accept`.
pub fn UiAutomation_AccessibilityEventFilter::implement(
  accept : (@AndroidViewAccessibility.AccessibilityEvent?) -> Bool raise?,
) -> UiAutomation_AccessibilityEventFilter raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/app/UiAutomation$AccessibilityEventFilter"],
    (__sig, __args) => {
      if __sig == "accept(Landroid/view/accessibility/AccessibilityEvent;)Z" &&
        __args.length() >= 1 {
        let __a0 : @AndroidViewAccessibility.AccessibilityEvent? = match
          __args[0] {
          None => None
          Some(obj) =>
            Some(
              @AndroidViewAccessibility.AccessibilityEvent::from_jobject(obj),
            )
        }
        Some(@JniRuntime.box_bool(accept(__a0)))
      } else {
        None
      }
    },
  )
  UiAutomation_AccessibilityEventFilter::from_jobject(__proxy)
}
