///|
/// The listener that is used to notify when a double-tap or a confirmed single-tap occur.
/// Docs: <https://developer.android.com/reference/android/view/GestureDetector.OnDoubleTapListener>
/// java: android.view.GestureDetector$OnDoubleTapListener
pub struct GestureDetector_OnDoubleTapListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for GestureDetector_OnDoubleTapListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for GestureDetector_OnDoubleTapListener with fn from_jobject(
  obj,
) {
  GestureDetector_OnDoubleTapListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for GestureDetector_OnDoubleTapListener with fn static_class_name() {
  Some(b"android/view/GestureDetector$OnDoubleTapListener")
}

///|
pub impl Eq for GestureDetector_OnDoubleTapListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for GestureDetector_OnDoubleTapListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for GestureDetector_OnDoubleTapListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend GestureDetector_OnDoubleTapListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend GestureDetector_OnDoubleTapListener with Eq::{equal, not_equal}

///|
pub extend GestureDetector_OnDoubleTapListener with Hash::{hash_combine, hash}

///|
pub extend GestureDetector_OnDoubleTapListener with Show::{output, to_string}

///|
pub impl @debug.Debug for GestureDetector_OnDoubleTapListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "GestureDetector_OnDoubleTapListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend GestureDetector_OnDoubleTapListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsGestureDetector_OnDoubleTapListener {
  fn as_gesture_detector_on_double_tap_listener(Self) -> GestureDetector_OnDoubleTapListener
}

///|
pub impl IsGestureDetector_OnDoubleTapListener for GestureDetector_OnDoubleTapListener with fn as_gesture_detector_on_double_tap_listener(
  self,
) {
  self
}

///|
pub extend GestureDetector_OnDoubleTapListener with IsGestureDetector_OnDoubleTapListener::{
  as_gesture_detector_on_double_tap_listener,
}

///|
pub impl @JavaLang.IsObject for GestureDetector_OnDoubleTapListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend GestureDetector_OnDoubleTapListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_gesture_detector_on_double_tap_listener__on_double_tap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/GestureDetector$OnDoubleTapListener", b"onDoubleTap", b"(Landroid/view/MotionEvent;)Z",
  false,
)

///|
/// Notified when a double-tap occurs.
/// Docs: <https://developer.android.com/reference/android/view/GestureDetector.OnDoubleTapListener#onDoubleTap(android.view.MotionEvent)>
pub fn[T : IsMotionEvent] GestureDetector_OnDoubleTapListener::on_double_tap(
  self : GestureDetector_OnDoubleTapListener,
  e : T,
) -> Bool {
  let value = m_gesture_detector_on_double_tap_listener__on_double_tap.invoke_bool_obj(
    self.0,
    e.as_motion_event().as_jobject(),
  )
  value
}

///|
let m_gesture_detector_on_double_tap_listener__on_double_tap_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/GestureDetector$OnDoubleTapListener", b"onDoubleTapEvent", b"(Landroid/view/MotionEvent;)Z",
  false,
)

///|
/// Notified when an event within a double-tap gesture occurs, including the down, move, and up events.
/// Docs: <https://developer.android.com/reference/android/view/GestureDetector.OnDoubleTapListener#onDoubleTapEvent(android.view.MotionEvent)>
pub fn[T : IsMotionEvent] GestureDetector_OnDoubleTapListener::on_double_tap_event(
  self : GestureDetector_OnDoubleTapListener,
  e : T,
) -> Bool {
  let value = m_gesture_detector_on_double_tap_listener__on_double_tap_event.invoke_bool_obj(
    self.0,
    e.as_motion_event().as_jobject(),
  )
  value
}

///|
let m_gesture_detector_on_double_tap_listener__on_single_tap_confirmed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/GestureDetector$OnDoubleTapListener", b"onSingleTapConfirmed", b"(Landroid/view/MotionEvent;)Z",
  false,
)

///|
/// Notified when a single-tap occurs.
/// Docs: <https://developer.android.com/reference/android/view/GestureDetector.OnDoubleTapListener#onSingleTapConfirmed(android.view.MotionEvent)>
pub fn[T : IsMotionEvent] GestureDetector_OnDoubleTapListener::on_single_tap_confirmed(
  self : GestureDetector_OnDoubleTapListener,
  e : T,
) -> Bool {
  let value = m_gesture_detector_on_double_tap_listener__on_single_tap_confirmed.invoke_bool_obj(
    self.0,
    e.as_motion_event().as_jobject(),
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] GestureDetector_OnDoubleTapListener::cast(
  obj : T,
) -> GestureDetector_OnDoubleTapListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.view.GestureDetector$OnDoubleTapListener`.
pub fn GestureDetector_OnDoubleTapListener::implement(
  on_single_tap_confirmed? : (MotionEvent) -> Bool raise?,
  on_double_tap? : (MotionEvent) -> Bool raise?,
  on_double_tap_event? : (MotionEvent) -> Bool raise?,
) -> GestureDetector_OnDoubleTapListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/view/GestureDetector$OnDoubleTapListener"],
    (__sig, __args) => {
      if __sig == "onSingleTapConfirmed(Landroid/view/MotionEvent;)Z" &&
        __args.length() >= 1 {
        match on_single_tap_confirmed {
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
      } else if __sig == "onDoubleTap(Landroid/view/MotionEvent;)Z" &&
        __args.length() >= 1 {
        match on_double_tap {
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
      } else if __sig == "onDoubleTapEvent(Landroid/view/MotionEvent;)Z" &&
        __args.length() >= 1 {
        match on_double_tap_event {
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
      } else {
        None
      }
    },
  )
  GestureDetector_OnDoubleTapListener::from_jobject(__proxy)
}
