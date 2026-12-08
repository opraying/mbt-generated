///|
/// Detects various gestures and events using the supplied `MotionEvent`s.
/// Docs: <https://developer.android.com/reference/android/view/GestureDetector>
/// java: android.view.GestureDetector
pub struct GestureDetector(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for GestureDetector with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for GestureDetector with fn from_jobject(obj) {
  GestureDetector(obj)
}

///|
pub impl @JniRuntime.JavaObject for GestureDetector with fn static_class_name() {
  Some(b"android/view/GestureDetector")
}

///|
pub impl Eq for GestureDetector with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for GestureDetector with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for GestureDetector with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend GestureDetector with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend GestureDetector with Eq::{equal, not_equal}

///|
pub extend GestureDetector with Hash::{hash_combine, hash}

///|
pub extend GestureDetector with Show::{output, to_string}

///|
pub impl @debug.Debug for GestureDetector with fn to_repr(self) {
  @debug.Repr::opaque_(
    "GestureDetector",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend GestureDetector with @debug.Debug::{to_repr}

///|
pub(open) trait IsGestureDetector {
  fn as_gesture_detector(Self) -> GestureDetector
}

///|
pub impl IsGestureDetector for GestureDetector with fn as_gesture_detector(self) {
  self
}

///|
pub extend GestureDetector with IsGestureDetector::{as_gesture_detector}

///|
pub impl @JavaLang.IsObject for GestureDetector with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend GestureDetector with @JavaLang.IsObject::{as_object}

///|
let m_gesture_detector__is_longpress_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/GestureDetector", b"isLongpressEnabled", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/GestureDetector#isLongpressEnabled()>
pub fn GestureDetector::is_longpress_enabled(self : GestureDetector) -> Bool {
  let value = m_gesture_detector__is_longpress_enabled.invoke_bool_0(self.0)
  value
}

///|
let m_gesture_detector__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/GestureDetector", b"<init>", b"(Landroid/view/GestureDetector$OnGestureListener;)V",
  false,
)

///|
/// Creates a GestureDetector with the supplied listener.
/// Docs: <https://developer.android.com/reference/android/view/GestureDetector#GestureDetector(android.view.GestureDetector.OnGestureListener)>
pub fn[T : IsGestureDetector_OnGestureListener] GestureDetector::new(
  listener : T,
) -> GestureDetector {
  let made = m_gesture_detector__new.invoke_new_obj(
    listener.as_gesture_detector_on_gesture_listener().as_jobject(),
  )
  match made {
    Some(obj) => GestureDetector::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      GestureDetector::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_gesture_detector__new_context_on_gesture_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/GestureDetector", b"<init>", b"(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V",
  false,
)

///|
/// Creates a GestureDetector with the supplied listener.
/// Docs: <https://developer.android.com/reference/android/view/GestureDetector#GestureDetector(android.content.Context,%20android.view.GestureDetector.OnGestureListener)>
pub fn[T0 : @AndroidContent.IsContext, T1 : IsGestureDetector_OnGestureListener] GestureDetector::new_context_on_gesture_listener(
  context : T0?,
  listener : T1,
) -> GestureDetector {
  let args = m_gesture_detector__new_context_on_gesture_listener.borrow_args(2)
  let held0 = match context {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_context().as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = listener.as_gesture_detector_on_gesture_listener().as_jobject()
  args.set_obj(1, held1)
  let made = m_gesture_detector__new_context_on_gesture_listener.invoke_new(
    args,
  )
  m_gesture_detector__new_context_on_gesture_listener.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => GestureDetector::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      GestureDetector::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_gesture_detector__new_context_on_gesture_listener_handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/GestureDetector", b"<init>", b"(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;Landroid/os/Handler;)V",
  false,
)

///|
/// Creates a GestureDetector with the supplied listener that runs deferred events on the thread associated with the supplied `Handler`.
/// Docs: <https://developer.android.com/reference/android/view/GestureDetector#GestureDetector(android.content.Context,%20android.view.GestureDetector.OnGestureListener,%20android.os.Handler)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T1 : IsGestureDetector_OnGestureListener,
  T2 : @AndroidOs.IsHandler,
] GestureDetector::new_context_on_gesture_listener_handler(
  context : T0?,
  listener : T1,
  handler : T2?,
) -> GestureDetector {
  let args = m_gesture_detector__new_context_on_gesture_listener_handler.borrow_args(
    3,
  )
  let held0 = match context {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_context().as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = listener.as_gesture_detector_on_gesture_listener().as_jobject()
  args.set_obj(1, held1)
  let held2 = match handler {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_handler().as_jobject()
  }
  args.set_obj(2, held2)
  let made = m_gesture_detector__new_context_on_gesture_listener_handler.invoke_new(
    args,
  )
  m_gesture_detector__new_context_on_gesture_listener_handler.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => GestureDetector::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      GestureDetector::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_gesture_detector__new_context_on_gesture_listener_handler_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/GestureDetector", b"<init>", b"(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;Landroid/os/Handler;Z)V",
  false,
)

///|
/// Creates a GestureDetector with the supplied listener that runs deferred events on the thread associated with the supplied `Handler`.
/// Docs: <https://developer.android.com/reference/android/view/GestureDetector#GestureDetector(android.content.Context,%20android.view.GestureDetector.OnGestureListener,%20android.os.Handler,%20boolean)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T1 : IsGestureDetector_OnGestureListener,
  T2 : @AndroidOs.IsHandler,
] GestureDetector::new_context_on_gesture_listener_handler_bool(
  context : T0?,
  listener : T1,
  handler : T2?,
  unused : Bool,
) -> GestureDetector {
  let args = m_gesture_detector__new_context_on_gesture_listener_handler_bool.borrow_args(
    4,
  )
  let held0 = match context {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_context().as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = listener.as_gesture_detector_on_gesture_listener().as_jobject()
  args.set_obj(1, held1)
  let held2 = match handler {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_handler().as_jobject()
  }
  args.set_obj(2, held2)
  args.set_bool(3, unused)
  let made = m_gesture_detector__new_context_on_gesture_listener_handler_bool.invoke_new(
    args,
  )
  m_gesture_detector__new_context_on_gesture_listener_handler_bool.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => GestureDetector::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      GestureDetector::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_gesture_detector__new_handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/GestureDetector", b"<init>", b"(Landroid/view/GestureDetector$OnGestureListener;Landroid/os/Handler;)V",
  false,
)

///|
/// Creates a GestureDetector with the supplied listener.
/// Docs: <https://developer.android.com/reference/android/view/GestureDetector#GestureDetector(android.view.GestureDetector.OnGestureListener,%20android.os.Handler)>
pub fn[T0 : IsGestureDetector_OnGestureListener, T1 : @AndroidOs.IsHandler] GestureDetector::new_handler(
  listener : T0,
  handler : T1?,
) -> GestureDetector {
  let args = m_gesture_detector__new_handler.borrow_args(2)
  let held0 = listener.as_gesture_detector_on_gesture_listener().as_jobject()
  args.set_obj(0, held0)
  let held1 = match handler {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_handler().as_jobject()
  }
  args.set_obj(1, held1)
  let made = m_gesture_detector__new_handler.invoke_new(args)
  m_gesture_detector__new_handler.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => GestureDetector::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      GestureDetector::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_gesture_detector__on_generic_motion_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/GestureDetector", b"onGenericMotionEvent", b"(Landroid/view/MotionEvent;)Z",
  false,
)

///|
/// Analyzes the given generic motion event and if applicable triggers the appropriate callbacks on the `OnGestureListener` supplied.
/// Docs: <https://developer.android.com/reference/android/view/GestureDetector#onGenericMotionEvent(android.view.MotionEvent)>
pub fn[T : IsMotionEvent] GestureDetector::on_generic_motion_event(
  self : GestureDetector,
  ev : T,
) -> Bool {
  let value = m_gesture_detector__on_generic_motion_event.invoke_bool_obj(
    self.0,
    ev.as_motion_event().as_jobject(),
  )
  value
}

///|
let m_gesture_detector__on_touch_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/GestureDetector", b"onTouchEvent", b"(Landroid/view/MotionEvent;)Z",
  false,
)

///|
/// Analyzes the given motion event and if applicable triggers the appropriate callbacks on the `OnGestureListener` supplied.
/// Docs: <https://developer.android.com/reference/android/view/GestureDetector#onTouchEvent(android.view.MotionEvent)>
pub fn[T : IsMotionEvent] GestureDetector::on_touch_event(
  self : GestureDetector,
  ev : T,
) -> Bool {
  let value = m_gesture_detector__on_touch_event.invoke_bool_obj(
    self.0,
    ev.as_motion_event().as_jobject(),
  )
  value
}

///|
let m_gesture_detector__set_context_click_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/GestureDetector", b"setContextClickListener", b"(Landroid/view/GestureDetector$OnContextClickListener;)V",
  false,
)

///|
/// Sets the listener which will be called for context clicks.
/// Docs: <https://developer.android.com/reference/android/view/GestureDetector#setContextClickListener(android.view.GestureDetector.OnContextClickListener)>
pub fn[T : IsGestureDetector_OnContextClickListener] GestureDetector::set_context_click_listener(
  self : GestureDetector,
  on_context_click_listener : T?,
) -> Unit {
  let held0 = match on_context_click_listener {
    None => @JniRuntime.null_object()
    Some(obj) =>
      obj.as_gesture_detector_on_context_click_listener().as_jobject()
  }
  m_gesture_detector__set_context_click_listener.invoke_void_obj(self.0, held0)
}

///|
let m_gesture_detector__set_is_longpress_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/GestureDetector", b"setIsLongpressEnabled", b"(Z)V", false,
)

///|
/// Set whether longpress is enabled, if this is enabled when a user presses and holds down you get a longpress event and nothing further.
/// Docs: <https://developer.android.com/reference/android/view/GestureDetector#setIsLongpressEnabled(boolean)>
pub fn GestureDetector::set_is_longpress_enabled(
  self : GestureDetector,
  is_longpress_enabled : Bool,
) -> Unit {
  m_gesture_detector__set_is_longpress_enabled.invoke_void_bool(
    self.0,
    is_longpress_enabled,
  )
}

///|
let m_gesture_detector__set_on_double_tap_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/GestureDetector", b"setOnDoubleTapListener", b"(Landroid/view/GestureDetector$OnDoubleTapListener;)V",
  false,
)

///|
/// Sets the listener which will be called for double-tap and related gestures.
/// Docs: <https://developer.android.com/reference/android/view/GestureDetector#setOnDoubleTapListener(android.view.GestureDetector.OnDoubleTapListener)>
pub fn[T : IsGestureDetector_OnDoubleTapListener] GestureDetector::set_on_double_tap_listener(
  self : GestureDetector,
  on_double_tap_listener : T?,
) -> Unit {
  let held0 = match on_double_tap_listener {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_gesture_detector_on_double_tap_listener().as_jobject()
  }
  m_gesture_detector__set_on_double_tap_listener.invoke_void_obj(self.0, held0)
}

///|
pub fn[T : @JniRuntime.JavaObject] GestureDetector::cast(
  obj : T,
) -> GestureDetector? {
  @JniRuntime.cast(obj.as_jobject())
}
