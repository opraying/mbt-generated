///|
/// The Color class provides methods for creating, converting and manipulating colors.
/// Docs: <https://developer.android.com/reference/android/graphics/Color>
/// java: android.graphics.Color
pub struct Color(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Color with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Color with fn from_jobject(obj) {
  Color(obj)
}

///|
pub impl @JniRuntime.JavaObject for Color with fn static_class_name() {
  Some(b"android/graphics/Color")
}

///|
pub impl Eq for Color with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Color with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Color with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Color with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Color with Eq::{equal, not_equal}

///|
pub extend Color with Hash::{hash_combine, hash}

///|
pub extend Color with Show::{output, to_string}

///|
pub impl @debug.Debug for Color with fn to_repr(self) {
  @debug.Repr::opaque_("Color", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Color with @debug.Debug::{to_repr}

///|
pub(open) trait IsColor {
  fn as_color(Self) -> Color
}

///|
pub impl IsColor for Color with fn as_color(self) {
  self
}

///|
pub extend Color with IsColor::{as_color}

///|
pub impl @JavaLang.IsObject for Color with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Color with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Color#BLACK>
pub const Color_BLACK : Int32 = -16777216

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Color#BLUE>
pub const Color_BLUE : Int32 = -16776961

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Color#CYAN>
pub const Color_CYAN : Int32 = -16711681

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Color#DKGRAY>
pub const Color_DKGRAY : Int32 = -12303292

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Color#GRAY>
pub const Color_GRAY : Int32 = -7829368

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Color#GREEN>
pub const Color_GREEN : Int32 = -16711936

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Color#LTGRAY>
pub const Color_LTGRAY : Int32 = -3355444

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Color#MAGENTA>
pub const Color_MAGENTA : Int32 = -65281

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Color#RED>
pub const Color_RED : Int32 = -65536

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Color#TRANSPARENT>
pub const Color_TRANSPARENT : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Color#WHITE>
pub const Color_WHITE : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Color#YELLOW>
pub const Color_YELLOW : Int32 = -256

///|
let m_color__alpha : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Color", b"alpha", b"(I)I", true,
)

///|
/// Return the alpha component of a color int.
/// Docs: <https://developer.android.com/reference/android/graphics/Color#alpha(int)>
pub fn Color::alpha(color : Int32) -> Int32 {
  let args = m_color__alpha.borrow_args(1)
  args.set_i32(0, color)
  let value = m_color__alpha.invoke_static_i32(args)
  m_color__alpha.release_args()
  value
}

///|
let m_color__alpha_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Color", b"alpha", b"(J)F", true,
)

///|
/// Returns the alpha component encoded in the specified color long.
/// Docs: <https://developer.android.com/reference/android/graphics/Color#alpha(long)>
pub fn Color::alpha_long(color : Int64) -> Float {
  let args = m_color__alpha_long.borrow_args(1)
  args.set_i64(0, color)
  let value = m_color__alpha_long.invoke_static_f32(args)
  m_color__alpha_long.release_args()
  value
}

///|
let m_color__alpha_noargs : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Color", b"alpha", b"()F", false,
)

///|
/// Returns the value of the alpha component in the range \([0..1]\).
/// Docs: <https://developer.android.com/reference/android/graphics/Color#alpha()>
pub fn Color::alpha_noargs(self : Color) -> Float {
  let value = m_color__alpha_noargs.invoke_f32_0(self.0)
  value
}

///|
let m_color__argb : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Color", b"argb", b"(IIII)I", true,
)

///|
/// Return a color-int from alpha, red, green, blue components.
/// Docs: <https://developer.android.com/reference/android/graphics/Color#argb(int,%20int,%20int,%20int)>
pub fn Color::argb(
  alpha : Int32,
  red : Int32,
  green : Int32,
  blue : Int32,
) -> Int32 {
  let args = m_color__argb.borrow_args(4)
  args.set_i32(0, alpha)
  args.set_i32(1, red)
  args.set_i32(2, green)
  args.set_i32(3, blue)
  let value = m_color__argb.invoke_static_i32(args)
  m_color__argb.release_args()
  value
}

///|
let m_color__argb_float_float_float_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Color", b"argb", b"(FFFF)I", true,
)

///|
/// Return a color-int from alpha, red, green, blue float components in the range \([0..1]\).
/// Docs: <https://developer.android.com/reference/android/graphics/Color#argb(float,%20float,%20float,%20float)>
pub fn Color::argb_float_float_float_float(
  alpha : Float,
  red : Float,
  green : Float,
  blue : Float,
) -> Int32 {
  let args = m_color__argb_float_float_float_float.borrow_args(4)
  args.set_f32(0, alpha)
  args.set_f32(1, red)
  args.set_f32(2, green)
  args.set_f32(3, blue)
  let value = m_color__argb_float_float_float_float.invoke_static_i32(args)
  m_color__argb_float_float_float_float.release_args()
  value
}

