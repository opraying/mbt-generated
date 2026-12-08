///|
/// The Paint class holds the style and color information about how to draw geometries, text and bitmaps.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint>
/// java: android.graphics.Paint
pub struct Paint(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Paint with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Paint with fn from_jobject(obj) {
  Paint(obj)
}

///|
pub impl @JniRuntime.JavaObject for Paint with fn static_class_name() {
  Some(b"android/graphics/Paint")
}

///|
pub impl Eq for Paint with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Paint with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Paint with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Paint with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Paint with Eq::{equal, not_equal}

///|
pub extend Paint with Hash::{hash_combine, hash}

///|
pub extend Paint with Show::{output, to_string}

///|
pub impl @debug.Debug for Paint with fn to_repr(self) {
  @debug.Repr::opaque_("Paint", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Paint with @debug.Debug::{to_repr}

///|
pub(open) trait IsPaint {
  fn as_paint(Self) -> Paint
}

///|
pub impl IsPaint for Paint with fn as_paint(self) {
  self
}

///|
pub extend Paint with IsPaint::{as_paint}

///|
pub impl @JavaLang.IsObject for Paint with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Paint with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#ANTI_ALIAS_FLAG>
pub const Paint_ANTI_ALIAS_FLAG : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#CURSOR_AFTER>
pub const Paint_CURSOR_AFTER : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#CURSOR_AT>
pub const Paint_CURSOR_AT : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#CURSOR_AT_OR_AFTER>
pub const Paint_CURSOR_AT_OR_AFTER : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#CURSOR_AT_OR_BEFORE>
pub const Paint_CURSOR_AT_OR_BEFORE : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#CURSOR_BEFORE>
pub const Paint_CURSOR_BEFORE : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#DEV_KERN_TEXT_FLAG>
pub const Paint_DEV_KERN_TEXT_FLAG : Int32 = 256

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#DITHER_FLAG>
pub const Paint_DITHER_FLAG : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#EMBEDDED_BITMAP_TEXT_FLAG>
pub const Paint_EMBEDDED_BITMAP_TEXT_FLAG : Int32 = 1024

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#END_HYPHEN_EDIT_INSERT_ARMENIAN_HYPHEN>
pub const Paint_END_HYPHEN_EDIT_INSERT_ARMENIAN_HYPHEN : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#END_HYPHEN_EDIT_INSERT_HYPHEN>
pub const Paint_END_HYPHEN_EDIT_INSERT_HYPHEN : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#END_HYPHEN_EDIT_INSERT_MAQAF>
pub const Paint_END_HYPHEN_EDIT_INSERT_MAQAF : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#END_HYPHEN_EDIT_INSERT_UCAS_HYPHEN>
pub const Paint_END_HYPHEN_EDIT_INSERT_UCAS_HYPHEN : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#END_HYPHEN_EDIT_INSERT_ZWJ_AND_HYPHEN>
pub const Paint_END_HYPHEN_EDIT_INSERT_ZWJ_AND_HYPHEN : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#END_HYPHEN_EDIT_NO_EDIT>
pub const Paint_END_HYPHEN_EDIT_NO_EDIT : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#END_HYPHEN_EDIT_REPLACE_WITH_HYPHEN>
pub const Paint_END_HYPHEN_EDIT_REPLACE_WITH_HYPHEN : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#FAKE_BOLD_TEXT_FLAG>
pub const Paint_FAKE_BOLD_TEXT_FLAG : Int32 = 32

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#FILTER_BITMAP_FLAG>
pub const Paint_FILTER_BITMAP_FLAG : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#HINTING_OFF>
pub const Paint_HINTING_OFF : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#HINTING_ON>
pub const Paint_HINTING_ON : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#LINEAR_TEXT_FLAG>
pub const Paint_LINEAR_TEXT_FLAG : Int32 = 64

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#START_HYPHEN_EDIT_INSERT_HYPHEN>
pub const Paint_START_HYPHEN_EDIT_INSERT_HYPHEN : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#START_HYPHEN_EDIT_INSERT_ZWJ>
pub const Paint_START_HYPHEN_EDIT_INSERT_ZWJ : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#START_HYPHEN_EDIT_NO_EDIT>
pub const Paint_START_HYPHEN_EDIT_NO_EDIT : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#STRIKE_THRU_TEXT_FLAG>
pub const Paint_STRIKE_THRU_TEXT_FLAG : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#SUBPIXEL_TEXT_FLAG>
pub const Paint_SUBPIXEL_TEXT_FLAG : Int32 = 128

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#TEXT_RUN_FLAG_LEFT_EDGE>
pub const Paint_TEXT_RUN_FLAG_LEFT_EDGE : Int32 = 8192

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#TEXT_RUN_FLAG_RIGHT_EDGE>
pub const Paint_TEXT_RUN_FLAG_RIGHT_EDGE : Int32 = 16384

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#UNDERLINE_TEXT_FLAG>
pub const Paint_UNDERLINE_TEXT_FLAG : Int32 = 8

///|
let m_paint__alpha : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"getAlpha", b"()I", false,
)

///|
/// Helper to getColor() that just returns the color's alpha value.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getAlpha()>
pub fn Paint::alpha(self : Paint) -> Int32 {
  let value = m_paint__alpha.invoke_i32_0(self.0)
  value
}

///|
let m_paint__ascent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"ascent", b"()F", false,
)

///|
/// Return the distance above (negative) the baseline (ascent) based on the current typeface and text size.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#ascent()>
pub fn Paint::ascent(self : Paint) -> Float {
  let value = m_paint__ascent.invoke_f32_0(self.0)
  value
}

///|
let m_paint__blend_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"getBlendMode", b"()Landroid/graphics/BlendMode;",
  false,
)

///|
/// Get the paint's blend mode object.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getBlendMode()>
pub fn Paint::blend_mode(self : Paint) -> BlendMode? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_paint__blend_mode.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(BlendMode::from_jobject(obj))
  }
}

///|
pub fn Paint::blend_mode_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_paint__break_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"breakText", b"(Ljava/lang/String;ZF[F)I", false,
)

///|
/// Measure the text, stopping early if the measured width exceeds maxWidth.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#breakText(java.lang.String,%20boolean,%20float,%20float[])>
pub fn Paint::break_text(
  self : Paint,
  text : String,
  measure_forwards : Bool,
  max_width : Float,
  measured_width : @JniRuntime.JFloatArray,
) -> Int32 {
  let args = m_paint__break_text.borrow_args(4)
  args.set_string(0, text)
  args.set_bool(1, measure_forwards)
  args.set_f32(2, max_width)
  let held3 = measured_width.as_jobject()
  args.set_obj(3, held3)
  let value = m_paint__break_text.invoke_i32(self.0, args)
  args.drop_locals()
  m_paint__break_text.release_args()
  @JniRuntime.keepalive(held3)
  value
}

///|
let m_paint__break_text_array_char_int_int_float_array_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"breakText", b"([CIIF[F)I", false,
)

///|
/// Measure the text, stopping early if the measured width exceeds maxWidth.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#breakText(char[],%20int,%20int,%20float,%20float[])>
pub fn Paint::break_text_array_char_int_int_float_array_float(
  self : Paint,
  text : @JniRuntime.JCharArray,
  index : Int32,
  count : Int32,
  max_width : Float,
  measured_width : @JniRuntime.JFloatArray,
) -> Int32 {
  let args = m_paint__break_text_array_char_int_int_float_array_float.borrow_args(
    5,
  )
  let held0 = text.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, index)
  args.set_i32(2, count)
  args.set_f32(3, max_width)
  let held4 = measured_width.as_jobject()
  args.set_obj(4, held4)
  let value = m_paint__break_text_array_char_int_int_float_array_float.invoke_i32(
    self.0,
    args,
  )
  m_paint__break_text_array_char_int_int_float_array_float.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held4)
  value
}

///|
let m_paint__break_text_char_sequence_int_int_bool_float_array_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"breakText", b"(Ljava/lang/CharSequence;IIZF[F)I",
  false,
)

///|
/// Measure the text, stopping early if the measured width exceeds maxWidth.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#breakText(java.lang.CharSequence,%20int,%20int,%20boolean,%20float,%20float[])>
pub fn[T : @JavaLang.ToCharSequence] Paint::break_text_char_sequence_int_int_bool_float_array_float(
  self : Paint,
  text : T,
  start : Int32,
  end : Int32,
  measure_forwards : Bool,
  max_width : Float,
  measured_width : @JniRuntime.JFloatArray,
) -> Int32 {
  let args = m_paint__break_text_char_sequence_int_int_bool_float_array_float.borrow_args(
    6,
  )
  let held0 = text.to_char_sequence()
  args.set_obj(0, held0)
  args.set_i32(1, start)
  args.set_i32(2, end)
  args.set_bool(3, measure_forwards)
  args.set_f32(4, max_width)
  let held5 = measured_width.as_jobject()
  args.set_obj(5, held5)
  let value = m_paint__break_text_char_sequence_int_int_bool_float_array_float.invoke_i32(
    self.0,
    args,
  )
  m_paint__break_text_char_sequence_int_int_bool_float_array_float.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held5)
  value
}

///|
let m_paint__clear_shadow_layer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"clearShadowLayer", b"()V", false,
)

///|
/// Clear the shadow layer.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#clearShadowLayer()>
pub fn Paint::clear_shadow_layer(self : Paint) -> Unit {
  m_paint__clear_shadow_layer.invoke_void_0(self.0)
}

///|
let m_paint__color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"getColor", b"()I", false,
)

