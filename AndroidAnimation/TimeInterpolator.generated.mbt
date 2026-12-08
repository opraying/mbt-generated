///|
/// Docs: <https://developer.android.com/reference/android/animation/TimeInterpolator>
/// java: android.animation.TimeInterpolator
pub struct TimeInterpolator(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TimeInterpolator with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TimeInterpolator with fn from_jobject(obj) {
  TimeInterpolator(obj)
}

///|
pub impl @JniRuntime.JavaObject for TimeInterpolator with fn static_class_name() {
  Some(b"android/animation/TimeInterpolator")
}

///|
pub impl Eq for TimeInterpolator with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TimeInterpolator with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TimeInterpolator with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TimeInterpolator with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TimeInterpolator with Eq::{equal, not_equal}

///|
pub extend TimeInterpolator with Hash::{hash_combine, hash}

///|
pub extend TimeInterpolator with Show::{output, to_string}

///|
pub impl @debug.Debug for TimeInterpolator with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TimeInterpolator",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TimeInterpolator with @debug.Debug::{to_repr}

///|
pub(open) trait IsTimeInterpolator {
  fn as_time_interpolator(Self) -> TimeInterpolator
}

///|
pub impl IsTimeInterpolator for TimeInterpolator with fn as_time_interpolator(
  self,
) {
  self
}

///|
pub extend TimeInterpolator with IsTimeInterpolator::{as_time_interpolator}

///|
pub impl @JavaLang.IsObject for TimeInterpolator with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TimeInterpolator with @JavaLang.IsObject::{as_object}

///|
let m_time_interpolator__get_interpolation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/TimeInterpolator", b"getInterpolation", b"(F)F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/TimeInterpolator#getInterpolation(float)>
pub fn TimeInterpolator::get_interpolation(
  self : TimeInterpolator,
  input : Float,
) -> Float {
  let args = m_time_interpolator__get_interpolation.borrow_args(1)
  args.set_f32(0, input)
  let value = m_time_interpolator__get_interpolation.invoke_f32(self.0, args)
  m_time_interpolator__get_interpolation.release_args()
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] TimeInterpolator::cast(
  obj : T,
) -> TimeInterpolator? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.animation.TimeInterpolator.getInterpolation`.
pub fn TimeInterpolator::implement(
  get_interpolation : (Float) -> Float raise?,
) -> TimeInterpolator raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/animation/TimeInterpolator"],
    (__sig, __args) => {
      if __sig == "getInterpolation(F)F" && __args.length() >= 1 {
        let __a0 = @JniRuntime.unbox_float(__args[0])
        Some(@JniRuntime.box_float(get_interpolation(__a0)))
      } else {
        None
      }
    },
  )
  TimeInterpolator::from_jobject(__proxy)
}