///|
let m_color__blue : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Color", b"blue", b"(I)I", true,
)

///|
/// Return the blue component of a color int.
/// Docs: <https://developer.android.com/reference/android/graphics/Color#blue(int)>
pub fn Color::blue(color : Int32) -> Int32 {
  let args = m_color__blue.borrow_args(1)
  args.set_i32(0, color)
  let value = m_color__blue.invoke_static_i32(args)
  m_color__blue.release_args()
  value
}

///|
let m_color__blue_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Color", b"blue", b"(J)F", true,
)

///|
/// Returns the blue component encoded in the specified color long.
/// Docs: <https://developer.android.com/reference/android/graphics/Color#blue(long)>
pub fn Color::blue_long(color : Int64) -> Float {
  let args = m_color__blue_long.borrow_args(1)
  args.set_i64(0, color)
  let value = m_color__blue_long.invoke_static_f32(args)
  m_color__blue_long.release_args()
  value
}

///|
let m_color__blue_noargs : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Color", b"blue", b"()F", false,
)

///|
/// Returns the value of the blue component in the range defined by this color's color space (see `ColorSpace#getMinValue(int)` and `ColorSpace#getMaxValue(int)`).
/// Docs: <https://developer.android.com/reference/android/graphics/Color#blue()>
pub fn Color::blue_noargs(self : Color) -> Float {
  let value = m_color__blue_noargs.invoke_f32_0(self.0)
  value
}

///|
let m_color__color_space : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Color", b"colorSpace", b"(J)Landroid/graphics/ColorSpace;",
  true,
)

///|
/// Returns the color space encoded in the specified color long.
/// Docs: <https://developer.android.com/reference/android/graphics/Color#colorSpace(long)>
pub fn Color::color_space(color : Int64) -> ColorSpace {
  let args = m_color__color_space.borrow_args(1)
  args.set_i64(0, color)
  let value = m_color__color_space.invoke_static_obj(args)
  m_color__color_space.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ColorSpace::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ColorSpace::from_jobject(obj)
  }
}

///|
let m_color__color_to_hsv : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Color", b"colorToHSV", b"(I[F)V", true,
)

///|
/// Convert the ARGB color to its HSV components.
/// Docs: <https://developer.android.com/reference/android/graphics/Color#colorToHSV(int,%20float[])>
pub fn Color::color_to_hsv(
  color : Int32,
  hsv : @JniRuntime.JFloatArray,
) -> Unit {
  let args = m_color__color_to_hsv.borrow_args(2)
  args.set_i32(0, color)
  let held1 = hsv.as_jobject()
  args.set_obj(1, held1)
  m_color__color_to_hsv.invoke_static_void(args)
  m_color__color_to_hsv.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_color__component_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Color", b"getComponentCount", b"()I", false,
)

///|
/// Returns the number of components that form a color value according to this color space's color model, plus one extra component for alpha.
/// Docs: <https://developer.android.com/reference/android/graphics/Color#getComponentCount()>
pub fn Color::component_count(self : Color) -> Int32 {
  let value = m_color__component_count.invoke_i32_0(self.0)
  value
}

///|
let m_color__components : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Color", b"getComponents", b"()[F", false,
)

///|
/// Returns this color's components as a new array.
/// Docs: <https://developer.android.com/reference/android/graphics/Color#getComponents()>
pub fn Color::components(self : Color) -> @JniRuntime.JFloatArray {
  let value = m_color__components.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JFloatArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JFloatArray::from_jobject(obj)
  }
}

///|
let m_color__convert : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Color", b"convert", b"(Landroid/graphics/ColorSpace;)Landroid/graphics/Color;",
  false,
)

///|
/// Converts this color from its color space to the specified color space.
/// Docs: <https://developer.android.com/reference/android/graphics/Color#convert(android.graphics.ColorSpace)>
pub fn[T : IsColorSpace] Color::convert(self : Color, color_space : T) -> Color {
  let value = m_color__convert.invoke_obj_obj(
    self.0,
    color_space.as_color_space().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Color::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Color::from_jobject(obj)
  }
}

///|
let m_color__convert_float_float_float_float_color_space_color_space : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Color", b"convert", b"(FFFFLandroid/graphics/ColorSpace;Landroid/graphics/ColorSpace;)J",
  true,
)

