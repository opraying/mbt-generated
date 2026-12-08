///|
/// A property defining a color.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ColorBuilders.ColorProp>
/// java: androidx.wear.tiles.ColorBuilders$ColorProp
pub struct ColorBuilders_ColorProp(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ColorBuilders_ColorProp with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ColorBuilders_ColorProp with fn from_jobject(
  obj,
) {
  ColorBuilders_ColorProp(obj)
}

///|
pub impl @JniRuntime.JavaObject for ColorBuilders_ColorProp with fn static_class_name() {
  Some(b"androidx/wear/tiles/ColorBuilders$ColorProp")
}

///|
pub impl Eq for ColorBuilders_ColorProp with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ColorBuilders_ColorProp with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ColorBuilders_ColorProp with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ColorBuilders_ColorProp with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ColorBuilders_ColorProp with Eq::{equal, not_equal}

///|
pub extend ColorBuilders_ColorProp with Hash::{hash_combine, hash}

///|
pub extend ColorBuilders_ColorProp with Show::{output, to_string}

///|
pub impl @debug.Debug for ColorBuilders_ColorProp with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ColorBuilders_ColorProp",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ColorBuilders_ColorProp with @debug.Debug::{to_repr}

///|
pub(open) trait IsColorBuilders_ColorProp {
  fn as_color_builders_color_prop(Self) -> ColorBuilders_ColorProp
}

///|
pub impl IsColorBuilders_ColorProp for ColorBuilders_ColorProp with fn as_color_builders_color_prop(
  self,
) {
  self
}

///|
pub extend ColorBuilders_ColorProp with IsColorBuilders_ColorProp::{
  as_color_builders_color_prop,
}

///|
pub impl @JavaLang.IsObject for ColorBuilders_ColorProp with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ColorBuilders_ColorProp with @JavaLang.IsObject::{as_object}

///|
let m_color_builders_color_prop__argb : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/ColorBuilders$ColorProp", b"getArgb", b"()I", false,
)

///|
/// Gets the color value, in ARGB format.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ColorBuilders.ColorProp#getArgb()>
pub fn ColorBuilders_ColorProp::argb(self : ColorBuilders_ColorProp) -> Int32 {
  let value = m_color_builders_color_prop__argb.invoke_i32_0(self.0)
  value
}

///|
let m_color_builders_color_prop__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/ColorBuilders$ColorProp", b"getFingerprint", b"()Landroidx/wear/protolayout/expression/Fingerprint;",
  false,
)

///|
/// Get the fingerprint for this object, or null if unknown.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ColorBuilders.ColorProp#getFingerprint()>
pub fn ColorBuilders_ColorProp::fingerprint(
  self : ColorBuilders_ColorProp,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_color_builders_color_prop__fingerprint.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ColorBuilders_ColorProp::cast(
  obj : T,
) -> ColorBuilders_ColorProp? {
  @JniRuntime.cast(obj.as_jobject())
}
