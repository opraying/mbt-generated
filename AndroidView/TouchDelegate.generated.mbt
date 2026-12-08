///|
/// Helper class to handle situations where you want a view to have a larger touch area than its actual view bounds.
/// Docs: <https://developer.android.com/reference/android/view/TouchDelegate>
/// java: android.view.TouchDelegate
pub struct TouchDelegate(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TouchDelegate with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TouchDelegate with fn from_jobject(obj) {
  TouchDelegate(obj)
}

///|
pub impl @JniRuntime.JavaObject for TouchDelegate with fn static_class_name() {
  Some(b"android/view/TouchDelegate")
}

///|
pub impl Eq for TouchDelegate with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TouchDelegate with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TouchDelegate with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TouchDelegate with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TouchDelegate with Eq::{equal, not_equal}

///|
pub extend TouchDelegate with Hash::{hash_combine, hash}

///|
pub extend TouchDelegate with Show::{output, to_string}

///|
pub impl @debug.Debug for TouchDelegate with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TouchDelegate",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TouchDelegate with @debug.Debug::{to_repr}

///|
pub(open) trait IsTouchDelegate {
  fn as_touch_delegate(Self) -> TouchDelegate
}

///|
pub impl IsTouchDelegate for TouchDelegate with fn as_touch_delegate(self) {
  self
}

///|
pub extend TouchDelegate with IsTouchDelegate::{as_touch_delegate}

///|
pub impl @JavaLang.IsObject for TouchDelegate with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TouchDelegate with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/view/TouchDelegate#ABOVE>
pub const TouchDelegate_ABOVE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/TouchDelegate#BELOW>
pub const TouchDelegate_BELOW : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/view/TouchDelegate#TO_LEFT>
pub const TouchDelegate_TO_LEFT : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/view/TouchDelegate#TO_RIGHT>
pub const TouchDelegate_TO_RIGHT : Int32 = 8

///|
let m_touch_delegate__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/TouchDelegate", b"<init>", b"(Landroid/graphics/Rect;Landroid/view/View;)V",
  false,
)

///|
/// Constructor
/// Docs: <https://developer.android.com/reference/android/view/TouchDelegate#TouchDelegate(android.graphics.Rect,%20android.view.View)>
pub fn[T0 : @AndroidGraphics.IsRect, T1 : IsView] TouchDelegate::new(
  bounds : T0,
  delegate_view : T1,
) -> TouchDelegate {
  let args = m_touch_delegate__new.borrow_args(2)
  let held0 = bounds.as_rect().as_jobject()
  args.set_obj(0, held0)
  let held1 = delegate_view.as_view().as_jobject()
  args.set_obj(1, held1)
  let made = m_touch_delegate__new.invoke_new(args)
  m_touch_delegate__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => TouchDelegate::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TouchDelegate::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_touch_delegate__on_touch_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/TouchDelegate", b"onTouchEvent", b"(Landroid/view/MotionEvent;)Z",
  false,
)

///|
/// Forward touch events to the delegate view if the event is within the bounds specified in the constructor.
/// Docs: <https://developer.android.com/reference/android/view/TouchDelegate#onTouchEvent(android.view.MotionEvent)>
pub fn[T : IsMotionEvent] TouchDelegate::on_touch_event(
  self : TouchDelegate,
  event : T,
) -> Bool {
  let value = m_touch_delegate__on_touch_event.invoke_bool_obj(
    self.0,
    event.as_motion_event().as_jobject(),
  )
  value
}

///|
let m_touch_delegate__on_touch_exploration_hover_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/TouchDelegate", b"onTouchExplorationHoverEvent", b"(Landroid/view/MotionEvent;)Z",
  false,
)

///|
/// Forward hover events to the delegate view if the event is within the bounds specified in the constructor and touch exploration is enabled.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/TouchDelegate#onTouchExplorationHoverEvent(android.view.MotionEvent)>
pub fn[T : IsMotionEvent] TouchDelegate::on_touch_exploration_hover_event(
  self : TouchDelegate,
  event : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_touch_delegate__on_touch_exploration_hover_event.invoke_bool_obj(
    self.0,
    event.as_motion_event().as_jobject(),
  )
  value
}

///|
pub fn TouchDelegate::on_touch_exploration_hover_event_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_touch_delegate__touch_delegate_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/TouchDelegate", b"getTouchDelegateInfo", b"()Landroid/view/accessibility/AccessibilityNodeInfo$TouchDelegateInfo;",
  false,
)

///|
/// Return a `TouchDelegateInfo` mapping from regions (in view coordinates) to delegated views for accessibility usage.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/TouchDelegate#getTouchDelegateInfo()>
pub fn TouchDelegate::touch_delegate_info(
  self : TouchDelegate,
) -> @JniRuntime.JObject raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_touch_delegate__touch_delegate_info.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObject::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObject::from_jobject(obj)
  }
}

///|
pub fn TouchDelegate::touch_delegate_info_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] TouchDelegate::cast(
  obj : T,
) -> TouchDelegate? {
  @JniRuntime.cast(obj.as_jobject())
}
