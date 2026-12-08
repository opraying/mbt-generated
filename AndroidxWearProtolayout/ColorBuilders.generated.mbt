///|
/// Builders for color utilities for layout elements.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ColorBuilders>
/// java: androidx.wear.protolayout.ColorBuilders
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
  Some(b"androidx/wear/protolayout/ColorBuilders")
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
  b"androidx/wear/protolayout/ColorBuilders", b"argb", b"(I)Landroidx/wear/protolayout/ColorBuilders$ColorProp;",
  true,
)

///|
/// Shortcut for building a `ColorProp` using an ARGB value.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ColorBuilders#argb(int)>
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
let m_color_builders__brush_from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ColorBuilders", b"brushFromProto", b"(Landroidx/wear/protolayout/proto/ColorProto$Brush;Landroidx/wear/protolayout/expression/Fingerprint;)Landroidx/wear/protolayout/ColorBuilders$Brush;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ColorBuilders#brushFromProto(androidx.wear.protolayout.proto.ColorProto.Brush,%20androidx.wear.protolayout.expression.Fingerprint)>
pub fn[
  T0 : @AndroidxWearProtolayoutProto.IsColorProto_Brush,
  T1 : @AndroidxWearProtolayoutExpression.IsFingerprint,
] ColorBuilders::brush_from_proto(
  proto : T0,
  fingerprint : T1?,
) -> ColorBuilders_Brush {
  let args = m_color_builders__brush_from_proto.borrow_args(2)
  let held0 = proto.as_color_proto_brush().as_jobject()
  args.set_obj(0, held0)
  let held1 = match fingerprint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_fingerprint().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_color_builders__brush_from_proto.invoke_static_obj(args)
  m_color_builders__brush_from_proto.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      ColorBuilders_Brush::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ColorBuilders_Brush::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ColorBuilders::cast(
  obj : T,
) -> ColorBuilders? {
  @JniRuntime.cast(obj.as_jobject())
}
