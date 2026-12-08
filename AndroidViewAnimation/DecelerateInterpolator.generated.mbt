///|
/// Docs: <https://developer.android.com/reference/android/view/animation/DecelerateInterpolator>
/// java: android.view.animation.DecelerateInterpolator
pub struct DecelerateInterpolator(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DecelerateInterpolator with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DecelerateInterpolator with fn from_jobject(
  obj,
) {
  DecelerateInterpolator(obj)
}

///|
pub impl @JniRuntime.JavaObject for DecelerateInterpolator with fn static_class_name() {
  Some(b"android/view/animation/DecelerateInterpolator")
}

///|
pub impl Eq for DecelerateInterpolator with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DecelerateInterpolator with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DecelerateInterpolator with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DecelerateInterpolator with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DecelerateInterpolator with Eq::{equal, not_equal}

///|
pub extend DecelerateInterpolator with Hash::{hash_combine, hash}

///|
pub extend DecelerateInterpolator with Show::{output, to_string}

///|
pub impl @debug.Debug for DecelerateInterpolator with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DecelerateInterpolator",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DecelerateInterpolator with @debug.Debug::{to_repr}

///|
pub(open) trait IsDecelerateInterpolator {
  fn as_decelerate_interpolator(Self) -> DecelerateInterpolator
}

///|
pub impl IsDecelerateInterpolator for DecelerateInterpolator with fn as_decelerate_interpolator(
  self,
) {
  self
}

///|
pub extend DecelerateInterpolator with IsDecelerateInterpolator::{
  as_decelerate_interpolator,
}

///|
pub impl @AndroidAnimation.IsTimeInterpolator for DecelerateInterpolator with fn as_time_interpolator(
  self,
) {
  @AndroidAnimation.TimeInterpolator::from_jobject(self.0)
}

///|
pub extend DecelerateInterpolator with @AndroidAnimation.IsTimeInterpolator::{
  as_time_interpolator,
}

///|
pub impl IsBaseInterpolator for DecelerateInterpolator with fn as_base_interpolator(
  self,
) {
  BaseInterpolator::from_jobject(self.0)
}

///|
pub extend DecelerateInterpolator with IsBaseInterpolator::{
  as_base_interpolator,
}

///|
pub impl IsInterpolator for DecelerateInterpolator with fn as_interpolator(self) {
  Interpolator::from_jobject(self.0)
}

///|
pub extend DecelerateInterpolator with IsInterpolator::{as_interpolator}

///|
pub impl @JavaLang.IsObject for DecelerateInterpolator with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DecelerateInterpolator with @JavaLang.IsObject::{as_object}

///|
let m_decelerate_interpolator__get_interpolation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/DecelerateInterpolator", b"getInterpolation", b"(F)F",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/DecelerateInterpolator#getInterpolation(float)>
pub fn DecelerateInterpolator::get_interpolation(
  self : DecelerateInterpolator,
  input : Float,
) -> Float {
  let args = m_decelerate_interpolator__get_interpolation.borrow_args(1)
  args.set_f32(0, input)
  let value = m_decelerate_interpolator__get_interpolation.invoke_f32(
    self.0,
    args,
  )
  m_decelerate_interpolator__get_interpolation.release_args()
  value
}

///|
let m_decelerate_interpolator__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/DecelerateInterpolator", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/DecelerateInterpolator#DecelerateInterpolator()>
pub fn DecelerateInterpolator::new() -> DecelerateInterpolator {
  let made = m_decelerate_interpolator__new.invoke_new_0()
  match made {
    Some(obj) => DecelerateInterpolator::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DecelerateInterpolator::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_decelerate_interpolator__new_context_attribute_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/DecelerateInterpolator", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/DecelerateInterpolator#DecelerateInterpolator(android.content.Context,%20android.util.AttributeSet)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] DecelerateInterpolator::new_context_attribute_set(
  context : T0,
  attrs : T1,
) -> DecelerateInterpolator {
  let args = m_decelerate_interpolator__new_context_attribute_set.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = attrs.as_attribute_set().as_jobject()
  args.set_obj(1, held1)
  let made = m_decelerate_interpolator__new_context_attribute_set.invoke_new(
    args,
  )
  m_decelerate_interpolator__new_context_attribute_set.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => DecelerateInterpolator::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DecelerateInterpolator::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_decelerate_interpolator__new_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/DecelerateInterpolator", b"<init>", b"(F)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/DecelerateInterpolator#DecelerateInterpolator(float)>
pub fn DecelerateInterpolator::new_float(
  factor : Float,
) -> DecelerateInterpolator {
  let args = m_decelerate_interpolator__new_float.borrow_args(1)
  args.set_f32(0, factor)
  let made = m_decelerate_interpolator__new_float.invoke_new(args)
  m_decelerate_interpolator__new_float.release_args()
  match made {
    Some(obj) => DecelerateInterpolator::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DecelerateInterpolator::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DecelerateInterpolator::cast(
  obj : T,
) -> DecelerateInterpolator? {
  @JniRuntime.cast(obj.as_jobject())
}
