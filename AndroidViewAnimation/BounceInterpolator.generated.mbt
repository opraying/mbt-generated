///|
/// Docs: <https://developer.android.com/reference/android/view/animation/BounceInterpolator>
/// java: android.view.animation.BounceInterpolator
pub struct BounceInterpolator(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BounceInterpolator with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BounceInterpolator with fn from_jobject(obj) {
  BounceInterpolator(obj)
}

///|
pub impl @JniRuntime.JavaObject for BounceInterpolator with fn static_class_name() {
  Some(b"android/view/animation/BounceInterpolator")
}

///|
pub impl Eq for BounceInterpolator with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BounceInterpolator with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BounceInterpolator with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BounceInterpolator with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BounceInterpolator with Eq::{equal, not_equal}

///|
pub extend BounceInterpolator with Hash::{hash_combine, hash}

///|
pub extend BounceInterpolator with Show::{output, to_string}

///|
pub impl @debug.Debug for BounceInterpolator with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BounceInterpolator",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BounceInterpolator with @debug.Debug::{to_repr}

///|
pub(open) trait IsBounceInterpolator {
  fn as_bounce_interpolator(Self) -> BounceInterpolator
}

///|
pub impl IsBounceInterpolator for BounceInterpolator with fn as_bounce_interpolator(
  self,
) {
  self
}

///|
pub extend BounceInterpolator with IsBounceInterpolator::{
  as_bounce_interpolator,
}

///|
pub impl @AndroidAnimation.IsTimeInterpolator for BounceInterpolator with fn as_time_interpolator(
  self,
) {
  @AndroidAnimation.TimeInterpolator::from_jobject(self.0)
}

///|
pub extend BounceInterpolator with @AndroidAnimation.IsTimeInterpolator::{
  as_time_interpolator,
}

///|
pub impl IsBaseInterpolator for BounceInterpolator with fn as_base_interpolator(
  self,
) {
  BaseInterpolator::from_jobject(self.0)
}

///|
pub extend BounceInterpolator with IsBaseInterpolator::{as_base_interpolator}

///|
pub impl IsInterpolator for BounceInterpolator with fn as_interpolator(self) {
  Interpolator::from_jobject(self.0)
}

///|
pub extend BounceInterpolator with IsInterpolator::{as_interpolator}

///|
pub impl @JavaLang.IsObject for BounceInterpolator with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BounceInterpolator with @JavaLang.IsObject::{as_object}

///|
let m_bounce_interpolator__get_interpolation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/BounceInterpolator", b"getInterpolation", b"(F)F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/BounceInterpolator#getInterpolation(float)>
pub fn BounceInterpolator::get_interpolation(
  self : BounceInterpolator,
  t : Float,
) -> Float {
  let args = m_bounce_interpolator__get_interpolation.borrow_args(1)
  args.set_f32(0, t)
  let value = m_bounce_interpolator__get_interpolation.invoke_f32(self.0, args)
  m_bounce_interpolator__get_interpolation.release_args()
  value
}

///|
let m_bounce_interpolator__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/BounceInterpolator", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/BounceInterpolator#BounceInterpolator()>
pub fn BounceInterpolator::new() -> BounceInterpolator {
  let made = m_bounce_interpolator__new.invoke_new_0()
  match made {
    Some(obj) => BounceInterpolator::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BounceInterpolator::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_bounce_interpolator__new_context_attribute_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/BounceInterpolator", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/BounceInterpolator#BounceInterpolator(android.content.Context,%20android.util.AttributeSet)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] BounceInterpolator::new_context_attribute_set(
  context : T0,
  attrs : T1,
) -> BounceInterpolator {
  let args = m_bounce_interpolator__new_context_attribute_set.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = attrs.as_attribute_set().as_jobject()
  args.set_obj(1, held1)
  let made = m_bounce_interpolator__new_context_attribute_set.invoke_new(args)
  m_bounce_interpolator__new_context_attribute_set.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => BounceInterpolator::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BounceInterpolator::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] BounceInterpolator::cast(
  obj : T,
) -> BounceInterpolator? {
  @JniRuntime.cast(obj.as_jobject())
}
