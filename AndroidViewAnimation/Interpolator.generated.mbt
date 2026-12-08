///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Interpolator>
/// java: android.view.animation.Interpolator
pub struct Interpolator(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Interpolator with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Interpolator with fn from_jobject(obj) {
  Interpolator(obj)
}

///|
pub impl @JniRuntime.JavaObject for Interpolator with fn static_class_name() {
  Some(b"android/view/animation/Interpolator")
}

///|
pub impl Eq for Interpolator with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Interpolator with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Interpolator with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Interpolator with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Interpolator with Eq::{equal, not_equal}

///|
pub extend Interpolator with Hash::{hash_combine, hash}

///|
pub extend Interpolator with Show::{output, to_string}

///|
pub impl @debug.Debug for Interpolator with fn to_repr(self) {
  @debug.Repr::opaque_("Interpolator", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Interpolator with @debug.Debug::{to_repr}

///|
pub(open) trait IsInterpolator {
  fn as_interpolator(Self) -> Interpolator
}

///|
pub impl IsInterpolator for Interpolator with fn as_interpolator(self) {
  self
}

///|
pub extend Interpolator with IsInterpolator::{as_interpolator}

///|
pub impl @AndroidAnimation.IsTimeInterpolator for Interpolator with fn as_time_interpolator(
  self,
) {
  @AndroidAnimation.TimeInterpolator::from_jobject(self.0)
}

///|
pub extend Interpolator with @AndroidAnimation.IsTimeInterpolator::{
  as_time_interpolator,
}

///|
pub impl @JavaLang.IsObject for Interpolator with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Interpolator with @JavaLang.IsObject::{as_object}

///|
pub fn[T : @JniRuntime.JavaObject] Interpolator::cast(obj : T) -> Interpolator? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/TimeInterpolator#getInterpolation(float)>
pub fn Interpolator::get_interpolation(
  self : Interpolator,
  input : Float,
) -> Float {
  self.as_time_interpolator().get_interpolation(input)
}

///|
/// Proxy implementing `android.view.animation.Interpolator.getInterpolation`.
pub fn Interpolator::implement(
  get_interpolation : (Float) -> Float raise?,
) -> Interpolator raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/view/animation/Interpolator"],
    (__sig, __args) => {
      if __sig == "getInterpolation(F)F" && __args.length() >= 1 {
        let __a0 = @JniRuntime.unbox_float(__args[0])
        Some(@JniRuntime.box_float(get_interpolation(__a0)))
      } else {
        None
      }
    },
  )
  Interpolator::from_jobject(__proxy)
}
