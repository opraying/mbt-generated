///|
/// signature: Ljava/lang/Enum<Landroid/graphics/BlendMode;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/BlendMode>
/// java: android.graphics.BlendMode
pub struct BlendMode(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BlendMode with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BlendMode with fn from_jobject(obj) {
  BlendMode(obj)
}

///|
pub impl @JniRuntime.JavaObject for BlendMode with fn static_class_name() {
  Some(b"android/graphics/BlendMode")
}

///|
pub impl Eq for BlendMode with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BlendMode with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BlendMode with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BlendMode with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BlendMode with Eq::{equal, not_equal}

///|
pub extend BlendMode with Hash::{hash_combine, hash}

///|
pub extend BlendMode with Show::{output, to_string}

///|
pub impl @debug.Debug for BlendMode with fn to_repr(self) {
  @debug.Repr::opaque_("BlendMode", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend BlendMode with @debug.Debug::{to_repr}

///|
pub(open) trait IsBlendMode {
  fn as_blend_mode(Self) -> BlendMode
}

///|
pub impl IsBlendMode for BlendMode with fn as_blend_mode(self) {
  self
}

///|
pub extend BlendMode with IsBlendMode::{as_blend_mode}

///|
pub impl @JavaIo.IsSerializable for BlendMode with fn as_serializable(self) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend BlendMode with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsComparable for BlendMode with fn as_comparable(self) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend BlendMode with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsEnum for BlendMode with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend BlendMode with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for BlendMode with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BlendMode with @JavaLang.IsObject::{as_object}

///|
let f_blend_mode__clear : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/BlendMode", b"CLEAR", b"Landroid/graphics/BlendMode;", true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/BlendMode#CLEAR>
pub fn BlendMode::get_clear() -> BlendMode raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match f_blend_mode__clear.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      BlendMode::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BlendMode::from_jobject(obj)
  }
}

///|
pub fn BlendMode::clear_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let f_blend_mode__color : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/BlendMode", b"COLOR", b"Landroid/graphics/BlendMode;", true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/BlendMode#COLOR>
pub fn BlendMode::get_color() -> BlendMode raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match f_blend_mode__color.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      BlendMode::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BlendMode::from_jobject(obj)
  }
}

///|
pub fn BlendMode::color_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let f_blend_mode__color_burn : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/BlendMode", b"COLOR_BURN", b"Landroid/graphics/BlendMode;",
  true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/BlendMode#COLOR_BURN>
pub fn BlendMode::get_color_burn() -> BlendMode raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match f_blend_mode__color_burn.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      BlendMode::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BlendMode::from_jobject(obj)
  }
}

///|
pub fn BlendMode::color_burn_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let f_blend_mode__color_dodge : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/BlendMode", b"COLOR_DODGE", b"Landroid/graphics/BlendMode;",
  true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/BlendMode#COLOR_DODGE>
pub fn BlendMode::get_color_dodge() -> BlendMode raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match f_blend_mode__color_dodge.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      BlendMode::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BlendMode::from_jobject(obj)
  }
}

///|
pub fn BlendMode::color_dodge_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let f_blend_mode__darken : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/BlendMode", b"DARKEN", b"Landroid/graphics/BlendMode;", true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/BlendMode#DARKEN>
pub fn BlendMode::get_darken() -> BlendMode raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match f_blend_mode__darken.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      BlendMode::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BlendMode::from_jobject(obj)
  }
}

///|
pub fn BlendMode::darken_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let f_blend_mode__difference : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/BlendMode", b"DIFFERENCE", b"Landroid/graphics/BlendMode;",
  true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/BlendMode#DIFFERENCE>
pub fn BlendMode::get_difference() -> BlendMode raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match f_blend_mode__difference.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      BlendMode::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BlendMode::from_jobject(obj)
  }
}

///|
pub fn BlendMode::difference_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let f_blend_mode__dst : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/BlendMode", b"DST", b"Landroid/graphics/BlendMode;", true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/BlendMode#DST>
pub fn BlendMode::get_dst() -> BlendMode raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match f_blend_mode__dst.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      BlendMode::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BlendMode::from_jobject(obj)
  }
}

///|
pub fn BlendMode::dst_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let f_blend_mode__dst_atop : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/BlendMode", b"DST_ATOP", b"Landroid/graphics/BlendMode;", true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/BlendMode#DST_ATOP>
pub fn BlendMode::get_dst_atop() -> BlendMode raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match f_blend_mode__dst_atop.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      BlendMode::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BlendMode::from_jobject(obj)
  }
}

///|
pub fn BlendMode::dst_atop_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let f_blend_mode__dst_in : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/BlendMode", b"DST_IN", b"Landroid/graphics/BlendMode;", true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/BlendMode#DST_IN>
pub fn BlendMode::get_dst_in() -> BlendMode raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match f_blend_mode__dst_in.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      BlendMode::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BlendMode::from_jobject(obj)
  }
}