///|
/// Return the paint's color in sRGB.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getColor()>
pub fn Paint::color(self : Paint) -> Int32 {
  let value = m_paint__color.invoke_i32_0(self.0)
  value
}

///|
let m_paint__color_filter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"getColorFilter", b"()Landroid/graphics/ColorFilter;",
  false,
)

///|
/// Get the paint's colorfilter (maybe be null).
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getColorFilter()>
pub fn Paint::color_filter(self : Paint) -> ColorFilter? {
  let value = m_paint__color_filter.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ColorFilter::from_jobject(obj))
  }
}

///|
let m_paint__color_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"getColorLong", b"()J", false,
)

///|
/// Return the paint's color.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getColorLong()>
pub fn Paint::color_long(self : Paint) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_paint__color_long.invoke_i64_0(self.0)
  value
}

///|
pub fn Paint::color_long_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_paint__descent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"descent", b"()F", false,
)

///|
/// Return the distance below (positive) the baseline (descent) based on the current typeface and text size.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#descent()>
pub fn Paint::descent(self : Paint) -> Float {
  let value = m_paint__descent.invoke_f32_0(self.0)
  value
}

///|
let m_paint__end_hyphen_edit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"getEndHyphenEdit", b"()I", false,
)

///|
/// Get the current value of end hyphen edit.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getEndHyphenEdit()>
pub fn Paint::end_hyphen_edit(self : Paint) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_paint__end_hyphen_edit.invoke_i32_0(self.0)
  value
}

///|
pub fn Paint::end_hyphen_edit_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_paint__equals_for_text_measurement : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"equalsForTextMeasurement", b"(Landroid/graphics/Paint;)Z",
  false,
)

///|
/// Returns true of the passed `Paint` will have the same effect on text measurement
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#equalsForTextMeasurement(android.graphics.Paint)>
pub fn[T : IsPaint] Paint::equals_for_text_measurement(
  self : Paint,
  other : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_paint__equals_for_text_measurement.invoke_bool_obj(
    self.0,
    other.as_paint().as_jobject(),
  )
  value
}

///|
pub fn Paint::equals_for_text_measurement_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_paint__flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"getFlags", b"()I", false,
)

///|
/// Return the paint's flags.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getFlags()>
pub fn Paint::flags(self : Paint) -> Int32 {
  let value = m_paint__flags.invoke_i32_0(self.0)
  value
}

///|
let m_paint__font_feature_settings : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"getFontFeatureSettings", b"()Ljava/lang/String;",
  false,
)

///|
/// Returns the font feature settings.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getFontFeatureSettings()>
pub fn Paint::font_feature_settings(self : Paint) -> String? {
  let value = m_paint__font_feature_settings.invoke_string_0(self.0)
  value
}

///|
let m_paint__font_metrics : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"getFontMetrics", b"()Landroid/graphics/Paint$FontMetrics;",
  false,
)

///|
/// Allocates a new FontMetrics object, and then calls getFontMetrics(fm) with it, returning the object.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getFontMetrics()>
pub fn Paint::font_metrics(self : Paint) -> Paint_FontMetrics? {
  let value = m_paint__font_metrics.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Paint_FontMetrics::from_jobject(obj))
  }
}

///|
let m_paint__font_metrics_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"getFontMetricsInt", b"()Landroid/graphics/Paint$FontMetricsInt;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getFontMetricsInt()>
pub fn Paint::font_metrics_int(self : Paint) -> Paint_FontMetricsInt? {
  let value = m_paint__font_metrics_int.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Paint_FontMetricsInt::from_jobject(obj))
  }
}

///|
let m_paint__font_spacing : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"getFontSpacing", b"()F", false,
)

///|
/// Return the recommend line spacing based on the current typeface and text size.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getFontSpacing()>
pub fn Paint::font_spacing(self : Paint) -> Float {
  let value = m_paint__font_spacing.invoke_f32_0(self.0)
  value
}

///|
let m_paint__font_variation_settings : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"getFontVariationSettings", b"()Ljava/lang/String;",
  false,
)

///|
/// Returns the font variation settings.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getFontVariationSettings()>
pub fn Paint::font_variation_settings(self : Paint) -> String? {
  let value = m_paint__font_variation_settings.invoke_string_0(self.0)
  value
}

///|
let m_paint__get_fill_path : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"getFillPath", b"(Landroid/graphics/Path;Landroid/graphics/Path;)Z",
  false,
)

///|
/// Applies any/all effects (patheffect, stroking) to src, returning the result in dst.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getFillPath(android.graphics.Path,%20android.graphics.Path)>
pub fn[T0 : IsPath, T1 : IsPath] Paint::get_fill_path(
  self : Paint,
  src : T0,
  dst : T1,
) -> Bool {
  let args = m_paint__get_fill_path.borrow_args(2)
  let held0 = src.as_path().as_jobject()
  args.set_obj(0, held0)
  let held1 = dst.as_path().as_jobject()
  args.set_obj(1, held1)
  let value = m_paint__get_fill_path.invoke_bool(self.0, args)
  m_paint__get_fill_path.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_paint__get_font_metrics : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"getFontMetrics", b"(Landroid/graphics/Paint$FontMetrics;)F",
  false,
)

///|
/// Return the font's recommended interline spacing, given the Paint's settings for typeface, textSize, etc.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getFontMetrics(android.graphics.Paint.FontMetrics)>
pub fn[T : IsPaint_FontMetrics] Paint::get_font_metrics(
  self : Paint,
  metrics : T,
) -> Float {
  let args = m_paint__get_font_metrics.borrow_args(1)
  let held0 = metrics.as_paint_font_metrics().as_jobject()
  args.set_obj(0, held0)
  let value = m_paint__get_font_metrics.invoke_f32(self.0, args)
  m_paint__get_font_metrics.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_paint__get_font_metrics_for_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"getFontMetricsForLocale", b"(Landroid/graphics/Paint$FontMetrics;)V",
  false,
)

///|
/// Get the font metrics used for the locale Obtain the metrics of the font that is used for the specified locale by `#setTextLocales(LocaleList)`.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getFontMetricsForLocale(android.graphics.Paint.FontMetrics)>
pub fn[T : IsPaint_FontMetrics] Paint::get_font_metrics_for_locale(
  self : Paint,
  metrics : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_paint__get_font_metrics_for_locale.invoke_void_obj(
    self.0,
    metrics.as_paint_font_metrics().as_jobject(),
  )
}

///|
pub fn Paint::get_font_metrics_for_locale_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_paint__get_font_metrics_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"getFontMetricsInt", b"(Landroid/graphics/Paint$FontMetricsInt;)I",
  false,
)

///|
/// Return the font's interline spacing, given the Paint's settings for typeface, textSize, etc.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getFontMetricsInt(android.graphics.Paint.FontMetricsInt)>
pub fn[T : IsPaint_FontMetricsInt] Paint::get_font_metrics_int(
  self : Paint,
  fmi : T,
) -> Int32 {
  let value = m_paint__get_font_metrics_int.invoke_i32_obj(
    self.0,
    fmi.as_paint_font_metrics_int().as_jobject(),
  )
  value
}

///|
let m_paint__get_font_metrics_int_array_char_int_int_int_int_bool_font_metrics_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"getFontMetricsInt", b"([CIIIIZLandroid/graphics/Paint$FontMetricsInt;)V",
  false,
)

///|
/// Returns the font metrics value for the given text.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getFontMetricsInt(char[],%20int,%20int,%20int,%20int,%20boolean,%20android.graphics.Paint.FontMetricsInt)>
pub fn[T : IsPaint_FontMetricsInt] Paint::get_font_metrics_int_array_char_int_int_int_int_bool_font_metrics_int(
  self : Paint,
  text : @JniRuntime.JCharArray,
  start : Int32,
  count : Int32,
  context_start : Int32,
  context_count : Int32,
  is_rtl : Bool,
  out_metrics : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_paint__get_font_metrics_int_array_char_int_int_int_int_bool_font_metrics_int.borrow_args(
    7,
  )
  let held0 = text.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, start)
  args.set_i32(2, count)
  args.set_i32(3, context_start)
  args.set_i32(4, context_count)
  args.set_bool(5, is_rtl)
  let held6 = out_metrics.as_paint_font_metrics_int().as_jobject()
  args.set_obj(6, held6)
  m_paint__get_font_metrics_int_array_char_int_int_int_int_bool_font_metrics_int.invoke_void(
    self.0,
    args,
  )
  m_paint__get_font_metrics_int_array_char_int_int_int_int_bool_font_metrics_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held6)
}

///|
pub fn Paint::get_font_metrics_int_array_char_int_int_int_int_bool_font_metrics_int_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_paint__get_font_metrics_int_char_sequence_int_int_int_int_bool_font_metrics_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"getFontMetricsInt", b"(Ljava/lang/CharSequence;IIIIZLandroid/graphics/Paint$FontMetricsInt;)V",
  false,
)

///|
/// Returns the font metrics value for the given text.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getFontMetricsInt(java.lang.CharSequence,%20int,%20int,%20int,%20int,%20boolean,%20android.graphics.Paint.FontMetricsInt)>
pub fn[T0 : @JavaLang.ToCharSequence, T6 : IsPaint_FontMetricsInt] Paint::get_font_metrics_int_char_sequence_int_int_int_int_bool_font_metrics_int(
  self : Paint,
  text : T0,
  start : Int32,
  count : Int32,
  context_start : Int32,
  context_count : Int32,
  is_rtl : Bool,
  out_metrics : T6,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_paint__get_font_metrics_int_char_sequence_int_int_int_int_bool_font_metrics_int.borrow_args(
    7,
  )
  let held0 = text.to_char_sequence()
  args.set_obj(0, held0)
  args.set_i32(1, start)
  args.set_i32(2, count)
  args.set_i32(3, context_start)
  args.set_i32(4, context_count)
  args.set_bool(5, is_rtl)
  let held6 = out_metrics.as_paint_font_metrics_int().as_jobject()
  args.set_obj(6, held6)
  m_paint__get_font_metrics_int_char_sequence_int_int_int_int_bool_font_metrics_int.invoke_void(
    self.0,
    args,
  )
  m_paint__get_font_metrics_int_char_sequence_int_int_int_int_bool_font_metrics_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held6)
}

