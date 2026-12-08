///|
/// A convenience class to extend when you only want to listen for a subset of all the gestures.
/// Docs: <https://developer.android.com/reference/android/view/GestureDetector.SimpleOnGestureListener>
/// java: android.view.GestureDetector$SimpleOnGestureListener
pub struct GestureDetector_SimpleOnGestureListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for GestureDetector_SimpleOnGestureListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for GestureDetector_SimpleOnGestureListener with fn from_jobject(
  obj,
) {
  GestureDetector_SimpleOnGestureListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for GestureDetector_SimpleOnGestureListener with fn static_class_name() {
  Some(b"android/view/GestureDetector$SimpleOnGestureListener")
}

///|
pub impl Eq for GestureDetector_SimpleOnGestureListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for GestureDetector_SimpleOnGestureListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for GestureDetector_SimpleOnGestureListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend GestureDetector_SimpleOnGestureListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend GestureDetector_SimpleOnGestureListener with Eq::{equal, not_equal}

///|
pub extend GestureDetector_SimpleOnGestureListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend GestureDetector_SimpleOnGestureListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for GestureDetector_SimpleOnGestureListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "GestureDetector_SimpleOnGestureListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend GestureDetector_SimpleOnGestureListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsGestureDetector_SimpleOnGestureListener {
  fn as_gesture_detector_simple_on_gesture_listener(Self) -> GestureDetector_SimpleOnGestureListener
}

///|
pub impl IsGestureDetector_SimpleOnGestureListener for GestureDetector_SimpleOnGestureListener with fn as_gesture_detector_simple_on_gesture_listener(
  self,
) {
  self
}

///|
pub extend GestureDetector_SimpleOnGestureListener with IsGestureDetector_SimpleOnGestureListener::{
  as_gesture_detector_simple_on_gesture_listener,
}

///|
pub impl IsGestureDetector_OnContextClickListener for GestureDetector_SimpleOnGestureListener with fn as_gesture_detector_on_context_click_listener(
  self,
) {
  GestureDetector_OnContextClickListener::from_jobject(self.0)
}

///|
pub extend GestureDetector_SimpleOnGestureListener with IsGestureDetector_OnContextClickListener::{
  as_gesture_detector_on_context_click_listener,
}

///|
pub impl IsGestureDetector_OnDoubleTapListener for GestureDetector_SimpleOnGestureListener with fn as_gesture_detector_on_double_tap_listener(
  self,
) {
  GestureDetector_OnDoubleTapListener::from_jobject(self.0)
}

///|
pub extend GestureDetector_SimpleOnGestureListener with IsGestureDetector_OnDoubleTapListener::{
  as_gesture_detector_on_double_tap_listener,
}

///|
pub impl IsGestureDetector_OnGestureListener for GestureDetector_SimpleOnGestureListener with fn as_gesture_detector_on_gesture_listener(
  self,
) {
  GestureDetector_OnGestureListener::from_jobject(self.0)
}

///|
pub extend GestureDetector_SimpleOnGestureListener with IsGestureDetector_OnGestureListener::{
  as_gesture_detector_on_gesture_listener,
}

