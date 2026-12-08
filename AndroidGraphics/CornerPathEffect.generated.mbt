///|
/// Docs: <https://developer.android.com/reference/android/graphics/CornerPathEffect>
/// java: android.graphics.CornerPathEffect
pub struct CornerPathEffect(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CornerPathEffect with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CornerPathEffect with fn from_jobject(obj) {
  CornerPathEffect(obj)
}

///|
pub impl @JniRuntime.JavaObject for CornerPathEffect with fn static_class_name() {
  Some(b"android/graphics/CornerPathEffect")
}

///|
pub impl Eq for CornerPathEffect with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CornerPathEffect with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CornerPathEffect with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CornerPathEffect with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CornerPathEffect with Eq::{equal, not_equal}

///|
pub extend CornerPathEffect with Hash::{hash_combine, hash}

///|
pub extend CornerPathEffect with Show::{output, to_string}

///|
pub impl @debug.Debug for CornerPathEffect with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CornerPathEffect",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CornerPathEffect with @debug.Debug::{to_repr}

///|
pub(open) trait IsCornerPathEffect {
  fn as_corner_path_effect(Self) -> CornerPathEffect
}

///|
pub impl IsCornerPathEffect for CornerPathEffect with fn as_corner_path_effect(
  self,
) {
  self
}

///|
pub extend CornerPathEffect with IsCornerPathEffect::{as_corner_path_effect}

///|
pub impl IsPathEffect for CornerPathEffect with fn as_path_effect(self) {
  PathEffect::from_jobject(self.0)
}

///|
pub extend CornerPathEffect with IsPathEffect::{as_path_effect}

///|
pub impl @JavaLang.IsObject for CornerPathEffect with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CornerPathEffect with @JavaLang.IsObject::{as_object}

///|
let m_corner_path_effect__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/CornerPathEffect", b"<init>", b"(F)V", false,
)

///|
/// Transforms geometries that are drawn (either STROKE or FILL styles) by replacing any sharp angles between line segments into rounded angles of the specified radius.
/// Docs: <https://developer.android.com/reference/android/graphics/CornerPathEffect#CornerPathEffect(float)>
pub fn CornerPathEffect::new(radius : Float) -> CornerPathEffect {
  let args = m_corner_path_effect__new.borrow_args(1)
  args.set_f32(0, radius)
  let made = m_corner_path_effect__new.invoke_new(args)
  m_corner_path_effect__new.release_args()
  match made {
    Some(obj) => CornerPathEffect::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CornerPathEffect::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] CornerPathEffect::cast(
  obj : T,
) -> CornerPathEffect? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/PathEffect#finalize()>
pub fn CornerPathEffect::finalize(
  self : CornerPathEffect,
) -> Unit raise @JniRuntime.JniError {
  self.as_path_effect().finalize()
}
