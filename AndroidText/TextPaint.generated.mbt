///|
/// TextPaint is an extension of Paint that leaves room for some extra data used during text measuring and drawing.
/// Docs: <https://developer.android.com/reference/android/text/TextPaint>
/// java: android.text.TextPaint
pub struct TextPaint(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TextPaint with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TextPaint with fn from_jobject(obj) {
  TextPaint(obj)
}

///|
pub impl @JniRuntime.JavaObject for TextPaint with fn static_class_name() {
  Some(b"android/text/TextPaint")
}

///|
pub impl Eq for TextPaint with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TextPaint with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TextPaint with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TextPaint with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TextPaint with Eq::{equal, not_equal}

///|
pub extend TextPaint with Hash::{hash_combine, hash}

///|
pub extend TextPaint with Show::{output, to_string}

///|
pub impl @debug.Debug for TextPaint with fn to_repr(self) {
  @debug.Repr::opaque_("TextPaint", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend TextPaint with @debug.Debug::{to_repr}

///|
pub(open) trait IsTextPaint {
  fn as_text_paint(Self) -> TextPaint
}

///|
pub impl IsTextPaint for TextPaint with fn as_text_paint(self) {
  self
}

///|
pub extend TextPaint with IsTextPaint::{as_text_paint}

///|
pub impl @AndroidGraphics.IsPaint for TextPaint with fn as_paint(self) {
  @AndroidGraphics.Paint::from_jobject(self.0)
}

///|
pub extend TextPaint with @AndroidGraphics.IsPaint::{as_paint}

///|
pub impl @JavaLang.IsObject for TextPaint with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TextPaint with @JavaLang.IsObject::{as_object}

///|
let f_text_paint__baseline_shift : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/text/TextPaint", b"baselineShift", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/TextPaint#baselineShift>
pub fn TextPaint::get_baseline_shift(self : TextPaint) -> Int32 {
  f_text_paint__baseline_shift.get_i32(self.0)
}

///|
pub fn TextPaint::set_baseline_shift(self : TextPaint, value : Int32) -> Unit {
  f_text_paint__baseline_shift.set_i32(self.0, value)
}

///|
let f_text_paint__bg_color : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/text/TextPaint", b"bgColor", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/TextPaint#bgColor>
pub fn TextPaint::get_bg_color(self : TextPaint) -> Int32 {
  f_text_paint__bg_color.get_i32(self.0)
}

///|
pub fn TextPaint::set_bg_color(self : TextPaint, value : Int32) -> Unit {
  f_text_paint__bg_color.set_i32(self.0, value)
}

///|
let f_text_paint__density : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/text/TextPaint", b"density", b"F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/TextPaint#density>
pub fn TextPaint::get_density(self : TextPaint) -> Float {
  f_text_paint__density.get_f32(self.0)
}

///|
pub fn TextPaint::set_density(self : TextPaint, value : Float) -> Unit {
  f_text_paint__density.set_f32(self.0, value)
}

///|
let f_text_paint__drawable_state : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/text/TextPaint", b"drawableState", b"[I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/TextPaint#drawableState>
pub fn TextPaint::get_drawable_state(
  self : TextPaint,
) -> @JniRuntime.JIntArray? {
  match f_text_paint__drawable_state.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

///|
pub fn TextPaint::set_drawable_state(
  self : TextPaint,
  value : @JniRuntime.JIntArray,
) -> Unit {
  f_text_paint__drawable_state.set_obj(self.0, Some(value.as_jobject()))
}

///|
let f_text_paint__link_color : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/text/TextPaint", b"linkColor", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/TextPaint#linkColor>
pub fn TextPaint::get_link_color(self : TextPaint) -> Int32 {
  f_text_paint__link_color.get_i32(self.0)
}

///|
pub fn TextPaint::set_link_color(self : TextPaint, value : Int32) -> Unit {
  f_text_paint__link_color.set_i32(self.0, value)
}

///|
let f_text_paint__underline_color : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/text/TextPaint", b"underlineColor", b"I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/TextPaint#underlineColor>
pub fn TextPaint::get_underline_color(
  self : TextPaint,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  f_text_paint__underline_color.get_i32(self.0)
}

///|
pub fn TextPaint::underline_color_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
pub fn TextPaint::set_underline_color(
  self : TextPaint,
  value : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  f_text_paint__underline_color.set_i32(self.0, value)
}

///|
let f_text_paint__underline_thickness : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/text/TextPaint", b"underlineThickness", b"F", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/TextPaint#underlineThickness>
pub fn TextPaint::get_underline_thickness(
  self : TextPaint,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  f_text_paint__underline_thickness.get_f32(self.0)
}

///|
pub fn TextPaint::underline_thickness_field_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
pub fn TextPaint::set_underline_thickness(
  self : TextPaint,
  value : Float,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  f_text_paint__underline_thickness.set_f32(self.0, value)
}

///|
let m_text_paint__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/TextPaint", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/TextPaint#TextPaint()>
pub fn TextPaint::new() -> TextPaint {
  let made = m_text_paint__new.invoke_new_0()
  match made {
    Some(obj) => TextPaint::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TextPaint::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_text_paint__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/TextPaint", b"<init>", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/TextPaint#TextPaint(int)>
pub fn TextPaint::new_int(flags : Int32) -> TextPaint {
  let made = m_text_paint__new_int.invoke_new_i32(flags)
  match made {
    Some(obj) => TextPaint::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TextPaint::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_text_paint__new_paint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/TextPaint", b"<init>", b"(Landroid/graphics/Paint;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/TextPaint#TextPaint(android.graphics.Paint)>
pub fn[T : @AndroidGraphics.IsPaint] TextPaint::new_paint(p : T) -> TextPaint {
  let made = m_text_paint__new_paint.invoke_new_obj(p.as_paint().as_jobject())
  match made {
    Some(obj) => TextPaint::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TextPaint::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_text_paint__set_text_paint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/TextPaint", b"set", b"(Landroid/text/TextPaint;)V", false,
)

///|
/// Copy the fields from tp into this TextPaint, including the fields inherited from Paint.
/// Docs: <https://developer.android.com/reference/android/text/TextPaint#set(android.text.TextPaint)>
pub fn[T : IsTextPaint] TextPaint::set_text_paint(
  self : TextPaint,
  tp : T,
) -> Unit {
  m_text_paint__set_text_paint.invoke_void_obj(
    self.0,
    tp.as_text_paint().as_jobject(),
  )
}

///|
let m_text_paint__underline_thickness : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/TextPaint", b"getUnderlineThickness", b"()F", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/TextPaint#getUnderlineThickness()>
pub fn TextPaint::underline_thickness(
  self : TextPaint,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_text_paint__underline_thickness.invoke_f32_0(self.0)
  value
}

///|
pub fn TextPaint::underline_thickness_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] TextPaint::cast(obj : T) -> TextPaint? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Restores the paint to its default settings.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#reset()>
pub fn TextPaint::reset(self : TextPaint) -> Unit {
  self.as_paint().reset()
}

///|
/// Copy the fields from src into this paint.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#set(android.graphics.Paint)>
pub fn[T : @AndroidGraphics.IsPaint] TextPaint::set(
  self : TextPaint,
  src : T,
) -> Unit {
  self.as_paint().set(src)
}

///|
/// Return the paint's flags.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getFlags()>
pub fn TextPaint::flags(self : TextPaint) -> Int32 {
  self.as_paint().flags()
}

///|
/// Set the paint's flags.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#setFlags(int)>
pub fn TextPaint::set_flags(self : TextPaint, flags : Int32) -> Unit {
  self.as_paint().set_flags(flags)
}

///|
/// Return the paint's hinting mode.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getHinting()>
pub fn TextPaint::hinting(self : TextPaint) -> Int32 {
  self.as_paint().hinting()
}

///|
/// Set the paint's hinting mode.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#setHinting(int)>
pub fn TextPaint::set_hinting(self : TextPaint, mode : Int32) -> Unit {
  self.as_paint().set_hinting(mode)
}

///|
/// Helper for getFlags(), returning true if ANTI_ALIAS_FLAG bit is set AntiAliasing smooths out the edges of what is being drawn, but is has no impact on the interior of the shape.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#isAntiAlias()>
pub fn TextPaint::is_anti_alias(self : TextPaint) -> Bool {
  self.as_paint().is_anti_alias()
}

///|
/// Helper for setFlags(), setting or clearing the ANTI_ALIAS_FLAG bit AntiAliasing smooths out the edges of what is being drawn, but is has no impact on the interior of the shape.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#setAntiAlias(boolean)>
pub fn TextPaint::set_anti_alias(self : TextPaint, aa : Bool) -> Unit {
  self.as_paint().set_anti_alias(aa)
}

///|
/// Helper for getFlags(), returning true if DITHER_FLAG bit is set Dithering affects how colors that are higher precision than the device are down-sampled.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#isDither()>
pub fn TextPaint::is_dither(self : TextPaint) -> Bool {
  self.as_paint().is_dither()
}

///|
/// Helper for setFlags(), setting or clearing the DITHER_FLAG bit Dithering affects how colors that are higher precision than the device are down-sampled.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#setDither(boolean)>
pub fn TextPaint::set_dither(self : TextPaint, dither : Bool) -> Unit {
  self.as_paint().set_dither(dither)
}

///|
/// Helper for getFlags(), returning true if LINEAR_TEXT_FLAG bit is set
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#isLinearText()>
pub fn TextPaint::is_linear_text(self : TextPaint) -> Bool {
  self.as_paint().is_linear_text()
}

///|
/// Helper for setFlags(), setting or clearing the LINEAR_TEXT_FLAG bit
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#setLinearText(boolean)>
pub fn TextPaint::set_linear_text(self : TextPaint, linear_text : Bool) -> Unit {
  self.as_paint().set_linear_text(linear_text)
}

///|
/// Helper for getFlags(), returning true if SUBPIXEL_TEXT_FLAG bit is set
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#isSubpixelText()>
pub fn TextPaint::is_subpixel_text(self : TextPaint) -> Bool {
  self.as_paint().is_subpixel_text()
}

///|
/// Helper for setFlags(), setting or clearing the SUBPIXEL_TEXT_FLAG bit
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#setSubpixelText(boolean)>
pub fn TextPaint::set_subpixel_text(
  self : TextPaint,
  subpixel_text : Bool,
) -> Unit {
  self.as_paint().set_subpixel_text(subpixel_text)
}

///|
/// Helper for getFlags(), returning true if UNDERLINE_TEXT_FLAG bit is set
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#isUnderlineText()>
pub fn TextPaint::is_underline_text(self : TextPaint) -> Bool {
  self.as_paint().is_underline_text()
}

///|
/// Returns the distance from top of the underline to the baseline in pixels.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getUnderlinePosition()>
pub fn TextPaint::underline_position(
  self : TextPaint,
) -> Float raise @JniRuntime.JniError {
  self.as_paint().underline_position()
}

///|
/// Helper for setFlags(), setting or clearing the UNDERLINE_TEXT_FLAG bit
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#setUnderlineText(boolean)>
pub fn TextPaint::set_underline_text(
  self : TextPaint,
  underline_text : Bool,
) -> Unit {
  self.as_paint().set_underline_text(underline_text)
}

///|
/// Helper for getFlags(), returning true if STRIKE_THRU_TEXT_FLAG bit is set
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#isStrikeThruText()>
pub fn TextPaint::is_strike_thru_text(self : TextPaint) -> Bool {
  self.as_paint().is_strike_thru_text()
}

///|
/// Distance from top of the strike-through line to the baseline in pixels.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getStrikeThruPosition()>
pub fn TextPaint::strike_thru_position(
  self : TextPaint,
) -> Float raise @JniRuntime.JniError {
  self.as_paint().strike_thru_position()
}

///|
/// Returns the thickness of the strike-through line in pixels.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getStrikeThruThickness()>
pub fn TextPaint::strike_thru_thickness(
  self : TextPaint,
) -> Float raise @JniRuntime.JniError {
  self.as_paint().strike_thru_thickness()
}

///|
/// Helper for setFlags(), setting or clearing the STRIKE_THRU_TEXT_FLAG bit
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#setStrikeThruText(boolean)>
pub fn TextPaint::set_strike_thru_text(
  self : TextPaint,
  strike_thru_text : Bool,
) -> Unit {
  self.as_paint().set_strike_thru_text(strike_thru_text)
}

///|
/// Helper for getFlags(), returning true if FAKE_BOLD_TEXT_FLAG bit is set
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#isFakeBoldText()>
pub fn TextPaint::is_fake_bold_text(self : TextPaint) -> Bool {
  self.as_paint().is_fake_bold_text()
}

///|
/// Helper for setFlags(), setting or clearing the FAKE_BOLD_TEXT_FLAG bit
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#setFakeBoldText(boolean)>
pub fn TextPaint::set_fake_bold_text(
  self : TextPaint,
  fake_bold_text : Bool,
) -> Unit {
  self.as_paint().set_fake_bold_text(fake_bold_text)
}

///|
/// Whether or not the bitmap filter is activated.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#isFilterBitmap()>
pub fn TextPaint::is_filter_bitmap(self : TextPaint) -> Bool {
  self.as_paint().is_filter_bitmap()
}

///|
/// Helper for setFlags(), setting or clearing the FILTER_BITMAP_FLAG bit.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#setFilterBitmap(boolean)>
pub fn TextPaint::set_filter_bitmap(self : TextPaint, filter : Bool) -> Unit {
  self.as_paint().set_filter_bitmap(filter)
}

///|
/// Return the paint's style, used for controlling how primitives' geometries are interpreted (except for drawBitmap, which always assumes FILL_STYLE).
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getStyle()>
pub fn TextPaint::style(self : TextPaint) -> @AndroidGraphics.Paint_Style? {
  self.as_paint().style()
}

///|
/// Set the paint's style, used for controlling how primitives' geometries are interpreted (except for drawBitmap, which always assumes Fill).
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#setStyle(android.graphics.Paint.Style)>
pub fn[T : @AndroidGraphics.IsPaint_Style] TextPaint::set_style(
  self : TextPaint,
  style : T,
) -> Unit {
  self.as_paint().set_style(style)
}

///|
/// Return the paint's color in sRGB.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getColor()>
pub fn TextPaint::color(self : TextPaint) -> Int32 {
  self.as_paint().color()
}

///|
/// Return the paint's color.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getColorLong()>
pub fn TextPaint::color_long(
  self : TextPaint,
) -> Int64 raise @JniRuntime.JniError {
  self.as_paint().color_long()
}

///|
/// Set the paint's color.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#setColor(int)>
pub fn TextPaint::set_color(self : TextPaint, color : Int32) -> Unit {
  self.as_paint().set_color(color)
}

///|
/// Set the paint's color with a `ColorLong`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#setColor(long)>
pub fn TextPaint::set_color_long(
  self : TextPaint,
  color : Int64,
) -> Unit raise @JniRuntime.JniError {
  self.as_paint().set_color_long(color)
}

///|
/// Helper to getColor() that just returns the color's alpha value.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getAlpha()>
pub fn TextPaint::alpha(self : TextPaint) -> Int32 {
  self.as_paint().alpha()
}

///|
/// Helper to setColor(), that only assigns the color's alpha value, leaving its r,g,b values unchanged.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#setAlpha(int)>
pub fn TextPaint::set_alpha(self : TextPaint, a : Int32) -> Unit {
  self.as_paint().set_alpha(a)
}

///|
/// Helper to setColor(), that takes a,r,g,b and constructs the color int
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#setARGB(int,%20int,%20int,%20int)>
pub fn TextPaint::set_argb(
  self : TextPaint,
  a : Int32,
  r : Int32,
  g : Int32,
  b : Int32,
) -> Unit {
  self.as_paint().set_argb(a, r, g, b)
}

///|
/// Return the width for stroking.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getStrokeWidth()>
pub fn TextPaint::stroke_width(self : TextPaint) -> Float {
  self.as_paint().stroke_width()
}

///|
/// Set the width for stroking.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#setStrokeWidth(float)>
pub fn TextPaint::set_stroke_width(self : TextPaint, width : Float) -> Unit {
  self.as_paint().set_stroke_width(width)
}

///|
/// Return the paint's stroke miter value.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getStrokeMiter()>
pub fn TextPaint::stroke_miter(self : TextPaint) -> Float {
  self.as_paint().stroke_miter()
}

///|
/// Set the paint's stroke miter value.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#setStrokeMiter(float)>
pub fn TextPaint::set_stroke_miter(self : TextPaint, miter : Float) -> Unit {
  self.as_paint().set_stroke_miter(miter)
}

///|
/// Return the paint's Cap, controlling how the start and end of stroked lines and paths are treated.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getStrokeCap()>
pub fn TextPaint::stroke_cap(self : TextPaint) -> @AndroidGraphics.Paint_Cap? {
  self.as_paint().stroke_cap()
}

///|
/// Set the paint's Cap.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#setStrokeCap(android.graphics.Paint.Cap)>
pub fn[T : @AndroidGraphics.IsPaint_Cap] TextPaint::set_stroke_cap(
  self : TextPaint,
  cap : T,
) -> Unit {
  self.as_paint().set_stroke_cap(cap)
}

///|
/// Return the paint's stroke join type.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getStrokeJoin()>
pub fn TextPaint::stroke_join(self : TextPaint) -> @AndroidGraphics.Paint_Join? {
  self.as_paint().stroke_join()
}

///|
/// Set the paint's Join.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#setStrokeJoin(android.graphics.Paint.Join)>
pub fn[T : @AndroidGraphics.IsPaint_Join] TextPaint::set_stroke_join(
  self : TextPaint,
  join : T,
) -> Unit {
  self.as_paint().set_stroke_join(join)
}

///|
/// Applies any/all effects (patheffect, stroking) to src, returning the result in dst.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getFillPath(android.graphics.Path,%20android.graphics.Path)>
pub fn[T0 : @AndroidGraphics.IsPath, T1 : @AndroidGraphics.IsPath] TextPaint::get_fill_path(
  self : TextPaint,
  src : T0,
  dst : T1,
) -> Bool {
  self.as_paint().get_fill_path(src, dst)
}

///|
/// Get the paint's shader object.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getShader()>
pub fn TextPaint::shader(self : TextPaint) -> @AndroidGraphics.Shader? {
  self.as_paint().shader()
}

///|
/// Set or clear the shader object.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#setShader(android.graphics.Shader)>
pub fn[T : @AndroidGraphics.IsShader] TextPaint::set_shader(
  self : TextPaint,
  shader : T,
) -> @AndroidGraphics.Shader? {
  self.as_paint().set_shader(shader)
}

///|
/// Get the paint's colorfilter (maybe be null).
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getColorFilter()>
pub fn TextPaint::color_filter(
  self : TextPaint,
) -> @AndroidGraphics.ColorFilter? {
  self.as_paint().color_filter()
}

///|
/// Set or clear the paint's colorfilter, returning the parameter.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#setColorFilter(android.graphics.ColorFilter)>
pub fn[T : @AndroidGraphics.IsColorFilter] TextPaint::set_color_filter(
  self : TextPaint,
  filter : T,
) -> @AndroidGraphics.ColorFilter? {
  self.as_paint().set_color_filter(filter)
}

///|
/// Get the paint's transfer mode object.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getXfermode()>
pub fn TextPaint::xfermode(self : TextPaint) -> @AndroidGraphics.Xfermode? {
  self.as_paint().xfermode()
}

///|
/// Get the paint's blend mode object.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getBlendMode()>
pub fn TextPaint::blend_mode(
  self : TextPaint,
) -> @AndroidGraphics.BlendMode? raise @JniRuntime.JniError {
  self.as_paint().blend_mode()
}

///|
/// Set or clear the transfer mode object.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#setXfermode(android.graphics.Xfermode)>
pub fn[T : @AndroidGraphics.IsXfermode] TextPaint::set_xfermode(
  self : TextPaint,
  xfermode : T,
) -> @AndroidGraphics.Xfermode? {
  self.as_paint().set_xfermode(xfermode)
}

///|
/// Set or clear the blend mode.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#setBlendMode(android.graphics.BlendMode)>
pub fn[T : @AndroidGraphics.IsBlendMode] TextPaint::set_blend_mode(
  self : TextPaint,
  blendmode : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_paint().set_blend_mode(blendmode)
}

///|
/// Get the paint's patheffect object.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getPathEffect()>
pub fn TextPaint::path_effect(self : TextPaint) -> @AndroidGraphics.PathEffect? {
  self.as_paint().path_effect()
}

///|
/// Set or clear the patheffect object.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#setPathEffect(android.graphics.PathEffect)>
pub fn[T : @AndroidGraphics.IsPathEffect] TextPaint::set_path_effect(
  self : TextPaint,
  effect : T,
) -> @AndroidGraphics.PathEffect? {
  self.as_paint().set_path_effect(effect)
}

///|
/// Get the paint's maskfilter object.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getMaskFilter()>
pub fn TextPaint::mask_filter(self : TextPaint) -> @AndroidGraphics.MaskFilter? {
  self.as_paint().mask_filter()
}

///|
/// Set or clear the maskfilter object.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#setMaskFilter(android.graphics.MaskFilter)>
pub fn[T : @AndroidGraphics.IsMaskFilter] TextPaint::set_mask_filter(
  self : TextPaint,
  maskfilter : T,
) -> @AndroidGraphics.MaskFilter? {
  self.as_paint().set_mask_filter(maskfilter)
}

///|
/// Get the paint's typeface object.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getTypeface()>
pub fn TextPaint::typeface(self : TextPaint) -> @AndroidGraphics.Typeface? {
  self.as_paint().typeface()
}

///|
/// Set or clear the typeface object.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#setTypeface(android.graphics.Typeface)>
pub fn[T : @AndroidGraphics.IsTypeface] TextPaint::set_typeface(
  self : TextPaint,
  typeface : T,
) -> @AndroidGraphics.Typeface? {
  self.as_paint().set_typeface(typeface)
}

///|
/// This draws a shadow layer below the main layer, with the specified offset and color, and blur radius.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#setShadowLayer(float,%20float,%20float,%20int)>
pub fn TextPaint::set_shadow_layer(
  self : TextPaint,
  radius : Float,
  dx : Float,
  dy : Float,
  shadow_color : Int32,
) -> Unit {
  self.as_paint().set_shadow_layer(radius, dx, dy, shadow_color)
}

///|
/// This draws a shadow layer below the main layer, with the specified offset and color, and blur radius.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#setShadowLayer(float,%20float,%20float,%20long)>
pub fn TextPaint::set_shadow_layer_long(
  self : TextPaint,
  radius : Float,
  dx : Float,
  dy : Float,
  shadow_color : Int64,
) -> Unit raise @JniRuntime.JniError {
  self.as_paint().set_shadow_layer_long(radius, dx, dy, shadow_color)
}

///|
/// Clear the shadow layer.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#clearShadowLayer()>
pub fn TextPaint::clear_shadow_layer(self : TextPaint) -> Unit {
  self.as_paint().clear_shadow_layer()
}

///|
/// Returns the blur radius of the shadow layer.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getShadowLayerRadius()>
pub fn TextPaint::shadow_layer_radius(
  self : TextPaint,
) -> Float raise @JniRuntime.JniError {
  self.as_paint().shadow_layer_radius()
}

///|
/// Returns the x offset of the shadow layer.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getShadowLayerDx()>
pub fn TextPaint::shadow_layer_dx(
  self : TextPaint,
) -> Float raise @JniRuntime.JniError {
  self.as_paint().shadow_layer_dx()
}

///|
/// Returns the y offset of the shadow layer.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getShadowLayerDy()>
pub fn TextPaint::shadow_layer_dy(
  self : TextPaint,
) -> Float raise @JniRuntime.JniError {
  self.as_paint().shadow_layer_dy()
}

///|
/// Returns the color of the shadow layer.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getShadowLayerColor()>
pub fn TextPaint::shadow_layer_color(
  self : TextPaint,
) -> Int32 raise @JniRuntime.JniError {
  self.as_paint().shadow_layer_color()
}

///|
/// Returns the color of the shadow layer.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getShadowLayerColorLong()>
pub fn TextPaint::shadow_layer_color_long(
  self : TextPaint,
) -> Int64 raise @JniRuntime.JniError {
  self.as_paint().shadow_layer_color_long()
}

///|
/// Return the paint's Align value for drawing text.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getTextAlign()>
pub fn TextPaint::text_align(self : TextPaint) -> @AndroidGraphics.Paint_Align? {
  self.as_paint().text_align()
}

///|
/// Set the paint's text alignment.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#setTextAlign(android.graphics.Paint.Align)>
pub fn[T : @AndroidGraphics.IsPaint_Align] TextPaint::set_text_align(
  self : TextPaint,
  align : T,
) -> Unit {
  self.as_paint().set_text_align(align)
}

///|
/// Get the text's primary Locale.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getTextLocale()>
pub fn TextPaint::text_locale(self : TextPaint) -> @JavaUtil.Locale {
  self.as_paint().text_locale()
}

///|
/// Get the text locale list.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getTextLocales()>
pub fn TextPaint::text_locales(self : TextPaint) -> @AndroidOs.LocaleList {
  self.as_paint().text_locales()
}

///|
/// Set the text locale list to a one-member list consisting of just the locale.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#setTextLocale(java.util.Locale)>
pub fn[T : @JavaUtil.IsLocale] TextPaint::set_text_locale(
  self : TextPaint,
  locale : T,
) -> Unit {
  self.as_paint().set_text_locale(locale)
}

///|
/// Set the text locale list.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#setTextLocales(android.os.LocaleList)>
pub fn[T : @AndroidOs.IsLocaleList] TextPaint::set_text_locales(
  self : TextPaint,
  locales : T,
) -> Unit {
  self.as_paint().set_text_locales(locales)
}

///|
/// Get the elegant metrics flag.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#isElegantTextHeight()>
pub fn TextPaint::is_elegant_text_height(self : TextPaint) -> Bool {
  self.as_paint().is_elegant_text_height()
}

///|
/// Set the paint's elegant height metrics flag.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#setElegantTextHeight(boolean)>
pub fn TextPaint::set_elegant_text_height(
  self : TextPaint,
  elegant : Bool,
) -> Unit {
  self.as_paint().set_elegant_text_height(elegant)
}

///|
/// Return the paint's text size.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getTextSize()>
pub fn TextPaint::text_size(self : TextPaint) -> Float {
  self.as_paint().text_size()
}

///|
/// Set the paint's text size.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#setTextSize(float)>
pub fn TextPaint::set_text_size(self : TextPaint, text_size : Float) -> Unit {
  self.as_paint().set_text_size(text_size)
}

///|
/// Return the paint's horizontal scale factor for text.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getTextScaleX()>
pub fn TextPaint::text_scale_x(self : TextPaint) -> Float {
  self.as_paint().text_scale_x()
}

///|
/// Set the paint's horizontal scale factor for text.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#setTextScaleX(float)>
pub fn TextPaint::set_text_scale_x(self : TextPaint, scale_x : Float) -> Unit {
  self.as_paint().set_text_scale_x(scale_x)
}

///|
/// Return the paint's horizontal skew factor for text.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getTextSkewX()>
pub fn TextPaint::text_skew_x(self : TextPaint) -> Float {
  self.as_paint().text_skew_x()
}

///|
/// Set the paint's horizontal skew factor for text.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#setTextSkewX(float)>
pub fn TextPaint::set_text_skew_x(self : TextPaint, skew_x : Float) -> Unit {
  self.as_paint().set_text_skew_x(skew_x)
}

///|
/// Return the paint's letter-spacing for text.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getLetterSpacing()>
pub fn TextPaint::letter_spacing(self : TextPaint) -> Float {
  self.as_paint().letter_spacing()
}

///|
/// Set the paint's letter-spacing for text.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#setLetterSpacing(float)>
pub fn TextPaint::set_letter_spacing(
  self : TextPaint,
  letter_spacing : Float,
) -> Unit {
  self.as_paint().set_letter_spacing(letter_spacing)
}

///|
/// Return the paint's extra word-spacing for text.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getWordSpacing()>
pub fn TextPaint::word_spacing(
  self : TextPaint,
) -> Float raise @JniRuntime.JniError {
  self.as_paint().word_spacing()
}

///|
/// Set the paint's extra word-spacing for text.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#setWordSpacing(float)>
pub fn TextPaint::set_word_spacing(
  self : TextPaint,
  word_spacing : Float,
) -> Unit raise @JniRuntime.JniError {
  self.as_paint().set_word_spacing(word_spacing)
}

///|
/// Returns the font feature settings.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getFontFeatureSettings()>
pub fn TextPaint::font_feature_settings(self : TextPaint) -> String? {
  self.as_paint().font_feature_settings()
}

///|
/// Set font feature settings.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#setFontFeatureSettings(java.lang.String)>
pub fn TextPaint::set_font_feature_settings(
  self : TextPaint,
  settings : String,
) -> Unit {
  self.as_paint().set_font_feature_settings(settings)
}

///|
/// Returns the font variation settings.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getFontVariationSettings()>
pub fn TextPaint::font_variation_settings(self : TextPaint) -> String? {
  self.as_paint().font_variation_settings()
}

///|
/// Sets TrueType or OpenType font variation settings.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#setFontVariationSettings(java.lang.String)>
pub fn TextPaint::set_font_variation_settings(
  self : TextPaint,
  font_variation_settings : String,
) -> Bool {
  self.as_paint().set_font_variation_settings(font_variation_settings)
}

///|
/// Get the current value of start hyphen edit.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getStartHyphenEdit()>
pub fn TextPaint::start_hyphen_edit(
  self : TextPaint,
) -> Int32 raise @JniRuntime.JniError {
  self.as_paint().start_hyphen_edit()
}

///|
/// Get the current value of end hyphen edit.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getEndHyphenEdit()>
pub fn TextPaint::end_hyphen_edit(
  self : TextPaint,
) -> Int32 raise @JniRuntime.JniError {
  self.as_paint().end_hyphen_edit()
}

///|
/// Set a start hyphen edit on the paint.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#setStartHyphenEdit(int)>
pub fn TextPaint::set_start_hyphen_edit(
  self : TextPaint,
  start_hyphen : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_paint().set_start_hyphen_edit(start_hyphen)
}

///|
/// Set a end hyphen edit on the paint.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#setEndHyphenEdit(int)>
pub fn TextPaint::set_end_hyphen_edit(
  self : TextPaint,
  end_hyphen : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_paint().set_end_hyphen_edit(end_hyphen)
}

///|
/// Return the distance above (negative) the baseline (ascent) based on the current typeface and text size.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#ascent()>
pub fn TextPaint::ascent(self : TextPaint) -> Float {
  self.as_paint().ascent()
}

///|
/// Return the distance below (positive) the baseline (descent) based on the current typeface and text size.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#descent()>
pub fn TextPaint::descent(self : TextPaint) -> Float {
  self.as_paint().descent()
}

///|
/// Return the font's recommended interline spacing, given the Paint's settings for typeface, textSize, etc.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getFontMetrics(android.graphics.Paint.FontMetrics)>
pub fn[T : @AndroidGraphics.IsPaint_FontMetrics] TextPaint::get_font_metrics(
  self : TextPaint,
  metrics : T,
) -> Float {
  self.as_paint().get_font_metrics(metrics)
}

///|
/// Allocates a new FontMetrics object, and then calls getFontMetrics(fm) with it, returning the object.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getFontMetrics()>
pub fn TextPaint::font_metrics(
  self : TextPaint,
) -> @AndroidGraphics.Paint_FontMetrics? {
  self.as_paint().font_metrics()
}

///|
/// Get the font metrics used for the locale Obtain the metrics of the font that is used for the specified locale by `#setTextLocales(LocaleList)`.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getFontMetricsForLocale(android.graphics.Paint.FontMetrics)>
pub fn[T : @AndroidGraphics.IsPaint_FontMetrics] TextPaint::get_font_metrics_for_locale(
  self : TextPaint,
  metrics : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_paint().get_font_metrics_for_locale(metrics)
}

///|
/// Returns the font metrics value for the given text.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getFontMetricsInt(java.lang.CharSequence,%20int,%20int,%20int,%20int,%20boolean,%20android.graphics.Paint.FontMetricsInt)>
pub fn[
  T0 : @JavaLang.ToCharSequence,
  T6 : @AndroidGraphics.IsPaint_FontMetricsInt,
] TextPaint::get_font_metrics_int_char_sequence_int_int_int_int_bool_font_metrics_int(
  self : TextPaint,
  text : T0,
  start : Int32,
  count : Int32,
  context_start : Int32,
  context_count : Int32,
  is_rtl : Bool,
  out_metrics : T6,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_paint()
  .get_font_metrics_int_char_sequence_int_int_int_int_bool_font_metrics_int(
    text, start, count, context_start, context_count, is_rtl, out_metrics,
  )
}

///|
/// Returns the font metrics value for the given text.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getFontMetricsInt(char[],%20int,%20int,%20int,%20int,%20boolean,%20android.graphics.Paint.FontMetricsInt)>
pub fn[T : @AndroidGraphics.IsPaint_FontMetricsInt] TextPaint::get_font_metrics_int_array_char_int_int_int_int_bool_font_metrics_int(
  self : TextPaint,
  text : @JniRuntime.JCharArray,
  start : Int32,
  count : Int32,
  context_start : Int32,
  context_count : Int32,
  is_rtl : Bool,
  out_metrics : T,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_paint()
  .get_font_metrics_int_array_char_int_int_int_int_bool_font_metrics_int(
    text, start, count, context_start, context_count, is_rtl, out_metrics,
  )
}

///|
/// Return the font's interline spacing, given the Paint's settings for typeface, textSize, etc.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getFontMetricsInt(android.graphics.Paint.FontMetricsInt)>
pub fn[T : @AndroidGraphics.IsPaint_FontMetricsInt] TextPaint::get_font_metrics_int(
  self : TextPaint,
  fmi : T,
) -> Int32 {
  self.as_paint().get_font_metrics_int(fmi)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getFontMetricsInt()>
pub fn TextPaint::font_metrics_int(
  self : TextPaint,
) -> @AndroidGraphics.Paint_FontMetricsInt? {
  self.as_paint().font_metrics_int()
}

///|
/// Get the font metrics used for the locale Obtain the metrics of the font that is used for the specified locale by `#setTextLocales(LocaleList)`.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getFontMetricsIntForLocale(android.graphics.Paint.FontMetricsInt)>
pub fn[T : @AndroidGraphics.IsPaint_FontMetricsInt] TextPaint::get_font_metrics_int_for_locale(
  self : TextPaint,
  metrics : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_paint().get_font_metrics_int_for_locale(metrics)
}

///|
/// Return the recommend line spacing based on the current typeface and text size.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getFontSpacing()>
pub fn TextPaint::font_spacing(self : TextPaint) -> Float {
  self.as_paint().font_spacing()
}

///|
/// Return the width of the text.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#measureText(char[],%20int,%20int)>
pub fn TextPaint::measure_text_array_char_int_int(
  self : TextPaint,
  text : @JniRuntime.JCharArray,
  index : Int32,
  count : Int32,
) -> Float {
  self.as_paint().measure_text_array_char_int_int(text, index, count)
}

///|
/// Return the width of the text.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#measureText(java.lang.String,%20int,%20int)>
pub fn TextPaint::measure_text_int_int(
  self : TextPaint,
  text : String,
  start : Int32,
  end : Int32,
) -> Float {
  self.as_paint().measure_text_int_int(text, start, end)
}

///|
/// Return the width of the text.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#measureText(java.lang.String)>
pub fn TextPaint::measure_text(self : TextPaint, text : String) -> Float {
  self.as_paint().measure_text(text)
}

///|
/// Return the width of the text.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#measureText(java.lang.CharSequence,%20int,%20int)>
pub fn[T : @JavaLang.ToCharSequence] TextPaint::measure_text_char_sequence_int_int(
  self : TextPaint,
  text : T,
  start : Int32,
  end : Int32,
) -> Float {
  self.as_paint().measure_text_char_sequence_int_int(text, start, end)
}

///|
/// Measure the text, stopping early if the measured width exceeds maxWidth.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#breakText(char[],%20int,%20int,%20float,%20float[])>
pub fn TextPaint::break_text_array_char_int_int_float_array_float(
  self : TextPaint,
  text : @JniRuntime.JCharArray,
  index : Int32,
  count : Int32,
  max_width : Float,
  measured_width : @JniRuntime.JFloatArray,
) -> Int32 {
  self
  .as_paint()
  .break_text_array_char_int_int_float_array_float(
    text, index, count, max_width, measured_width,
  )
}

///|
/// Measure the text, stopping early if the measured width exceeds maxWidth.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#breakText(java.lang.CharSequence,%20int,%20int,%20boolean,%20float,%20float[])>
pub fn[T : @JavaLang.ToCharSequence] TextPaint::break_text_char_sequence_int_int_bool_float_array_float(
  self : TextPaint,
  text : T,
  start : Int32,
  end : Int32,
  measure_forwards : Bool,
  max_width : Float,
  measured_width : @JniRuntime.JFloatArray,
) -> Int32 {
  self
  .as_paint()
  .break_text_char_sequence_int_int_bool_float_array_float(
    text, start, end, measure_forwards, max_width, measured_width,
  )
}

///|
/// Measure the text, stopping early if the measured width exceeds maxWidth.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#breakText(java.lang.String,%20boolean,%20float,%20float[])>
pub fn TextPaint::break_text(
  self : TextPaint,
  text : String,
  measure_forwards : Bool,
  max_width : Float,
  measured_width : @JniRuntime.JFloatArray,
) -> Int32 {
  self.as_paint().break_text(text, measure_forwards, max_width, measured_width)
}

///|
/// Return the advance widths for the characters in the string.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getTextWidths(char[],%20int,%20int,%20float[])>
pub fn TextPaint::get_text_widths_array_char_int_int_array_float(
  self : TextPaint,
  text : @JniRuntime.JCharArray,
  index : Int32,
  count : Int32,
  widths : @JniRuntime.JFloatArray,
) -> Int32 {
  self
  .as_paint()
  .get_text_widths_array_char_int_int_array_float(text, index, count, widths)
}

///|
/// Return the advance widths for the characters in the string.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getTextWidths(java.lang.CharSequence,%20int,%20int,%20float[])>
pub fn[T : @JavaLang.ToCharSequence] TextPaint::get_text_widths_char_sequence_int_int_array_float(
  self : TextPaint,
  text : T,
  start : Int32,
  end : Int32,
  widths : @JniRuntime.JFloatArray,
) -> Int32 {
  self
  .as_paint()
  .get_text_widths_char_sequence_int_int_array_float(text, start, end, widths)
}

///|
/// Return the advance widths for the characters in the string.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getTextWidths(java.lang.String,%20int,%20int,%20float[])>
pub fn TextPaint::get_text_widths_int_int_array_float(
  self : TextPaint,
  text : String,
  start : Int32,
  end : Int32,
  widths : @JniRuntime.JFloatArray,
) -> Int32 {
  self.as_paint().get_text_widths_int_int_array_float(text, start, end, widths)
}

///|
/// Return the advance widths for the characters in the string.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getTextWidths(java.lang.String,%20float[])>
pub fn TextPaint::get_text_widths(
  self : TextPaint,
  text : String,
  widths : @JniRuntime.JFloatArray,
) -> Int32 {
  self.as_paint().get_text_widths(text, widths)
}

///|
/// Retrieve the character advances of the text.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getTextRunAdvances(char[],%20int,%20int,%20int,%20int,%20boolean,%20float[],%20int)>
pub fn TextPaint::get_text_run_advances(
  self : TextPaint,
  chars : @JniRuntime.JCharArray,
  index : Int32,
  count : Int32,
  context_index : Int32,
  context_count : Int32,
  is_rtl : Bool,
  advances : @JniRuntime.JFloatArray?,
  advances_index : Int32,
) -> Float raise @JniRuntime.JniError {
  self
  .as_paint()
  .get_text_run_advances(
    chars, index, count, context_index, context_count, is_rtl, advances, advances_index,
  )
}

///|
/// Returns the next cursor position in the run.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getTextRunCursor(char[],%20int,%20int,%20boolean,%20int,%20int)>
pub fn TextPaint::get_text_run_cursor_array_char_int_int_bool_int_int(
  self : TextPaint,
  text : @JniRuntime.JCharArray,
  context_start : Int32,
  context_length : Int32,
  is_rtl : Bool,
  offset : Int32,
  cursor_opt : Int32,
) -> Int32 raise @JniRuntime.JniError {
  self
  .as_paint()
  .get_text_run_cursor_array_char_int_int_bool_int_int(
    text, context_start, context_length, is_rtl, offset, cursor_opt,
  )
}

///|
/// Returns the next cursor position in the run.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getTextRunCursor(java.lang.CharSequence,%20int,%20int,%20boolean,%20int,%20int)>
pub fn[T : @JavaLang.ToCharSequence] TextPaint::get_text_run_cursor(
  self : TextPaint,
  text : T,
  context_start : Int32,
  context_end : Int32,
  is_rtl : Bool,
  offset : Int32,
  cursor_opt : Int32,
) -> Int32 raise @JniRuntime.JniError {
  self
  .as_paint()
  .get_text_run_cursor(
    text, context_start, context_end, is_rtl, offset, cursor_opt,
  )
}

///|
/// Return the path (outline) for the specified text.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getTextPath(char[],%20int,%20int,%20float,%20float,%20android.graphics.Path)>
pub fn[T : @AndroidGraphics.IsPath] TextPaint::get_text_path_array_char_int_int_float_float_path(
  self : TextPaint,
  text : @JniRuntime.JCharArray,
  index : Int32,
  count : Int32,
  x : Float,
  y : Float,
  path : T,
) -> Unit {
  self
  .as_paint()
  .get_text_path_array_char_int_int_float_float_path(
    text, index, count, x, y, path,
  )
}

///|
/// Return the path (outline) for the specified text.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getTextPath(java.lang.String,%20int,%20int,%20float,%20float,%20android.graphics.Path)>
pub fn[T : @AndroidGraphics.IsPath] TextPaint::get_text_path(
  self : TextPaint,
  text : String,
  start : Int32,
  end : Int32,
  x : Float,
  y : Float,
  path : T,
) -> Unit {
  self.as_paint().get_text_path(text, start, end, x, y, path)
}

///|
/// Retrieve the text boundary box and store to bounds.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getTextBounds(java.lang.String,%20int,%20int,%20android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] TextPaint::get_text_bounds(
  self : TextPaint,
  text : String,
  start : Int32,
  end : Int32,
  bounds : T,
) -> Unit {
  self.as_paint().get_text_bounds(text, start, end, bounds)
}

///|
/// Retrieve the text boundary box and store to bounds.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getTextBounds(java.lang.CharSequence,%20int,%20int,%20android.graphics.Rect)>
pub fn[T0 : @JavaLang.ToCharSequence, T3 : @AndroidGraphics.IsRect] TextPaint::get_text_bounds_char_sequence_int_int_rect(
  self : TextPaint,
  text : T0,
  start : Int32,
  end : Int32,
  bounds : T3,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_paint()
  .get_text_bounds_char_sequence_int_int_rect(text, start, end, bounds)
}

///|
/// Return in bounds (allocated by the caller) the smallest rectangle that encloses all of the characters, with an implied origin at (0,0).
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getTextBounds(char[],%20int,%20int,%20android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] TextPaint::get_text_bounds_array_char_int_int_rect(
  self : TextPaint,
  text : @JniRuntime.JCharArray,
  index : Int32,
  count : Int32,
  bounds : T,
) -> Unit {
  self
  .as_paint()
  .get_text_bounds_array_char_int_int_rect(text, index, count, bounds)
}

///|
/// Determine whether the typeface set on the paint has a glyph supporting the string.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#hasGlyph(java.lang.String)>
pub fn TextPaint::has_glyph(self : TextPaint, string : String) -> Bool {
  self.as_paint().has_glyph(string)
}

///|
/// Measure cursor position within a run of text.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getRunAdvance(char[],%20int,%20int,%20int,%20int,%20boolean,%20int)>
pub fn TextPaint::get_run_advance_array_char_int_int_int_int_bool_int(
  self : TextPaint,
  text : @JniRuntime.JCharArray,
  start : Int32,
  end : Int32,
  context_start : Int32,
  context_end : Int32,
  is_rtl : Bool,
  offset : Int32,
) -> Float {
  self
  .as_paint()
  .get_run_advance_array_char_int_int_int_int_bool_int(
    text, start, end, context_start, context_end, is_rtl, offset,
  )
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getRunAdvance(java.lang.CharSequence,%20int,%20int,%20int,%20int,%20boolean,%20int)>
pub fn[T : @JavaLang.ToCharSequence] TextPaint::get_run_advance(
  self : TextPaint,
  text : T,
  start : Int32,
  end : Int32,
  context_start : Int32,
  context_end : Int32,
  is_rtl : Bool,
  offset : Int32,
) -> Float {
  self
  .as_paint()
  .get_run_advance(text, start, end, context_start, context_end, is_rtl, offset)
}

///|
/// Measure the advance of each character within a run of text and also return the cursor position within the run.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getRunCharacterAdvance(char[],%20int,%20int,%20int,%20int,%20boolean,%20int,%20float[],%20int)>
pub fn TextPaint::get_run_character_advance_array_char_int_int_int_int_bool_int_array_float_int(
  self : TextPaint,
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
  self
  .as_paint()
  .get_run_character_advance_array_char_int_int_int_int_bool_int_array_float_int(
    text, start, end, context_start, context_end, is_rtl, offset, advances, advances_index,
  )
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getRunCharacterAdvance(java.lang.CharSequence,%20int,%20int,%20int,%20int,%20boolean,%20int,%20float[],%20int)>
pub fn[T : @JavaLang.ToCharSequence] TextPaint::get_run_character_advance(
  self : TextPaint,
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
  self
  .as_paint()
  .get_run_character_advance(
    text, start, end, context_start, context_end, is_rtl, offset, advances, advances_index,
  )
}

///|
/// Get the character offset within the string whose position is closest to the specified horizontal position.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getOffsetForAdvance(char[],%20int,%20int,%20int,%20int,%20boolean,%20float)>
pub fn TextPaint::get_offset_for_advance_array_char_int_int_int_int_bool_float(
  self : TextPaint,
  text : @JniRuntime.JCharArray,
  start : Int32,
  end : Int32,
  context_start : Int32,
  context_end : Int32,
  is_rtl : Bool,
  advance : Float,
) -> Int32 {
  self
  .as_paint()
  .get_offset_for_advance_array_char_int_int_int_int_bool_float(
    text, start, end, context_start, context_end, is_rtl, advance,
  )
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#getOffsetForAdvance(java.lang.CharSequence,%20int,%20int,%20int,%20int,%20boolean,%20float)>
pub fn[T : @JavaLang.ToCharSequence] TextPaint::get_offset_for_advance(
  self : TextPaint,
  text : T,
  start : Int32,
  end : Int32,
  context_start : Int32,
  context_end : Int32,
  is_rtl : Bool,
  advance : Float,
) -> Int32 {
  self
  .as_paint()
  .get_offset_for_advance(
    text, start, end, context_start, context_end, is_rtl, advance,
  )
}

///|
/// Returns true of the passed `Paint` will have the same effect on text measurement
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Paint#equalsForTextMeasurement(android.graphics.Paint)>
pub fn[T : @AndroidGraphics.IsPaint] TextPaint::equals_for_text_measurement(
  self : TextPaint,
  other : T,
) -> Bool raise @JniRuntime.JniError {
  self.as_paint().equals_for_text_measurement(other)
}
