///|
/// Docs: <https://developer.android.com/reference/android/view/animation/CycleInterpolator>
/// java: android.view.animation.CycleInterpolator
pub struct CycleInterpolator(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CycleInterpolator with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CycleInterpolator with fn from_jobject(obj) {
  CycleInterpolator(obj)
}

///|
pub impl @JniRuntime.JavaObject for CycleInterpolator with fn static_class_name() {
  Some(b"android/view/animation/CycleInterpolator")
}

///|
pub impl Eq for CycleInterpolator with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CycleInterpolator with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CycleInterpolator with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CycleInterpolator with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CycleInterpolator with Eq::{equal, not_equal}

///|
pub extend CycleInterpolator with Hash::{hash_combine, hash}

///|
pub extend CycleInterpolator with Show::{output, to_string}

///|
pub impl @debug.Debug for CycleInterpolator with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CycleInterpolator",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CycleInterpolator with @debug.Debug::{to_repr}

///|
pub(open) trait IsCycleInterpolator {
  fn as_cycle_interpolator(Self) -> CycleInterpolator
}

///|
pub impl IsCycleInterpolator for CycleInterpolator with fn as_cycle_interpolator(
  self,
) {
  self
}

///|
pub extend CycleInterpolator with IsCycleInterpolator::{as_cycle_interpolator}

///|
pub impl @AndroidAnimation.IsTimeInterpolator for CycleInterpolator with fn as_time_interpolator(
  self,
) {
  @AndroidAnimation.TimeInterpolator::from_jobject(self.0)
}

///|
pub extend CycleInterpolator with @AndroidAnimation.IsTimeInterpolator::{
  as_time_interpolator,
}

///|
pub impl IsBaseInterpolator for CycleInterpolator with fn as_base_interpolator(
  self,
) {
  BaseInterpolator::from_jobject(self.0)
}

///|
pub extend CycleInterpolator with IsBaseInterpolator::{as_base_interpolator}

///|
pub impl IsInterpolator for CycleInterpolator with fn as_interpolator(self) {
  Interpolator::from_jobject(self.0)
}

///|
pub extend CycleInterpolator with IsInterpolator::{as_interpolator}

///|
pub impl @JavaLang.IsObject for CycleInterpolator with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CycleInterpolator with @JavaLang.IsObject::{as_object}

///|
let m_cycle_interpolator__get_interpolation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/CycleInterpolator", b"getInterpolation", b"(F)F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/CycleInterpolator#getInterpolation(float)>
pub fn CycleInterpolator::get_interpolation(
  self : CycleInterpolator,
  input : Float,
) -> Float {
  let args = m_cycle_interpolator__get_interpolation.borrow_args(1)
  args.set_f32(0, input)
  let value = m_cycle_interpolator__get_interpolation.invoke_f32(self.0, args)
  m_cycle_interpolator__get_interpolation.release_args()
  value
}

///|
let m_cycle_interpolator__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/CycleInterpolator", b"<init>", b"(F)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/CycleInterpolator#CycleInterpolator(float)>
pub fn CycleInterpolator::new(cycles : Float) -> CycleInterpolator {
  let args = m_cycle_interpolator__new.borrow_args(1)
  args.set_f32(0, cycles)
  let made = m_cycle_interpolator__new.invoke_new(args)
  m_cycle_interpolator__new.release_args()
  match made {
    Some(obj) => CycleInterpolator::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CycleInterpolator::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_cycle_interpolator__new_context_attribute_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/CycleInterpolator", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/CycleInterpolator#CycleInterpolator(android.content.Context,%20android.util.AttributeSet)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] CycleInterpolator::new_context_attribute_set(
  context : T0,
  attrs : T1,
) -> CycleInterpolator {
  let args = m_cycle_interpolator__new_context_attribute_set.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = attrs.as_attribute_set().as_jobject()
  args.set_obj(1, held1)
  let made = m_cycle_interpolator__new_context_attribute_set.invoke_new(args)
  m_cycle_interpolator__new_context_attribute_set.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => CycleInterpolator::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CycleInterpolator::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] CycleInterpolator::cast(
  obj : T,
) -> CycleInterpolator? {
  @JniRuntime.cast(obj.as_jobject())
}
