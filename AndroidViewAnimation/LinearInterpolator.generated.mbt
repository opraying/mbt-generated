///|
/// Docs: <https://developer.android.com/reference/android/view/animation/LinearInterpolator>
/// java: android.view.animation.LinearInterpolator
pub struct LinearInterpolator(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LinearInterpolator with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LinearInterpolator with fn from_jobject(obj) {
  LinearInterpolator(obj)
}

///|
pub impl @JniRuntime.JavaObject for LinearInterpolator with fn static_class_name() {
  Some(b"android/view/animation/LinearInterpolator")
}

///|
pub impl Eq for LinearInterpolator with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LinearInterpolator with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LinearInterpolator with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LinearInterpolator with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LinearInterpolator with Eq::{equal, not_equal}

///|
pub extend LinearInterpolator with Hash::{hash_combine, hash}

///|
pub extend LinearInterpolator with Show::{output, to_string}

///|
pub impl @debug.Debug for LinearInterpolator with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LinearInterpolator",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LinearInterpolator with @debug.Debug::{to_repr}

///|
pub(open) trait IsLinearInterpolator {
  fn as_linear_interpolator(Self) -> LinearInterpolator
}

///|
pub impl IsLinearInterpolator for LinearInterpolator with fn as_linear_interpolator(
  self,
) {
  self
}

///|
pub extend LinearInterpolator with IsLinearInterpolator::{
  as_linear_interpolator,
}

///|
pub impl @AndroidAnimation.IsTimeInterpolator for LinearInterpolator with fn as_time_interpolator(
  self,
) {
  @AndroidAnimation.TimeInterpolator::from_jobject(self.0)
}

///|
pub extend LinearInterpolator with @AndroidAnimation.IsTimeInterpolator::{
  as_time_interpolator,
}

///|
pub impl IsBaseInterpolator for LinearInterpolator with fn as_base_interpolator(
  self,
) {
  BaseInterpolator::from_jobject(self.0)
}

///|
pub extend LinearInterpolator with IsBaseInterpolator::{as_base_interpolator}

///|
pub impl IsInterpolator for LinearInterpolator with fn as_interpolator(self) {
  Interpolator::from_jobject(self.0)
}

///|
pub extend LinearInterpolator with IsInterpolator::{as_interpolator}

///|
pub impl @JavaLang.IsObject for LinearInterpolator with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LinearInterpolator with @JavaLang.IsObject::{as_object}

///|
let m_linear_interpolator__get_interpolation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/LinearInterpolator", b"getInterpolation", b"(F)F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/LinearInterpolator#getInterpolation(float)>
pub fn LinearInterpolator::get_interpolation(
  self : LinearInterpolator,
  input : Float,
) -> Float {
  let args = m_linear_interpolator__get_interpolation.borrow_args(1)
  args.set_f32(0, input)
  let value = m_linear_interpolator__get_interpolation.invoke_f32(self.0, args)
  m_linear_interpolator__get_interpolation.release_args()
  value
}

///|
let m_linear_interpolator__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/LinearInterpolator", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/LinearInterpolator#LinearInterpolator()>
pub fn LinearInterpolator::new() -> LinearInterpolator {
  let made = m_linear_interpolator__new.invoke_new_0()
  match made {
    Some(obj) => LinearInterpolator::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LinearInterpolator::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_linear_interpolator__new_context_attribute_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/LinearInterpolator", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/LinearInterpolator#LinearInterpolator(android.content.Context,%20android.util.AttributeSet)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] LinearInterpolator::new_context_attribute_set(
  context : T0,
  attrs : T1,
) -> LinearInterpolator {
  let args = m_linear_interpolator__new_context_attribute_set.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = attrs.as_attribute_set().as_jobject()
  args.set_obj(1, held1)
  let made = m_linear_interpolator__new_context_attribute_set.invoke_new(args)
  m_linear_interpolator__new_context_attribute_set.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => LinearInterpolator::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LinearInterpolator::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] LinearInterpolator::cast(
  obj : T,
) -> LinearInterpolator? {
  @JniRuntime.cast(obj.as_jobject())
}
