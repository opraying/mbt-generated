///|
/// A connector transforms colors from a source color space to a destination color space.
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace.Connector>
/// java: android.graphics.ColorSpace$Connector
pub struct ColorSpace_Connector(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ColorSpace_Connector with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ColorSpace_Connector with fn from_jobject(
  obj,
) {
  ColorSpace_Connector(obj)
}

///|
pub impl @JniRuntime.JavaObject for ColorSpace_Connector with fn static_class_name() {
  Some(b"android/graphics/ColorSpace$Connector")
}

///|
pub impl Eq for ColorSpace_Connector with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ColorSpace_Connector with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ColorSpace_Connector with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ColorSpace_Connector with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ColorSpace_Connector with Eq::{equal, not_equal}

///|
pub extend ColorSpace_Connector with Hash::{hash_combine, hash}

///|
pub extend ColorSpace_Connector with Show::{output, to_string}

///|
pub impl @debug.Debug for ColorSpace_Connector with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ColorSpace_Connector",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ColorSpace_Connector with @debug.Debug::{to_repr}

///|
pub(open) trait IsColorSpace_Connector {
  fn as_color_space_connector(Self) -> ColorSpace_Connector
}

///|
pub impl IsColorSpace_Connector for ColorSpace_Connector with fn as_color_space_connector(
  self,
) {
  self
}

///|
pub extend ColorSpace_Connector with IsColorSpace_Connector::{
  as_color_space_connector,
}

///|
pub impl @JavaLang.IsObject for ColorSpace_Connector with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ColorSpace_Connector with @JavaLang.IsObject::{as_object}

///|
let m_color_space_connector__destination : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ColorSpace$Connector", b"getDestination", b"()Landroid/graphics/ColorSpace;",
  false,
)

///|
/// Returns the destination color space this connector will convert to.
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace.Connector#getDestination()>
pub fn ColorSpace_Connector::destination(
  self : ColorSpace_Connector,
) -> ColorSpace {
  let value = m_color_space_connector__destination.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ColorSpace::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ColorSpace::from_jobject(obj)
  }
}

///|
let m_color_space_connector__render_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ColorSpace$Connector", b"getRenderIntent", b"()Landroid/graphics/ColorSpace$RenderIntent;",
  false,
)

///|
/// Returns the render intent this connector will use when mapping the source color space to the destination color space.
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace.Connector#getRenderIntent()>
pub fn ColorSpace_Connector::render_intent(
  self : ColorSpace_Connector,
) -> ColorSpace_RenderIntent? {
  let value = m_color_space_connector__render_intent.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ColorSpace_RenderIntent::from_jobject(obj))
  }
}

///|
let m_color_space_connector__source : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ColorSpace$Connector", b"getSource", b"()Landroid/graphics/ColorSpace;",
  false,
)

///|
/// Returns the source color space this connector will convert from.
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace.Connector#getSource()>
pub fn ColorSpace_Connector::source(self : ColorSpace_Connector) -> ColorSpace {
  let value = m_color_space_connector__source.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ColorSpace::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ColorSpace::from_jobject(obj)
  }
}

///|
let m_color_space_connector__transform : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ColorSpace$Connector", b"transform", b"([F)[F", false,
)

///|
/// Transforms the specified color from the source color space to a color in the destination color space.
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace.Connector#transform(float[])>
pub fn ColorSpace_Connector::transform(
  self : ColorSpace_Connector,
  v : @JniRuntime.JFloatArray,
) -> @JniRuntime.JFloatArray {
  let value = m_color_space_connector__transform.invoke_obj_obj(
    self.0,
    v.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JFloatArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JFloatArray::from_jobject(obj)
  }
}

///|
let m_color_space_connector__transform_float_float_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ColorSpace$Connector", b"transform", b"(FFF)[F", false,
)

///|
/// Transforms the specified color from the source color space to a color in the destination color space.
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace.Connector#transform(float,%20float,%20float)>
pub fn ColorSpace_Connector::transform_float_float_float(
  self : ColorSpace_Connector,
  r : Float,
  g : Float,
  b : Float,
) -> @JniRuntime.JFloatArray {
  let args = m_color_space_connector__transform_float_float_float.borrow_args(3)
  args.set_f32(0, r)
  args.set_f32(1, g)
  args.set_f32(2, b)
  let value = m_color_space_connector__transform_float_float_float.invoke_obj(
    self.0,
    args,
  )
  m_color_space_connector__transform_float_float_float.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JFloatArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JFloatArray::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ColorSpace_Connector::cast(
  obj : T,
) -> ColorSpace_Connector? {
  @JniRuntime.cast(obj.as_jobject())
}