///|
/// Converts the specified 3 component color from the source color space to the destination color space.
/// Docs: <https://developer.android.com/reference/android/graphics/Color#convert(float,%20float,%20float,%20float,%20android.graphics.ColorSpace,%20android.graphics.ColorSpace)>
pub fn[T4 : IsColorSpace, T5 : IsColorSpace] Color::convert_float_float_float_float_color_space_color_space(
  r : Float,
  g : Float,
  b : Float,
  a : Float,
  source : T4,
  destination : T5,
) -> Int64 {
  let args = m_color__convert_float_float_float_float_color_space_color_space.borrow_args(
    6,
  )
  args.set_f32(0, r)
  args.set_f32(1, g)
  args.set_f32(2, b)
  args.set_f32(3, a)
  let held4 = source.as_color_space().as_jobject()
  args.set_obj(4, held4)
  let held5 = destination.as_color_space().as_jobject()
  args.set_obj(5, held5)
  let value = m_color__convert_float_float_float_float_color_space_color_space.invoke_static_i64(
    args,
  )
  m_color__convert_float_float_float_float_color_space_color_space.release_args()
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
  value
}

///|
let m_color__convert_float_float_float_float_connector : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Color", b"convert", b"(FFFFLandroid/graphics/ColorSpace$Connector;)J",
  true,
)

///|
/// Converts the specified 3 component color from a color space to another using the specified color space `ColorSpace.Connector connector`.
/// Docs: <https://developer.android.com/reference/android/graphics/Color#convert(float,%20float,%20float,%20float,%20android.graphics.ColorSpace.Connector)>
pub fn[T : IsColorSpace_Connector] Color::convert_float_float_float_float_connector(
  r : Float,
  g : Float,
  b : Float,
  a : Float,
  connector : T,
) -> Int64 {
  let args = m_color__convert_float_float_float_float_connector.borrow_args(5)
  args.set_f32(0, r)
  args.set_f32(1, g)
  args.set_f32(2, b)
  args.set_f32(3, a)
  let held4 = connector.as_color_space_connector().as_jobject()
  args.set_obj(4, held4)
  let value = m_color__convert_float_float_float_float_connector.invoke_static_i64(
    args,
  )
  m_color__convert_float_float_float_float_connector.release_args()
  @JniRuntime.keepalive(held4)
  value
}

///|
let m_color__convert_int_color_space : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Color", b"convert", b"(ILandroid/graphics/ColorSpace;)J", true,
)

///|
/// Converts the specified ARGB color int from the `ColorSpace.Named#SRGB sRGB` color space into the specified destination color space.
/// Docs: <https://developer.android.com/reference/android/graphics/Color#convert(int,%20android.graphics.ColorSpace)>
pub fn[T : IsColorSpace] Color::convert_int_color_space(
  color : Int32,
  color_space : T,
) -> Int64 {
  let args = m_color__convert_int_color_space.borrow_args(2)
  args.set_i32(0, color)
  let held1 = color_space.as_color_space().as_jobject()
  args.set_obj(1, held1)
  let value = m_color__convert_int_color_space.invoke_static_i64(args)
  m_color__convert_int_color_space.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_color__convert_long_color_space : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Color", b"convert", b"(JLandroid/graphics/ColorSpace;)J", true,
)

///|
/// Converts the specified color long from its color space into the specified destination color space.
/// Docs: <https://developer.android.com/reference/android/graphics/Color#convert(long,%20android.graphics.ColorSpace)>
pub fn[T : IsColorSpace] Color::convert_long_color_space(
  color : Int64,
  color_space : T,
) -> Int64 {
  let args = m_color__convert_long_color_space.borrow_args(2)
  args.set_i64(0, color)
  let held1 = color_space.as_color_space().as_jobject()
  args.set_obj(1, held1)
  let value = m_color__convert_long_color_space.invoke_static_i64(args)
  m_color__convert_long_color_space.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_color__convert_long_connector : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Color", b"convert", b"(JLandroid/graphics/ColorSpace$Connector;)J",
  true,
)

///|
/// Converts the specified color long from a color space to another using the specified color space `ColorSpace.Connector connector`.
/// Docs: <https://developer.android.com/reference/android/graphics/Color#convert(long,%20android.graphics.ColorSpace.Connector)>
pub fn[T : IsColorSpace_Connector] Color::convert_long_connector(
  color : Int64,
  connector : T,
) -> Int64 {
  let args = m_color__convert_long_connector.borrow_args(2)
  args.set_i64(0, color)
  let held1 = connector.as_color_space_connector().as_jobject()
  args.set_obj(1, held1)
  let value = m_color__convert_long_connector.invoke_static_i64(args)
  m_color__convert_long_connector.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_color__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Color", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Color#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Color::equals(self : Color, o : T) -> Bool {
  let value = m_color__equals.invoke_bool_obj(
    self.0,
    o.as_object().as_jobject(),
  )
  value
}

