///|
/// The listener for receiving notifications when gestures occur.
/// Docs: <https://developer.android.com/reference/android/view/ScaleGestureDetector.OnScaleGestureListener>
/// java: android.view.ScaleGestureDetector$OnScaleGestureListener
pub struct ScaleGestureDetector_OnScaleGestureListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ScaleGestureDetector_OnScaleGestureListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ScaleGestureDetector_OnScaleGestureListener with fn from_jobject(
  obj,
) {
  ScaleGestureDetector_OnScaleGestureListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for ScaleGestureDetector_OnScaleGestureListener with fn static_class_name() {
  Some(b"android/view/ScaleGestureDetector$OnScaleGestureListener")
}

///|
pub impl Eq for ScaleGestureDetector_OnScaleGestureListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ScaleGestureDetector_OnScaleGestureListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ScaleGestureDetector_OnScaleGestureListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ScaleGestureDetector_OnScaleGestureListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ScaleGestureDetector_OnScaleGestureListener with Eq::{
  equal,
  not_equal,
}

///|
pub extend ScaleGestureDetector_OnScaleGestureListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ScaleGestureDetector_OnScaleGestureListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ScaleGestureDetector_OnScaleGestureListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ScaleGestureDetector_OnScaleGestureListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ScaleGestureDetector_OnScaleGestureListener with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsScaleGestureDetector_OnScaleGestureListener {
  fn as_scale_gesture_detector_on_scale_gesture_listener(Self) -> ScaleGestureDetector_OnScaleGestureListener
}

///|
pub impl IsScaleGestureDetector_OnScaleGestureListener for ScaleGestureDetector_OnScaleGestureListener with fn as_scale_gesture_detector_on_scale_gesture_listener(
  self,
) {
  self
}

///|
pub extend ScaleGestureDetector_OnScaleGestureListener with IsScaleGestureDetector_OnScaleGestureListener::{
  as_scale_gesture_detector_on_scale_gesture_listener,
}

///|
pub impl @JavaLang.IsObject for ScaleGestureDetector_OnScaleGestureListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ScaleGestureDetector_OnScaleGestureListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_scale_gesture_detector_on_scale_gesture_listener__on_scale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ScaleGestureDetector$OnScaleGestureListener", b"onScale", b"(Landroid/view/ScaleGestureDetector;)Z",
  false,
)

///|
/// Responds to scaling events for a gesture in progress.
/// Docs: <https://developer.android.com/reference/android/view/ScaleGestureDetector.OnScaleGestureListener#onScale(android.view.ScaleGestureDetector)>
pub fn[T : IsScaleGestureDetector] ScaleGestureDetector_OnScaleGestureListener::on_scale(
  self : ScaleGestureDetector_OnScaleGestureListener,
  detector : T,
) -> Bool {
  let value = m_scale_gesture_detector_on_scale_gesture_listener__on_scale.invoke_bool_obj(
    self.0,
    detector.as_scale_gesture_detector().as_jobject(),
  )
  value
}

///|
let m_scale_gesture_detector_on_scale_gesture_listener__on_scale_begin : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ScaleGestureDetector$OnScaleGestureListener", b"onScaleBegin", b"(Landroid/view/ScaleGestureDetector;)Z",
  false,
)

///|
/// Responds to the beginning of a scaling gesture.
/// Docs: <https://developer.android.com/reference/android/view/ScaleGestureDetector.OnScaleGestureListener#onScaleBegin(android.view.ScaleGestureDetector)>
pub fn[T : IsScaleGestureDetector] ScaleGestureDetector_OnScaleGestureListener::on_scale_begin(
  self : ScaleGestureDetector_OnScaleGestureListener,
  detector : T,
) -> Bool {
  let value = m_scale_gesture_detector_on_scale_gesture_listener__on_scale_begin.invoke_bool_obj(
    self.0,
    detector.as_scale_gesture_detector().as_jobject(),
  )
  value
}

///|
let m_scale_gesture_detector_on_scale_gesture_listener__on_scale_end : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ScaleGestureDetector$OnScaleGestureListener", b"onScaleEnd", b"(Landroid/view/ScaleGestureDetector;)V",
  false,
)

///|
/// Responds to the end of a scale gesture.
/// Docs: <https://developer.android.com/reference/android/view/ScaleGestureDetector.OnScaleGestureListener#onScaleEnd(android.view.ScaleGestureDetector)>
pub fn[T : IsScaleGestureDetector] ScaleGestureDetector_OnScaleGestureListener::on_scale_end(
  self : ScaleGestureDetector_OnScaleGestureListener,
  detector : T,
) -> Unit {
  m_scale_gesture_detector_on_scale_gesture_listener__on_scale_end.invoke_void_obj(
    self.0,
    detector.as_scale_gesture_detector().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ScaleGestureDetector_OnScaleGestureListener::cast(
  obj : T,
) -> ScaleGestureDetector_OnScaleGestureListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.view.ScaleGestureDetector$OnScaleGestureListener`.
pub fn ScaleGestureDetector_OnScaleGestureListener::implement(
  on_scale? : (ScaleGestureDetector) -> Bool raise?,
  on_scale_begin? : (ScaleGestureDetector) -> Bool raise?,
  on_scale_end? : (ScaleGestureDetector) -> Unit raise?,
) -> ScaleGestureDetector_OnScaleGestureListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/view/ScaleGestureDetector$OnScaleGestureListener"],
    (__sig, __args) => {
      if __sig == "onScale(Landroid/view/ScaleGestureDetector;)Z" &&
        __args.length() >= 1 {
        match on_scale {
          None => Some(@JniRuntime.box_bool(false))
          Some(__cb) => {
            let __a0 : ScaleGestureDetector = match __args[0] {
              None => {
                @JniRuntime.abort_null()
                ScaleGestureDetector::from_jobject(@JniRuntime.null_object())
              }
              Some(obj) => ScaleGestureDetector::from_jobject(obj)
            }
            Some(@JniRuntime.box_bool(__cb(__a0)))
          }
        }
      } else if __sig == "onScaleBegin(Landroid/view/ScaleGestureDetector;)Z" &&
        __args.length() >= 1 {
        match on_scale_begin {
          None => Some(@JniRuntime.box_bool(false))
          Some(__cb) => {
            let __a0 : ScaleGestureDetector = match __args[0] {
              None => {
                @JniRuntime.abort_null()
                ScaleGestureDetector::from_jobject(@JniRuntime.null_object())
              }
              Some(obj) => ScaleGestureDetector::from_jobject(obj)
            }
            Some(@JniRuntime.box_bool(__cb(__a0)))
          }
        }
      } else if __sig == "onScaleEnd(Landroid/view/ScaleGestureDetector;)V" &&
        __args.length() >= 1 {
        match on_scale_end {
          None => None
          Some(__cb) => {
            let __a0 : ScaleGestureDetector = match __args[0] {
              None => {
                @JniRuntime.abort_null()
                ScaleGestureDetector::from_jobject(@JniRuntime.null_object())
              }
              Some(obj) => ScaleGestureDetector::from_jobject(obj)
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
  ScaleGestureDetector_OnScaleGestureListener::from_jobject(__proxy)
}
