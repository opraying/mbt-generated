///|
/// Docs: <https://developer.android.com/reference/android/view/animation/AnticipateOvershootInterpolator>
/// java: android.view.animation.AnticipateOvershootInterpolator
pub struct AnticipateOvershootInterpolator(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AnticipateOvershootInterpolator with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AnticipateOvershootInterpolator with fn from_jobject(
  obj,
) {
  AnticipateOvershootInterpolator(obj)
}

///|
pub impl @JniRuntime.JavaObject for AnticipateOvershootInterpolator with fn static_class_name() {
  Some(b"android/view/animation/AnticipateOvershootInterpolator")
}

///|
pub impl Eq for AnticipateOvershootInterpolator with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AnticipateOvershootInterpolator with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AnticipateOvershootInterpolator with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AnticipateOvershootInterpolator with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AnticipateOvershootInterpolator with Eq::{equal, not_equal}

///|
pub extend AnticipateOvershootInterpolator with Hash::{hash_combine, hash}

///|
pub extend AnticipateOvershootInterpolator with Show::{output, to_string}

///|
pub impl @debug.Debug for AnticipateOvershootInterpolator with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AnticipateOvershootInterpolator",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AnticipateOvershootInterpolator with @debug.Debug::{to_repr}

///|
pub(open) trait IsAnticipateOvershootInterpolator {
  fn as_anticipate_overshoot_interpolator(Self) -> AnticipateOvershootInterpolator
}

///|
pub impl IsAnticipateOvershootInterpolator for AnticipateOvershootInterpolator with fn as_anticipate_overshoot_interpolator(
  self,
) {
  self
}

///|
pub extend AnticipateOvershootInterpolator with IsAnticipateOvershootInterpolator::{
  as_anticipate_overshoot_interpolator,
}

///|
pub impl @AndroidAnimation.IsTimeInterpolator for AnticipateOvershootInterpolator with fn as_time_interpolator(
  self,
) {
  @AndroidAnimation.TimeInterpolator::from_jobject(self.0)
}

///|
pub extend AnticipateOvershootInterpolator with @AndroidAnimation.IsTimeInterpolator::{
  as_time_interpolator,
}

///|
pub impl IsBaseInterpolator for AnticipateOvershootInterpolator with fn as_base_interpolator(
  self,
) {
  BaseInterpolator::from_jobject(self.0)
}

///|
pub extend AnticipateOvershootInterpolator with IsBaseInterpolator::{
  as_base_interpolator,
}

///|
pub impl IsInterpolator for AnticipateOvershootInterpolator with fn as_interpolator(
  self,
) {
  Interpolator::from_jobject(self.0)
}

///|
pub extend AnticipateOvershootInterpolator with IsInterpolator::{
  as_interpolator,
}

///|
pub impl @JavaLang.IsObject for AnticipateOvershootInterpolator with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AnticipateOvershootInterpolator with @JavaLang.IsObject::{as_object}

///|
let m_anticipate_overshoot_interpolator__get_interpolation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/AnticipateOvershootInterpolator", b"getInterpolation",
  b"(F)F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/AnticipateOvershootInterpolator#getInterpolation(float)>
pub fn AnticipateOvershootInterpolator::get_interpolation(
  self : AnticipateOvershootInterpolator,
  t : Float,
) -> Float {
  let args = m_anticipate_overshoot_interpolator__get_interpolation.borrow_args(
    1,
  )
  args.set_f32(0, t)
  let value = m_anticipate_overshoot_interpolator__get_interpolation.invoke_f32(
    self.0,
    args,
  )
  m_anticipate_overshoot_interpolator__get_interpolation.release_args()
  value
}

///|
let m_anticipate_overshoot_interpolator__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/AnticipateOvershootInterpolator", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/AnticipateOvershootInterpolator#AnticipateOvershootInterpolator()>
pub fn AnticipateOvershootInterpolator::new() -> AnticipateOvershootInterpolator {
  let made = m_anticipate_overshoot_interpolator__new.invoke_new_0()
  match made {
    Some(obj) => AnticipateOvershootInterpolator::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AnticipateOvershootInterpolator::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_anticipate_overshoot_interpolator__new_context_attribute_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/AnticipateOvershootInterpolator", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/AnticipateOvershootInterpolator#AnticipateOvershootInterpolator(android.content.Context,%20android.util.AttributeSet)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] AnticipateOvershootInterpolator::new_context_attribute_set(
  context : T0,
  attrs : T1,
) -> AnticipateOvershootInterpolator {
  let args = m_anticipate_overshoot_interpolator__new_context_attribute_set.borrow_args(
    2,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = attrs.as_attribute_set().as_jobject()
  args.set_obj(1, held1)
  let made = m_anticipate_overshoot_interpolator__new_context_attribute_set.invoke_new(
    args,
  )
  m_anticipate_overshoot_interpolator__new_context_attribute_set.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => AnticipateOvershootInterpolator::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AnticipateOvershootInterpolator::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_anticipate_overshoot_interpolator__new_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/AnticipateOvershootInterpolator", b"<init>", b"(F)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/AnticipateOvershootInterpolator#AnticipateOvershootInterpolator(float)>
pub fn AnticipateOvershootInterpolator::new_float(
  tension : Float,
) -> AnticipateOvershootInterpolator {
  let args = m_anticipate_overshoot_interpolator__new_float.borrow_args(1)
  args.set_f32(0, tension)
  let made = m_anticipate_overshoot_interpolator__new_float.invoke_new(args)
  m_anticipate_overshoot_interpolator__new_float.release_args()
  match made {
    Some(obj) => AnticipateOvershootInterpolator::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AnticipateOvershootInterpolator::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_anticipate_overshoot_interpolator__new_float_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/AnticipateOvershootInterpolator", b"<init>", b"(FF)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/AnticipateOvershootInterpolator#AnticipateOvershootInterpolator(float,%20float)>
pub fn AnticipateOvershootInterpolator::new_float_float(
  tension : Float,
  extra_tension : Float,
) -> AnticipateOvershootInterpolator {
  let args = m_anticipate_overshoot_interpolator__new_float_float.borrow_args(2)
  args.set_f32(0, tension)
  args.set_f32(1, extra_tension)
  let made = m_anticipate_overshoot_interpolator__new_float_float.invoke_new(
    args,
  )
  m_anticipate_overshoot_interpolator__new_float_float.release_args()
  match made {
    Some(obj) => AnticipateOvershootInterpolator::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AnticipateOvershootInterpolator::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] AnticipateOvershootInterpolator::cast(
  obj : T,
) -> AnticipateOvershootInterpolator? {
  @JniRuntime.cast(obj.as_jobject())
}
