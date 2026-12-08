///|
/// Docs: <https://developer.android.com/reference/android/view/animation/BaseInterpolator>
/// java: android.view.animation.BaseInterpolator
pub struct BaseInterpolator(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BaseInterpolator with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BaseInterpolator with fn from_jobject(obj) {
  BaseInterpolator(obj)
}

///|
pub impl @JniRuntime.JavaObject for BaseInterpolator with fn static_class_name() {
  Some(b"android/view/animation/BaseInterpolator")
}

///|
pub impl Eq for BaseInterpolator with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BaseInterpolator with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BaseInterpolator with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BaseInterpolator with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BaseInterpolator with Eq::{equal, not_equal}

///|
pub extend BaseInterpolator with Hash::{hash_combine, hash}

///|
pub extend BaseInterpolator with Show::{output, to_string}

///|
pub impl @debug.Debug for BaseInterpolator with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BaseInterpolator",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BaseInterpolator with @debug.Debug::{to_repr}

///|
pub(open) trait IsBaseInterpolator {
  fn as_base_interpolator(Self) -> BaseInterpolator
}

///|
pub impl IsBaseInterpolator for BaseInterpolator with fn as_base_interpolator(
  self,
) {
  self
}

///|
pub extend BaseInterpolator with IsBaseInterpolator::{as_base_interpolator}

///|
pub impl @AndroidAnimation.IsTimeInterpolator for BaseInterpolator with fn as_time_interpolator(
  self,
) {
  @AndroidAnimation.TimeInterpolator::from_jobject(self.0)
}

///|
pub extend BaseInterpolator with @AndroidAnimation.IsTimeInterpolator::{
  as_time_interpolator,
}

///|
pub impl IsInterpolator for BaseInterpolator with fn as_interpolator(self) {
  Interpolator::from_jobject(self.0)
}

///|
pub extend BaseInterpolator with IsInterpolator::{as_interpolator}

///|
pub impl @JavaLang.IsObject for BaseInterpolator with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BaseInterpolator with @JavaLang.IsObject::{as_object}

///|
let m_base_interpolator__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/BaseInterpolator", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/BaseInterpolator#BaseInterpolator()>
pub fn BaseInterpolator::new() -> BaseInterpolator {
  let made = m_base_interpolator__new.invoke_new_0()
  match made {
    Some(obj) => BaseInterpolator::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BaseInterpolator::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] BaseInterpolator::cast(
  obj : T,
) -> BaseInterpolator? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/TimeInterpolator#getInterpolation(float)>
pub fn BaseInterpolator::get_interpolation(
  self : BaseInterpolator,
  input : Float,
) -> Float {
  self.as_time_interpolator().get_interpolation(input)
}
