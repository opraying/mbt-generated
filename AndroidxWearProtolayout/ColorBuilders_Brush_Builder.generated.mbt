///|
/// Builder to create `Brush` objects.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ColorBuilders.Brush.Builder>
/// java: androidx.wear.protolayout.ColorBuilders$Brush$Builder
pub struct ColorBuilders_Brush_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ColorBuilders_Brush_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ColorBuilders_Brush_Builder with fn from_jobject(
  obj,
) {
  ColorBuilders_Brush_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ColorBuilders_Brush_Builder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/ColorBuilders$Brush$Builder")
}

///|
pub impl Eq for ColorBuilders_Brush_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ColorBuilders_Brush_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ColorBuilders_Brush_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ColorBuilders_Brush_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ColorBuilders_Brush_Builder with Eq::{equal, not_equal}

///|
pub extend ColorBuilders_Brush_Builder with Hash::{hash_combine, hash}

///|
pub extend ColorBuilders_Brush_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for ColorBuilders_Brush_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ColorBuilders_Brush_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ColorBuilders_Brush_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsColorBuilders_Brush_Builder {
  fn as_color_builders_brush_builder(Self) -> ColorBuilders_Brush_Builder
}

///|
pub impl IsColorBuilders_Brush_Builder for ColorBuilders_Brush_Builder with fn as_color_builders_brush_builder(
  self,
) {
  self
}

///|
pub extend ColorBuilders_Brush_Builder with IsColorBuilders_Brush_Builder::{
  as_color_builders_brush_builder,
}

///|
pub impl @JavaLang.IsObject for ColorBuilders_Brush_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ColorBuilders_Brush_Builder with @JavaLang.IsObject::{as_object}

///|
let m_color_builders_brush_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ColorBuilders$Brush$Builder", b"build", b"()Landroidx/wear/protolayout/ColorBuilders$Brush;",
  false,
)

///|
/// Builds an instance with values accumulated in this Builder.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ColorBuilders.Brush.Builder#build()>
pub fn ColorBuilders_Brush_Builder::build(
  self : ColorBuilders_Brush_Builder,
) -> ColorBuilders_Brush {
  let value = m_color_builders_brush_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ColorBuilders_Brush::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ColorBuilders_Brush::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ColorBuilders_Brush_Builder::cast(
  obj : T,
) -> ColorBuilders_Brush_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.wear.protolayout.ColorBuilders$Brush$Builder.build`.
pub fn ColorBuilders_Brush_Builder::implement(
  build : () -> ColorBuilders_Brush raise?,
) -> ColorBuilders_Brush_Builder raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/wear/protolayout/ColorBuilders$Brush$Builder"],
    (__sig, _args) => {
      if __sig == "build()Landroidx/wear/protolayout/ColorBuilders$Brush;" {
        Some(build().as_jobject())
      } else {
        None
      }
    },
  )
  ColorBuilders_Brush_Builder::from_jobject(__proxy)
}
