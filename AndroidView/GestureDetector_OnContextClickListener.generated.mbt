///|
/// The listener that is used to notify when a context click occurs.
/// Docs: <https://developer.android.com/reference/android/view/GestureDetector.OnContextClickListener>
/// java: android.view.GestureDetector$OnContextClickListener
pub struct GestureDetector_OnContextClickListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for GestureDetector_OnContextClickListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for GestureDetector_OnContextClickListener with fn from_jobject(
  obj,
) {
  GestureDetector_OnContextClickListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for GestureDetector_OnContextClickListener with fn static_class_name() {
  Some(b"android/view/GestureDetector$OnContextClickListener")
}

///|
pub impl Eq for GestureDetector_OnContextClickListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for GestureDetector_OnContextClickListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for GestureDetector_OnContextClickListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend GestureDetector_OnContextClickListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend GestureDetector_OnContextClickListener with Eq::{equal, not_equal}

///|
pub extend GestureDetector_OnContextClickListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend GestureDetector_OnContextClickListener with Show::{output, to_string}

///|
pub impl @debug.Debug for GestureDetector_OnContextClickListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "GestureDetector_OnContextClickListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend GestureDetector_OnContextClickListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsGestureDetector_OnContextClickListener {
  fn as_gesture_detector_on_context_click_listener(Self) -> GestureDetector_OnContextClickListener
}

///|
pub impl IsGestureDetector_OnContextClickListener for GestureDetector_OnContextClickListener with fn as_gesture_detector_on_context_click_listener(
  self,
) {
  self
}

///|
pub extend GestureDetector_OnContextClickListener with IsGestureDetector_OnContextClickListener::{
  as_gesture_detector_on_context_click_listener,
}

///|
pub impl @JavaLang.IsObject for GestureDetector_OnContextClickListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend GestureDetector_OnContextClickListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_gesture_detector_on_context_click_listener__on_context_click : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/GestureDetector$OnContextClickListener", b"onContextClick", b"(Landroid/view/MotionEvent;)Z",
  false,
)

///|
/// Notified when a context click occurs.
/// Docs: <https://developer.android.com/reference/android/view/GestureDetector.OnContextClickListener#onContextClick(android.view.MotionEvent)>
pub fn[T : IsMotionEvent] GestureDetector_OnContextClickListener::on_context_click(
  self : GestureDetector_OnContextClickListener,
  e : T,
) -> Bool {
  let value = m_gesture_detector_on_context_click_listener__on_context_click.invoke_bool_obj(
    self.0,
    e.as_motion_event().as_jobject(),
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] GestureDetector_OnContextClickListener::cast(
  obj : T,
) -> GestureDetector_OnContextClickListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.view.GestureDetector$OnContextClickListener.onContextClick`.
pub fn GestureDetector_OnContextClickListener::implement(
  on_context_click : (MotionEvent) -> Bool raise?,
) -> GestureDetector_OnContextClickListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/view/GestureDetector$OnContextClickListener"],
    (__sig, __args) => {
      if __sig == "onContextClick(Landroid/view/MotionEvent;)Z" &&
        __args.length() >= 1 {
        let __a0 : MotionEvent = match __args[0] {
          None => {
            @JniRuntime.abort_null()
            MotionEvent::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => MotionEvent::from_jobject(obj)
        }
        Some(@JniRuntime.box_bool(on_context_click(__a0)))
      } else {
        None
      }
    },
  )
  GestureDetector_OnContextClickListener::from_jobject(__proxy)
}
