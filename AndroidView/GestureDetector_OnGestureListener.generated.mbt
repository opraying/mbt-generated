///|
/// The listener that is used to notify when gestures occur.
/// Docs: <https://developer.android.com/reference/android/view/GestureDetector.OnGestureListener>
/// java: android.view.GestureDetector$OnGestureListener
pub struct GestureDetector_OnGestureListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for GestureDetector_OnGestureListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for GestureDetector_OnGestureListener with fn from_jobject(
  obj,
) {
  GestureDetector_OnGestureListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for GestureDetector_OnGestureListener with fn static_class_name() {
  Some(b"android/view/GestureDetector$OnGestureListener")
}

///|
pub impl Eq for GestureDetector_OnGestureListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for GestureDetector_OnGestureListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for GestureDetector_OnGestureListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend GestureDetector_OnGestureListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend GestureDetector_OnGestureListener with Eq::{equal, not_equal}

///|
pub extend GestureDetector_OnGestureListener with Hash::{hash_combine, hash}

///|
pub extend GestureDetector_OnGestureListener with Show::{output, to_string}

///|
pub impl @debug.Debug for GestureDetector_OnGestureListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "GestureDetector_OnGestureListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend GestureDetector_OnGestureListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsGestureDetector_OnGestureListener {
  fn as_gesture_detector_on_gesture_listener(Self) -> GestureDetector_OnGestureListener
}

///|
pub impl IsGestureDetector_OnGestureListener for GestureDetector_OnGestureListener with fn as_gesture_detector_on_gesture_listener(
  self,
) {
  self
}

///|
pub extend GestureDetector_OnGestureListener with IsGestureDetector_OnGestureListener::{
  as_gesture_detector_on_gesture_listener,
}

///|
pub impl @JavaLang.IsObject for GestureDetector_OnGestureListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend GestureDetector_OnGestureListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_gesture_detector_on_gesture_listener__on_down : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/GestureDetector$OnGestureListener", b"onDown", b"(Landroid/view/MotionEvent;)Z",
  false,
)

///|
/// Notified when a tap occurs with the down `MotionEvent` that triggered it.
/// Docs: <https://developer.android.com/reference/android/view/GestureDetector.OnGestureListener#onDown(android.view.MotionEvent)>
pub fn[T : IsMotionEvent] GestureDetector_OnGestureListener::on_down(
  self : GestureDetector_OnGestureListener,
  e : T,
) -> Bool {
  let value = m_gesture_detector_on_gesture_listener__on_down.invoke_bool_obj(
    self.0,
    e.as_motion_event().as_jobject(),
  )
  value
}

///|
let m_gesture_detector_on_gesture_listener__on_fling : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/GestureDetector$OnGestureListener", b"onFling", b"(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z",
  false,
)

