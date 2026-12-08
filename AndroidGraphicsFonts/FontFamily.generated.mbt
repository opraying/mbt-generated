///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/fonts/FontFamily>
/// java: android.graphics.fonts.FontFamily
pub struct FontFamily(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FontFamily with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FontFamily with fn from_jobject(obj) {
  FontFamily(obj)
}

///|
pub impl @JniRuntime.JavaObject for FontFamily with fn static_class_name() {
  Some(b"android/graphics/fonts/FontFamily")
}

///|
pub impl Eq for FontFamily with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FontFamily with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FontFamily with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FontFamily with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FontFamily with Eq::{equal, not_equal}

///|
pub extend FontFamily with Hash::{hash_combine, hash}

///|
pub extend FontFamily with Show::{output, to_string}

///|
pub impl @debug.Debug for FontFamily with fn to_repr(self) {
  @debug.Repr::opaque_("FontFamily", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend FontFamily with @debug.Debug::{to_repr}

///|
pub(open) trait IsFontFamily {
  fn as_font_family(Self) -> FontFamily
}

///|
pub impl IsFontFamily for FontFamily with fn as_font_family(self) {
  self
}

///|
pub extend FontFamily with IsFontFamily::{as_font_family}

///|
pub impl @JavaLang.IsObject for FontFamily with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FontFamily with @JavaLang.IsObject::{as_object}

///|
let m_font_family__get_font : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/fonts/FontFamily", b"getFont", b"(I)Landroid/graphics/fonts/Font;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/fonts/FontFamily#getFont(int)>
pub fn FontFamily::get_font(
  self : FontFamily,
  index : Int32,
) -> Font raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_font_family__get_font.invoke_obj_i32(self.0, index)
  match value {
    None => {
      @JniRuntime.abort_null()
      Font::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Font::from_jobject(obj)
  }
}

///|
pub fn FontFamily::get_font_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_font_family__size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/fonts/FontFamily", b"getSize", b"()I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/fonts/FontFamily#getSize()>
pub fn FontFamily::size(self : FontFamily) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_font_family__size.invoke_i32_0(self.0)
  value
}

///|
pub fn FontFamily::size_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] FontFamily::cast(obj : T) -> FontFamily? {
  @JniRuntime.cast(obj.as_jobject())
}
