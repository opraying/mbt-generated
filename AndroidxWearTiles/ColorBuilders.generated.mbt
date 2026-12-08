///|
/// Builders for color utilities for layout elements.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ColorBuilders>
/// java: androidx.wear.tiles.ColorBuilders
pub struct ColorBuilders(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ColorBuilders with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ColorBuilders with fn from_jobject(obj) {
  ColorBuilders(obj)
}

///|
pub impl @JniRuntime.JavaObject for ColorBuilders with fn static_class_name() {
  Some(b"androidx/wear/tiles/ColorBuilders")
}

///|
pub impl Eq for ColorBuilders with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ColorBuilders with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ColorBuilders with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ColorBuilders with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ColorBuilders with Eq::{equal, not_equal}

///|
pub extend ColorBuilders with Hash::{hash_combine, hash}

///|
pub extend ColorBuilders with Show::{output, to_string}

///|
pub impl @debug.Debug for ColorBuilders with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ColorBuilders",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ColorBuilders with @debug.Debug::{to_repr}

///|
pub(open) trait IsColorBuilders {
  fn as_color_builders(Self) -> ColorBuilders
}

///|
pub impl IsColorBuilders for ColorBuilders with fn as_color_builders(self) {
  self
}

///|
pub extend ColorBuilders with IsColorBuilders::{as_color_builders}

///|
pub impl @JavaLang.IsObject for ColorBuilders with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ColorBuilders with @JavaLang.IsObject::{as_object}

///|
let m_color_builders__argb : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/ColorBuilders", b"argb", b"(I)Landroidx/wear/tiles/ColorBuilders$ColorProp;",
  true,
)

///|
/// Shortcut for building a `ColorProp` using an ARGB value.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ColorBuilders#argb(int)>
pub fn ColorBuilders::argb(color_argb : Int32) -> ColorBuilders_ColorProp {
  let value = m_color_builders__argb.invoke_static_obj_i32(color_argb)
  match value {
    None => {
      @JniRuntime.abort_null()
      ColorBuilders_ColorProp::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ColorBuilders_ColorProp::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ColorBuilders::cast(
  obj : T,
) -> ColorBuilders? {
  @JniRuntime.cast(obj.as_jobject())
}