///|
pub fn Paint::get_font_metrics_int_char_sequence_int_int_int_int_bool_font_metrics_int_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_paint__get_font_metrics_int_for_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"getFontMetricsIntForLocale", b"(Landroid/graphics/Paint$FontMetricsInt;)V",
  false,
)

///|
/// Get the font metrics used for the locale Obtain the metrics of the font that is used for the specified locale by `#setTextLocales(LocaleList)`.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getFontMetricsIntForLocale(android.graphics.Paint.FontMetricsInt)>
pub fn[T : IsPaint_FontMetricsInt] Paint::get_font_metrics_int_for_locale(
  self : Paint,
  metrics : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_paint__get_font_metrics_int_for_locale.invoke_void_obj(
    self.0,
    metrics.as_paint_font_metrics_int().as_jobject(),
  )
}

///|
pub fn Paint::get_font_metrics_int_for_locale_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_paint__get_offset_for_advance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"getOffsetForAdvance", b"(Ljava/lang/CharSequence;IIIIZF)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getOffsetForAdvance(java.lang.CharSequence,%20int,%20int,%20int,%20int,%20boolean,%20float)>
pub fn[T : @JavaLang.ToCharSequence] Paint::get_offset_for_advance(
  self : Paint,
  text : T,
  start : Int32,
  end : Int32,
  context_start : Int32,
  context_end : Int32,
  is_rtl : Bool,
  advance : Float,
) -> Int32 {
  let args = m_paint__get_offset_for_advance.borrow_args(7)
  let held0 = text.to_char_sequence()
  args.set_obj(0, held0)
  args.set_i32(1, start)
  args.set_i32(2, end)
  args.set_i32(3, context_start)
  args.set_i32(4, context_end)
  args.set_bool(5, is_rtl)
  args.set_f32(6, advance)
  let value = m_paint__get_offset_for_advance.invoke_i32(self.0, args)
  m_paint__get_offset_for_advance.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_paint__get_offset_for_advance_array_char_int_int_int_int_bool_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"getOffsetForAdvance", b"([CIIIIZF)I", false,
)

///|
/// Get the character offset within the string whose position is closest to the specified horizontal position.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getOffsetForAdvance(char[],%20int,%20int,%20int,%20int,%20boolean,%20float)>
pub fn Paint::get_offset_for_advance_array_char_int_int_int_int_bool_float(
  self : Paint,
  text : @JniRuntime.JCharArray,
  start : Int32,
  end : Int32,
  context_start : Int32,
  context_end : Int32,
  is_rtl : Bool,
  advance : Float,
) -> Int32 {
  let args = m_paint__get_offset_for_advance_array_char_int_int_int_int_bool_float.borrow_args(
    7,
  )
  let held0 = text.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, start)
  args.set_i32(2, end)
  args.set_i32(3, context_start)
  args.set_i32(4, context_end)
  args.set_bool(5, is_rtl)
  args.set_f32(6, advance)
  let value = m_paint__get_offset_for_advance_array_char_int_int_int_int_bool_float.invoke_i32(
    self.0,
    args,
  )
  m_paint__get_offset_for_advance_array_char_int_int_int_int_bool_float.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_paint__get_run_advance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"getRunAdvance", b"(Ljava/lang/CharSequence;IIIIZI)F",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getRunAdvance(java.lang.CharSequence,%20int,%20int,%20int,%20int,%20boolean,%20int)>
pub fn[T : @JavaLang.ToCharSequence] Paint::get_run_advance(
  self : Paint,
  text : T,
  start : Int32,
  end : Int32,
  context_start : Int32,
  context_end : Int32,
  is_rtl : Bool,
  offset : Int32,
) -> Float {
  let args = m_paint__get_run_advance.borrow_args(7)
  let held0 = text.to_char_sequence()
  args.set_obj(0, held0)
  args.set_i32(1, start)
  args.set_i32(2, end)
  args.set_i32(3, context_start)
  args.set_i32(4, context_end)
  args.set_bool(5, is_rtl)
  args.set_i32(6, offset)
  let value = m_paint__get_run_advance.invoke_f32(self.0, args)
  m_paint__get_run_advance.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_paint__get_run_advance_array_char_int_int_int_int_bool_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"getRunAdvance", b"([CIIIIZI)F", false,
)

///|
/// Measure cursor position within a run of text.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getRunAdvance(char[],%20int,%20int,%20int,%20int,%20boolean,%20int)>
pub fn Paint::get_run_advance_array_char_int_int_int_int_bool_int(
  self : Paint,
  text : @JniRuntime.JCharArray,
  start : Int32,
  end : Int32,
  context_start : Int32,
  context_end : Int32,
  is_rtl : Bool,
  offset : Int32,
) -> Float {
  let args = m_paint__get_run_advance_array_char_int_int_int_int_bool_int.borrow_args(
    7,
  )
  let held0 = text.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, start)
  args.set_i32(2, end)
  args.set_i32(3, context_start)
  args.set_i32(4, context_end)
  args.set_bool(5, is_rtl)
  args.set_i32(6, offset)
  let value = m_paint__get_run_advance_array_char_int_int_int_int_bool_int.invoke_f32(
    self.0,
    args,
  )
  m_paint__get_run_advance_array_char_int_int_int_int_bool_int.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_paint__get_run_character_advance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"getRunCharacterAdvance", b"(Ljava/lang/CharSequence;IIIIZI[FI)F",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getRunCharacterAdvance(java.lang.CharSequence,%20int,%20int,%20int,%20int,%20boolean,%20int,%20float[],%20int)>
pub fn[T : @JavaLang.ToCharSequence] Paint::get_run_character_advance(
  self : Paint,
  text : T,
  start : Int32,
  end : Int32,
  context_start : Int32,
  context_end : Int32,
  is_rtl : Bool,
  offset : Int32,
  advances : @JniRuntime.JFloatArray?,
  advances_index : Int32,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_paint__get_run_character_advance.borrow_args(9)
  let held0 = text.to_char_sequence()
  args.set_obj(0, held0)
  args.set_i32(1, start)
  args.set_i32(2, end)
  args.set_i32(3, context_start)
  args.set_i32(4, context_end)
  args.set_bool(5, is_rtl)
  args.set_i32(6, offset)
  let held7 = match advances {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(7, held7)
  args.set_i32(8, advances_index)
  let value = m_paint__get_run_character_advance.invoke_f32(self.0, args)
  m_paint__get_run_character_advance.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held7)
  value
}

///|
pub fn Paint::get_run_character_advance_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_paint__get_run_character_advance_array_char_int_int_int_int_bool_int_array_float_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"getRunCharacterAdvance", b"([CIIIIZI[FI)F", false,
)

///|
/// Measure the advance of each character within a run of text and also return the cursor position within the run.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getRunCharacterAdvance(char[],%20int,%20int,%20int,%20int,%20boolean,%20int,%20float[],%20int)>
pub fn Paint::get_run_character_advance_array_char_int_int_int_int_bool_int_array_float_int(
  self : Paint,
  text : @JniRuntime.JCharArray,
  start : Int32,
  end : Int32,
  context_start : Int32,
  context_end : Int32,
  is_rtl : Bool,
  offset : Int32,
  advances : @JniRuntime.JFloatArray?,
  advances_index : Int32,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_paint__get_run_character_advance_array_char_int_int_int_int_bool_int_array_float_int.borrow_args(
    9,
  )
  let held0 = text.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, start)
  args.set_i32(2, end)
  args.set_i32(3, context_start)
  args.set_i32(4, context_end)
  args.set_bool(5, is_rtl)
  args.set_i32(6, offset)
  let held7 = match advances {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(7, held7)
  args.set_i32(8, advances_index)
  let value = m_paint__get_run_character_advance_array_char_int_int_int_int_bool_int_array_float_int.invoke_f32(
    self.0,
    args,
  )
  m_paint__get_run_character_advance_array_char_int_int_int_int_bool_int_array_float_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held7)
  value
}

///|
pub fn Paint::get_run_character_advance_array_char_int_int_int_int_bool_int_array_float_int_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_paint__get_text_bounds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"getTextBounds", b"(Ljava/lang/String;IILandroid/graphics/Rect;)V",
  false,
)

///|
/// Retrieve the text boundary box and store to bounds.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getTextBounds(java.lang.String,%20int,%20int,%20android.graphics.Rect)>
pub fn[T : IsRect] Paint::get_text_bounds(
  self : Paint,
  text : String,
  start : Int32,
  end : Int32,
  bounds : T,
) -> Unit {
  let args = m_paint__get_text_bounds.borrow_args(4)
  args.set_string(0, text)
  args.set_i32(1, start)
  args.set_i32(2, end)
  let held3 = bounds.as_rect().as_jobject()
  args.set_obj(3, held3)
  m_paint__get_text_bounds.invoke_void(self.0, args)
  args.drop_locals()
  m_paint__get_text_bounds.release_args()
  @JniRuntime.keepalive(held3)
}