///|
let m_color__get_color_space : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Color", b"getColorSpace", b"()Landroid/graphics/ColorSpace;",
  false,
)

///|
/// Returns this color's color space.
/// Docs: <https://developer.android.com/reference/android/graphics/Color#getColorSpace()>
pub fn Color::get_color_space(self : Color) -> ColorSpace {
  let value = m_color__get_color_space.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ColorSpace::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ColorSpace::from_jobject(obj)
  }
}

///|
let m_color__get_component : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Color", b"getComponent", b"(I)F", false,
)

///|
/// Returns the value of the specified component in the range defined by this color's color space (see `ColorSpace#getMinValue(int)` and `ColorSpace#getMaxValue(int)`).
/// Docs: <https://developer.android.com/reference/android/graphics/Color#getComponent(int)>
pub fn Color::get_component(self : Color, component : Int32) -> Float {
  let value = m_color__get_component.invoke_f32_i32(self.0, component)
  value
}

///|
let m_color__get_components : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Color", b"getComponents", b"([F)[F", false,
)

///|
/// Copies this color's components in the supplied array.
/// Docs: <https://developer.android.com/reference/android/graphics/Color#getComponents(float[])>
pub fn Color::get_components(
  self : Color,
  components : @JniRuntime.JFloatArray?,
) -> @JniRuntime.JFloatArray {
  let held0 = match components {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  let value = m_color__get_components.invoke_obj_obj(self.0, held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JFloatArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JFloatArray::from_jobject(obj)
  }
}

///|
let m_color__green : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Color", b"green", b"(I)I", true,
)

///|
/// Return the green component of a color int.
/// Docs: <https://developer.android.com/reference/android/graphics/Color#green(int)>
pub fn Color::green(color : Int32) -> Int32 {
  let args = m_color__green.borrow_args(1)
  args.set_i32(0, color)
  let value = m_color__green.invoke_static_i32(args)
  m_color__green.release_args()
  value
}

///|
let m_color__green_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Color", b"green", b"(J)F", true,
)

///|
/// Returns the green component encoded in the specified color long.
/// Docs: <https://developer.android.com/reference/android/graphics/Color#green(long)>
pub fn Color::green_long(color : Int64) -> Float {
  let args = m_color__green_long.borrow_args(1)
  args.set_i64(0, color)
  let value = m_color__green_long.invoke_static_f32(args)
  m_color__green_long.release_args()
  value
}

///|
let m_color__green_noargs : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Color", b"green", b"()F", false,
)

///|
/// Returns the value of the green component in the range defined by this color's color space (see `ColorSpace#getMinValue(int)` and `ColorSpace#getMaxValue(int)`).
/// Docs: <https://developer.android.com/reference/android/graphics/Color#green()>
pub fn Color::green_noargs(self : Color) -> Float {
  let value = m_color__green_noargs.invoke_f32_0(self.0)
  value
}

///|
let m_color__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Color", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Color#hashCode()>
pub fn Color::hash_code(self : Color) -> Int32 {
  let value = m_color__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_color__hsv_to_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Color", b"HSVToColor", b"([F)I", true,
)

///|
/// Convert HSV components to an ARGB color.
/// Docs: <https://developer.android.com/reference/android/graphics/Color#HSVToColor(float[])>
pub fn Color::hsv_to_color(hsv : @JniRuntime.JFloatArray) -> Int32 {
  let value = m_color__hsv_to_color.invoke_static_i32_obj(hsv.as_jobject())
  value
}

///|
let m_color__hsv_to_color_int_array_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Color", b"HSVToColor", b"(I[F)I", true,
)

///|
/// Convert HSV components to an ARGB color.
/// Docs: <https://developer.android.com/reference/android/graphics/Color#HSVToColor(int,%20float[])>
pub fn Color::hsv_to_color_int_array_float(
  alpha : Int32,
  hsv : @JniRuntime.JFloatArray,
) -> Int32 {
  let args = m_color__hsv_to_color_int_array_float.borrow_args(2)
  args.set_i32(0, alpha)
  let held1 = hsv.as_jobject()
  args.set_obj(1, held1)
  let value = m_color__hsv_to_color_int_array_float.invoke_static_i32(args)
  m_color__hsv_to_color_int_array_float.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_color__is_in_color_space : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Color", b"isInColorSpace", b"(JLandroid/graphics/ColorSpace;)Z",
  true,
)

///|
/// Indicates whether the specified color is in the specified color space.
/// Docs: <https://developer.android.com/reference/android/graphics/Color#isInColorSpace(long,%20android.graphics.ColorSpace)>
pub fn[T : IsColorSpace] Color::is_in_color_space(
  color : Int64,
  color_space : T,
) -> Bool {
  let args = m_color__is_in_color_space.borrow_args(2)
  args.set_i64(0, color)
  let held1 = color_space.as_color_space().as_jobject()
  args.set_obj(1, held1)
  let value = m_color__is_in_color_space.invoke_static_bool(args)
  m_color__is_in_color_space.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_color__is_srgb : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Color", b"isSrgb", b"()Z", false,
)

///|
/// Indicates whether this color is in the `ColorSpace.Named#SRGB sRGB` color space.
/// Docs: <https://developer.android.com/reference/android/graphics/Color#isSrgb()>
pub fn Color::is_srgb(self : Color) -> Bool {
  let value = m_color__is_srgb.invoke_bool_0(self.0)
  value
}

///|
let m_color__is_srgb_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Color", b"isSrgb", b"(J)Z", true,
)