///|
/// Notified of a fling event when it occurs with the initial on down `MotionEvent` and the matching up `MotionEvent`.
/// Docs: <https://developer.android.com/reference/android/view/GestureDetector.OnGestureListener#onFling(android.view.MotionEvent,%20android.view.MotionEvent,%20float,%20float)>
pub fn[T0 : IsMotionEvent, T1 : IsMotionEvent] GestureDetector_OnGestureListener::on_fling(
  self : GestureDetector_OnGestureListener,
  e1 : T0?,
  e2 : T1,
  velocity_x : Float,
  velocity_y : Float,
) -> Bool {
  let args = m_gesture_detector_on_gesture_listener__on_fling.borrow_args(4)
  let held0 = match e1 {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_motion_event().as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = e2.as_motion_event().as_jobject()
  args.set_obj(1, held1)
  args.set_f32(2, velocity_x)
  args.set_f32(3, velocity_y)
  let value = m_gesture_detector_on_gesture_listener__on_fling.invoke_bool(
    self.0,
    args,
  )
  m_gesture_detector_on_gesture_listener__on_fling.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_gesture_detector_on_gesture_listener__on_long_press : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/GestureDetector$OnGestureListener", b"onLongPress", b"(Landroid/view/MotionEvent;)V",
  false,
)

///|
/// Notified when a long press occurs with the initial on down `MotionEvent` that trigged it.
/// Docs: <https://developer.android.com/reference/android/view/GestureDetector.OnGestureListener#onLongPress(android.view.MotionEvent)>
pub fn[T : IsMotionEvent] GestureDetector_OnGestureListener::on_long_press(
  self : GestureDetector_OnGestureListener,
  e : T,
) -> Unit {
  m_gesture_detector_on_gesture_listener__on_long_press.invoke_void_obj(
    self.0,
    e.as_motion_event().as_jobject(),
  )
}

///|
let m_gesture_detector_on_gesture_listener__on_scroll : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/GestureDetector$OnGestureListener", b"onScroll", b"(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z",
  false,
)

///|
/// Notified when a scroll occurs with the initial on down `MotionEvent` and the current move `MotionEvent`.
/// Docs: <https://developer.android.com/reference/android/view/GestureDetector.OnGestureListener#onScroll(android.view.MotionEvent,%20android.view.MotionEvent,%20float,%20float)>
pub fn[T0 : IsMotionEvent, T1 : IsMotionEvent] GestureDetector_OnGestureListener::on_scroll(
  self : GestureDetector_OnGestureListener,
  e1 : T0?,
  e2 : T1,
  distance_x : Float,
  distance_y : Float,
) -> Bool {
  let args = m_gesture_detector_on_gesture_listener__on_scroll.borrow_args(4)
  let held0 = match e1 {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_motion_event().as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = e2.as_motion_event().as_jobject()
  args.set_obj(1, held1)
  args.set_f32(2, distance_x)
  args.set_f32(3, distance_y)
  let value = m_gesture_detector_on_gesture_listener__on_scroll.invoke_bool(
    self.0,
    args,
  )
  m_gesture_detector_on_gesture_listener__on_scroll.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_gesture_detector_on_gesture_listener__on_show_press : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/GestureDetector$OnGestureListener", b"onShowPress", b"(Landroid/view/MotionEvent;)V",
  false,
)

///|
/// The user has performed a down `MotionEvent` and not performed a move or up yet.
/// Docs: <https://developer.android.com/reference/android/view/GestureDetector.OnGestureListener#onShowPress(android.view.MotionEvent)>
pub fn[T : IsMotionEvent] GestureDetector_OnGestureListener::on_show_press(
  self : GestureDetector_OnGestureListener,
  e : T,
) -> Unit {
  m_gesture_detector_on_gesture_listener__on_show_press.invoke_void_obj(
    self.0,
    e.as_motion_event().as_jobject(),
  )
}

///|
let m_gesture_detector_on_gesture_listener__on_single_tap_up : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/GestureDetector$OnGestureListener", b"onSingleTapUp", b"(Landroid/view/MotionEvent;)Z",
  false,
)

///|
/// Notified when a tap occurs with the up `MotionEvent` that triggered it.
/// Docs: <https://developer.android.com/reference/android/view/GestureDetector.OnGestureListener#onSingleTapUp(android.view.MotionEvent)>
pub fn[T : IsMotionEvent] GestureDetector_OnGestureListener::on_single_tap_up(
  self : GestureDetector_OnGestureListener,
  e : T,
) -> Bool {
  let value = m_gesture_detector_on_gesture_listener__on_single_tap_up.invoke_bool_obj(
    self.0,
    e.as_motion_event().as_jobject(),
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] GestureDetector_OnGestureListener::cast(
  obj : T,
) -> GestureDetector_OnGestureListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.view.GestureDetector$OnGestureListener`.
pub fn GestureDetector_OnGestureListener::implement(
  on_down? : (MotionEvent) -> Bool raise?,
  on_show_press? : (MotionEvent) -> Unit raise?,
  on_single_tap_up? : (MotionEvent) -> Bool raise?,
  on_scroll? : (MotionEvent?, MotionEvent, Float, Float) -> Bool raise?,
  on_long_press? : (MotionEvent) -> Unit raise?,
  on_fling? : (MotionEvent?, MotionEvent, Float, Float) -> Bool raise?,
) -> GestureDetector_OnGestureListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/view/GestureDetector$OnGestureListener"],
    (__sig, __args) => {
      if __sig == "onDown(Landroid/view/MotionEvent;)Z" && __args.length() >= 1 {
        match on_down {
          None => Some(@JniRuntime.box_bool(false))
          Some(__cb) => {
            let __a0 : MotionEvent = match __args[0] {
              None => {
                @JniRuntime.abort_null()
                MotionEvent::from_jobject(@JniRuntime.null_object())
              }
              Some(obj) => MotionEvent::from_jobject(obj)
            }
            Some(@JniRuntime.box_bool(__cb(__a0)))
          }
        }
      } else if __sig == "onShowPress(Landroid/view/MotionEvent;)V" &&
        __args.length() >= 1 {
        match on_show_press {
          None => None
          Some(__cb) => {
            let __a0 : MotionEvent = match __args[0] {
              None => {
                @JniRuntime.abort_null()
                MotionEvent::from_jobject(@JniRuntime.null_object())
              }
              Some(obj) => MotionEvent::from_jobject(obj)
            }
            __cb(__a0)
            None
          }
        }
      } else if __sig == "onSingleTapUp(Landroid/view/MotionEvent;)Z" &&
        __args.length() >= 1 {
        match on_single_tap_up {
          None => Some(@JniRuntime.box_bool(false))
          Some(__cb) => {
            let __a0 : MotionEvent = match __args[0] {
              None => {
                @JniRuntime.abort_null()
                MotionEvent::from_jobject(@JniRuntime.null_object())
              }
              Some(obj) => MotionEvent::from_jobject(obj)
            }
            Some(@JniRuntime.box_bool(__cb(__a0)))
          }
        }
      } else if __sig ==
        "onScroll(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z" &&
        __args.length() >= 4 {
        match on_scroll {
          None => Some(@JniRuntime.box_bool(false))
          Some(__cb) => {
            let __a0 : MotionEvent? = match __args[0] {
              None => None
              Some(obj) => Some(MotionEvent::from_jobject(obj))
            }
            let __a1 : MotionEvent = match __args[1] {
              None => {
                @JniRuntime.abort_null()
                MotionEvent::from_jobject(@JniRuntime.null_object())
              }
              Some(obj) => MotionEvent::from_jobject(obj)
            }
            let __a2 = @JniRuntime.unbox_float(__args[2])
            let __a3 = @JniRuntime.unbox_float(__args[3])
            Some(@JniRuntime.box_bool(__cb(__a0, __a1, __a2, __a3)))
          }
        }
      } else if __sig == "onLongPress(Landroid/view/MotionEvent;)V" &&
        __args.length() >= 1 {
        match on_long_press {
          None => None
          Some(__cb) => {
            let __a0 : MotionEvent = match __args[0] {
              None => {
                @JniRuntime.abort_null()
                MotionEvent::from_jobject(@JniRuntime.null_object())
              }
              Some(obj) => MotionEvent::from_jobject(obj)
            }
            __cb(__a0)
            None
          }
        }
      } else if __sig ==
        "onFling(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z" &&
        __args.length() >= 4 {
        match on_fling {
          None => Some(@JniRuntime.box_bool(false))
          Some(__cb) => {
            let __a0 : MotionEvent? = match __args[0] {
              None => None
              Some(obj) => Some(MotionEvent::from_jobject(obj))
            }
            let __a1 : MotionEvent = match __args[1] {
              None => {
                @JniRuntime.abort_null()
                MotionEvent::from_jobject(@JniRuntime.null_object())
              }
              Some(obj) => MotionEvent::from_jobject(obj)
            }
            let __a2 = @JniRuntime.unbox_float(__args[2])
            let __a3 = @JniRuntime.unbox_float(__args[3])
            Some(@JniRuntime.box_bool(__cb(__a0, __a1, __a2, __a3)))
          }
        }
      } else {
        None
      }
    },
  )
  GestureDetector_OnGestureListener::from_jobject(__proxy)
}
