///|
/// Docs: <https://developer.android.com/reference/android/view/animation/AnticipateInterpolator>
/// java: android.view.animation.AnticipateInterpolator
pub struct AnticipateInterpolator(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AnticipateInterpolator with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AnticipateInterpolator with fn from_jobject(
  obj,
) {
  AnticipateInterpolator(obj)
}

///|
pub impl @JniRuntime.JavaObject for AnticipateInterpolator with fn static_class_name() {
  Some(b"android/view/animation/AnticipateInterpolator")
}

///|
pub impl Eq for AnticipateInterpolator with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AnticipateInterpolator with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AnticipateInterpolator with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AnticipateInterpolator with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AnticipateInterpolator with Eq::{equal, not_equal}

///|
pub extend AnticipateInterpolator with Hash::{hash_combine, hash}

///|
pub extend AnticipateInterpolator with Show::{output, to_string}

///|
pub impl @debug.Debug for AnticipateInterpolator with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AnticipateInterpolator",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AnticipateInterpolator with @debug.Debug::{to_repr}

///|
pub(open) trait IsAnticipateInterpolator {
  fn as_anticipate_interpolator(Self) -> AnticipateInterpolator
}

///|
pub impl IsAnticipateInterpolator for AnticipateInterpolator with fn as_anticipate_interpolator(
  self,
) {
  self
}

///|
pub extend AnticipateInterpolator with IsAnticipateInterpolator::{
  as_anticipate_interpolator,
}

///|
pub impl @AndroidAnimation.IsTimeInterpolator for AnticipateInterpolator with fn as_time_interpolator(
  self,
) {
  @AndroidAnimation.TimeInterpolator::from_jobject(self.0)
}

///|
pub extend AnticipateInterpolator with @AndroidAnimation.IsTimeInterpolator::{
  as_time_interpolator,
}

///|
pub impl IsBaseInterpolator for AnticipateInterpolator with fn as_base_interpolator(
  self,
) {
  BaseInterpolator::from_jobject(self.0)
}

///|
pub extend AnticipateInterpolator with IsBaseInterpolator::{
  as_base_interpolator,
}

///|
pub impl IsInterpolator for AnticipateInterpolator with fn as_interpolator(self) {
  Interpolator::from_jobject(self.0)
}

///|
pub extend AnticipateInterpolator with IsInterpolator::{as_interpolator}

///|
pub impl @JavaLang.IsObject for AnticipateInterpolator with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AnticipateInterpolator with @JavaLang.IsObject::{as_object}

///|
let m_anticipate_interpolator__get_interpolation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/AnticipateInterpolator", b"getInterpolation", b"(F)F",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/AnticipateInterpolator#getInterpolation(float)>
pub fn AnticipateInterpolator::get_interpolation(
  self : AnticipateInterpolator,
  t : Float,
) -> Float {
  let args = m_anticipate_interpolator__get_interpolation.borrow_args(1)
  args.set_f32(0, t)
  let value = m_anticipate_interpolator__get_interpolation.invoke_f32(
    self.0,
    args,
  )
  m_anticipate_interpolator__get_interpolation.release_args()
  value
}

///|
let m_anticipate_interpolator__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/AnticipateInterpolator", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/AnticipateInterpolator#AnticipateInterpolator()>
pub fn AnticipateInterpolator::new() -> AnticipateInterpolator {
  let made = m_anticipate_interpolator__new.invoke_new_0()
  match made {
    Some(obj) => AnticipateInterpolator::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AnticipateInterpolator::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_anticipate_interpolator__new_context_attribute_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/AnticipateInterpolator", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/AnticipateInterpolator#AnticipateInterpolator(android.content.Context,%20android.util.AttributeSet)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] AnticipateInterpolator::new_context_attribute_set(
  context : T0,
  attrs : T1,
) -> AnticipateInterpolator {
  let args = m_anticipate_interpolator__new_context_attribute_set.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = attrs.as_attribute_set().as_jobject()
  args.set_obj(1, held1)
  let made = m_anticipate_interpolator__new_context_attribute_set.invoke_new(
    args,
  )
  m_anticipate_interpolator__new_context_attribute_set.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => AnticipateInterpolator::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AnticipateInterpolator::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_anticipate_interpolator__new_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/AnticipateInterpolator", b"<init>", b"(F)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/AnticipateInterpolator#AnticipateInterpolator(float)>
pub fn AnticipateInterpolator::new_float(
  tension : Float,
) -> AnticipateInterpolator {
  let args = m_anticipate_interpolator__new_float.borrow_args(1)
  args.set_f32(0, tension)
  let made = m_anticipate_interpolator__new_float.invoke_new(args)
  m_anticipate_interpolator__new_float.release_args()
  match made {
    Some(obj) => AnticipateInterpolator::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AnticipateInterpolator::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] AnticipateInterpolator::cast(
  obj : T,
) -> AnticipateInterpolator? {
  @JniRuntime.cast(obj.as_jobject())
}