///|
let m_paint__get_text_bounds_array_char_int_int_rect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"getTextBounds", b"([CIILandroid/graphics/Rect;)V",
  false,
)

///|
/// Return in bounds (allocated by the caller) the smallest rectangle that encloses all of the characters, with an implied origin at (0,0).
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getTextBounds(char[],%20int,%20int,%20android.graphics.Rect)>
pub fn[T : IsRect] Paint::get_text_bounds_array_char_int_int_rect(
  self : Paint,
  text : @JniRuntime.JCharArray,
  index : Int32,
  count : Int32,
  bounds : T,
) -> Unit {
  let args = m_paint__get_text_bounds_array_char_int_int_rect.borrow_args(4)
  let held0 = text.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, index)
  args.set_i32(2, count)
  let held3 = bounds.as_rect().as_jobject()
  args.set_obj(3, held3)
  m_paint__get_text_bounds_array_char_int_int_rect.invoke_void(self.0, args)
  m_paint__get_text_bounds_array_char_int_int_rect.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
}

///|
let m_paint__get_text_bounds_char_sequence_int_int_rect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"getTextBounds", b"(Ljava/lang/CharSequence;IILandroid/graphics/Rect;)V",
  false,
)

///|
/// Retrieve the text boundary box and store to bounds.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getTextBounds(java.lang.CharSequence,%20int,%20int,%20android.graphics.Rect)>
pub fn[T0 : @JavaLang.ToCharSequence, T3 : IsRect] Paint::get_text_bounds_char_sequence_int_int_rect(
  self : Paint,
  text : T0,
  start : Int32,
  end : Int32,
  bounds : T3,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_paint__get_text_bounds_char_sequence_int_int_rect.borrow_args(4)
  let held0 = text.to_char_sequence()
  args.set_obj(0, held0)
  args.set_i32(1, start)
  args.set_i32(2, end)
  let held3 = bounds.as_rect().as_jobject()
  args.set_obj(3, held3)
  m_paint__get_text_bounds_char_sequence_int_int_rect.invoke_void(self.0, args)
  m_paint__get_text_bounds_char_sequence_int_int_rect.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
}

///|
pub fn Paint::get_text_bounds_char_sequence_int_int_rect_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_paint__get_text_path : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"getTextPath", b"(Ljava/lang/String;IIFFLandroid/graphics/Path;)V",
  false,
)

///|
/// Return the path (outline) for the specified text.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getTextPath(java.lang.String,%20int,%20int,%20float,%20float,%20android.graphics.Path)>
pub fn[T : IsPath] Paint::get_text_path(
  self : Paint,
  text : String,
  start : Int32,
  end : Int32,
  x : Float,
  y : Float,
  path : T,
) -> Unit {
  let args = m_paint__get_text_path.borrow_args(6)
  args.set_string(0, text)
  args.set_i32(1, start)
  args.set_i32(2, end)
  args.set_f32(3, x)
  args.set_f32(4, y)
  let held5 = path.as_path().as_jobject()
  args.set_obj(5, held5)
  m_paint__get_text_path.invoke_void(self.0, args)
  args.drop_locals()
  m_paint__get_text_path.release_args()
  @JniRuntime.keepalive(held5)
}

///|
let m_paint__get_text_path_array_char_int_int_float_float_path : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"getTextPath", b"([CIIFFLandroid/graphics/Path;)V",
  false,
)

///|
/// Return the path (outline) for the specified text.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getTextPath(char[],%20int,%20int,%20float,%20float,%20android.graphics.Path)>
pub fn[T : IsPath] Paint::get_text_path_array_char_int_int_float_float_path(
  self : Paint,
  text : @JniRuntime.JCharArray,
  index : Int32,
  count : Int32,
  x : Float,
  y : Float,
  path : T,
) -> Unit {
  let args = m_paint__get_text_path_array_char_int_int_float_float_path.borrow_args(
    6,
  )
  let held0 = text.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, index)
  args.set_i32(2, count)
  args.set_f32(3, x)
  args.set_f32(4, y)
  let held5 = path.as_path().as_jobject()
  args.set_obj(5, held5)
  m_paint__get_text_path_array_char_int_int_float_float_path.invoke_void(
    self.0,
    args,
  )
  m_paint__get_text_path_array_char_int_int_float_float_path.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held5)
}

///|
let m_paint__get_text_run_advances : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"getTextRunAdvances", b"([CIIIIZ[FI)F", false,
)

///|
/// Retrieve the character advances of the text.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getTextRunAdvances(char[],%20int,%20int,%20int,%20int,%20boolean,%20float[],%20int)>
pub fn Paint::get_text_run_advances(
  self : Paint,
  chars : @JniRuntime.JCharArray,
  index : Int32,
  count : Int32,
  context_index : Int32,
  context_count : Int32,
  is_rtl : Bool,
  advances : @JniRuntime.JFloatArray?,
  advances_index : Int32,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_paint__get_text_run_advances.borrow_args(8)
  let held0 = chars.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, index)
  args.set_i32(2, count)
  args.set_i32(3, context_index)
  args.set_i32(4, context_count)
  args.set_bool(5, is_rtl)
  let held6 = match advances {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(6, held6)
  args.set_i32(7, advances_index)
  let value = m_paint__get_text_run_advances.invoke_f32(self.0, args)
  m_paint__get_text_run_advances.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held6)
  value
}

///|
pub fn Paint::get_text_run_advances_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_paint__get_text_run_cursor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"getTextRunCursor", b"(Ljava/lang/CharSequence;IIZII)I",
  false,
)

///|
/// Returns the next cursor position in the run.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getTextRunCursor(java.lang.CharSequence,%20int,%20int,%20boolean,%20int,%20int)>
pub fn[T : @JavaLang.ToCharSequence] Paint::get_text_run_cursor(
  self : Paint,
  text : T,
  context_start : Int32,
  context_end : Int32,
  is_rtl : Bool,
  offset : Int32,
  cursor_opt : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_paint__get_text_run_cursor.borrow_args(6)
  let held0 = text.to_char_sequence()
  args.set_obj(0, held0)
  args.set_i32(1, context_start)
  args.set_i32(2, context_end)
  args.set_bool(3, is_rtl)
  args.set_i32(4, offset)
  args.set_i32(5, cursor_opt)
  let value = m_paint__get_text_run_cursor.invoke_i32(self.0, args)
  m_paint__get_text_run_cursor.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
pub fn Paint::get_text_run_cursor_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_paint__get_text_run_cursor_array_char_int_int_bool_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"getTextRunCursor", b"([CIIZII)I", false,
)

///|
/// Returns the next cursor position in the run.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getTextRunCursor(char[],%20int,%20int,%20boolean,%20int,%20int)>
pub fn Paint::get_text_run_cursor_array_char_int_int_bool_int_int(
  self : Paint,
  text : @JniRuntime.JCharArray,
  context_start : Int32,
  context_length : Int32,
  is_rtl : Bool,
  offset : Int32,
  cursor_opt : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_paint__get_text_run_cursor_array_char_int_int_bool_int_int.borrow_args(
    6,
  )
  let held0 = text.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, context_start)
  args.set_i32(2, context_length)
  args.set_bool(3, is_rtl)
  args.set_i32(4, offset)
  args.set_i32(5, cursor_opt)
  let value = m_paint__get_text_run_cursor_array_char_int_int_bool_int_int.invoke_i32(
    self.0,
    args,
  )
  m_paint__get_text_run_cursor_array_char_int_int_bool_int_int.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
pub fn Paint::get_text_run_cursor_array_char_int_int_bool_int_int_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_paint__get_text_widths : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"getTextWidths", b"(Ljava/lang/String;[F)I", false,
)

///|
/// Return the advance widths for the characters in the string.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getTextWidths(java.lang.String,%20float[])>
pub fn Paint::get_text_widths(
  self : Paint,
  text : String,
  widths : @JniRuntime.JFloatArray,
) -> Int32 {
  let args = m_paint__get_text_widths.borrow_args(2)
  args.set_string(0, text)
  let held1 = widths.as_jobject()
  args.set_obj(1, held1)
  let value = m_paint__get_text_widths.invoke_i32(self.0, args)
  args.drop_locals()
  m_paint__get_text_widths.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_paint__get_text_widths_array_char_int_int_array_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"getTextWidths", b"([CII[F)I", false,
)

///|
/// Return the advance widths for the characters in the string.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getTextWidths(char[],%20int,%20int,%20float[])>
pub fn Paint::get_text_widths_array_char_int_int_array_float(
  self : Paint,
  text : @JniRuntime.JCharArray,
  index : Int32,
  count : Int32,
  widths : @JniRuntime.JFloatArray,
) -> Int32 {
  let args = m_paint__get_text_widths_array_char_int_int_array_float.borrow_args(
    4,
  )
  let held0 = text.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, index)
  args.set_i32(2, count)
  let held3 = widths.as_jobject()
  args.set_obj(3, held3)
  let value = m_paint__get_text_widths_array_char_int_int_array_float.invoke_i32(
    self.0,
    args,
  )
  m_paint__get_text_widths_array_char_int_int_array_float.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  value
}

///|
let m_paint__get_text_widths_char_sequence_int_int_array_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"getTextWidths", b"(Ljava/lang/CharSequence;II[F)I",
  false,
)