///|
pub fn BlendMode::dst_in_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let f_blend_mode__dst_out : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/BlendMode", b"DST_OUT", b"Landroid/graphics/BlendMode;", true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/BlendMode#DST_OUT>
pub fn BlendMode::get_dst_out() -> BlendMode raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match f_blend_mode__dst_out.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      BlendMode::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BlendMode::from_jobject(obj)
  }
}

///|
pub fn BlendMode::dst_out_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let f_blend_mode__dst_over : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/BlendMode", b"DST_OVER", b"Landroid/graphics/BlendMode;", true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/BlendMode#DST_OVER>
pub fn BlendMode::get_dst_over() -> BlendMode raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match f_blend_mode__dst_over.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      BlendMode::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BlendMode::from_jobject(obj)
  }
}

///|
pub fn BlendMode::dst_over_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let f_blend_mode__exclusion : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/BlendMode", b"EXCLUSION", b"Landroid/graphics/BlendMode;", true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/BlendMode#EXCLUSION>
pub fn BlendMode::get_exclusion() -> BlendMode raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match f_blend_mode__exclusion.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      BlendMode::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BlendMode::from_jobject(obj)
  }
}

///|
pub fn BlendMode::exclusion_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let f_blend_mode__hard_light : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/BlendMode", b"HARD_LIGHT", b"Landroid/graphics/BlendMode;",
  true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/BlendMode#HARD_LIGHT>
pub fn BlendMode::get_hard_light() -> BlendMode raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match f_blend_mode__hard_light.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      BlendMode::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BlendMode::from_jobject(obj)
  }
}

///|
pub fn BlendMode::hard_light_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let f_blend_mode__hue : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/BlendMode", b"HUE", b"Landroid/graphics/BlendMode;", true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/BlendMode#HUE>
pub fn BlendMode::get_hue() -> BlendMode raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match f_blend_mode__hue.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      BlendMode::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BlendMode::from_jobject(obj)
  }
}

///|
pub fn BlendMode::hue_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let f_blend_mode__lighten : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/BlendMode", b"LIGHTEN", b"Landroid/graphics/BlendMode;", true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/BlendMode#LIGHTEN>
pub fn BlendMode::get_lighten() -> BlendMode raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match f_blend_mode__lighten.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      BlendMode::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BlendMode::from_jobject(obj)
  }
}

///|
pub fn BlendMode::lighten_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let f_blend_mode__luminosity : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/BlendMode", b"LUMINOSITY", b"Landroid/graphics/BlendMode;",
  true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/BlendMode#LUMINOSITY>
pub fn BlendMode::get_luminosity() -> BlendMode raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match f_blend_mode__luminosity.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      BlendMode::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BlendMode::from_jobject(obj)
  }
}

///|
pub fn BlendMode::luminosity_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let f_blend_mode__modulate : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/BlendMode", b"MODULATE", b"Landroid/graphics/BlendMode;", true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/BlendMode#MODULATE>
pub fn BlendMode::get_modulate() -> BlendMode raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match f_blend_mode__modulate.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      BlendMode::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BlendMode::from_jobject(obj)
  }
}

///|
pub fn BlendMode::modulate_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let f_blend_mode__multiply : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/BlendMode", b"MULTIPLY", b"Landroid/graphics/BlendMode;", true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/BlendMode#MULTIPLY>
pub fn BlendMode::get_multiply() -> BlendMode raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match f_blend_mode__multiply.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      BlendMode::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BlendMode::from_jobject(obj)
  }
}

///|
pub fn BlendMode::multiply_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let f_blend_mode__overlay : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/BlendMode", b"OVERLAY", b"Landroid/graphics/BlendMode;", true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/BlendMode#OVERLAY>
pub fn BlendMode::get_overlay() -> BlendMode raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match f_blend_mode__overlay.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      BlendMode::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BlendMode::from_jobject(obj)
  }
}

///|
pub fn BlendMode::overlay_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let f_blend_mode__plus : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/BlendMode", b"PLUS", b"Landroid/graphics/BlendMode;", true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/BlendMode#PLUS>
pub fn BlendMode::get_plus() -> BlendMode raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match f_blend_mode__plus.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      BlendMode::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BlendMode::from_jobject(obj)
  }
}

///|
pub fn BlendMode::plus_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let f_blend_mode__saturation : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/BlendMode", b"SATURATION", b"Landroid/graphics/BlendMode;",
  true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/BlendMode#SATURATION>
pub fn BlendMode::get_saturation() -> BlendMode raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match f_blend_mode__saturation.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      BlendMode::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BlendMode::from_jobject(obj)
  }
}

///|
pub fn BlendMode::saturation_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let f_blend_mode__screen : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/BlendMode", b"SCREEN", b"Landroid/graphics/BlendMode;", true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/BlendMode#SCREEN>
pub fn BlendMode::get_screen() -> BlendMode raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match f_blend_mode__screen.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      BlendMode::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BlendMode::from_jobject(obj)
  }
}

///|
pub fn BlendMode::screen_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let f_blend_mode__soft_light : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/BlendMode", b"SOFT_LIGHT", b"Landroid/graphics/BlendMode;",
  true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/BlendMode#SOFT_LIGHT>
