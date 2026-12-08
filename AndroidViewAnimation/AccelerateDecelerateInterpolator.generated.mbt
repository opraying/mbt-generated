///|
/// Docs: <https://developer.android.com/reference/android/view/animation/AccelerateDecelerateInterpolator>
/// java: android.view.animation.AccelerateDecelerateInterpolator
pub struct AccelerateDecelerateInterpolator(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AccelerateDecelerateInterpolator with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AccelerateDecelerateInterpolator with fn from_jobject(
  obj,
) {
  AccelerateDecelerateInterpolator(obj)
}

///|
pub impl @JniRuntime.JavaObject for AccelerateDecelerateInterpolator with fn static_class_name() {
  Some(b"android/view/animation/AccelerateDecelerateInterpolator")
}

///|
pub impl Eq for AccelerateDecelerateInterpolator with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AccelerateDecelerateInterpolator with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AccelerateDecelerateInterpolator with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AccelerateDecelerateInterpolator with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AccelerateDecelerateInterpolator with Eq::{equal, not_equal}

///|
pub extend AccelerateDecelerateInterpolator with Hash::{hash_combine, hash}

///|
pub extend AccelerateDecelerateInterpolator with Show::{output, to_string}

///|
pub impl @debug.Debug for AccelerateDecelerateInterpolator with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AccelerateDecelerateInterpolator",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AccelerateDecelerateInterpolator with @debug.Debug::{to_repr}

///|
pub(open) trait IsAccelerateDecelerateInterpolator {
  fn as_accelerate_decelerate_interpolator(Self) -> AccelerateDecelerateInterpolator
}

///|
pub impl IsAccelerateDecelerateInterpolator for AccelerateDecelerateInterpolator with fn as_accelerate_decelerate_interpolator(
  self,
) {
  self
}

///|
pub extend AccelerateDecelerateInterpolator with IsAccelerateDecelerateInterpolator::{
  as_accelerate_decelerate_interpolator,
}

///|
pub impl @AndroidAnimation.IsTimeInterpolator for AccelerateDecelerateInterpolator with fn as_time_interpolator(
  self,
) {
  @AndroidAnimation.TimeInterpolator::from_jobject(self.0)
}

///|
pub extend AccelerateDecelerateInterpolator with @AndroidAnimation.IsTimeInterpolator::{
  as_time_interpolator,
}

///|
pub impl IsBaseInterpolator for AccelerateDecelerateInterpolator with fn as_base_interpolator(
  self,
) {
  BaseInterpolator::from_jobject(self.0)
}

///|
pub extend AccelerateDecelerateInterpolator with IsBaseInterpolator::{
  as_base_interpolator,
}

///|
pub impl IsInterpolator for AccelerateDecelerateInterpolator with fn as_interpolator(
  self,
) {
  Interpolator::from_jobject(self.0)
}

///|
pub extend AccelerateDecelerateInterpolator with IsInterpolator::{
  as_interpolator,
}

///|
pub impl @JavaLang.IsObject for AccelerateDecelerateInterpolator with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AccelerateDecelerateInterpolator with @JavaLang.IsObject::{as_object}

///|
let m_accelerate_decelerate_interpolator__get_interpolation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/AccelerateDecelerateInterpolator", b"getInterpolation",
  b"(F)F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/AccelerateDecelerateInterpolator#getInterpolation(float)>
pub fn AccelerateDecelerateInterpolator::get_interpolation(
  self : AccelerateDecelerateInterpolator,
  input : Float,
) -> Float {
  let args = m_accelerate_decelerate_interpolator__get_interpolation.borrow_args(
    1,
  )
  args.set_f32(0, input)
  let value = m_accelerate_decelerate_interpolator__get_interpolation.invoke_f32(
    self.0,
    args,
  )
  m_accelerate_decelerate_interpolator__get_interpolation.release_args()
  value
}

///|
let m_accelerate_decelerate_interpolator__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/AccelerateDecelerateInterpolator", b"<init>", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/AccelerateDecelerateInterpolator#AccelerateDecelerateInterpolator()>
pub fn AccelerateDecelerateInterpolator::new() -> AccelerateDecelerateInterpolator {
  let made = m_accelerate_decelerate_interpolator__new.invoke_new_0()
  match made {
    Some(obj) => AccelerateDecelerateInterpolator::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AccelerateDecelerateInterpolator::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_accelerate_decelerate_interpolator__new_context_attribute_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/AccelerateDecelerateInterpolator", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/AccelerateDecelerateInterpolator#AccelerateDecelerateInterpolator(android.content.Context,%20android.util.AttributeSet)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] AccelerateDecelerateInterpolator::new_context_attribute_set(
  context : T0,
  attrs : T1,
) -> AccelerateDecelerateInterpolator {
  let args = m_accelerate_decelerate_interpolator__new_context_attribute_set.borrow_args(
    2,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = attrs.as_attribute_set().as_jobject()
  args.set_obj(1, held1)
  let made = m_accelerate_decelerate_interpolator__new_context_attribute_set.invoke_new(
    args,
  )
  m_accelerate_decelerate_interpolator__new_context_attribute_set.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => AccelerateDecelerateInterpolator::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AccelerateDecelerateInterpolator::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] AccelerateDecelerateInterpolator::cast(
  obj : T,
) -> AccelerateDecelerateInterpolator? {
  @JniRuntime.cast(obj.as_jobject())
}
