///|
/// Docs: <https://developer.android.com/reference/android/view/animation/OvershootInterpolator>
/// java: android.view.animation.OvershootInterpolator
pub struct OvershootInterpolator(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for OvershootInterpolator with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for OvershootInterpolator with fn from_jobject(
  obj,
) {
  OvershootInterpolator(obj)
}

///|
pub impl @JniRuntime.JavaObject for OvershootInterpolator with fn static_class_name() {
  Some(b"android/view/animation/OvershootInterpolator")
}

///|
pub impl Eq for OvershootInterpolator with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for OvershootInterpolator with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for OvershootInterpolator with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend OvershootInterpolator with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend OvershootInterpolator with Eq::{equal, not_equal}

///|
pub extend OvershootInterpolator with Hash::{hash_combine, hash}

///|
pub extend OvershootInterpolator with Show::{output, to_string}

///|
pub impl @debug.Debug for OvershootInterpolator with fn to_repr(self) {
  @debug.Repr::opaque_(
    "OvershootInterpolator",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend OvershootInterpolator with @debug.Debug::{to_repr}

///|
pub(open) trait IsOvershootInterpolator {
  fn as_overshoot_interpolator(Self) -> OvershootInterpolator
}

///|
pub impl IsOvershootInterpolator for OvershootInterpolator with fn as_overshoot_interpolator(
  self,
) {
  self
}

///|
pub extend OvershootInterpolator with IsOvershootInterpolator::{
  as_overshoot_interpolator,
}

///|
pub impl @AndroidAnimation.IsTimeInterpolator for OvershootInterpolator with fn as_time_interpolator(
  self,
) {
  @AndroidAnimation.TimeInterpolator::from_jobject(self.0)
}

///|
pub extend OvershootInterpolator with @AndroidAnimation.IsTimeInterpolator::{
  as_time_interpolator,
}

///|
pub impl IsBaseInterpolator for OvershootInterpolator with fn as_base_interpolator(
  self,
) {
  BaseInterpolator::from_jobject(self.0)
}

///|
pub extend OvershootInterpolator with IsBaseInterpolator::{as_base_interpolator}

///|
pub impl IsInterpolator for OvershootInterpolator with fn as_interpolator(self) {
  Interpolator::from_jobject(self.0)
}

///|
pub extend OvershootInterpolator with IsInterpolator::{as_interpolator}

///|
pub impl @JavaLang.IsObject for OvershootInterpolator with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend OvershootInterpolator with @JavaLang.IsObject::{as_object}

///|
let m_overshoot_interpolator__get_interpolation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/OvershootInterpolator", b"getInterpolation", b"(F)F",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/OvershootInterpolator#getInterpolation(float)>
pub fn OvershootInterpolator::get_interpolation(
  self : OvershootInterpolator,
  t : Float,
) -> Float {
  let args = m_overshoot_interpolator__get_interpolation.borrow_args(1)
  args.set_f32(0, t)
  let value = m_overshoot_interpolator__get_interpolation.invoke_f32(
    self.0,
    args,
  )
  m_overshoot_interpolator__get_interpolation.release_args()
  value
}

///|
let m_overshoot_interpolator__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/OvershootInterpolator", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/OvershootInterpolator#OvershootInterpolator()>
pub fn OvershootInterpolator::new() -> OvershootInterpolator {
  let made = m_overshoot_interpolator__new.invoke_new_0()
  match made {
    Some(obj) => OvershootInterpolator::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      OvershootInterpolator::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_overshoot_interpolator__new_context_attribute_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/OvershootInterpolator", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/OvershootInterpolator#OvershootInterpolator(android.content.Context,%20android.util.AttributeSet)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] OvershootInterpolator::new_context_attribute_set(
  context : T0,
  attrs : T1,
) -> OvershootInterpolator {
  let args = m_overshoot_interpolator__new_context_attribute_set.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = attrs.as_attribute_set().as_jobject()
  args.set_obj(1, held1)
  let made = m_overshoot_interpolator__new_context_attribute_set.invoke_new(
    args,
  )
  m_overshoot_interpolator__new_context_attribute_set.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => OvershootInterpolator::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      OvershootInterpolator::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_overshoot_interpolator__new_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/OvershootInterpolator", b"<init>", b"(F)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/OvershootInterpolator#OvershootInterpolator(float)>
pub fn OvershootInterpolator::new_float(
  tension : Float,
) -> OvershootInterpolator {
  let args = m_overshoot_interpolator__new_float.borrow_args(1)
  args.set_f32(0, tension)
  let made = m_overshoot_interpolator__new_float.invoke_new(args)
  m_overshoot_interpolator__new_float.release_args()
  match made {
    Some(obj) => OvershootInterpolator::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      OvershootInterpolator::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] OvershootInterpolator::cast(
  obj : T,
) -> OvershootInterpolator? {
  @JniRuntime.cast(obj.as_jobject())
}
