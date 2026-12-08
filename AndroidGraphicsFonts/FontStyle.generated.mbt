///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/fonts/FontStyle>
/// java: android.graphics.fonts.FontStyle
pub struct FontStyle(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FontStyle with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FontStyle with fn from_jobject(obj) {
  FontStyle(obj)
}

///|
pub impl @JniRuntime.JavaObject for FontStyle with fn static_class_name() {
  Some(b"android/graphics/fonts/FontStyle")
}

///|
pub impl Eq for FontStyle with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FontStyle with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FontStyle with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FontStyle with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FontStyle with Eq::{equal, not_equal}

///|
pub extend FontStyle with Hash::{hash_combine, hash}

///|
pub extend FontStyle with Show::{output, to_string}

///|
pub impl @debug.Debug for FontStyle with fn to_repr(self) {
  @debug.Repr::opaque_("FontStyle", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend FontStyle with @debug.Debug::{to_repr}

///|
pub(open) trait IsFontStyle {
  fn as_font_style(Self) -> FontStyle
}

///|
pub impl IsFontStyle for FontStyle with fn as_font_style(self) {
  self
}

///|
pub extend FontStyle with IsFontStyle::{as_font_style}

///|
pub impl @JavaLang.IsObject for FontStyle with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FontStyle with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/fonts/FontStyle#FONT_SLANT_ITALIC>
pub const FontStyle_FONT_SLANT_ITALIC : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/graphics/fonts/FontStyle#FONT_SLANT_UPRIGHT>
pub const FontStyle_FONT_SLANT_UPRIGHT : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/graphics/fonts/FontStyle#FONT_WEIGHT_BLACK>
pub const FontStyle_FONT_WEIGHT_BLACK : Int32 = 900

///|
/// Docs: <https://developer.android.com/reference/android/graphics/fonts/FontStyle#FONT_WEIGHT_BOLD>
pub const FontStyle_FONT_WEIGHT_BOLD : Int32 = 700

///|
/// Docs: <https://developer.android.com/reference/android/graphics/fonts/FontStyle#FONT_WEIGHT_EXTRA_BOLD>
pub const FontStyle_FONT_WEIGHT_EXTRA_BOLD : Int32 = 800

///|
/// Docs: <https://developer.android.com/reference/android/graphics/fonts/FontStyle#FONT_WEIGHT_EXTRA_LIGHT>
pub const FontStyle_FONT_WEIGHT_EXTRA_LIGHT : Int32 = 200

///|
/// Docs: <https://developer.android.com/reference/android/graphics/fonts/FontStyle#FONT_WEIGHT_LIGHT>
pub const FontStyle_FONT_WEIGHT_LIGHT : Int32 = 300

///|
/// Docs: <https://developer.android.com/reference/android/graphics/fonts/FontStyle#FONT_WEIGHT_MAX>
pub const FontStyle_FONT_WEIGHT_MAX : Int32 = 1000

///|
/// Docs: <https://developer.android.com/reference/android/graphics/fonts/FontStyle#FONT_WEIGHT_MEDIUM>
pub const FontStyle_FONT_WEIGHT_MEDIUM : Int32 = 500

///|
/// Docs: <https://developer.android.com/reference/android/graphics/fonts/FontStyle#FONT_WEIGHT_MIN>
pub const FontStyle_FONT_WEIGHT_MIN : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/graphics/fonts/FontStyle#FONT_WEIGHT_NORMAL>
pub const FontStyle_FONT_WEIGHT_NORMAL : Int32 = 400

///|
/// Docs: <https://developer.android.com/reference/android/graphics/fonts/FontStyle#FONT_WEIGHT_SEMI_BOLD>
pub const FontStyle_FONT_WEIGHT_SEMI_BOLD : Int32 = 600

///|
/// Docs: <https://developer.android.com/reference/android/graphics/fonts/FontStyle#FONT_WEIGHT_THIN>
pub const FontStyle_FONT_WEIGHT_THIN : Int32 = 100

///|
/// Docs: <https://developer.android.com/reference/android/graphics/fonts/FontStyle#FONT_WEIGHT_UNSPECIFIED>
pub const FontStyle_FONT_WEIGHT_UNSPECIFIED : Int32 = -1

///|
let m_font_style__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/fonts/FontStyle", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/fonts/FontStyle#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] FontStyle::equals(
  self : FontStyle,
  o : T?,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_font_style__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
pub fn FontStyle::equals_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_font_style__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/fonts/FontStyle", b"hashCode", b"()I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/fonts/FontStyle#hashCode()>
pub fn FontStyle::hash_code(
  self : FontStyle,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_font_style__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn FontStyle::hash_code_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_font_style__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/fonts/FontStyle", b"<init>", b"()V", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/fonts/FontStyle#FontStyle()>
pub fn FontStyle::new() -> FontStyle raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let made = m_font_style__new.invoke_new_0()
  match made {
    Some(obj) => FontStyle::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      FontStyle::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn FontStyle::new_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_font_style__new_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/fonts/FontStyle", b"<init>", b"(II)V", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/fonts/FontStyle#FontStyle(int,%20int)>
pub fn FontStyle::new_int_int(
  weight : Int32,
  slant : Int32,
) -> FontStyle raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_font_style__new_int_int.borrow_args(2)
  args.set_i32(0, weight)
  args.set_i32(1, slant)
  let made = m_font_style__new_int_int.invoke_new(args)
  m_font_style__new_int_int.release_args()
  match made {
    Some(obj) => FontStyle::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      FontStyle::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn FontStyle::new_int_int_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_font_style__slant : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/fonts/FontStyle", b"getSlant", b"()I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/fonts/FontStyle#getSlant()>
pub fn FontStyle::slant(self : FontStyle) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_font_style__slant.invoke_i32_0(self.0)
  value
}

///|
pub fn FontStyle::slant_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_font_style__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/fonts/FontStyle", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/fonts/FontStyle#toString()>
pub fn FontStyle::to_string_(
  self : FontStyle,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_font_style__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn FontStyle::to_string__available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_font_style__weight : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/fonts/FontStyle", b"getWeight", b"()I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/fonts/FontStyle#getWeight()>
pub fn FontStyle::weight(self : FontStyle) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_font_style__weight.invoke_i32_0(self.0)
  value
}

///|
pub fn FontStyle::weight_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] FontStyle::cast(obj : T) -> FontStyle? {
  @JniRuntime.cast(obj.as_jobject())
}