///|
/// Return the advance widths for the characters in the string.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getTextWidths(java.lang.CharSequence,%20int,%20int,%20float[])>
pub fn[T : @JavaLang.ToCharSequence] Paint::get_text_widths_char_sequence_int_int_array_float(
  self : Paint,
  text : T,
  start : Int32,
  end : Int32,
  widths : @JniRuntime.JFloatArray,
) -> Int32 {
  let args = m_paint__get_text_widths_char_sequence_int_int_array_float.borrow_args(
    4,
  )
  let held0 = text.to_char_sequence()
  args.set_obj(0, held0)
  args.set_i32(1, start)
  args.set_i32(2, end)
  let held3 = widths.as_jobject()
  args.set_obj(3, held3)
  let value = m_paint__get_text_widths_char_sequence_int_int_array_float.invoke_i32(
    self.0,
    args,
  )
  m_paint__get_text_widths_char_sequence_int_int_array_float.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  value
}

///|
let m_paint__get_text_widths_int_int_array_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"getTextWidths", b"(Ljava/lang/String;II[F)I", false,
)

///|
/// Return the advance widths for the characters in the string.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getTextWidths(java.lang.String,%20int,%20int,%20float[])>
pub fn Paint::get_text_widths_int_int_array_float(
  self : Paint,
  text : String,
  start : Int32,
  end : Int32,
  widths : @JniRuntime.JFloatArray,
) -> Int32 {
  let args = m_paint__get_text_widths_int_int_array_float.borrow_args(4)
  args.set_string(0, text)
  args.set_i32(1, start)
  args.set_i32(2, end)
  let held3 = widths.as_jobject()
  args.set_obj(3, held3)
  let value = m_paint__get_text_widths_int_int_array_float.invoke_i32(
    self.0,
    args,
  )
  args.drop_locals()
  m_paint__get_text_widths_int_int_array_float.release_args()
  @JniRuntime.keepalive(held3)
  value
}

///|
let m_paint__has_glyph : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"hasGlyph", b"(Ljava/lang/String;)Z", false,
)

///|
/// Determine whether the typeface set on the paint has a glyph supporting the string.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#hasGlyph(java.lang.String)>
pub fn Paint::has_glyph(self : Paint, string : String) -> Bool {
  let args = m_paint__has_glyph.borrow_args(1)
  args.set_string(0, string)
  let value = m_paint__has_glyph.invoke_bool(self.0, args)
  args.drop_locals()
  m_paint__has_glyph.release_args()
  value
}

///|
let m_paint__hinting : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"getHinting", b"()I", false,
)

///|
/// Return the paint's hinting mode.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getHinting()>
pub fn Paint::hinting(self : Paint) -> Int32 {
  let value = m_paint__hinting.invoke_i32_0(self.0)
  value
}

///|
let m_paint__is_anti_alias : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"isAntiAlias", b"()Z", false,
)

///|
/// Helper for getFlags(), returning true if ANTI_ALIAS_FLAG bit is set AntiAliasing smooths out the edges of what is being drawn, but is has no impact on the interior of the shape.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#isAntiAlias()>
pub fn Paint::is_anti_alias(self : Paint) -> Bool {
  let value = m_paint__is_anti_alias.invoke_bool_0(self.0)
  value
}

///|
let m_paint__is_dither : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"isDither", b"()Z", false,
)

///|
/// Helper for getFlags(), returning true if DITHER_FLAG bit is set Dithering affects how colors that are higher precision than the device are down-sampled.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#isDither()>
pub fn Paint::is_dither(self : Paint) -> Bool {
  let value = m_paint__is_dither.invoke_bool_0(self.0)
  value
}

///|
let m_paint__is_elegant_text_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"isElegantTextHeight", b"()Z", false,
)

///|
/// Get the elegant metrics flag.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#isElegantTextHeight()>
pub fn Paint::is_elegant_text_height(self : Paint) -> Bool {
  let value = m_paint__is_elegant_text_height.invoke_bool_0(self.0)
  value
}

///|
let m_paint__is_fake_bold_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"isFakeBoldText", b"()Z", false,
)

///|
/// Helper for getFlags(), returning true if FAKE_BOLD_TEXT_FLAG bit is set
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#isFakeBoldText()>
pub fn Paint::is_fake_bold_text(self : Paint) -> Bool {
  let value = m_paint__is_fake_bold_text.invoke_bool_0(self.0)
  value
}

///|
let m_paint__is_filter_bitmap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"isFilterBitmap", b"()Z", false,
)

///|
/// Whether or not the bitmap filter is activated.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#isFilterBitmap()>
pub fn Paint::is_filter_bitmap(self : Paint) -> Bool {
  let value = m_paint__is_filter_bitmap.invoke_bool_0(self.0)
  value
}

///|
let m_paint__is_linear_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"isLinearText", b"()Z", false,
)

///|
/// Helper for getFlags(), returning true if LINEAR_TEXT_FLAG bit is set
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#isLinearText()>
pub fn Paint::is_linear_text(self : Paint) -> Bool {
  let value = m_paint__is_linear_text.invoke_bool_0(self.0)
  value
}

///|
let m_paint__is_strike_thru_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"isStrikeThruText", b"()Z", false,
)

///|
/// Helper for getFlags(), returning true if STRIKE_THRU_TEXT_FLAG bit is set
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#isStrikeThruText()>
pub fn Paint::is_strike_thru_text(self : Paint) -> Bool {
  let value = m_paint__is_strike_thru_text.invoke_bool_0(self.0)
  value
}

///|
let m_paint__is_subpixel_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"isSubpixelText", b"()Z", false,
)

///|
/// Helper for getFlags(), returning true if SUBPIXEL_TEXT_FLAG bit is set
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#isSubpixelText()>
pub fn Paint::is_subpixel_text(self : Paint) -> Bool {
  let value = m_paint__is_subpixel_text.invoke_bool_0(self.0)
  value
}

///|
let m_paint__is_underline_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"isUnderlineText", b"()Z", false,
)

///|
/// Helper for getFlags(), returning true if UNDERLINE_TEXT_FLAG bit is set
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#isUnderlineText()>
pub fn Paint::is_underline_text(self : Paint) -> Bool {
  let value = m_paint__is_underline_text.invoke_bool_0(self.0)
  value
}

///|
let m_paint__letter_spacing : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"getLetterSpacing", b"()F", false,
)

///|
/// Return the paint's letter-spacing for text.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getLetterSpacing()>
pub fn Paint::letter_spacing(self : Paint) -> Float {
  let value = m_paint__letter_spacing.invoke_f32_0(self.0)
  value
}

///|
let m_paint__mask_filter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"getMaskFilter", b"()Landroid/graphics/MaskFilter;",
  false,
)

///|
/// Get the paint's maskfilter object.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getMaskFilter()>
pub fn Paint::mask_filter(self : Paint) -> MaskFilter? {
  let value = m_paint__mask_filter.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(MaskFilter::from_jobject(obj))
  }
}

///|
let m_paint__measure_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"measureText", b"(Ljava/lang/String;)F", false,
)

///|
/// Return the width of the text.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#measureText(java.lang.String)>
pub fn Paint::measure_text(self : Paint, text : String) -> Float {
  let args = m_paint__measure_text.borrow_args(1)
  args.set_string(0, text)
  let value = m_paint__measure_text.invoke_f32(self.0, args)
  args.drop_locals()
  m_paint__measure_text.release_args()
  value
}

///|
let m_paint__measure_text_array_char_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"measureText", b"([CII)F", false,
)

///|
/// Return the width of the text.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#measureText(char[],%20int,%20int)>
pub fn Paint::measure_text_array_char_int_int(
  self : Paint,
  text : @JniRuntime.JCharArray,
  index : Int32,
  count : Int32,
) -> Float {
  let args = m_paint__measure_text_array_char_int_int.borrow_args(3)
  let held0 = text.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, index)
  args.set_i32(2, count)
  let value = m_paint__measure_text_array_char_int_int.invoke_f32(self.0, args)
  m_paint__measure_text_array_char_int_int.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_paint__measure_text_char_sequence_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"measureText", b"(Ljava/lang/CharSequence;II)F", false,
)

///|
/// Return the width of the text.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#measureText(java.lang.CharSequence,%20int,%20int)>
pub fn[T : @JavaLang.ToCharSequence] Paint::measure_text_char_sequence_int_int(
  self : Paint,
  text : T,
  start : Int32,
  end : Int32,
) -> Float {
  let args = m_paint__measure_text_char_sequence_int_int.borrow_args(3)
  let held0 = text.to_char_sequence()
  args.set_obj(0, held0)
  args.set_i32(1, start)
  args.set_i32(2, end)
  let value = m_paint__measure_text_char_sequence_int_int.invoke_f32(
    self.0,
    args,
  )
  m_paint__measure_text_char_sequence_int_int.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_paint__measure_text_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"measureText", b"(Ljava/lang/String;II)F", false,
)

///|
/// Return the width of the text.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#measureText(java.lang.String,%20int,%20int)>
pub fn Paint::measure_text_int_int(
  self : Paint,
  text : String,
  start : Int32,
  end : Int32,
) -> Float {
  let args = m_paint__measure_text_int_int.borrow_args(3)
  args.set_string(0, text)
  args.set_i32(1, start)
  args.set_i32(2, end)
  let value = m_paint__measure_text_int_int.invoke_f32(self.0, args)
  args.drop_locals()
  m_paint__measure_text_int_int.release_args()
  value
}

///|
let m_paint__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"<init>", b"()V", false,
)