///|
/// Indicates whether the specified color is in the `ColorSpace.Named#SRGB sRGB` color space.
/// Docs: <https://developer.android.com/reference/android/graphics/Color#isSrgb(long)>
pub fn Color::is_srgb_long(color : Int64) -> Bool {
  let args = m_color__is_srgb_long.borrow_args(1)
  args.set_i64(0, color)
  let value = m_color__is_srgb_long.invoke_static_bool(args)
  m_color__is_srgb_long.release_args()
  value
}

///|
let m_color__is_wide_gamut : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Color", b"isWideGamut", b"()Z", false,
)

///|
/// Indicates whether this color color is in a wide-gamut color space.
/// Docs: <https://developer.android.com/reference/android/graphics/Color#isWideGamut()>
pub fn Color::is_wide_gamut(self : Color) -> Bool {
  let value = m_color__is_wide_gamut.invoke_bool_0(self.0)
  value
}

///|
let m_color__is_wide_gamut_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Color", b"isWideGamut", b"(J)Z", true,
)

///|
/// Indicates whether the specified color is in a wide-gamut color space.
/// Docs: <https://developer.android.com/reference/android/graphics/Color#isWideGamut(long)>
pub fn Color::is_wide_gamut_long(color : Int64) -> Bool {
  let args = m_color__is_wide_gamut_long.borrow_args(1)
  args.set_i64(0, color)
  let value = m_color__is_wide_gamut_long.invoke_static_bool(args)
  m_color__is_wide_gamut_long.release_args()
  value
}

///|
let m_color__luminance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Color", b"luminance", b"(I)F", true,
)

///|
/// Returns the relative luminance of a color.
/// Docs: <https://developer.android.com/reference/android/graphics/Color#luminance(int)>
pub fn Color::luminance(color : Int32) -> Float {
  let args = m_color__luminance.borrow_args(1)
  args.set_i32(0, color)
  let value = m_color__luminance.invoke_static_f32(args)
  m_color__luminance.release_args()
  value
}

///|
let m_color__luminance_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Color", b"luminance", b"(J)F", true,
)

///|
/// Returns the relative luminance of a color.
/// Docs: <https://developer.android.com/reference/android/graphics/Color#luminance(long)>
pub fn Color::luminance_long(color : Int64) -> Float {
  let args = m_color__luminance_long.borrow_args(1)
  args.set_i64(0, color)
  let value = m_color__luminance_long.invoke_static_f32(args)
  m_color__luminance_long.release_args()
  value
}

///|
let m_color__luminance_noargs : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Color", b"luminance", b"()F", false,
)

///|
/// Returns the relative luminance of this color.
/// Docs: <https://developer.android.com/reference/android/graphics/Color#luminance()>
pub fn Color::luminance_noargs(self : Color) -> Float {
  let value = m_color__luminance_noargs.invoke_f32_0(self.0)
  value
}

///|
let m_color__model : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Color", b"getModel", b"()Landroid/graphics/ColorSpace$Model;",
  false,
)

///|
/// Returns the color model of this color.
/// Docs: <https://developer.android.com/reference/android/graphics/Color#getModel()>
pub fn Color::model(self : Color) -> ColorSpace_Model? {
  let value = m_color__model.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ColorSpace_Model::from_jobject(obj))
  }
}

///|
let m_color__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Color", b"<init>", b"()V", false,
)

