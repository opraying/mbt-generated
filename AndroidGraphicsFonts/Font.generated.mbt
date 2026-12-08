///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/fonts/Font>
/// java: android.graphics.fonts.Font
pub struct Font(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Font with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Font with fn from_jobject(obj) {
  Font(obj)
}

///|
pub impl @JniRuntime.JavaObject for Font with fn static_class_name() {
  Some(b"android/graphics/fonts/Font")
}

///|
pub impl Eq for Font with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Font with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Font with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Font with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Font with Eq::{equal, not_equal}

///|
pub extend Font with Hash::{hash_combine, hash}

///|
pub extend Font with Show::{output, to_string}

///|
pub impl @debug.Debug for Font with fn to_repr(self) {
  @debug.Repr::opaque_("Font", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Font with @debug.Debug::{to_repr}

///|
pub(open) trait IsFont {
  fn as_font(Self) -> Font
}

///|
pub impl IsFont for Font with fn as_font(self) {
  self
}

///|
pub extend Font with IsFont::{as_font}

///|
pub impl @JavaLang.IsObject for Font with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Font with @JavaLang.IsObject::{as_object}

///|
let m_font__axes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/fonts/Font", b"getAxes", b"()[Landroid/graphics/fonts/FontVariationAxis;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/fonts/Font#getAxes()>
pub fn Font::axes(
  self : Font,
) -> @JniRuntime.JObjectArray[FontVariationAxis]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_font__axes.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn Font::axes_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_font__buffer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/fonts/Font", b"getBuffer", b"()Ljava/nio/ByteBuffer;", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/fonts/Font#getBuffer()>
pub fn Font::buffer(
  self : Font,
) -> @JavaNio.ByteBuffer raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_font__buffer.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaNio.ByteBuffer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaNio.ByteBuffer::from_jobject(obj)
  }
}

///|
pub fn Font::buffer_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_font__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/fonts/Font", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/fonts/Font#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Font::equals(
  self : Font,
  o : T?,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_font__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
pub fn Font::equals_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_font__file : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/fonts/Font", b"getFile", b"()Ljava/io/File;", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/fonts/Font#getFile()>
pub fn Font::file(self : Font) -> @JavaIo.File? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_font__file.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaIo.File::from_jobject(obj))
  }
}

///|
pub fn Font::file_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_font__get_glyph_bounds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/fonts/Font", b"getGlyphBounds", b"(ILandroid/graphics/Paint;Landroid/graphics/RectF;)F",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/fonts/Font#getGlyphBounds(int,%20android.graphics.Paint,%20android.graphics.RectF)>
pub fn[T1 : @AndroidGraphics.IsPaint, T2 : @AndroidGraphics.IsRectF] Font::get_glyph_bounds(
  self : Font,
  glyph_id : Int32,
  paint : T1,
  out_bounding_box : T2?,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_font__get_glyph_bounds.borrow_args(3)
  args.set_i32(0, glyph_id)
  let held1 = paint.as_paint().as_jobject()
  args.set_obj(1, held1)
  let held2 = match out_bounding_box {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_rect_f().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_font__get_glyph_bounds.invoke_f32(self.0, args)
  m_font__get_glyph_bounds.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
pub fn Font::get_glyph_bounds_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_font__get_metrics : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/fonts/Font", b"getMetrics", b"(Landroid/graphics/Paint;Landroid/graphics/Paint$FontMetrics;)V",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/fonts/Font#getMetrics(android.graphics.Paint,%20android.graphics.Paint.FontMetrics)>
pub fn[T0 : @AndroidGraphics.IsPaint, T1 : @AndroidGraphics.IsPaint_FontMetrics] Font::get_metrics(
  self : Font,
  paint : T0,
  out_metrics : T1?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let held1 = match out_metrics {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_paint_font_metrics().as_jobject()
  }
  m_font__get_metrics.invoke_void_obj_obj(
    self.0,
    paint.as_paint().as_jobject(),
    held1,
  )
}

///|
pub fn Font::get_metrics_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_font__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/fonts/Font", b"hashCode", b"()I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/fonts/Font#hashCode()>
pub fn Font::hash_code(self : Font) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_font__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn Font::hash_code_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_font__locale_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/fonts/Font", b"getLocaleList", b"()Landroid/os/LocaleList;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/fonts/Font#getLocaleList()>
pub fn Font::locale_list(
  self : Font,
) -> @AndroidOs.LocaleList raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_font__locale_list.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.LocaleList::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.LocaleList::from_jobject(obj)
  }
}

///|
pub fn Font::locale_list_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_font__source_identifier : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/fonts/Font", b"getSourceIdentifier", b"()I", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/fonts/Font#getSourceIdentifier()>
pub fn Font::source_identifier(self : Font) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_font__source_identifier.invoke_i32_0(self.0)
  value
}

///|
pub fn Font::source_identifier_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_font__style : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/fonts/Font", b"getStyle", b"()Landroid/graphics/fonts/FontStyle;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/fonts/Font#getStyle()>
pub fn Font::style(self : Font) -> FontStyle raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_font__style.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      FontStyle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => FontStyle::from_jobject(obj)
  }
}

///|
pub fn Font::style_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_font__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/fonts/Font", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/fonts/Font#toString()>
pub fn Font::to_string_(self : Font) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_font__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn Font::to_string__available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_font__ttc_index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/fonts/Font", b"getTtcIndex", b"()I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/fonts/Font#getTtcIndex()>
pub fn Font::ttc_index(self : Font) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_font__ttc_index.invoke_i32_0(self.0)
  value
}

///|
pub fn Font::ttc_index_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] Font::cast(obj : T) -> Font? {
  @JniRuntime.cast(obj.as_jobject())
}