pub fn BlendMode::get_soft_light() -> BlendMode raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match f_blend_mode__soft_light.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      BlendMode::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BlendMode::from_jobject(obj)
  }
}

///|
pub fn BlendMode::soft_light_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let f_blend_mode__src : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/BlendMode", b"SRC", b"Landroid/graphics/BlendMode;", true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/BlendMode#SRC>
pub fn BlendMode::get_src() -> BlendMode raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match f_blend_mode__src.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      BlendMode::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BlendMode::from_jobject(obj)
  }
}

///|
pub fn BlendMode::src_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let f_blend_mode__src_atop : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/BlendMode", b"SRC_ATOP", b"Landroid/graphics/BlendMode;", true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/BlendMode#SRC_ATOP>
pub fn BlendMode::get_src_atop() -> BlendMode raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match f_blend_mode__src_atop.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      BlendMode::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BlendMode::from_jobject(obj)
  }
}

///|
pub fn BlendMode::src_atop_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let f_blend_mode__src_in : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/BlendMode", b"SRC_IN", b"Landroid/graphics/BlendMode;", true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/BlendMode#SRC_IN>
pub fn BlendMode::get_src_in() -> BlendMode raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match f_blend_mode__src_in.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      BlendMode::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BlendMode::from_jobject(obj)
  }
}

///|
pub fn BlendMode::src_in_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let f_blend_mode__src_out : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/BlendMode", b"SRC_OUT", b"Landroid/graphics/BlendMode;", true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/BlendMode#SRC_OUT>
pub fn BlendMode::get_src_out() -> BlendMode raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match f_blend_mode__src_out.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      BlendMode::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BlendMode::from_jobject(obj)
  }
}

///|
pub fn BlendMode::src_out_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let f_blend_mode__src_over : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/BlendMode", b"SRC_OVER", b"Landroid/graphics/BlendMode;", true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/BlendMode#SRC_OVER>
pub fn BlendMode::get_src_over() -> BlendMode raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match f_blend_mode__src_over.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      BlendMode::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BlendMode::from_jobject(obj)
  }
}

///|
pub fn BlendMode::src_over_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let f_blend_mode__xor : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/BlendMode", b"XOR", b"Landroid/graphics/BlendMode;", true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/BlendMode#XOR>
pub fn BlendMode::get_xor() -> BlendMode raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match f_blend_mode__xor.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      BlendMode::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BlendMode::from_jobject(obj)
  }
}

///|
pub fn BlendMode::xor_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_blend_mode__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/BlendMode", b"valueOf", b"(Ljava/lang/String;)Landroid/graphics/BlendMode;",
  true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/BlendMode#valueOf(java.lang.String)>
pub fn BlendMode::value_of(
  name : String,
) -> BlendMode? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_blend_mode__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_blend_mode__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_blend_mode__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(BlendMode::from_jobject(obj))
  }
}

///|
pub fn BlendMode::value_of_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_blend_mode__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/BlendMode", b"values", b"()[Landroid/graphics/BlendMode;", true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/BlendMode#values()>
pub fn BlendMode::values() -> @JniRuntime.JObjectArray[BlendMode]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_blend_mode__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn BlendMode::values_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] BlendMode::cast(obj : T) -> BlendMode? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn BlendMode::name(self : BlendMode) -> String {
  let super_ : @JavaLang.Enum[BlendMode] = @JavaLang.Enum::from_jobject(self.0)
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn BlendMode::ordinal(self : BlendMode) -> Int32 {
  let super_ : @JavaLang.Enum[BlendMode] = @JavaLang.Enum::from_jobject(self.0)
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn BlendMode::to_string_(self : BlendMode) -> String {
  let super_ : @JavaLang.Enum[BlendMode] = @JavaLang.Enum::from_jobject(self.0)
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] BlendMode::equals(
  self : BlendMode,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[BlendMode] = @JavaLang.Enum::from_jobject(self.0)
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn BlendMode::hash_code(self : BlendMode) -> Int32 {
  let super_ : @JavaLang.Enum[BlendMode] = @JavaLang.Enum::from_jobject(self.0)
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn BlendMode::clone(
  self : BlendMode,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[BlendMode] = @JavaLang.Enum::from_jobject(self.0)
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsBlendMode] BlendMode::compare_to(self : BlendMode, o : T) -> Int32 {
  let super_ : @JavaLang.Enum[BlendMode] = @JavaLang.Enum::from_jobject(self.0)
  super_.compare_to(o.as_blend_mode())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn BlendMode::declaring_class(
  self : BlendMode,
) -> @JavaLang.Class[BlendMode] {
  let super_ : @JavaLang.Enum[BlendMode] = @JavaLang.Enum::from_jobject(self.0)
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn BlendMode::finalize(self : BlendMode) -> Unit {
  let super_ : @JavaLang.Enum[BlendMode] = @JavaLang.Enum::from_jobject(self.0)
  super_.finalize()
}