///|
/// Creates a new color instance set to opaque black in the `ColorSpace.Named#SRGB sRGB` color space.
/// Docs: <https://developer.android.com/reference/android/graphics/Color#Color()>
pub fn Color::new() -> Color {
  let made = m_color__new.invoke_new_0()
  match made {
    Some(obj) => Color::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Color::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_color__pack : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Color", b"pack", b"()J", false,
)

///|
/// Packs this color into a color long.
/// Docs: <https://developer.android.com/reference/android/graphics/Color#pack()>
pub fn Color::pack(self : Color) -> Int64 {
  let value = m_color__pack.invoke_i64_0(self.0)
  value
}

///|
let m_color__pack_float_float_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Color", b"pack", b"(FFF)J", true,
)

///|
/// Packs the sRGB color defined by the specified red, green and blue component values into an RGBA color long in the sRGB color space.
/// Docs: <https://developer.android.com/reference/android/graphics/Color#pack(float,%20float,%20float)>
pub fn Color::pack_float_float_float(
  red : Float,
  green : Float,
  blue : Float,
) -> Int64 {
  let args = m_color__pack_float_float_float.borrow_args(3)
  args.set_f32(0, red)
  args.set_f32(1, green)
  args.set_f32(2, blue)
  let value = m_color__pack_float_float_float.invoke_static_i64(args)
  m_color__pack_float_float_float.release_args()
  value
}

///|
let m_color__pack_float_float_float_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Color", b"pack", b"(FFFF)J", true,
)

///|
/// Packs the sRGB color defined by the specified red, green, blue and alpha component values into an RGBA color long in the sRGB color space.
/// Docs: <https://developer.android.com/reference/android/graphics/Color#pack(float,%20float,%20float,%20float)>
pub fn Color::pack_float_float_float_float(
  red : Float,
  green : Float,
  blue : Float,
  alpha : Float,
) -> Int64 {
  let args = m_color__pack_float_float_float_float.borrow_args(4)
  args.set_f32(0, red)
  args.set_f32(1, green)
  args.set_f32(2, blue)
  args.set_f32(3, alpha)
  let value = m_color__pack_float_float_float_float.invoke_static_i64(args)
  m_color__pack_float_float_float_float.release_args()
  value
}

///|
let m_color__pack_float_float_float_float_color_space : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Color", b"pack", b"(FFFFLandroid/graphics/ColorSpace;)J", true,
)

///|
/// Packs the 3 component color defined by the specified red, green, blue and alpha component values into a color long in the specified color space.
/// Docs: <https://developer.android.com/reference/android/graphics/Color#pack(float,%20float,%20float,%20float,%20android.graphics.ColorSpace)>
pub fn[T : IsColorSpace] Color::pack_float_float_float_float_color_space(
  red : Float,
  green : Float,
  blue : Float,
  alpha : Float,
  color_space : T,
) -> Int64 {
  let args = m_color__pack_float_float_float_float_color_space.borrow_args(5)
  args.set_f32(0, red)
  args.set_f32(1, green)
  args.set_f32(2, blue)
  args.set_f32(3, alpha)
  let held4 = color_space.as_color_space().as_jobject()
  args.set_obj(4, held4)
  let value = m_color__pack_float_float_float_float_color_space.invoke_static_i64(
    args,
  )
  m_color__pack_float_float_float_float_color_space.release_args()
  @JniRuntime.keepalive(held4)
  value
}

///|
let m_color__pack_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Color", b"pack", b"(I)J", true,
)

///|
/// Converts the specified ARGB color int to an RGBA color long in the sRGB color space.
/// Docs: <https://developer.android.com/reference/android/graphics/Color#pack(int)>
pub fn Color::pack_int(color : Int32) -> Int64 {
  let args = m_color__pack_int.borrow_args(1)
  args.set_i32(0, color)
  let value = m_color__pack_int.invoke_static_i64(args)
  m_color__pack_int.release_args()
  value
}

///|
let m_color__parse_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Color", b"parseColor", b"(Ljava/lang/String;)I", true,
)

///|
/// Parse the color string, and return the corresponding color-int.
/// Docs: <https://developer.android.com/reference/android/graphics/Color#parseColor(java.lang.String)>
pub fn Color::parse_color(color_string : String) -> Int32 {
  let args = m_color__parse_color.borrow_args(1)
  args.set_string(0, color_string)
  let value = m_color__parse_color.invoke_static_i32(args)
  args.drop_locals()
  m_color__parse_color.release_args()
  value
}

///|
let m_color__red : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Color", b"red", b"(I)I", true,
)

///|
/// Return the red component of a color int.
/// Docs: <https://developer.android.com/reference/android/graphics/Color#red(int)>
pub fn Color::red(color : Int32) -> Int32 {
  let args = m_color__red.borrow_args(1)
  args.set_i32(0, color)
  let value = m_color__red.invoke_static_i32(args)
  m_color__red.release_args()
  value
}

///|
let m_color__red_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Color", b"red", b"(J)F", true,
)