///|
/// Create a new paint with default settings.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#Paint()>
pub fn Paint::new() -> Paint {
  let made = m_paint__new.invoke_new_0()
  match made {
    Some(obj) => Paint::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Paint::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_paint__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"<init>", b"(I)V", false,
)

///|
/// Create a new paint with the specified flags.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#Paint(int)>
pub fn Paint::new_int(flags : Int32) -> Paint {
  let made = m_paint__new_int.invoke_new_i32(flags)
  match made {
    Some(obj) => Paint::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Paint::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_paint__new_paint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"<init>", b"(Landroid/graphics/Paint;)V", false,
)

///|
/// Create a new paint, initialized with the attributes in the specified paint parameter.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#Paint(android.graphics.Paint)>
pub fn[T : IsPaint] Paint::new_paint(paint : T) -> Paint {
  let made = m_paint__new_paint.invoke_new_obj(paint.as_paint().as_jobject())
  match made {
    Some(obj) => Paint::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Paint::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_paint__path_effect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"getPathEffect", b"()Landroid/graphics/PathEffect;",
  false,
)

///|
/// Get the paint's patheffect object.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getPathEffect()>
pub fn Paint::path_effect(self : Paint) -> PathEffect? {
  let value = m_paint__path_effect.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(PathEffect::from_jobject(obj))
  }
}

///|
let m_paint__reset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"reset", b"()V", false,
)

///|
/// Restores the paint to its default settings.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#reset()>
pub fn Paint::reset(self : Paint) -> Unit {
  m_paint__reset.invoke_void_0(self.0)
}

///|
let m_paint__set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"set", b"(Landroid/graphics/Paint;)V", false,
)

///|
/// Copy the fields from src into this paint.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#set(android.graphics.Paint)>
pub fn[T : IsPaint] Paint::set(self : Paint, src : T) -> Unit {
  m_paint__set.invoke_void_obj(self.0, src.as_paint().as_jobject())
}

///|
let m_paint__set_alpha : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"setAlpha", b"(I)V", false,
)

///|
/// Helper to setColor(), that only assigns the color's alpha value, leaving its r,g,b values unchanged.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#setAlpha(int)>
pub fn Paint::set_alpha(self : Paint, a : Int32) -> Unit {
  m_paint__set_alpha.invoke_void_i32(self.0, a)
}

///|
let m_paint__set_anti_alias : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"setAntiAlias", b"(Z)V", false,
)

///|
/// Helper for setFlags(), setting or clearing the ANTI_ALIAS_FLAG bit AntiAliasing smooths out the edges of what is being drawn, but is has no impact on the interior of the shape.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#setAntiAlias(boolean)>
pub fn Paint::set_anti_alias(self : Paint, aa : Bool) -> Unit {
  m_paint__set_anti_alias.invoke_void_bool(self.0, aa)
}

///|
let m_paint__set_argb : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"setARGB", b"(IIII)V", false,
)

///|
/// Helper to setColor(), that takes a,r,g,b and constructs the color int
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#setARGB(int,%20int,%20int,%20int)>
pub fn Paint::set_argb(
  self : Paint,
  a : Int32,
  r : Int32,
  g : Int32,
  b : Int32,
) -> Unit {
  m_paint__set_argb.invoke_void_i32_i32_i32_i32(self.0, a, r, g, b)
}

///|
let m_paint__set_blend_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"setBlendMode", b"(Landroid/graphics/BlendMode;)V",
  false,
)

///|
/// Set or clear the blend mode.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#setBlendMode(android.graphics.BlendMode)>
pub fn[T : IsBlendMode] Paint::set_blend_mode(
  self : Paint,
  blendmode : T?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let held0 = match blendmode {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_blend_mode().as_jobject()
  }
  m_paint__set_blend_mode.invoke_void_obj(self.0, held0)
}

///|
pub fn Paint::set_blend_mode_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_paint__set_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"setColor", b"(I)V", false,
)

///|
/// Set the paint's color.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#setColor(int)>
pub fn Paint::set_color(self : Paint, color : Int32) -> Unit {
  m_paint__set_color.invoke_void_i32(self.0, color)
}

///|
let m_paint__set_color_filter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"setColorFilter", b"(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;",
  false,
)

///|
/// Set or clear the paint's colorfilter, returning the parameter.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#setColorFilter(android.graphics.ColorFilter)>
pub fn[T : IsColorFilter] Paint::set_color_filter(
  self : Paint,
  filter : T,
) -> ColorFilter? {
  let value = m_paint__set_color_filter.invoke_obj_obj(
    self.0,
    filter.as_color_filter().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(ColorFilter::from_jobject(obj))
  }
}

///|
let m_paint__set_color_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"setColor", b"(J)V", false,
)

///|
/// Set the paint's color with a `ColorLong`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#setColor(long)>
pub fn Paint::set_color_long(
  self : Paint,
  color : Int64,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_paint__set_color_long.invoke_void_i64(self.0, color)
}

///|
pub fn Paint::set_color_long_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_paint__set_dither : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"setDither", b"(Z)V", false,
)

///|
/// Helper for setFlags(), setting or clearing the DITHER_FLAG bit Dithering affects how colors that are higher precision than the device are down-sampled.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#setDither(boolean)>
pub fn Paint::set_dither(self : Paint, dither : Bool) -> Unit {
  m_paint__set_dither.invoke_void_bool(self.0, dither)
}

///|
let m_paint__set_elegant_text_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"setElegantTextHeight", b"(Z)V", false,
)

///|
/// Set the paint's elegant height metrics flag.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#setElegantTextHeight(boolean)>
pub fn Paint::set_elegant_text_height(self : Paint, elegant : Bool) -> Unit {
  m_paint__set_elegant_text_height.invoke_void_bool(self.0, elegant)
}

///|
let m_paint__set_end_hyphen_edit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"setEndHyphenEdit", b"(I)V", false,
)

///|
/// Set a end hyphen edit on the paint.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#setEndHyphenEdit(int)>
pub fn Paint::set_end_hyphen_edit(
  self : Paint,
  end_hyphen : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_paint__set_end_hyphen_edit.invoke_void_i32(self.0, end_hyphen)
}

///|
pub fn Paint::set_end_hyphen_edit_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_paint__set_fake_bold_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"setFakeBoldText", b"(Z)V", false,
)

///|
/// Helper for setFlags(), setting or clearing the FAKE_BOLD_TEXT_FLAG bit
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#setFakeBoldText(boolean)>
pub fn Paint::set_fake_bold_text(self : Paint, fake_bold_text : Bool) -> Unit {
  m_paint__set_fake_bold_text.invoke_void_bool(self.0, fake_bold_text)
}

///|
let m_paint__set_filter_bitmap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"setFilterBitmap", b"(Z)V", false,
)

///|
/// Helper for setFlags(), setting or clearing the FILTER_BITMAP_FLAG bit.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#setFilterBitmap(boolean)>
pub fn Paint::set_filter_bitmap(self : Paint, filter : Bool) -> Unit {
  m_paint__set_filter_bitmap.invoke_void_bool(self.0, filter)
}

///|
let m_paint__set_flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"setFlags", b"(I)V", false,
)

///|
/// Set the paint's flags.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#setFlags(int)>
pub fn Paint::set_flags(self : Paint, flags : Int32) -> Unit {
  m_paint__set_flags.invoke_void_i32(self.0, flags)
}

///|
let m_paint__set_font_feature_settings : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"setFontFeatureSettings", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Set font feature settings.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#setFontFeatureSettings(java.lang.String)>
pub fn Paint::set_font_feature_settings(
  self : Paint,
  settings : String,
) -> Unit {
  let args = m_paint__set_font_feature_settings.borrow_args(1)
  args.set_string(0, settings)
  m_paint__set_font_feature_settings.invoke_void(self.0, args)
  args.drop_locals()
  m_paint__set_font_feature_settings.release_args()
}

///|
let m_paint__set_font_variation_settings : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"setFontVariationSettings", b"(Ljava/lang/String;)Z",
  false,
)

///|
/// Sets TrueType or OpenType font variation settings.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#setFontVariationSettings(java.lang.String)>
pub fn Paint::set_font_variation_settings(
  self : Paint,
  font_variation_settings : String,
) -> Bool {
  let args = m_paint__set_font_variation_settings.borrow_args(1)
  args.set_string(0, font_variation_settings)
  let value = m_paint__set_font_variation_settings.invoke_bool(self.0, args)
  args.drop_locals()
  m_paint__set_font_variation_settings.release_args()
  value
}

///|
let m_paint__set_hinting : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"setHinting", b"(I)V", false,
)

///|
/// Set the paint's hinting mode.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#setHinting(int)>
pub fn Paint::set_hinting(self : Paint, mode : Int32) -> Unit {
  m_paint__set_hinting.invoke_void_i32(self.0, mode)
}

///|
let m_paint__set_letter_spacing : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"setLetterSpacing", b"(F)V", false,
)

///|
/// Set the paint's letter-spacing for text.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#setLetterSpacing(float)>
pub fn Paint::set_letter_spacing(self : Paint, letter_spacing : Float) -> Unit {
  m_paint__set_letter_spacing.invoke_void_f32(self.0, letter_spacing)
}

///|
let m_paint__set_linear_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"setLinearText", b"(Z)V", false,
)

///|
/// Helper for setFlags(), setting or clearing the LINEAR_TEXT_FLAG bit
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#setLinearText(boolean)>
pub fn Paint::set_linear_text(self : Paint, linear_text : Bool) -> Unit {
  m_paint__set_linear_text.invoke_void_bool(self.0, linear_text)
}

///|
let m_paint__set_mask_filter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"setMaskFilter", b"(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;",
  false,
)

///|
/// Set or clear the maskfilter object.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#setMaskFilter(android.graphics.MaskFilter)>
pub fn[T : IsMaskFilter] Paint::set_mask_filter(
  self : Paint,
  maskfilter : T,
) -> MaskFilter? {
  let value = m_paint__set_mask_filter.invoke_obj_obj(
    self.0,
    maskfilter.as_mask_filter().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(MaskFilter::from_jobject(obj))
  }
}

