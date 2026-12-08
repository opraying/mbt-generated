///|
/// Docs: <https://developer.android.com/reference/android/view/animation/PathInterpolator>
/// java: android.view.animation.PathInterpolator
pub struct PathInterpolator(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PathInterpolator with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PathInterpolator with fn from_jobject(obj) {
  PathInterpolator(obj)
}

///|
pub impl @JniRuntime.JavaObject for PathInterpolator with fn static_class_name() {
  Some(b"android/view/animation/PathInterpolator")
}

///|
pub impl Eq for PathInterpolator with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PathInterpolator with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PathInterpolator with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PathInterpolator with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PathInterpolator with Eq::{equal, not_equal}

///|
pub extend PathInterpolator with Hash::{hash_combine, hash}

///|
pub extend PathInterpolator with Show::{output, to_string}

///|
pub impl @debug.Debug for PathInterpolator with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PathInterpolator",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PathInterpolator with @debug.Debug::{to_repr}

///|
pub(open) trait IsPathInterpolator {
  fn as_path_interpolator(Self) -> PathInterpolator
}

///|
pub impl IsPathInterpolator for PathInterpolator with fn as_path_interpolator(
  self,
) {
  self
}

///|
pub extend PathInterpolator with IsPathInterpolator::{as_path_interpolator}

///|
pub impl @AndroidAnimation.IsTimeInterpolator for PathInterpolator with fn as_time_interpolator(
  self,
) {
  @AndroidAnimation.TimeInterpolator::from_jobject(self.0)
}

///|
pub extend PathInterpolator with @AndroidAnimation.IsTimeInterpolator::{
  as_time_interpolator,
}

///|
pub impl IsBaseInterpolator for PathInterpolator with fn as_base_interpolator(
  self,
) {
  BaseInterpolator::from_jobject(self.0)
}

///|
pub extend PathInterpolator with IsBaseInterpolator::{as_base_interpolator}

///|
pub impl IsInterpolator for PathInterpolator with fn as_interpolator(self) {
  Interpolator::from_jobject(self.0)
}

///|
pub extend PathInterpolator with IsInterpolator::{as_interpolator}

///|
pub impl @JavaLang.IsObject for PathInterpolator with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PathInterpolator with @JavaLang.IsObject::{as_object}

///|
let m_path_interpolator__get_interpolation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/PathInterpolator", b"getInterpolation", b"(F)F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/PathInterpolator#getInterpolation(float)>
pub fn PathInterpolator::get_interpolation(
  self : PathInterpolator,
  t : Float,
) -> Float {
  let args = m_path_interpolator__get_interpolation.borrow_args(1)
  args.set_f32(0, t)
  let value = m_path_interpolator__get_interpolation.invoke_f32(self.0, args)
  m_path_interpolator__get_interpolation.release_args()
  value
}

///|
let m_path_interpolator__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/PathInterpolator", b"<init>", b"(Landroid/graphics/Path;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/PathInterpolator#PathInterpolator(android.graphics.Path)>
pub fn[T : @AndroidGraphics.IsPath] PathInterpolator::new(
  path : T,
) -> PathInterpolator {
  let made = m_path_interpolator__new.invoke_new_obj(
    path.as_path().as_jobject(),
  )
  match made {
    Some(obj) => PathInterpolator::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PathInterpolator::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_path_interpolator__new_context_attribute_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/PathInterpolator", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/PathInterpolator#PathInterpolator(android.content.Context,%20android.util.AttributeSet)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] PathInterpolator::new_context_attribute_set(
  context : T0,
  attrs : T1,
) -> PathInterpolator {
  let args = m_path_interpolator__new_context_attribute_set.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = attrs.as_attribute_set().as_jobject()
  args.set_obj(1, held1)
  let made = m_path_interpolator__new_context_attribute_set.invoke_new(args)
  m_path_interpolator__new_context_attribute_set.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => PathInterpolator::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PathInterpolator::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_path_interpolator__new_float_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/PathInterpolator", b"<init>", b"(FF)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/PathInterpolator#PathInterpolator(float,%20float)>
pub fn PathInterpolator::new_float_float(
  control_x : Float,
  control_y : Float,
) -> PathInterpolator {
  let args = m_path_interpolator__new_float_float.borrow_args(2)
  args.set_f32(0, control_x)
  args.set_f32(1, control_y)
  let made = m_path_interpolator__new_float_float.invoke_new(args)
  m_path_interpolator__new_float_float.release_args()
  match made {
    Some(obj) => PathInterpolator::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PathInterpolator::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_path_interpolator__new_float_float_float_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/PathInterpolator", b"<init>", b"(FFFF)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/PathInterpolator#PathInterpolator(float,%20float,%20float,%20float)>
pub fn PathInterpolator::new_float_float_float_float(
  control_x1 : Float,
  control_y1 : Float,
  control_x2 : Float,
  control_y2 : Float,
) -> PathInterpolator {
  let args = m_path_interpolator__new_float_float_float_float.borrow_args(4)
  args.set_f32(0, control_x1)
  args.set_f32(1, control_y1)
  args.set_f32(2, control_x2)
  args.set_f32(3, control_y2)
  let made = m_path_interpolator__new_float_float_float_float.invoke_new(args)
  m_path_interpolator__new_float_float_float_float.release_args()
  match made {
    Some(obj) => PathInterpolator::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PathInterpolator::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] PathInterpolator::cast(
  obj : T,
) -> PathInterpolator? {
  @JniRuntime.cast(obj.as_jobject())
}
