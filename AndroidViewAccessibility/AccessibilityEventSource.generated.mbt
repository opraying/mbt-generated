///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEventSource>
/// java: android.view.accessibility.AccessibilityEventSource
pub struct AccessibilityEventSource(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AccessibilityEventSource with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AccessibilityEventSource with fn from_jobject(
  obj,
) {
  AccessibilityEventSource(obj)
}

///|
pub impl @JniRuntime.JavaObject for AccessibilityEventSource with fn static_class_name() {
  Some(b"android/view/accessibility/AccessibilityEventSource")
}

///|
pub impl Eq for AccessibilityEventSource with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AccessibilityEventSource with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AccessibilityEventSource with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AccessibilityEventSource with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AccessibilityEventSource with Eq::{equal, not_equal}

///|
pub extend AccessibilityEventSource with Hash::{hash_combine, hash}

///|
pub extend AccessibilityEventSource with Show::{output, to_string}

///|
pub impl @debug.Debug for AccessibilityEventSource with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AccessibilityEventSource",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AccessibilityEventSource with @debug.Debug::{to_repr}

///|
pub(open) trait IsAccessibilityEventSource {
  fn as_accessibility_event_source(Self) -> AccessibilityEventSource
}

///|
pub impl IsAccessibilityEventSource for AccessibilityEventSource with fn as_accessibility_event_source(
  self,
) {
  self
}

///|
pub extend AccessibilityEventSource with IsAccessibilityEventSource::{
  as_accessibility_event_source,
}

///|
pub impl @JavaLang.IsObject for AccessibilityEventSource with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AccessibilityEventSource with @JavaLang.IsObject::{as_object}

///|
let m_accessibility_event_source__send_accessibility_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityEventSource", b"sendAccessibilityEvent",
  b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEventSource#sendAccessibilityEvent(int)>
pub fn AccessibilityEventSource::send_accessibility_event(
  self : AccessibilityEventSource,
  event_type : Int32,
) -> Unit {
  m_accessibility_event_source__send_accessibility_event.invoke_void_i32(
    self.0,
    event_type,
  )
}

///|
let m_accessibility_event_source__send_accessibility_event_unchecked : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityEventSource", b"sendAccessibilityEventUnchecked",
  b"(Landroid/view/accessibility/AccessibilityEvent;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEventSource#sendAccessibilityEventUnchecked(android.view.accessibility.AccessibilityEvent)>
pub fn[T : IsAccessibilityEvent] AccessibilityEventSource::send_accessibility_event_unchecked(
  self : AccessibilityEventSource,
  event : T,
) -> Unit {
  m_accessibility_event_source__send_accessibility_event_unchecked.invoke_void_obj(
    self.0,
    event.as_accessibility_event().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] AccessibilityEventSource::cast(
  obj : T,
) -> AccessibilityEventSource? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.view.accessibility.AccessibilityEventSource`.
pub fn AccessibilityEventSource::implement(
  send_accessibility_event? : (Int32) -> Unit raise?,
  send_accessibility_event_unchecked? : (AccessibilityEvent?) -> Unit raise?,
) -> AccessibilityEventSource raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/view/accessibility/AccessibilityEventSource"],
    (__sig, __args) => {
      if __sig == "sendAccessibilityEvent(I)V" && __args.length() >= 1 {
        match send_accessibility_event {
          None => None
          Some(__cb) => {
            let __a0 = @JniRuntime.unbox_int(__args[0])
            __cb(__a0)
            None
          }
        }
      } else if __sig ==
        "sendAccessibilityEventUnchecked(Landroid/view/accessibility/AccessibilityEvent;)V" &&
        __args.length() >= 1 {
        match send_accessibility_event_unchecked {
          None => None
          Some(__cb) => {
            let __a0 : AccessibilityEvent? = match __args[0] {
              None => None
              Some(obj) => Some(AccessibilityEvent::from_jobject(obj))
            }
            __cb(__a0)
            None
          }
        }
      } else {
        None
      }
    },
  )
  AccessibilityEventSource::from_jobject(__proxy)
}
