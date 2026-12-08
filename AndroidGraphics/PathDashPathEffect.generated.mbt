///|
/// Docs: <https://developer.android.com/reference/android/graphics/PathDashPathEffect>
/// java: android.graphics.PathDashPathEffect
pub struct PathDashPathEffect(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PathDashPathEffect with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PathDashPathEffect with fn from_jobject(obj) {
  PathDashPathEffect(obj)
}

///|
pub impl @JniRuntime.JavaObject for PathDashPathEffect with fn static_class_name() {
  Some(b"android/graphics/PathDashPathEffect")
}

///|
pub impl Eq for PathDashPathEffect with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PathDashPathEffect with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PathDashPathEffect with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PathDashPathEffect with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PathDashPathEffect with Eq::{equal, not_equal}

///|
pub extend PathDashPathEffect with Hash::{hash_combine, hash}

///|
pub extend PathDashPathEffect with Show::{output, to_string}

///|
pub impl @debug.Debug for PathDashPathEffect with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PathDashPathEffect",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PathDashPathEffect with @debug.Debug::{to_repr}

///|
pub(open) trait IsPathDashPathEffect {
  fn as_path_dash_path_effect(Self) -> PathDashPathEffect
}

///|
pub impl IsPathDashPathEffect for PathDashPathEffect with fn as_path_dash_path_effect(
  self,
) {
  self
}

///|
pub extend PathDashPathEffect with IsPathDashPathEffect::{
  as_path_dash_path_effect,
}

///|
pub impl IsPathEffect for PathDashPathEffect with fn as_path_effect(self) {
  PathEffect::from_jobject(self.0)
}

///|
pub extend PathDashPathEffect with IsPathEffect::{as_path_effect}

///|
pub impl @JavaLang.IsObject for PathDashPathEffect with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PathDashPathEffect with @JavaLang.IsObject::{as_object}

///|
let m_path_dash_path_effect__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/PathDashPathEffect", b"<init>", b"(Landroid/graphics/Path;FFLandroid/graphics/PathDashPathEffect$Style;)V",
  false,
)

///|
/// Dash the drawn path by stamping it with the specified shape.
/// Docs: <https://developer.android.com/reference/android/graphics/PathDashPathEffect#PathDashPathEffect(android.graphics.Path,%20float,%20float,%20android.graphics.PathDashPathEffect.Style)>
pub fn[T0 : IsPath, T3 : IsPathDashPathEffect_Style] PathDashPathEffect::new(
  shape : T0,
  advance : Float,
  phase : Float,
  style : T3,
) -> PathDashPathEffect {
  let args = m_path_dash_path_effect__new.borrow_args(4)
  let held0 = shape.as_path().as_jobject()
  args.set_obj(0, held0)
  args.set_f32(1, advance)
  args.set_f32(2, phase)
  let held3 = style.as_path_dash_path_effect_style().as_jobject()
  args.set_obj(3, held3)
  let made = m_path_dash_path_effect__new.invoke_new(args)
  m_path_dash_path_effect__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  match made {
    Some(obj) => PathDashPathEffect::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PathDashPathEffect::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] PathDashPathEffect::cast(
  obj : T,
) -> PathDashPathEffect? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/PathEffect#finalize()>
pub fn PathDashPathEffect::finalize(
  self : PathDashPathEffect,
) -> Unit raise @JniRuntime.JniError {
  self.as_path_effect().finalize()
}
