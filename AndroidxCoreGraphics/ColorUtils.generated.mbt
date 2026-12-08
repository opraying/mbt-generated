///|
/// A set of color-related utility methods, building upon those available in `Color`.
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/ColorUtils>
/// java: androidx.core.graphics.ColorUtils
pub struct ColorUtils(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ColorUtils with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ColorUtils with fn from_jobject(obj) {
  ColorUtils(obj)
}

///|
pub impl @JniRuntime.JavaObject for ColorUtils with fn static_class_name() {
  Some(b"androidx/core/graphics/ColorUtils")
}

///|
pub impl Eq for ColorUtils with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ColorUtils with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ColorUtils with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ColorUtils with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ColorUtils with Eq::{equal, not_equal}

///|
pub extend ColorUtils with Hash::{hash_combine, hash}

///|
pub extend ColorUtils with Show::{output, to_string}

///|
pub impl @debug.Debug for ColorUtils with fn to_repr(self) {
  @debug.Repr::opaque_("ColorUtils", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend ColorUtils with @debug.Debug::{to_repr}

///|
pub(open) trait IsColorUtils {
  fn as_color_utils(Self) -> ColorUtils
}

///|
pub impl IsColorUtils for ColorUtils with fn as_color_utils(self) {
  self
}

///|
pub extend ColorUtils with IsColorUtils::{as_color_utils}

///|
pub impl @JavaLang.IsObject for ColorUtils with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ColorUtils with @JavaLang.IsObject::{as_object}

///|
let m_color_utils__blend_argb : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/ColorUtils", b"blendARGB", b"(IIF)I", true,
)

///|
/// Blend between two ARGB colors using the given ratio.
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/ColorUtils#blendARGB(int,%20int,%20float)>
pub fn ColorUtils::blend_argb(
  color1 : Int32,
  color2 : Int32,
  ratio : Float,
) -> Int32 {
  let args = m_color_utils__blend_argb.borrow_args(3)
  args.set_i32(0, color1)
  args.set_i32(1, color2)
  args.set_f32(2, ratio)
  let value = m_color_utils__blend_argb.invoke_static_i32(args)
  m_color_utils__blend_argb.release_args()
  value
}

///|
let m_color_utils__blend_hsl : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/ColorUtils", b"blendHSL", b"([F[FF[F)V", true,
)

///|
/// Blend between `hsl1` and `hsl2` using the given ratio.
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/ColorUtils#blendHSL(float[],%20float[],%20float,%20float[])>
pub fn ColorUtils::blend_hsl(
  hsl1 : @JniRuntime.JFloatArray,
  hsl2 : @JniRuntime.JFloatArray,
  ratio : Float,
  out_result : @JniRuntime.JFloatArray,
) -> Unit {
  let args = m_color_utils__blend_hsl.borrow_args(4)
  let held0 = hsl1.as_jobject()
  args.set_obj(0, held0)
  let held1 = hsl2.as_jobject()
  args.set_obj(1, held1)
  args.set_f32(2, ratio)
  let held3 = out_result.as_jobject()
  args.set_obj(3, held3)
  m_color_utils__blend_hsl.invoke_static_void(args)
  m_color_utils__blend_hsl.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
}

///|
let m_color_utils__blend_lab : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/ColorUtils", b"blendLAB", b"([D[DD[D)V", true,
)

///|
/// Blend between two CIE-LAB colors using the given ratio.
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/ColorUtils#blendLAB(double[],%20double[],%20double,%20double[])>
pub fn ColorUtils::blend_lab(
  lab1 : @JniRuntime.JDoubleArray,
  lab2 : @JniRuntime.JDoubleArray,
  ratio : Double,
  out_result : @JniRuntime.JDoubleArray,
) -> Unit {
  let args = m_color_utils__blend_lab.borrow_args(4)
  let held0 = lab1.as_jobject()
  args.set_obj(0, held0)
  let held1 = lab2.as_jobject()
  args.set_obj(1, held1)
  args.set_f64(2, ratio)
  let held3 = out_result.as_jobject()
  args.set_obj(3, held3)
  m_color_utils__blend_lab.invoke_static_void(args)
  m_color_utils__blend_lab.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
}

///|
let m_color_utils__calculate_contrast : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/ColorUtils", b"calculateContrast", b"(II)D", true,
)

///|
/// Returns the contrast ratio between `foreground` and `background`.
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/ColorUtils#calculateContrast(int,%20int)>
pub fn ColorUtils::calculate_contrast(
  foreground : Int32,
  background : Int32,
) -> Double {
  let args = m_color_utils__calculate_contrast.borrow_args(2)
  args.set_i32(0, foreground)
  args.set_i32(1, background)
  let value = m_color_utils__calculate_contrast.invoke_static_f64(args)
  m_color_utils__calculate_contrast.release_args()
  value
}

///|
let m_color_utils__calculate_luminance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/ColorUtils", b"calculateLuminance", b"(I)D", true,
)

///|
/// Returns the luminance of a color as a float between `0.0` and `1.0`.
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/ColorUtils#calculateLuminance(int)>
pub fn ColorUtils::calculate_luminance(color : Int32) -> Double {
  let args = m_color_utils__calculate_luminance.borrow_args(1)
  args.set_i32(0, color)
  let value = m_color_utils__calculate_luminance.invoke_static_f64(args)
  m_color_utils__calculate_luminance.release_args()
  value
}

///|
let m_color_utils__calculate_minimum_alpha : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/ColorUtils", b"calculateMinimumAlpha", b"(IIF)I", true,
)

///|
/// Calculates the minimum alpha value which can be applied to `foreground` so that would have a contrast value of at least `minContrastRatio` when compared to `background`.
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/ColorUtils#calculateMinimumAlpha(int,%20int,%20float)>
pub fn ColorUtils::calculate_minimum_alpha(
  foreground : Int32,
  background : Int32,
  min_contrast_ratio : Float,
) -> Int32 {
  let args = m_color_utils__calculate_minimum_alpha.borrow_args(3)
  args.set_i32(0, foreground)
  args.set_i32(1, background)
  args.set_f32(2, min_contrast_ratio)
  let value = m_color_utils__calculate_minimum_alpha.invoke_static_i32(args)
  m_color_utils__calculate_minimum_alpha.release_args()
  value
}

///|
let m_color_utils__color_to_hsl : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/ColorUtils", b"colorToHSL", b"(I[F)V", true,
)

///|
/// Convert the ARGB color to its HSL (hue-saturation-lightness) components.
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/ColorUtils#colorToHSL(int,%20float[])>
pub fn ColorUtils::color_to_hsl(
  color : Int32,
  out_hsl : @JniRuntime.JFloatArray,
) -> Unit {
  let args = m_color_utils__color_to_hsl.borrow_args(2)
  args.set_i32(0, color)
  let held1 = out_hsl.as_jobject()
  args.set_obj(1, held1)
  m_color_utils__color_to_hsl.invoke_static_void(args)
  m_color_utils__color_to_hsl.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_color_utils__color_to_lab : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/ColorUtils", b"colorToLAB", b"(I[D)V", true,
)

///|
/// Convert the ARGB color to its CIE Lab representative components.
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/ColorUtils#colorToLAB(int,%20double[])>
pub fn ColorUtils::color_to_lab(
  color : Int32,
  out_lab : @JniRuntime.JDoubleArray,
) -> Unit {
  let args = m_color_utils__color_to_lab.borrow_args(2)
  args.set_i32(0, color)
  let held1 = out_lab.as_jobject()
  args.set_obj(1, held1)
  m_color_utils__color_to_lab.invoke_static_void(args)
  m_color_utils__color_to_lab.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_color_utils__color_to_m3hct : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/ColorUtils", b"colorToM3HCT", b"(I[F)V", true,
)

///|
/// Generate a M3HCT color from an ARGB color.
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/ColorUtils#colorToM3HCT(int,%20float[])>
pub fn ColorUtils::color_to_m3hct(
  color : Int32,
  out_m3hct : @JniRuntime.JFloatArray,
) -> Unit {
  let args = m_color_utils__color_to_m3hct.borrow_args(2)
  args.set_i32(0, color)
  let held1 = out_m3hct.as_jobject()
  args.set_obj(1, held1)
  m_color_utils__color_to_m3hct.invoke_static_void(args)
  m_color_utils__color_to_m3hct.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_color_utils__color_to_xyz : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/ColorUtils", b"colorToXYZ", b"(I[D)V", true,
)

///|
/// Convert the ARGB color to its CIE XYZ representative components.
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/ColorUtils#colorToXYZ(int,%20double[])>
pub fn ColorUtils::color_to_xyz(
  color : Int32,
  out_xyz : @JniRuntime.JDoubleArray,
) -> Unit {
  let args = m_color_utils__color_to_xyz.borrow_args(2)
  args.set_i32(0, color)
  let held1 = out_xyz.as_jobject()
  args.set_obj(1, held1)
  m_color_utils__color_to_xyz.invoke_static_void(args)
  m_color_utils__color_to_xyz.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_color_utils__composite_colors : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/ColorUtils", b"compositeColors", b"(Landroid/graphics/Color;Landroid/graphics/Color;)Landroid/graphics/Color;",
  true,
)

///|
/// Composites two translucent colors together.
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/ColorUtils#compositeColors(android.graphics.Color,%20android.graphics.Color)>
pub fn[T0 : @AndroidGraphics.IsColor, T1 : @AndroidGraphics.IsColor] ColorUtils::composite_colors(
  foreground : T0,
  background : T1,
) -> @AndroidGraphics.Color {
  let args = m_color_utils__composite_colors.borrow_args(2)
  let held0 = foreground.as_color().as_jobject()
  args.set_obj(0, held0)
  let held1 = background.as_color().as_jobject()
  args.set_obj(1, held1)
  let value = m_color_utils__composite_colors.invoke_static_obj(args)
  m_color_utils__composite_colors.release_args()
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
let m_color_utils__composite_colors_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/ColorUtils", b"compositeColors", b"(II)I", true,
)

///|
/// Composite two potentially translucent colors over each other and returns the result.
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/ColorUtils#compositeColors(int,%20int)>
pub fn ColorUtils::composite_colors_int_int(
  foreground : Int32,
  background : Int32,
) -> Int32 {
  let args = m_color_utils__composite_colors_int_int.borrow_args(2)
  args.set_i32(0, foreground)
  args.set_i32(1, background)
  let value = m_color_utils__composite_colors_int_int.invoke_static_i32(args)
  m_color_utils__composite_colors_int_int.release_args()
  value
}

///|
let m_color_utils__distance_euclidean : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/ColorUtils", b"distanceEuclidean", b"([D[D)D", true,
)

///|
/// Returns the euclidean distance between two LAB colors.
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/ColorUtils#distanceEuclidean(double[],%20double[])>
pub fn ColorUtils::distance_euclidean(
  lab_x : @JniRuntime.JDoubleArray,
  lab_y : @JniRuntime.JDoubleArray,
) -> Double {
  let args = m_color_utils__distance_euclidean.borrow_args(2)
  let held0 = lab_x.as_jobject()
  args.set_obj(0, held0)
  let held1 = lab_y.as_jobject()
  args.set_obj(1, held1)
  let value = m_color_utils__distance_euclidean.invoke_static_f64(args)
  m_color_utils__distance_euclidean.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_color_utils__hsl_to_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/ColorUtils", b"HSLToColor", b"([F)I", true,
)

///|
/// Convert HSL (hue-saturation-lightness) components to a RGB color.
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/ColorUtils#HSLToColor(float[])>
pub fn ColorUtils::hsl_to_color(hsl : @JniRuntime.JFloatArray) -> Int32 {
  let value = m_color_utils__hsl_to_color.invoke_static_i32_obj(
    hsl.as_jobject(),
  )
  value
}

///|
let m_color_utils__lab_to_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/ColorUtils", b"LABToColor", b"(DDD)I", true,
)

///|
/// Converts a color from CIE Lab to its RGB representation.
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/ColorUtils#LABToColor(double,%20double,%20double)>
pub fn ColorUtils::lab_to_color(l : Double, a : Double, b : Double) -> Int32 {
  let args = m_color_utils__lab_to_color.borrow_args(3)
  args.set_f64(0, l)
  args.set_f64(1, a)
  args.set_f64(2, b)
  let value = m_color_utils__lab_to_color.invoke_static_i32(args)
  m_color_utils__lab_to_color.release_args()
  value
}

///|
let m_color_utils__lab_to_xyz : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/ColorUtils", b"LABToXYZ", b"(DDD[D)V", true,
)

///|
/// Converts a color from CIE Lab to CIE XYZ representation.
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/ColorUtils#LABToXYZ(double,%20double,%20double,%20double[])>
pub fn ColorUtils::lab_to_xyz(
  l : Double,
  a : Double,
  b : Double,
  out_xyz : @JniRuntime.JDoubleArray,
) -> Unit {
  let args = m_color_utils__lab_to_xyz.borrow_args(4)
  args.set_f64(0, l)
  args.set_f64(1, a)
  args.set_f64(2, b)
  let held3 = out_xyz.as_jobject()
  args.set_obj(3, held3)
  m_color_utils__lab_to_xyz.invoke_static_void(args)
  m_color_utils__lab_to_xyz.release_args()
  @JniRuntime.keepalive(held3)
}

///|
let m_color_utils__m3hct_to_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/ColorUtils", b"M3HCTToColor", b"(FFF)I", true,
)

///|
/// Generate an ARGB color using M3HCT color parameters.
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/ColorUtils#M3HCTToColor(float,%20float,%20float)>
pub fn ColorUtils::m3hct_to_color(
  hue : Float,
  chroma : Float,
  tone : Float,
) -> Int32 {
  let args = m_color_utils__m3hct_to_color.borrow_args(3)
  args.set_f32(0, hue)
  args.set_f32(1, chroma)
  args.set_f32(2, tone)
  let value = m_color_utils__m3hct_to_color.invoke_static_i32(args)
  m_color_utils__m3hct_to_color.release_args()
  value
}

///|
let m_color_utils__rgb_to_hsl : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/ColorUtils", b"RGBToHSL", b"(III[F)V", true,
)

///|
/// Convert RGB components to HSL (hue-saturation-lightness).
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/ColorUtils#RGBToHSL(int,%20int,%20int,%20float[])>
pub fn ColorUtils::rgb_to_hsl(
  r : Int32,
  g : Int32,
  b : Int32,
  out_hsl : @JniRuntime.JFloatArray,
) -> Unit {
  let args = m_color_utils__rgb_to_hsl.borrow_args(4)
  args.set_i32(0, r)
  args.set_i32(1, g)
  args.set_i32(2, b)
  let held3 = out_hsl.as_jobject()
  args.set_obj(3, held3)
  m_color_utils__rgb_to_hsl.invoke_static_void(args)
  m_color_utils__rgb_to_hsl.release_args()
  @JniRuntime.keepalive(held3)
}

///|
let m_color_utils__rgb_to_lab : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/ColorUtils", b"RGBToLAB", b"(III[D)V", true,
)

///|
/// Convert RGB components to its CIE Lab representative components.
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/ColorUtils#RGBToLAB(int,%20int,%20int,%20double[])>
pub fn ColorUtils::rgb_to_lab(
  r : Int32,
  g : Int32,
  b : Int32,
  out_lab : @JniRuntime.JDoubleArray,
) -> Unit {
  let args = m_color_utils__rgb_to_lab.borrow_args(4)
  args.set_i32(0, r)
  args.set_i32(1, g)
  args.set_i32(2, b)
  let held3 = out_lab.as_jobject()
  args.set_obj(3, held3)
  m_color_utils__rgb_to_lab.invoke_static_void(args)
  m_color_utils__rgb_to_lab.release_args()
  @JniRuntime.keepalive(held3)
}

///|
let m_color_utils__rgb_to_xyz : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/ColorUtils", b"RGBToXYZ", b"(III[D)V", true,
)

///|
/// Convert RGB components to its CIE XYZ representative components.
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/ColorUtils#RGBToXYZ(int,%20int,%20int,%20double[])>
pub fn ColorUtils::rgb_to_xyz(
  r : Int32,
  g : Int32,
  b : Int32,
  out_xyz : @JniRuntime.JDoubleArray,
) -> Unit {
  let args = m_color_utils__rgb_to_xyz.borrow_args(4)
  args.set_i32(0, r)
  args.set_i32(1, g)
  args.set_i32(2, b)
  let held3 = out_xyz.as_jobject()
  args.set_obj(3, held3)
  m_color_utils__rgb_to_xyz.invoke_static_void(args)
  m_color_utils__rgb_to_xyz.release_args()
  @JniRuntime.keepalive(held3)
}

///|
let m_color_utils__set_alpha_component : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/ColorUtils", b"setAlphaComponent", b"(II)I", true,
)

///|
/// Set the alpha component of `color` to be `alpha`.
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/ColorUtils#setAlphaComponent(int,%20int)>
pub fn ColorUtils::set_alpha_component(color : Int32, alpha : Int32) -> Int32 {
  let args = m_color_utils__set_alpha_component.borrow_args(2)
  args.set_i32(0, color)
  args.set_i32(1, alpha)
  let value = m_color_utils__set_alpha_component.invoke_static_i32(args)
  m_color_utils__set_alpha_component.release_args()
  value
}

///|
let m_color_utils__xyz_to_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/ColorUtils", b"XYZToColor", b"(DDD)I", true,
)

///|
/// Converts a color from CIE XYZ to its RGB representation.
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/ColorUtils#XYZToColor(double,%20double,%20double)>
pub fn ColorUtils::xyz_to_color(x : Double, y : Double, z : Double) -> Int32 {
  let args = m_color_utils__xyz_to_color.borrow_args(3)
  args.set_f64(0, x)
  args.set_f64(1, y)
  args.set_f64(2, z)
  let value = m_color_utils__xyz_to_color.invoke_static_i32(args)
  m_color_utils__xyz_to_color.release_args()
  value
}

///|
let m_color_utils__xyz_to_lab : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/ColorUtils", b"XYZToLAB", b"(DDD[D)V", true,
)

///|
/// Converts a color from CIE XYZ to CIE Lab representation.
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/ColorUtils#XYZToLAB(double,%20double,%20double,%20double[])>
pub fn ColorUtils::xyz_to_lab(
  x : Double,
  y : Double,
  z : Double,
  out_lab : @JniRuntime.JDoubleArray,
) -> Unit {
  let args = m_color_utils__xyz_to_lab.borrow_args(4)
  args.set_f64(0, x)
  args.set_f64(1, y)
  args.set_f64(2, z)
  let held3 = out_lab.as_jobject()
  args.set_obj(3, held3)
  m_color_utils__xyz_to_lab.invoke_static_void(args)
  m_color_utils__xyz_to_lab.release_args()
  @JniRuntime.keepalive(held3)
}

///|
pub fn[T : @JniRuntime.JavaObject] ColorUtils::cast(obj : T) -> ColorUtils? {
  @JniRuntime.cast(obj.as_jobject())
}
