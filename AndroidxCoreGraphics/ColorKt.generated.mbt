///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/ColorKt>
/// java: androidx.core.graphics.ColorKt
pub struct ColorKt(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ColorKt with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ColorKt with fn from_jobject(obj) {
  ColorKt(obj)
}

///|
pub impl @JniRuntime.JavaObject for ColorKt with fn static_class_name() {
  Some(b"androidx/core/graphics/ColorKt")
}

///|
pub impl Eq for ColorKt with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ColorKt with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ColorKt with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ColorKt with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ColorKt with Eq::{equal, not_equal}

///|
pub extend ColorKt with Hash::{hash_combine, hash}

///|
pub extend ColorKt with Show::{output, to_string}

///|
pub impl @debug.Debug for ColorKt with fn to_repr(self) {
  @debug.Repr::opaque_("ColorKt", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend ColorKt with @debug.Debug::{to_repr}

///|
pub(open) trait IsColorKt {
  fn as_color_kt(Self) -> ColorKt
}

///|
pub impl IsColorKt for ColorKt with fn as_color_kt(self) {
  self
}

///|
pub extend ColorKt with IsColorKt::{as_color_kt}

///|
pub impl @JavaLang.IsObject for ColorKt with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ColorKt with @JavaLang.IsObject::{as_object}

///|
let m_color_kt__component1 : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/ColorKt", b"component1", b"(Landroid/graphics/Color;)F",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/ColorKt#component1(android.graphics.Color)>
pub fn[T : @AndroidGraphics.IsColor] ColorKt::component1(receiver : T) -> Float {
  let args = m_color_kt__component1.borrow_args(1)
  let held0 = receiver.as_color().as_jobject()
  args.set_obj(0, held0)
  let value = m_color_kt__component1.invoke_static_f32(args)
  m_color_kt__component1.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_color_kt__component1_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/ColorKt", b"component1", b"(I)I", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/ColorKt#component1(int)>
pub fn ColorKt::component1_int(receiver : Int32) -> Int32 {
  let args = m_color_kt__component1_int.borrow_args(1)
  args.set_i32(0, receiver)
  let value = m_color_kt__component1_int.invoke_static_i32(args)
  m_color_kt__component1_int.release_args()
  value
}

///|
let m_color_kt__component1_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/ColorKt", b"component1", b"(J)F", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/ColorKt#component1(long)>
pub fn ColorKt::component1_long(receiver : Int64) -> Float {
  let args = m_color_kt__component1_long.borrow_args(1)
  args.set_i64(0, receiver)
  let value = m_color_kt__component1_long.invoke_static_f32(args)
  m_color_kt__component1_long.release_args()
  value
}

///|
let m_color_kt__component2 : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/ColorKt", b"component2", b"(Landroid/graphics/Color;)F",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/ColorKt#component2(android.graphics.Color)>
pub fn[T : @AndroidGraphics.IsColor] ColorKt::component2(receiver : T) -> Float {
  let args = m_color_kt__component2.borrow_args(1)
  let held0 = receiver.as_color().as_jobject()
  args.set_obj(0, held0)
  let value = m_color_kt__component2.invoke_static_f32(args)
  m_color_kt__component2.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_color_kt__component2_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/ColorKt", b"component2", b"(I)I", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/ColorKt#component2(int)>
pub fn ColorKt::component2_int(receiver : Int32) -> Int32 {
  let args = m_color_kt__component2_int.borrow_args(1)
  args.set_i32(0, receiver)
  let value = m_color_kt__component2_int.invoke_static_i32(args)
  m_color_kt__component2_int.release_args()
  value
}

///|
let m_color_kt__component2_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/ColorKt", b"component2", b"(J)F", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/ColorKt#component2(long)>
pub fn ColorKt::component2_long(receiver : Int64) -> Float {
  let args = m_color_kt__component2_long.borrow_args(1)
  args.set_i64(0, receiver)
  let value = m_color_kt__component2_long.invoke_static_f32(args)
  m_color_kt__component2_long.release_args()
  value
}

///|
let m_color_kt__component3 : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/ColorKt", b"component3", b"(Landroid/graphics/Color;)F",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/ColorKt#component3(android.graphics.Color)>
pub fn[T : @AndroidGraphics.IsColor] ColorKt::component3(receiver : T) -> Float {
  let args = m_color_kt__component3.borrow_args(1)
  let held0 = receiver.as_color().as_jobject()
  args.set_obj(0, held0)
  let value = m_color_kt__component3.invoke_static_f32(args)
  m_color_kt__component3.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_color_kt__component3_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/ColorKt", b"component3", b"(I)I", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/ColorKt#component3(int)>
pub fn ColorKt::component3_int(receiver : Int32) -> Int32 {
  let args = m_color_kt__component3_int.borrow_args(1)
  args.set_i32(0, receiver)
  let value = m_color_kt__component3_int.invoke_static_i32(args)
  m_color_kt__component3_int.release_args()
  value
}

///|
let m_color_kt__component3_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/ColorKt", b"component3", b"(J)F", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/ColorKt#component3(long)>
pub fn ColorKt::component3_long(receiver : Int64) -> Float {
  let args = m_color_kt__component3_long.borrow_args(1)
  args.set_i64(0, receiver)
  let value = m_color_kt__component3_long.invoke_static_f32(args)
  m_color_kt__component3_long.release_args()
  value
}

///|
let m_color_kt__component4 : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/ColorKt", b"component4", b"(Landroid/graphics/Color;)F",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/ColorKt#component4(android.graphics.Color)>
pub fn[T : @AndroidGraphics.IsColor] ColorKt::component4(receiver : T) -> Float {
  let args = m_color_kt__component4.borrow_args(1)
  let held0 = receiver.as_color().as_jobject()
  args.set_obj(0, held0)
  let value = m_color_kt__component4.invoke_static_f32(args)
  m_color_kt__component4.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_color_kt__component4_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/ColorKt", b"component4", b"(I)I", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/ColorKt#component4(int)>
pub fn ColorKt::component4_int(receiver : Int32) -> Int32 {
  let args = m_color_kt__component4_int.borrow_args(1)
  args.set_i32(0, receiver)
  let value = m_color_kt__component4_int.invoke_static_i32(args)
  m_color_kt__component4_int.release_args()
  value
}

///|
let m_color_kt__component4_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/ColorKt", b"component4", b"(J)F", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/ColorKt#component4(long)>
pub fn ColorKt::component4_long(receiver : Int64) -> Float {
  let args = m_color_kt__component4_long.borrow_args(1)
  args.set_i64(0, receiver)
  let value = m_color_kt__component4_long.invoke_static_f32(args)
  m_color_kt__component4_long.release_args()
  value
}

///|
let m_color_kt__convert_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/ColorKt", b"convertTo", b"(Landroid/graphics/Color;Landroid/graphics/ColorSpace$Named;)Landroid/graphics/Color;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/ColorKt#convertTo(android.graphics.Color,%20android.graphics.ColorSpace.Named)>
pub fn[T0 : @AndroidGraphics.IsColor, T1 : @AndroidGraphics.IsColorSpace_Named] ColorKt::convert_to(
  receiver : T0,
  color_space : T1,
) -> @AndroidGraphics.Color {
  let args = m_color_kt__convert_to.borrow_args(2)
  let held0 = receiver.as_color().as_jobject()
  args.set_obj(0, held0)
  let held1 = color_space.as_color_space_named().as_jobject()
  args.set_obj(1, held1)
  let value = m_color_kt__convert_to.invoke_static_obj(args)
  m_color_kt__convert_to.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Color::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Color::from_jobject(obj)
  }
}

///|
let m_color_kt__convert_to_color_space : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/ColorKt", b"convertTo", b"(Landroid/graphics/Color;Landroid/graphics/ColorSpace;)Landroid/graphics/Color;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/ColorKt#convertTo(android.graphics.Color,%20android.graphics.ColorSpace)>
pub fn[T0 : @AndroidGraphics.IsColor, T1 : @AndroidGraphics.IsColorSpace] ColorKt::convert_to_color_space(
  receiver : T0,
  color_space : T1,
) -> @AndroidGraphics.Color {
  let args = m_color_kt__convert_to_color_space.borrow_args(2)
  let held0 = receiver.as_color().as_jobject()
  args.set_obj(0, held0)
  let held1 = color_space.as_color_space().as_jobject()
  args.set_obj(1, held1)
  let value = m_color_kt__convert_to_color_space.invoke_static_obj(args)
  m_color_kt__convert_to_color_space.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Color::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Color::from_jobject(obj)
  }
}

///|
let m_color_kt__convert_to_int_color_space : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/ColorKt", b"convertTo", b"(ILandroid/graphics/ColorSpace;)J",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/ColorKt#convertTo(int,%20android.graphics.ColorSpace)>
pub fn[T : @AndroidGraphics.IsColorSpace] ColorKt::convert_to_int_color_space(
  receiver : Int32,
  color_space : T,
) -> Int64 {
  let args = m_color_kt__convert_to_int_color_space.borrow_args(2)
  args.set_i32(0, receiver)
  let held1 = color_space.as_color_space().as_jobject()
  args.set_obj(1, held1)
  let value = m_color_kt__convert_to_int_color_space.invoke_static_i64(args)
  m_color_kt__convert_to_int_color_space.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_color_kt__convert_to_int_named : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/ColorKt", b"convertTo", b"(ILandroid/graphics/ColorSpace$Named;)J",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/ColorKt#convertTo(int,%20android.graphics.ColorSpace.Named)>
pub fn[T : @AndroidGraphics.IsColorSpace_Named] ColorKt::convert_to_int_named(
  receiver : Int32,
  color_space : T,
) -> Int64 {
  let args = m_color_kt__convert_to_int_named.borrow_args(2)
  args.set_i32(0, receiver)
  let held1 = color_space.as_color_space_named().as_jobject()
  args.set_obj(1, held1)
  let value = m_color_kt__convert_to_int_named.invoke_static_i64(args)
  m_color_kt__convert_to_int_named.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_color_kt__convert_to_long_color_space : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/ColorKt", b"convertTo", b"(JLandroid/graphics/ColorSpace;)J",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/ColorKt#convertTo(long,%20android.graphics.ColorSpace)>
pub fn[T : @AndroidGraphics.IsColorSpace] ColorKt::convert_to_long_color_space(
  receiver : Int64,
  color_space : T,
) -> Int64 {
  let args = m_color_kt__convert_to_long_color_space.borrow_args(2)
  args.set_i64(0, receiver)
  let held1 = color_space.as_color_space().as_jobject()
  args.set_obj(1, held1)
  let value = m_color_kt__convert_to_long_color_space.invoke_static_i64(args)
  m_color_kt__convert_to_long_color_space.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_color_kt__convert_to_long_named : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/ColorKt", b"convertTo", b"(JLandroid/graphics/ColorSpace$Named;)J",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/ColorKt#convertTo(long,%20android.graphics.ColorSpace.Named)>
pub fn[T : @AndroidGraphics.IsColorSpace_Named] ColorKt::convert_to_long_named(
  receiver : Int64,
  color_space : T,
) -> Int64 {
  let args = m_color_kt__convert_to_long_named.borrow_args(2)
  args.set_i64(0, receiver)
  let held1 = color_space.as_color_space_named().as_jobject()
  args.set_obj(1, held1)
  let value = m_color_kt__convert_to_long_named.invoke_static_i64(args)
  m_color_kt__convert_to_long_named.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_color_kt__get_alpha : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/ColorKt", b"getAlpha", b"(I)I", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/ColorKt#getAlpha(int)>
pub fn ColorKt::get_alpha(receiver : Int32) -> Int32 {
  let args = m_color_kt__get_alpha.borrow_args(1)
  args.set_i32(0, receiver)
  let value = m_color_kt__get_alpha.invoke_static_i32(args)
  m_color_kt__get_alpha.release_args()
  value
}

///|
let m_color_kt__get_alpha_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/ColorKt", b"getAlpha", b"(J)F", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/ColorKt#getAlpha(long)>
pub fn ColorKt::get_alpha_long(receiver : Int64) -> Float {
  let args = m_color_kt__get_alpha_long.borrow_args(1)
  args.set_i64(0, receiver)
  let value = m_color_kt__get_alpha_long.invoke_static_f32(args)
  m_color_kt__get_alpha_long.release_args()
  value
}

///|
let m_color_kt__get_blue : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/ColorKt", b"getBlue", b"(I)I", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/ColorKt#getBlue(int)>
pub fn ColorKt::get_blue(receiver : Int32) -> Int32 {
  let args = m_color_kt__get_blue.borrow_args(1)
  args.set_i32(0, receiver)
  let value = m_color_kt__get_blue.invoke_static_i32(args)
  m_color_kt__get_blue.release_args()
  value
}

///|
let m_color_kt__get_blue_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/ColorKt", b"getBlue", b"(J)F", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/ColorKt#getBlue(long)>
pub fn ColorKt::get_blue_long(receiver : Int64) -> Float {
  let args = m_color_kt__get_blue_long.borrow_args(1)
  args.set_i64(0, receiver)
  let value = m_color_kt__get_blue_long.invoke_static_f32(args)
  m_color_kt__get_blue_long.release_args()
  value
}

///|
let m_color_kt__get_color_space : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/ColorKt", b"getColorSpace", b"(J)Landroid/graphics/ColorSpace;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/ColorKt#getColorSpace(long)>
pub fn ColorKt::get_color_space(
  receiver : Int64,
) -> @AndroidGraphics.ColorSpace {
  let args = m_color_kt__get_color_space.borrow_args(1)
  args.set_i64(0, receiver)
  let value = m_color_kt__get_color_space.invoke_static_obj(args)
  m_color_kt__get_color_space.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.ColorSpace::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.ColorSpace::from_jobject(obj)
  }
}

///|
let m_color_kt__get_green : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/ColorKt", b"getGreen", b"(I)I", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/ColorKt#getGreen(int)>
pub fn ColorKt::get_green(receiver : Int32) -> Int32 {
  let args = m_color_kt__get_green.borrow_args(1)
  args.set_i32(0, receiver)
  let value = m_color_kt__get_green.invoke_static_i32(args)
  m_color_kt__get_green.release_args()
  value
}

///|
let m_color_kt__get_green_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/ColorKt", b"getGreen", b"(J)F", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/ColorKt#getGreen(long)>
pub fn ColorKt::get_green_long(receiver : Int64) -> Float {
  let args = m_color_kt__get_green_long.borrow_args(1)
  args.set_i64(0, receiver)
  let value = m_color_kt__get_green_long.invoke_static_f32(args)
  m_color_kt__get_green_long.release_args()
  value
}

///|
let m_color_kt__get_luminance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/ColorKt", b"getLuminance", b"(I)F", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/ColorKt#getLuminance(int)>
pub fn ColorKt::get_luminance(receiver : Int32) -> Float {
  let args = m_color_kt__get_luminance.borrow_args(1)
  args.set_i32(0, receiver)
  let value = m_color_kt__get_luminance.invoke_static_f32(args)
  m_color_kt__get_luminance.release_args()
  value
}

///|
let m_color_kt__get_luminance_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/ColorKt", b"getLuminance", b"(J)F", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/ColorKt#getLuminance(long)>
pub fn ColorKt::get_luminance_long(receiver : Int64) -> Float {
  let args = m_color_kt__get_luminance_long.borrow_args(1)
  args.set_i64(0, receiver)
  let value = m_color_kt__get_luminance_long.invoke_static_f32(args)
  m_color_kt__get_luminance_long.release_args()
  value
}

///|
let m_color_kt__get_red : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/ColorKt", b"getRed", b"(I)I", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/ColorKt#getRed(int)>
pub fn ColorKt::get_red(receiver : Int32) -> Int32 {
  let args = m_color_kt__get_red.borrow_args(1)
  args.set_i32(0, receiver)
  let value = m_color_kt__get_red.invoke_static_i32(args)
  m_color_kt__get_red.release_args()
  value
}

///|
let m_color_kt__get_red_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/ColorKt", b"getRed", b"(J)F", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/ColorKt#getRed(long)>
pub fn ColorKt::get_red_long(receiver : Int64) -> Float {
  let args = m_color_kt__get_red_long.borrow_args(1)
  args.set_i64(0, receiver)
  let value = m_color_kt__get_red_long.invoke_static_f32(args)
  m_color_kt__get_red_long.release_args()
  value
}

///|
let m_color_kt__is_srgb : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/ColorKt", b"isSrgb", b"(J)Z", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/ColorKt#isSrgb(long)>
pub fn ColorKt::is_srgb(receiver : Int64) -> Bool {
  let args = m_color_kt__is_srgb.borrow_args(1)
  args.set_i64(0, receiver)
  let value = m_color_kt__is_srgb.invoke_static_bool(args)
  m_color_kt__is_srgb.release_args()
  value
}

///|
let m_color_kt__is_wide_gamut : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/ColorKt", b"isWideGamut", b"(J)Z", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/ColorKt#isWideGamut(long)>
pub fn ColorKt::is_wide_gamut(receiver : Int64) -> Bool {
  let args = m_color_kt__is_wide_gamut.borrow_args(1)
  args.set_i64(0, receiver)
  let value = m_color_kt__is_wide_gamut.invoke_static_bool(args)
  m_color_kt__is_wide_gamut.release_args()
  value
}

///|
let m_color_kt__plus : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/ColorKt", b"plus", b"(Landroid/graphics/Color;Landroid/graphics/Color;)Landroid/graphics/Color;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/ColorKt#plus(android.graphics.Color,%20android.graphics.Color)>
pub fn[T0 : @AndroidGraphics.IsColor, T1 : @AndroidGraphics.IsColor] ColorKt::plus(
  receiver : T0,
  c : T1,
) -> @AndroidGraphics.Color {
  let args = m_color_kt__plus.borrow_args(2)
  let held0 = receiver.as_color().as_jobject()
  args.set_obj(0, held0)
  let held1 = c.as_color().as_jobject()
  args.set_obj(1, held1)
  let value = m_color_kt__plus.invoke_static_obj(args)
  m_color_kt__plus.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Color::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Color::from_jobject(obj)
  }
}

///|
let m_color_kt__to_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/ColorKt", b"toColor", b"(I)Landroid/graphics/Color;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/ColorKt#toColor(int)>
pub fn ColorKt::to_color(receiver : Int32) -> @AndroidGraphics.Color {
  let value = m_color_kt__to_color.invoke_static_obj_i32(receiver)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Color::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Color::from_jobject(obj)
  }
}

///|
let m_color_kt__to_color_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/ColorKt", b"toColorInt", b"(Ljava/lang/String;)I", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/ColorKt#toColorInt(java.lang.String)>
pub fn ColorKt::to_color_int(receiver : String) -> Int32 {
  let args = m_color_kt__to_color_int.borrow_args(1)
  args.set_string(0, receiver)
  let value = m_color_kt__to_color_int.invoke_static_i32(args)
  args.drop_locals()
  m_color_kt__to_color_int.release_args()
  value
}

///|
let m_color_kt__to_color_int_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/ColorKt", b"toColorInt", b"(J)I", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/ColorKt#toColorInt(long)>
pub fn ColorKt::to_color_int_long(receiver : Int64) -> Int32 {
  let args = m_color_kt__to_color_int_long.borrow_args(1)
  args.set_i64(0, receiver)
  let value = m_color_kt__to_color_int_long.invoke_static_i32(args)
  m_color_kt__to_color_int_long.release_args()
  value
}

///|
let m_color_kt__to_color_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/ColorKt", b"toColorLong", b"(I)J", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/ColorKt#toColorLong(int)>
pub fn ColorKt::to_color_long(receiver : Int32) -> Int64 {
  let args = m_color_kt__to_color_long.borrow_args(1)
  args.set_i32(0, receiver)
  let value = m_color_kt__to_color_long.invoke_static_i64(args)
  m_color_kt__to_color_long.release_args()
  value
}

///|
let m_color_kt__to_color_long_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/ColorKt", b"toColor", b"(J)Landroid/graphics/Color;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/ColorKt#toColor(long)>
pub fn ColorKt::to_color_long_color(receiver : Int64) -> @AndroidGraphics.Color {
  let args = m_color_kt__to_color_long_color.borrow_args(1)
  args.set_i64(0, receiver)
  let value = m_color_kt__to_color_long_color.invoke_static_obj(args)
  m_color_kt__to_color_long_color.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Color::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Color::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ColorKt::cast(obj : T) -> ColorKt? {
  @JniRuntime.cast(obj.as_jobject())
}