///|
/// Returns the red component encoded in the specified color long.
/// Docs: <https://developer.android.com/reference/android/graphics/Color#red(long)>
pub fn Color::red_long(color : Int64) -> Float {
  let args = m_color__red_long.borrow_args(1)
  args.set_i64(0, color)
  let value = m_color__red_long.invoke_static_f32(args)
  m_color__red_long.release_args()
  value
}

///|
let m_color__red_noargs : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Color", b"red", b"()F", false,
)

///|
/// Returns the value of the red component in the range defined by this color's color space (see `ColorSpace#getMinValue(int)` and `ColorSpace#getMaxValue(int)`).
/// Docs: <https://developer.android.com/reference/android/graphics/Color#red()>
pub fn Color::red_noargs(self : Color) -> Float {
  let value = m_color__red_noargs.invoke_f32_0(self.0)
  value
}

///|
let m_color__rgb : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Color", b"rgb", b"(III)I", true,
)

///|
/// Return a color-int from red, green, blue components.
/// Docs: <https://developer.android.com/reference/android/graphics/Color#rgb(int,%20int,%20int)>
pub fn Color::rgb(red : Int32, green : Int32, blue : Int32) -> Int32 {
  let args = m_color__rgb.borrow_args(3)
  args.set_i32(0, red)
  args.set_i32(1, green)
  args.set_i32(2, blue)
  let value = m_color__rgb.invoke_static_i32(args)
  m_color__rgb.release_args()
  value
}

///|
let m_color__rgb_float_float_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Color", b"rgb", b"(FFF)I", true,
)

///|
/// Return a color-int from red, green, blue float components in the range \([0..1]\).
/// Docs: <https://developer.android.com/reference/android/graphics/Color#rgb(float,%20float,%20float)>
pub fn Color::rgb_float_float_float(
  red : Float,
  green : Float,
  blue : Float,
) -> Int32 {
  let args = m_color__rgb_float_float_float.borrow_args(3)
  args.set_f32(0, red)
  args.set_f32(1, green)
  args.set_f32(2, blue)
  let value = m_color__rgb_float_float_float.invoke_static_i32(args)
  m_color__rgb_float_float_float.release_args()
  value
}

///|
let m_color__rgb_to_hsv : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Color", b"RGBToHSV", b"(III[F)V", true,
)

///|
/// Convert RGB components to HSV.
/// Docs: <https://developer.android.com/reference/android/graphics/Color#RGBToHSV(int,%20int,%20int,%20float[])>
pub fn Color::rgb_to_hsv(
  red : Int32,
  green : Int32,
  blue : Int32,
  hsv : @JniRuntime.JFloatArray,
) -> Unit {
  let args = m_color__rgb_to_hsv.borrow_args(4)
  args.set_i32(0, red)
  args.set_i32(1, green)
  args.set_i32(2, blue)
  let held3 = hsv.as_jobject()
  args.set_obj(3, held3)
  m_color__rgb_to_hsv.invoke_static_void(args)
  m_color__rgb_to_hsv.release_args()
  @JniRuntime.keepalive(held3)
}

///|
let m_color__to_argb : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Color", b"toArgb", b"()I", false,
)

///|
/// Converts this color to an ARGB color int.
/// Docs: <https://developer.android.com/reference/android/graphics/Color#toArgb()>
pub fn Color::to_argb(self : Color) -> Int32 {
  let value = m_color__to_argb.invoke_i32_0(self.0)
  value
}

///|
let m_color__to_argb_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Color", b"toArgb", b"(J)I", true,
)

///|
/// Converts the specified color long to an ARGB color int.
/// Docs: <https://developer.android.com/reference/android/graphics/Color#toArgb(long)>
pub fn Color::to_argb_long(color : Int64) -> Int32 {
  let args = m_color__to_argb_long.borrow_args(1)
  args.set_i64(0, color)
  let value = m_color__to_argb_long.invoke_static_i32(args)
  m_color__to_argb_long.release_args()
  value
}

///|
let m_color__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Color", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Returns a string representation of the object.
/// Docs: <https://developer.android.com/reference/android/graphics/Color#toString()>
pub fn Color::to_string_(self : Color) -> String {
  let value = m_color__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_color__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Color", b"valueOf", b"(I)Landroid/graphics/Color;", true,
)

