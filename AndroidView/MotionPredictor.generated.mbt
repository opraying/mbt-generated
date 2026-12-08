///|
/// Calculate motion predictions.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/MotionPredictor>
/// java: android.view.MotionPredictor
pub struct MotionPredictor(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MotionPredictor with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MotionPredictor with fn from_jobject(obj) {
  MotionPredictor(obj)
}

///|
pub impl @JniRuntime.JavaObject for MotionPredictor with fn static_class_name() {
  Some(b"android/view/MotionPredictor")
}

///|
pub impl Eq for MotionPredictor with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MotionPredictor with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MotionPredictor with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MotionPredictor with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MotionPredictor with Eq::{equal, not_equal}

///|
pub extend MotionPredictor with Hash::{hash_combine, hash}

///|
pub extend MotionPredictor with Show::{output, to_string}

///|
pub impl @debug.Debug for MotionPredictor with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MotionPredictor",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MotionPredictor with @debug.Debug::{to_repr}

///|
pub(open) trait IsMotionPredictor {
  fn as_motion_predictor(Self) -> MotionPredictor
}

///|
pub impl IsMotionPredictor for MotionPredictor with fn as_motion_predictor(self) {
  self
}

///|
pub extend MotionPredictor with IsMotionPredictor::{as_motion_predictor}

///|
pub impl @JavaLang.IsObject for MotionPredictor with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MotionPredictor with @JavaLang.IsObject::{as_object}

///|
let m_motion_predictor__is_prediction_available : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionPredictor", b"isPredictionAvailable", b"(II)Z", false,
)

///|
/// Check whether a device supports motion predictions for a given source type.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/MotionPredictor#isPredictionAvailable(int,%20int)>
pub fn MotionPredictor::is_prediction_available(
  self : MotionPredictor,
  device_id : Int32,
  source : Int32,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_motion_predictor__is_prediction_available.borrow_args(2)
  args.set_i32(0, device_id)
  args.set_i32(1, source)
  let value = m_motion_predictor__is_prediction_available.invoke_bool(
    self.0,
    args,
  )
  m_motion_predictor__is_prediction_available.release_args()
  value
}

///|
pub fn MotionPredictor::is_prediction_available_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_motion_predictor__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionPredictor", b"<init>", b"(Landroid/content/Context;)V", false,
)

///|
/// Create a new MotionPredictor for the provided `Context`.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/MotionPredictor#MotionPredictor(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] MotionPredictor::new(
  context : T,
) -> MotionPredictor raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let made = m_motion_predictor__new.invoke_new_obj(
    context.as_context().as_jobject(),
  )
  match made {
    Some(obj) => MotionPredictor::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MotionPredictor::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn MotionPredictor::new_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_motion_predictor__predict : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionPredictor", b"predict", b"(J)Landroid/view/MotionEvent;",
  false,
)

///|
/// Get a predicted event for the gesture that has been provided to `#record`.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/MotionPredictor#predict(long)>
pub fn MotionPredictor::predict(
  self : MotionPredictor,
  prediction_time_nanos : Int64,
) -> MotionEvent? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_motion_predictor__predict.invoke_obj_i64(
    self.0,
    prediction_time_nanos,
  )
  match value {
    None => None
    Some(obj) => Some(MotionEvent::from_jobject(obj))
  }
}

///|
pub fn MotionPredictor::predict_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_motion_predictor__record : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionPredictor", b"record", b"(Landroid/view/MotionEvent;)V", false,
)

///|
/// Record a movement so that in the future, a prediction for the current gesture can be generated.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/MotionPredictor#record(android.view.MotionEvent)>
pub fn[T : IsMotionEvent] MotionPredictor::record(
  self : MotionPredictor,
  event : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_motion_predictor__record.invoke_void_obj(
    self.0,
    event.as_motion_event().as_jobject(),
  )
}

///|
pub fn MotionPredictor::record_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] MotionPredictor::cast(
  obj : T,
) -> MotionPredictor? {
  @JniRuntime.cast(obj.as_jobject())
}
