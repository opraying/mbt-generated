///|
/// Docs: <https://developer.android.com/reference/android/view/animation/AccelerateInterpolator>
/// java: android.view.animation.AccelerateInterpolator
pub struct AccelerateInterpolator(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AccelerateInterpolator with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AccelerateInterpolator with fn from_jobject(
  obj,
) {
  AccelerateInterpolator(obj)
}

///|
pub impl @JniRuntime.JavaObject for AccelerateInterpolator with fn static_class_name() {
  Some(b"android/view/animation/AccelerateInterpolator")
}

///|
pub impl Eq for AccelerateInterpolator with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AccelerateInterpolator with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AccelerateInterpolator with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AccelerateInterpolator with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AccelerateInterpolator with Eq::{equal, not_equal}

///|
pub extend AccelerateInterpolator with Hash::{hash_combine, hash}

///|
pub extend AccelerateInterpolator with Show::{output, to_string}

///|
pub impl @debug.Debug for AccelerateInterpolator with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AccelerateInterpolator",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AccelerateInterpolator with @debug.Debug::{to_repr}

///|
pub(open) trait IsAccelerateInterpolator {
  fn as_accelerate_interpolator(Self) -> AccelerateInterpolator
}

///|
pub impl IsAccelerateInterpolator for AccelerateInterpolator with fn as_accelerate_interpolator(
  self,
) {
  self
}

///|
pub extend AccelerateInterpolator with IsAccelerateInterpolator::{
  as_accelerate_interpolator,
}

///|
pub impl @AndroidAnimation.IsTimeInterpolator for AccelerateInterpolator with fn as_time_interpolator(
  self,
) {
  @AndroidAnimation.TimeInterpolator::from_jobject(self.0)
}

///|
pub extend AccelerateInterpolator with @AndroidAnimation.IsTimeInterpolator::{
  as_time_interpolator,
}

///|
pub impl IsBaseInterpolator for AccelerateInterpolator with fn as_base_interpolator(
  self,
) {
  BaseInterpolator::from_jobject(self.0)
}

///|
pub extend AccelerateInterpolator with IsBaseInterpolator::{
  as_base_interpolator,
}

///|
pub impl IsInterpolator for AccelerateInterpolator with fn as_interpolator(self) {
  Interpolator::from_jobject(self.0)
}

///|
pub extend AccelerateInterpolator with IsInterpolator::{as_interpolator}

///|
pub impl @JavaLang.IsObject for AccelerateInterpolator with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AccelerateInterpolator with @JavaLang.IsObject::{as_object}

///|
let m_accelerate_interpolator__get_interpolation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/AccelerateInterpolator", b"getInterpolation", b"(F)F",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/AccelerateInterpolator#getInterpolation(float)>
pub fn AccelerateInterpolator::get_interpolation(
  self : AccelerateInterpolator,
  input : Float,
) -> Float {
  let args = m_accelerate_interpolator__get_interpolation.borrow_args(1)
  args.set_f32(0, input)
  let value = m_accelerate_interpolator__get_interpolation.invoke_f32(
    self.0,
    args,
  )
  m_accelerate_interpolator__get_interpolation.release_args()
  value
}

///|
let m_accelerate_interpolator__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/AccelerateInterpolator", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/AccelerateInterpolator#AccelerateInterpolator()>
pub fn AccelerateInterpolator::new() -> AccelerateInterpolator {
  let made = m_accelerate_interpolator__new.invoke_new_0()
  match made {
    Some(obj) => AccelerateInterpolator::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AccelerateInterpolator::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_accelerate_interpolator__new_context_attribute_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/AccelerateInterpolator", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/AccelerateInterpolator#AccelerateInterpolator(android.content.Context,%20android.util.AttributeSet)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] AccelerateInterpolator::new_context_attribute_set(
  context : T0,
  attrs : T1,
) -> AccelerateInterpolator {
  let args = m_accelerate_interpolator__new_context_attribute_set.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = attrs.as_attribute_set().as_jobject()
  args.set_obj(1, held1)
  let made = m_accelerate_interpolator__new_context_attribute_set.invoke_new(
    args,
  )
  m_accelerate_interpolator__new_context_attribute_set.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => AccelerateInterpolator::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AccelerateInterpolator::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_accelerate_interpolator__new_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/AccelerateInterpolator", b"<init>", b"(F)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/AccelerateInterpolator#AccelerateInterpolator(float)>
pub fn AccelerateInterpolator::new_float(
  factor : Float,
) -> AccelerateInterpolator {
  let args = m_accelerate_interpolator__new_float.borrow_args(1)
  args.set_f32(0, factor)
  let made = m_accelerate_interpolator__new_float.invoke_new(args)
  m_accelerate_interpolator__new_float.release_args()
  match made {
    Some(obj) => AccelerateInterpolator::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AccelerateInterpolator::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] AccelerateInterpolator::cast(
  obj : T,
) -> AccelerateInterpolator? {
  @JniRuntime.cast(obj.as_jobject())
}
