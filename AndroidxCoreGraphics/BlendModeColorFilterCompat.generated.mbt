///|
/// Helper for accessing ColorFilter APIs on various API levels of the platform
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/BlendModeColorFilterCompat>
/// java: androidx.core.graphics.BlendModeColorFilterCompat
pub struct BlendModeColorFilterCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BlendModeColorFilterCompat with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BlendModeColorFilterCompat with fn from_jobject(
  obj,
) {
  BlendModeColorFilterCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for BlendModeColorFilterCompat with fn static_class_name() {
  Some(b"androidx/core/graphics/BlendModeColorFilterCompat")
}

///|
pub impl Eq for BlendModeColorFilterCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BlendModeColorFilterCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BlendModeColorFilterCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BlendModeColorFilterCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BlendModeColorFilterCompat with Eq::{equal, not_equal}

///|
pub extend BlendModeColorFilterCompat with Hash::{hash_combine, hash}

///|
pub extend BlendModeColorFilterCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for BlendModeColorFilterCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BlendModeColorFilterCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BlendModeColorFilterCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsBlendModeColorFilterCompat {
  fn as_blend_mode_color_filter_compat(Self) -> BlendModeColorFilterCompat
}

///|
pub impl IsBlendModeColorFilterCompat for BlendModeColorFilterCompat with fn as_blend_mode_color_filter_compat(
  self,
) {
  self
}

///|
pub extend BlendModeColorFilterCompat with IsBlendModeColorFilterCompat::{
  as_blend_mode_color_filter_compat,
}

///|
pub impl @JavaLang.IsObject for BlendModeColorFilterCompat with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BlendModeColorFilterCompat with @JavaLang.IsObject::{as_object}

///|
let m_blend_mode_color_filter_compat__create_blend_mode_color_filter_compat : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/BlendModeColorFilterCompat", b"createBlendModeColorFilterCompat",
  b"(ILandroidx/core/graphics/BlendModeCompat;)Landroid/graphics/ColorFilter;", true,
)

///|
/// Convenience method to create ColorFilter in a backward-compatible way.
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/BlendModeColorFilterCompat#createBlendModeColorFilterCompat(int,%20androidx.core.graphics.BlendModeCompat)>
pub fn[T : IsBlendModeCompat] BlendModeColorFilterCompat::create_blend_mode_color_filter_compat(
  color : Int32,
  blend_mode_compat : T,
) -> @AndroidGraphics.ColorFilter? {
  let args = m_blend_mode_color_filter_compat__create_blend_mode_color_filter_compat.borrow_args(
    2,
  )
  args.set_i32(0, color)
  let held1 = blend_mode_compat.as_blend_mode_compat().as_jobject()
  args.set_obj(1, held1)
  let value = m_blend_mode_color_filter_compat__create_blend_mode_color_filter_compat.invoke_static_obj(
    args,
  )
  m_blend_mode_color_filter_compat__create_blend_mode_color_filter_compat.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.ColorFilter::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] BlendModeColorFilterCompat::cast(
  obj : T,
) -> BlendModeColorFilterCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