///|
let m_paint__set_path_effect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"setPathEffect", b"(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;",
  false,
)

///|
/// Set or clear the patheffect object.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#setPathEffect(android.graphics.PathEffect)>
pub fn[T : IsPathEffect] Paint::set_path_effect(
  self : Paint,
  effect : T,
) -> PathEffect? {
  let value = m_paint__set_path_effect.invoke_obj_obj(
    self.0,
    effect.as_path_effect().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(PathEffect::from_jobject(obj))
  }
}

///|
let m_paint__set_shader : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"setShader", b"(Landroid/graphics/Shader;)Landroid/graphics/Shader;",
  false,
)

///|
/// Set or clear the shader object.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#setShader(android.graphics.Shader)>
pub fn[T : IsShader] Paint::set_shader(self : Paint, shader : T) -> Shader? {
  let value = m_paint__set_shader.invoke_obj_obj(
    self.0,
    shader.as_shader().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Shader::from_jobject(obj))
  }
}

///|
let m_paint__set_shadow_layer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"setShadowLayer", b"(FFFI)V", false,
)

///|
/// This draws a shadow layer below the main layer, with the specified offset and color, and blur radius.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#setShadowLayer(float,%20float,%20float,%20int)>
pub fn Paint::set_shadow_layer(
  self : Paint,
  radius : Float,
  dx : Float,
  dy : Float,
  shadow_color : Int32,
) -> Unit {
  let args = m_paint__set_shadow_layer.borrow_args(4)
  args.set_f32(0, radius)
  args.set_f32(1, dx)
  args.set_f32(2, dy)
  args.set_i32(3, shadow_color)
  m_paint__set_shadow_layer.invoke_void(self.0, args)
  m_paint__set_shadow_layer.release_args()
}

///|
let m_paint__set_shadow_layer_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"setShadowLayer", b"(FFFJ)V", false,
)

///|
/// This draws a shadow layer below the main layer, with the specified offset and color, and blur radius.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#setShadowLayer(float,%20float,%20float,%20long)>
pub fn Paint::set_shadow_layer_long(
  self : Paint,
  radius : Float,
  dx : Float,
  dy : Float,
  shadow_color : Int64,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_paint__set_shadow_layer_long.borrow_args(4)
  args.set_f32(0, radius)
  args.set_f32(1, dx)
  args.set_f32(2, dy)
  args.set_i64(3, shadow_color)
  m_paint__set_shadow_layer_long.invoke_void(self.0, args)
  m_paint__set_shadow_layer_long.release_args()
}

///|
pub fn Paint::set_shadow_layer_long_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_paint__set_start_hyphen_edit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"setStartHyphenEdit", b"(I)V", false,
)

///|
/// Set a start hyphen edit on the paint.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#setStartHyphenEdit(int)>
pub fn Paint::set_start_hyphen_edit(
  self : Paint,
  start_hyphen : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_paint__set_start_hyphen_edit.invoke_void_i32(self.0, start_hyphen)
}

///|
pub fn Paint::set_start_hyphen_edit_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_paint__set_strike_thru_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"setStrikeThruText", b"(Z)V", false,
)

///|
/// Helper for setFlags(), setting or clearing the STRIKE_THRU_TEXT_FLAG bit
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#setStrikeThruText(boolean)>
pub fn Paint::set_strike_thru_text(
  self : Paint,
  strike_thru_text : Bool,
) -> Unit {
  m_paint__set_strike_thru_text.invoke_void_bool(self.0, strike_thru_text)
}

///|
let m_paint__set_stroke_cap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"setStrokeCap", b"(Landroid/graphics/Paint$Cap;)V",
  false,
)

///|
/// Set the paint's Cap.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#setStrokeCap(android.graphics.Paint.Cap)>
pub fn[T : IsPaint_Cap] Paint::set_stroke_cap(self : Paint, cap : T) -> Unit {
  m_paint__set_stroke_cap.invoke_void_obj(
    self.0,
    cap.as_paint_cap().as_jobject(),
  )
}

///|
let m_paint__set_stroke_join : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"setStrokeJoin", b"(Landroid/graphics/Paint$Join;)V",
  false,
)

///|
/// Set the paint's Join.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#setStrokeJoin(android.graphics.Paint.Join)>
pub fn[T : IsPaint_Join] Paint::set_stroke_join(self : Paint, join : T) -> Unit {
  m_paint__set_stroke_join.invoke_void_obj(
    self.0,
    join.as_paint_join().as_jobject(),
  )
}

///|
let m_paint__set_stroke_miter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"setStrokeMiter", b"(F)V", false,
)

///|
/// Set the paint's stroke miter value.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#setStrokeMiter(float)>
pub fn Paint::set_stroke_miter(self : Paint, miter : Float) -> Unit {
  m_paint__set_stroke_miter.invoke_void_f32(self.0, miter)
}

///|
let m_paint__set_stroke_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"setStrokeWidth", b"(F)V", false,
)

///|
/// Set the width for stroking.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#setStrokeWidth(float)>
pub fn Paint::set_stroke_width(self : Paint, width : Float) -> Unit {
  m_paint__set_stroke_width.invoke_void_f32(self.0, width)
}

///|
let m_paint__set_style : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"setStyle", b"(Landroid/graphics/Paint$Style;)V", false,
)

///|
/// Set the paint's style, used for controlling how primitives' geometries are interpreted (except for drawBitmap, which always assumes Fill).
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#setStyle(android.graphics.Paint.Style)>
pub fn[T : IsPaint_Style] Paint::set_style(self : Paint, style : T) -> Unit {
  m_paint__set_style.invoke_void_obj(
    self.0,
    style.as_paint_style().as_jobject(),
  )
}

///|
let m_paint__set_subpixel_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"setSubpixelText", b"(Z)V", false,
)

///|
/// Helper for setFlags(), setting or clearing the SUBPIXEL_TEXT_FLAG bit
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#setSubpixelText(boolean)>
pub fn Paint::set_subpixel_text(self : Paint, subpixel_text : Bool) -> Unit {
  m_paint__set_subpixel_text.invoke_void_bool(self.0, subpixel_text)
}

///|
let m_paint__set_text_align : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"setTextAlign", b"(Landroid/graphics/Paint$Align;)V",
  false,
)

///|
/// Set the paint's text alignment.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#setTextAlign(android.graphics.Paint.Align)>
pub fn[T : IsPaint_Align] Paint::set_text_align(
  self : Paint,
  align : T,
) -> Unit {
  m_paint__set_text_align.invoke_void_obj(
    self.0,
    align.as_paint_align().as_jobject(),
  )
}

///|
let m_paint__set_text_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"setTextLocale", b"(Ljava/util/Locale;)V", false,
)

///|
/// Set the text locale list to a one-member list consisting of just the locale.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#setTextLocale(java.util.Locale)>
pub fn[T : @JavaUtil.IsLocale] Paint::set_text_locale(
  self : Paint,
  locale : T,
) -> Unit {
  m_paint__set_text_locale.invoke_void_obj(
    self.0,
    locale.as_locale().as_jobject(),
  )
}

///|
let m_paint__set_text_locales : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"setTextLocales", b"(Landroid/os/LocaleList;)V", false,
)

///|
/// Set the text locale list.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#setTextLocales(android.os.LocaleList)>
pub fn[T : @AndroidOs.IsLocaleList] Paint::set_text_locales(
  self : Paint,
  locales : T,
) -> Unit {
  m_paint__set_text_locales.invoke_void_obj(
    self.0,
    locales.as_locale_list().as_jobject(),
  )
}

///|
let m_paint__set_text_scale_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"setTextScaleX", b"(F)V", false,
)

///|
/// Set the paint's horizontal scale factor for text.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#setTextScaleX(float)>
pub fn Paint::set_text_scale_x(self : Paint, scale_x : Float) -> Unit {
  m_paint__set_text_scale_x.invoke_void_f32(self.0, scale_x)
}

///|
let m_paint__set_text_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"setTextSize", b"(F)V", false,
)

///|
/// Set the paint's text size.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#setTextSize(float)>
pub fn Paint::set_text_size(self : Paint, text_size : Float) -> Unit {
  m_paint__set_text_size.invoke_void_f32(self.0, text_size)
}

///|
let m_paint__set_text_skew_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"setTextSkewX", b"(F)V", false,
)

///|
/// Set the paint's horizontal skew factor for text.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#setTextSkewX(float)>
pub fn Paint::set_text_skew_x(self : Paint, skew_x : Float) -> Unit {
  m_paint__set_text_skew_x.invoke_void_f32(self.0, skew_x)
}

///|
let m_paint__set_typeface : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"setTypeface", b"(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;",
  false,
)

///|
/// Set or clear the typeface object.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#setTypeface(android.graphics.Typeface)>
pub fn[T : IsTypeface] Paint::set_typeface(
  self : Paint,
  typeface : T,
) -> Typeface? {
  let value = m_paint__set_typeface.invoke_obj_obj(
    self.0,
    typeface.as_typeface().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Typeface::from_jobject(obj))
  }
}

///|
let m_paint__set_underline_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"setUnderlineText", b"(Z)V", false,
)

///|
/// Helper for setFlags(), setting or clearing the UNDERLINE_TEXT_FLAG bit
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#setUnderlineText(boolean)>
pub fn Paint::set_underline_text(self : Paint, underline_text : Bool) -> Unit {
  m_paint__set_underline_text.invoke_void_bool(self.0, underline_text)
}

///|
let m_paint__set_word_spacing : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"setWordSpacing", b"(F)V", false,
)