///|
/// Creates a new Color instance from an ARGB color int.
/// Docs: <https://developer.android.com/reference/android/graphics/Color#valueOf(int)>
pub fn Color::value_of(color : Int32) -> Color {
  let value = m_color__value_of.invoke_static_obj_i32(color)
  match value {
    None => {
      @JniRuntime.abort_null()
      Color::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Color::from_jobject(obj)
  }
}

///|
let m_color__value_of_array_float_color_space : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Color", b"valueOf", b"([FLandroid/graphics/ColorSpace;)Landroid/graphics/Color;",
  true,
)

///|
/// Creates a new Color in the specified color space with the specified component values.
/// Docs: <https://developer.android.com/reference/android/graphics/Color#valueOf(float[],%20android.graphics.ColorSpace)>
pub fn[T : IsColorSpace] Color::value_of_array_float_color_space(
  components : @JniRuntime.JFloatArray,
  color_space : T,
) -> Color {
  let args = m_color__value_of_array_float_color_space.borrow_args(2)
  let held0 = components.as_jobject()
  args.set_obj(0, held0)
  let held1 = color_space.as_color_space().as_jobject()
  args.set_obj(1, held1)
  let value = m_color__value_of_array_float_color_space.invoke_static_obj(args)
  m_color__value_of_array_float_color_space.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      Color::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Color::from_jobject(obj)
  }
}

///|
let m_color__value_of_float_float_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Color", b"valueOf", b"(FFF)Landroid/graphics/Color;", true,
)

///|
/// Creates a new opaque Color in the `ColorSpace.Named#SRGB sRGB` color space with the specified red, green and blue component values.
/// Docs: <https://developer.android.com/reference/android/graphics/Color#valueOf(float,%20float,%20float)>
pub fn Color::value_of_float_float_float(
  r : Float,
  g : Float,
  b : Float,
) -> Color {
  let args = m_color__value_of_float_float_float.borrow_args(3)
  args.set_f32(0, r)
  args.set_f32(1, g)
  args.set_f32(2, b)
  let value = m_color__value_of_float_float_float.invoke_static_obj(args)
  m_color__value_of_float_float_float.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Color::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Color::from_jobject(obj)
  }
}

///|
let m_color__value_of_float_float_float_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Color", b"valueOf", b"(FFFF)Landroid/graphics/Color;", true,
)

///|
/// Creates a new Color in the `ColorSpace.Named#SRGB sRGB` color space with the specified red, green, blue and alpha component values.
/// Docs: <https://developer.android.com/reference/android/graphics/Color#valueOf(float,%20float,%20float,%20float)>
pub fn Color::value_of_float_float_float_float(
  r : Float,
  g : Float,
  b : Float,
  a : Float,
) -> Color {
  let args = m_color__value_of_float_float_float_float.borrow_args(4)
  args.set_f32(0, r)
  args.set_f32(1, g)
  args.set_f32(2, b)
  args.set_f32(3, a)
  let value = m_color__value_of_float_float_float_float.invoke_static_obj(args)
  m_color__value_of_float_float_float_float.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Color::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Color::from_jobject(obj)
  }
}

///|
let m_color__value_of_float_float_float_float_color_space : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Color", b"valueOf", b"(FFFFLandroid/graphics/ColorSpace;)Landroid/graphics/Color;",
  true,
)

///|
/// Creates a new Color in the specified color space with the specified red, green, blue and alpha component values.
/// Docs: <https://developer.android.com/reference/android/graphics/Color#valueOf(float,%20float,%20float,%20float,%20android.graphics.ColorSpace)>
pub fn[T : IsColorSpace] Color::value_of_float_float_float_float_color_space(
  r : Float,
  g : Float,
  b : Float,
  a : Float,
  color_space : T,
) -> Color {
  let args = m_color__value_of_float_float_float_float_color_space.borrow_args(
    5,
  )
  args.set_f32(0, r)
  args.set_f32(1, g)
  args.set_f32(2, b)
  args.set_f32(3, a)
  let held4 = color_space.as_color_space().as_jobject()
  args.set_obj(4, held4)
  let value = m_color__value_of_float_float_float_float_color_space.invoke_static_obj(
    args,
  )
  m_color__value_of_float_float_float_float_color_space.release_args()
  @JniRuntime.keepalive(held4)
  match value {
    None => {
      @JniRuntime.abort_null()
      Color::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Color::from_jobject(obj)
  }
}

///|
let m_color__value_of_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Color", b"valueOf", b"(J)Landroid/graphics/Color;", true,
)

///|
/// Creates a new Color instance from a color long.
/// Docs: <https://developer.android.com/reference/android/graphics/Color#valueOf(long)>
pub fn Color::value_of_long(color : Int64) -> Color {
  let args = m_color__value_of_long.borrow_args(1)
  args.set_i64(0, color)
  let value = m_color__value_of_long.invoke_static_obj(args)
  m_color__value_of_long.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Color::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Color::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Color::cast(obj : T) -> Color? {
  @JniRuntime.cast(obj.as_jobject())
}
