///|
/// Detects various gestures and events using the supplied `MotionEvent`s.
/// Docs: <https://developer.android.com/reference/androidx/core/view/GestureDetectorCompat>
/// java: androidx.core.view.GestureDetectorCompat
pub struct GestureDetectorCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for GestureDetectorCompat with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for GestureDetectorCompat with fn from_jobject(
  obj,
) {
  GestureDetectorCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for GestureDetectorCompat with fn static_class_name() {
  Some(b"androidx/core/view/GestureDetectorCompat")
}

///|
pub impl Eq for GestureDetectorCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for GestureDetectorCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for GestureDetectorCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend GestureDetectorCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend GestureDetectorCompat with Eq::{equal, not_equal}

///|
pub extend GestureDetectorCompat with Hash::{hash_combine, hash}

///|
pub extend GestureDetectorCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for GestureDetectorCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "GestureDetectorCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend GestureDetectorCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsGestureDetectorCompat {
  fn as_gesture_detector_compat(Self) -> GestureDetectorCompat
}

///|
pub impl IsGestureDetectorCompat for GestureDetectorCompat with fn as_gesture_detector_compat(
  self,
) {
  self
}

///|
pub extend GestureDetectorCompat with IsGestureDetectorCompat::{
  as_gesture_detector_compat,
}

///|
pub impl @JavaLang.IsObject for GestureDetectorCompat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend GestureDetectorCompat with @JavaLang.IsObject::{as_object}

///|
let m_gesture_detector_compat__is_longpress_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/GestureDetectorCompat", b"isLongpressEnabled", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/GestureDetectorCompat#isLongpressEnabled()>
pub fn GestureDetectorCompat::is_longpress_enabled(
  self : GestureDetectorCompat,
) -> Bool {
  let value = m_gesture_detector_compat__is_longpress_enabled.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_gesture_detector_compat__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/GestureDetectorCompat", b"<init>", b"(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V",
  false,
)

///|
/// Creates a GestureDetectorCompat with the supplied listener.
/// Docs: <https://developer.android.com/reference/androidx/core/view/GestureDetectorCompat#GestureDetectorCompat(android.content.Context,%20android.view.GestureDetector.OnGestureListener)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T1 : @AndroidView.IsGestureDetector_OnGestureListener,
] GestureDetectorCompat::new(
  context : T0,
  listener : T1,
) -> GestureDetectorCompat {
  let args = m_gesture_detector_compat__new.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = listener.as_gesture_detector_on_gesture_listener().as_jobject()
  args.set_obj(1, held1)
  let made = m_gesture_detector_compat__new.invoke_new(args)
  m_gesture_detector_compat__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => GestureDetectorCompat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      GestureDetectorCompat::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_gesture_detector_compat__new_handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/GestureDetectorCompat", b"<init>", b"(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;Landroid/os/Handler;)V",
  false,
)

///|
/// Creates a GestureDetectorCompat with the supplied listener.
/// Docs: <https://developer.android.com/reference/androidx/core/view/GestureDetectorCompat#GestureDetectorCompat(android.content.Context,%20android.view.GestureDetector.OnGestureListener,%20android.os.Handler)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T1 : @AndroidView.IsGestureDetector_OnGestureListener,
  T2 : @AndroidOs.IsHandler,
] GestureDetectorCompat::new_handler(
  context : T0,
  listener : T1,
  handler : T2?,
) -> GestureDetectorCompat {
  let args = m_gesture_detector_compat__new_handler.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = listener.as_gesture_detector_on_gesture_listener().as_jobject()
  args.set_obj(1, held1)
  let held2 = match handler {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_handler().as_jobject()
  }
  args.set_obj(2, held2)
  let made = m_gesture_detector_compat__new_handler.invoke_new(args)
  m_gesture_detector_compat__new_handler.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => GestureDetectorCompat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      GestureDetectorCompat::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_gesture_detector_compat__on_touch_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/GestureDetectorCompat", b"onTouchEvent", b"(Landroid/view/MotionEvent;)Z",
  false,
)

///|
/// Analyzes the given motion event and if applicable triggers the appropriate callbacks on the `OnGestureListener` supplied.
/// Docs: <https://developer.android.com/reference/androidx/core/view/GestureDetectorCompat#onTouchEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] GestureDetectorCompat::on_touch_event(
  self : GestureDetectorCompat,
  event : T,
) -> Bool {
  let value = m_gesture_detector_compat__on_touch_event.invoke_bool_obj(
    self.0,
    event.as_motion_event().as_jobject(),
  )
  value
}

///|
let m_gesture_detector_compat__set_is_longpress_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/GestureDetectorCompat", b"setIsLongpressEnabled", b"(Z)V",
  false,
)

///|
/// Set whether longpress is enabled, if this is enabled when a user presses and holds down you get a longpress event and nothing further.
/// Docs: <https://developer.android.com/reference/androidx/core/view/GestureDetectorCompat#setIsLongpressEnabled(boolean)>
pub fn GestureDetectorCompat::set_is_longpress_enabled(
  self : GestureDetectorCompat,
  enabled : Bool,
) -> Unit {
  m_gesture_detector_compat__set_is_longpress_enabled.invoke_void_bool(
    self.0,
    enabled,
  )
}

///|
let m_gesture_detector_compat__set_on_double_tap_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/GestureDetectorCompat", b"setOnDoubleTapListener", b"(Landroid/view/GestureDetector$OnDoubleTapListener;)V",
  false,
)

///|
/// Sets the listener which will be called for double-tap and related gestures.
/// Docs: <https://developer.android.com/reference/androidx/core/view/GestureDetectorCompat#setOnDoubleTapListener(android.view.GestureDetector.OnDoubleTapListener)>
pub fn[T : @AndroidView.IsGestureDetector_OnDoubleTapListener] GestureDetectorCompat::set_on_double_tap_listener(
  self : GestureDetectorCompat,
  listener : T?,
) -> Unit {
  let held0 = match listener {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_gesture_detector_on_double_tap_listener().as_jobject()
  }
  m_gesture_detector_compat__set_on_double_tap_listener.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] GestureDetectorCompat::cast(
  obj : T,
) -> GestureDetectorCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