///|
/// Set the paint's extra word-spacing for text.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#setWordSpacing(float)>
pub fn Paint::set_word_spacing(
  self : Paint,
  word_spacing : Float,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_paint__set_word_spacing.invoke_void_f32(self.0, word_spacing)
}

///|
pub fn Paint::set_word_spacing_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_paint__set_xfermode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"setXfermode", b"(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;",
  false,
)

///|
/// Set or clear the transfer mode object.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#setXfermode(android.graphics.Xfermode)>
pub fn[T : IsXfermode] Paint::set_xfermode(
  self : Paint,
  xfermode : T,
) -> Xfermode? {
  let value = m_paint__set_xfermode.invoke_obj_obj(
    self.0,
    xfermode.as_xfermode().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Xfermode::from_jobject(obj))
  }
}

///|
let m_paint__shader : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"getShader", b"()Landroid/graphics/Shader;", false,
)

///|
/// Get the paint's shader object.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getShader()>
pub fn Paint::shader(self : Paint) -> Shader? {
  let value = m_paint__shader.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Shader::from_jobject(obj))
  }
}

///|
let m_paint__shadow_layer_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"getShadowLayerColor", b"()I", false,
)

///|
/// Returns the color of the shadow layer.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getShadowLayerColor()>
pub fn Paint::shadow_layer_color(
  self : Paint,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_paint__shadow_layer_color.invoke_i32_0(self.0)
  value
}

///|
pub fn Paint::shadow_layer_color_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_paint__shadow_layer_color_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"getShadowLayerColorLong", b"()J", false,
)

///|
/// Returns the color of the shadow layer.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getShadowLayerColorLong()>
pub fn Paint::shadow_layer_color_long(
  self : Paint,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_paint__shadow_layer_color_long.invoke_i64_0(self.0)
  value
}

///|
pub fn Paint::shadow_layer_color_long_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_paint__shadow_layer_dx : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"getShadowLayerDx", b"()F", false,
)

///|
/// Returns the x offset of the shadow layer.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getShadowLayerDx()>
pub fn Paint::shadow_layer_dx(self : Paint) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_paint__shadow_layer_dx.invoke_f32_0(self.0)
  value
}

///|
pub fn Paint::shadow_layer_dx_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_paint__shadow_layer_dy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"getShadowLayerDy", b"()F", false,
)

///|
/// Returns the y offset of the shadow layer.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getShadowLayerDy()>
pub fn Paint::shadow_layer_dy(self : Paint) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_paint__shadow_layer_dy.invoke_f32_0(self.0)
  value
}

///|
pub fn Paint::shadow_layer_dy_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_paint__shadow_layer_radius : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"getShadowLayerRadius", b"()F", false,
)

///|
/// Returns the blur radius of the shadow layer.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getShadowLayerRadius()>
pub fn Paint::shadow_layer_radius(
  self : Paint,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_paint__shadow_layer_radius.invoke_f32_0(self.0)
  value
}

///|
pub fn Paint::shadow_layer_radius_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_paint__start_hyphen_edit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"getStartHyphenEdit", b"()I", false,
)

///|
/// Get the current value of start hyphen edit.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getStartHyphenEdit()>
pub fn Paint::start_hyphen_edit(
  self : Paint,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_paint__start_hyphen_edit.invoke_i32_0(self.0)
  value
}

///|
pub fn Paint::start_hyphen_edit_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_paint__strike_thru_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"getStrikeThruPosition", b"()F", false,
)

///|
/// Distance from top of the strike-through line to the baseline in pixels.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getStrikeThruPosition()>
pub fn Paint::strike_thru_position(
  self : Paint,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_paint__strike_thru_position.invoke_f32_0(self.0)
  value
}

///|
pub fn Paint::strike_thru_position_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_paint__strike_thru_thickness : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"getStrikeThruThickness", b"()F", false,
)

///|
/// Returns the thickness of the strike-through line in pixels.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getStrikeThruThickness()>
pub fn Paint::strike_thru_thickness(
  self : Paint,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_paint__strike_thru_thickness.invoke_f32_0(self.0)
  value
}

///|
pub fn Paint::strike_thru_thickness_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_paint__stroke_cap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"getStrokeCap", b"()Landroid/graphics/Paint$Cap;",
  false,
)

///|
/// Return the paint's Cap, controlling how the start and end of stroked lines and paths are treated.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getStrokeCap()>
pub fn Paint::stroke_cap(self : Paint) -> Paint_Cap? {
  let value = m_paint__stroke_cap.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Paint_Cap::from_jobject(obj))
  }
}

///|
let m_paint__stroke_join : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"getStrokeJoin", b"()Landroid/graphics/Paint$Join;",
  false,
)

///|
/// Return the paint's stroke join type.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getStrokeJoin()>
pub fn Paint::stroke_join(self : Paint) -> Paint_Join? {
  let value = m_paint__stroke_join.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Paint_Join::from_jobject(obj))
  }
}

///|
let m_paint__stroke_miter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"getStrokeMiter", b"()F", false,
)

///|
/// Return the paint's stroke miter value.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getStrokeMiter()>
pub fn Paint::stroke_miter(self : Paint) -> Float {
  let value = m_paint__stroke_miter.invoke_f32_0(self.0)
  value
}

///|
let m_paint__stroke_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"getStrokeWidth", b"()F", false,
)

///|
/// Return the width for stroking.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getStrokeWidth()>
pub fn Paint::stroke_width(self : Paint) -> Float {
  let value = m_paint__stroke_width.invoke_f32_0(self.0)
  value
}

///|
let m_paint__style : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"getStyle", b"()Landroid/graphics/Paint$Style;", false,
)

///|
/// Return the paint's style, used for controlling how primitives' geometries are interpreted (except for drawBitmap, which always assumes FILL_STYLE).
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getStyle()>
pub fn Paint::style(self : Paint) -> Paint_Style? {
  let value = m_paint__style.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Paint_Style::from_jobject(obj))
  }
}

///|
let m_paint__text_align : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"getTextAlign", b"()Landroid/graphics/Paint$Align;",
  false,
)

///|
/// Return the paint's Align value for drawing text.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getTextAlign()>
pub fn Paint::text_align(self : Paint) -> Paint_Align? {
  let value = m_paint__text_align.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Paint_Align::from_jobject(obj))
  }
}

///|
let m_paint__text_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"getTextLocale", b"()Ljava/util/Locale;", false,
)

///|
/// Get the text's primary Locale.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getTextLocale()>
pub fn Paint::text_locale(self : Paint) -> @JavaUtil.Locale {
  let value = m_paint__text_locale.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Locale::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Locale::from_jobject(obj)
  }
}

///|
let m_paint__text_locales : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"getTextLocales", b"()Landroid/os/LocaleList;", false,
)

///|
/// Get the text locale list.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getTextLocales()>
pub fn Paint::text_locales(self : Paint) -> @AndroidOs.LocaleList {
  let value = m_paint__text_locales.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.LocaleList::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.LocaleList::from_jobject(obj)
  }
}

///|
let m_paint__text_scale_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"getTextScaleX", b"()F", false,
)

///|
/// Return the paint's horizontal scale factor for text.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getTextScaleX()>
pub fn Paint::text_scale_x(self : Paint) -> Float {
  let value = m_paint__text_scale_x.invoke_f32_0(self.0)
  value
}

///|
let m_paint__text_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"getTextSize", b"()F", false,
)

///|
/// Return the paint's text size.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getTextSize()>
pub fn Paint::text_size(self : Paint) -> Float {
  let value = m_paint__text_size.invoke_f32_0(self.0)
  value
}

///|
let m_paint__text_skew_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"getTextSkewX", b"()F", false,
)

///|
/// Return the paint's horizontal skew factor for text.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getTextSkewX()>
pub fn Paint::text_skew_x(self : Paint) -> Float {
  let value = m_paint__text_skew_x.invoke_f32_0(self.0)
  value
}

///|
let m_paint__typeface : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"getTypeface", b"()Landroid/graphics/Typeface;", false,
)

///|
/// Get the paint's typeface object.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getTypeface()>
pub fn Paint::typeface(self : Paint) -> Typeface? {
  let value = m_paint__typeface.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Typeface::from_jobject(obj))
  }
}

///|
let m_paint__underline_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"getUnderlinePosition", b"()F", false,
)

///|
/// Returns the distance from top of the underline to the baseline in pixels.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getUnderlinePosition()>
pub fn Paint::underline_position(
  self : Paint,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_paint__underline_position.invoke_f32_0(self.0)
  value
}

///|
pub fn Paint::underline_position_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_paint__underline_thickness : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"getUnderlineThickness", b"()F", false,
)

///|
/// Returns the thickness of the underline in pixels.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getUnderlineThickness()>
pub fn Paint::underline_thickness(
  self : Paint,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_paint__underline_thickness.invoke_f32_0(self.0)
  value
}

///|
pub fn Paint::underline_thickness_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_paint__word_spacing : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"getWordSpacing", b"()F", false,
)

///|
/// Return the paint's extra word-spacing for text.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getWordSpacing()>
pub fn Paint::word_spacing(self : Paint) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_paint__word_spacing.invoke_f32_0(self.0)
  value
}

///|
pub fn Paint::word_spacing_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_paint__xfermode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint", b"getXfermode", b"()Landroid/graphics/Xfermode;", false,
)

///|
/// Get the paint's transfer mode object.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getXfermode()>
pub fn Paint::xfermode(self : Paint) -> Xfermode? {
  let value = m_paint__xfermode.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Xfermode::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Paint::cast(obj : T) -> Paint? {
  @JniRuntime.cast(obj.as_jobject())
}