///|
pub impl @JavaLang.IsObject for GestureDetector_SimpleOnGestureListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend GestureDetector_SimpleOnGestureListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_gesture_detector_simple_on_gesture_listener__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/GestureDetector$SimpleOnGestureListener", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/GestureDetector.SimpleOnGestureListener#SimpleOnGestureListener()>
pub fn GestureDetector_SimpleOnGestureListener::new() -> GestureDetector_SimpleOnGestureListener {
  let made = m_gesture_detector_simple_on_gesture_listener__new.invoke_new_0()
  match made {
    Some(obj) => GestureDetector_SimpleOnGestureListener::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      GestureDetector_SimpleOnGestureListener::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_gesture_detector_simple_on_gesture_listener__on_context_click : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/GestureDetector$SimpleOnGestureListener", b"onContextClick", b"(Landroid/view/MotionEvent;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/GestureDetector.SimpleOnGestureListener#onContextClick(android.view.MotionEvent)>
pub fn[T : IsMotionEvent] GestureDetector_SimpleOnGestureListener::on_context_click(
  self : GestureDetector_SimpleOnGestureListener,
  e : T,
) -> Bool {
  let value = m_gesture_detector_simple_on_gesture_listener__on_context_click.invoke_bool_obj(
    self.0,
    e.as_motion_event().as_jobject(),
  )
  value
}

///|
let m_gesture_detector_simple_on_gesture_listener__on_double_tap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/GestureDetector$SimpleOnGestureListener", b"onDoubleTap", b"(Landroid/view/MotionEvent;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/GestureDetector.SimpleOnGestureListener#onDoubleTap(android.view.MotionEvent)>
pub fn[T : IsMotionEvent] GestureDetector_SimpleOnGestureListener::on_double_tap(
  self : GestureDetector_SimpleOnGestureListener,
  e : T,
) -> Bool {
  let value = m_gesture_detector_simple_on_gesture_listener__on_double_tap.invoke_bool_obj(
    self.0,
    e.as_motion_event().as_jobject(),
  )
  value
}

///|
let m_gesture_detector_simple_on_gesture_listener__on_double_tap_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/GestureDetector$SimpleOnGestureListener", b"onDoubleTapEvent", b"(Landroid/view/MotionEvent;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/GestureDetector.SimpleOnGestureListener#onDoubleTapEvent(android.view.MotionEvent)>
pub fn[T : IsMotionEvent] GestureDetector_SimpleOnGestureListener::on_double_tap_event(
  self : GestureDetector_SimpleOnGestureListener,
  e : T,
) -> Bool {
  let value = m_gesture_detector_simple_on_gesture_listener__on_double_tap_event.invoke_bool_obj(
    self.0,
    e.as_motion_event().as_jobject(),
  )
  value
}

///|
let m_gesture_detector_simple_on_gesture_listener__on_down : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/GestureDetector$SimpleOnGestureListener", b"onDown", b"(Landroid/view/MotionEvent;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/GestureDetector.SimpleOnGestureListener#onDown(android.view.MotionEvent)>
pub fn[T : IsMotionEvent] GestureDetector_SimpleOnGestureListener::on_down(
  self : GestureDetector_SimpleOnGestureListener,
  e : T,
) -> Bool {
  let value = m_gesture_detector_simple_on_gesture_listener__on_down.invoke_bool_obj(
    self.0,
    e.as_motion_event().as_jobject(),
  )
  value
}

///|
let m_gesture_detector_simple_on_gesture_listener__on_fling : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/GestureDetector$SimpleOnGestureListener", b"onFling", b"(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/GestureDetector.SimpleOnGestureListener#onFling(android.view.MotionEvent,%20android.view.MotionEvent,%20float,%20float)>
pub fn[T0 : IsMotionEvent, T1 : IsMotionEvent] GestureDetector_SimpleOnGestureListener::on_fling(
  self : GestureDetector_SimpleOnGestureListener,
  e1 : T0?,
  e2 : T1,
  velocity_x : Float,
  velocity_y : Float,
) -> Bool {
  let args = m_gesture_detector_simple_on_gesture_listener__on_fling.borrow_args(
    4,
  )
  let held0 = match e1 {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_motion_event().as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = e2.as_motion_event().as_jobject()
  args.set_obj(1, held1)
  args.set_f32(2, velocity_x)
  args.set_f32(3, velocity_y)
  let value = m_gesture_detector_simple_on_gesture_listener__on_fling.invoke_bool(
    self.0,
    args,
  )
  m_gesture_detector_simple_on_gesture_listener__on_fling.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_gesture_detector_simple_on_gesture_listener__on_long_press : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/GestureDetector$SimpleOnGestureListener", b"onLongPress", b"(Landroid/view/MotionEvent;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/GestureDetector.SimpleOnGestureListener#onLongPress(android.view.MotionEvent)>
pub fn[T : IsMotionEvent] GestureDetector_SimpleOnGestureListener::on_long_press(
  self : GestureDetector_SimpleOnGestureListener,
  e : T,
) -> Unit {
  m_gesture_detector_simple_on_gesture_listener__on_long_press.invoke_void_obj(
    self.0,
    e.as_motion_event().as_jobject(),
  )
}

///|
let m_gesture_detector_simple_on_gesture_listener__on_scroll : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/GestureDetector$SimpleOnGestureListener", b"onScroll", b"(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/GestureDetector.SimpleOnGestureListener#onScroll(android.view.MotionEvent,%20android.view.MotionEvent,%20float,%20float)>
pub fn[T0 : IsMotionEvent, T1 : IsMotionEvent] GestureDetector_SimpleOnGestureListener::on_scroll(
  self : GestureDetector_SimpleOnGestureListener,
  e1 : T0?,
  e2 : T1,
  distance_x : Float,
  distance_y : Float,
) -> Bool {
  let args = m_gesture_detector_simple_on_gesture_listener__on_scroll.borrow_args(
    4,
  )
  let held0 = match e1 {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_motion_event().as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = e2.as_motion_event().as_jobject()
  args.set_obj(1, held1)
  args.set_f32(2, distance_x)
  args.set_f32(3, distance_y)
  let value = m_gesture_detector_simple_on_gesture_listener__on_scroll.invoke_bool(
    self.0,
    args,
  )
  m_gesture_detector_simple_on_gesture_listener__on_scroll.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_gesture_detector_simple_on_gesture_listener__on_show_press : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/GestureDetector$SimpleOnGestureListener", b"onShowPress", b"(Landroid/view/MotionEvent;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/GestureDetector.SimpleOnGestureListener#onShowPress(android.view.MotionEvent)>
pub fn[T : IsMotionEvent] GestureDetector_SimpleOnGestureListener::on_show_press(
  self : GestureDetector_SimpleOnGestureListener,
  e : T,
) -> Unit {
  m_gesture_detector_simple_on_gesture_listener__on_show_press.invoke_void_obj(
    self.0,
    e.as_motion_event().as_jobject(),
  )
}

///|
let m_gesture_detector_simple_on_gesture_listener__on_single_tap_confirmed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/GestureDetector$SimpleOnGestureListener", b"onSingleTapConfirmed",
  b"(Landroid/view/MotionEvent;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/GestureDetector.SimpleOnGestureListener#onSingleTapConfirmed(android.view.MotionEvent)>
pub fn[T : IsMotionEvent] GestureDetector_SimpleOnGestureListener::on_single_tap_confirmed(
  self : GestureDetector_SimpleOnGestureListener,
  e : T,
) -> Bool {
  let value = m_gesture_detector_simple_on_gesture_listener__on_single_tap_confirmed.invoke_bool_obj(
    self.0,
    e.as_motion_event().as_jobject(),
  )
  value
}

///|
let m_gesture_detector_simple_on_gesture_listener__on_single_tap_up : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/GestureDetector$SimpleOnGestureListener", b"onSingleTapUp", b"(Landroid/view/MotionEvent;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/GestureDetector.SimpleOnGestureListener#onSingleTapUp(android.view.MotionEvent)>
pub fn[T : IsMotionEvent] GestureDetector_SimpleOnGestureListener::on_single_tap_up(
  self : GestureDetector_SimpleOnGestureListener,
  e : T,
) -> Bool {
  let value = m_gesture_detector_simple_on_gesture_listener__on_single_tap_up.invoke_bool_obj(
    self.0,
    e.as_motion_event().as_jobject(),
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] GestureDetector_SimpleOnGestureListener::cast(
  obj : T,
) -> GestureDetector_SimpleOnGestureListener? {
  @JniRuntime.cast(obj.as_jobject())
}
