///|
/// Object represent a font entry in the family returned from `#fetchFonts`.
/// Docs: <https://developer.android.com/reference/android/provider/FontsContract.FontInfo>
/// java: android.provider.FontsContract$FontInfo
pub struct FontsContract_FontInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FontsContract_FontInfo with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FontsContract_FontInfo with fn from_jobject(
  obj,
) {
  FontsContract_FontInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for FontsContract_FontInfo with fn static_class_name() {
  Some(b"android/provider/FontsContract$FontInfo")
}

///|
pub impl Eq for FontsContract_FontInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FontsContract_FontInfo with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FontsContract_FontInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FontsContract_FontInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FontsContract_FontInfo with Eq::{equal, not_equal}

///|
pub extend FontsContract_FontInfo with Hash::{hash_combine, hash}

///|
pub extend FontsContract_FontInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for FontsContract_FontInfo with fn to_repr(self) {
  @debug.Repr::opaque_(
    "FontsContract_FontInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend FontsContract_FontInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsFontsContract_FontInfo {
  fn as_fonts_contract_font_info(Self) -> FontsContract_FontInfo
}

///|
pub impl IsFontsContract_FontInfo for FontsContract_FontInfo with fn as_fonts_contract_font_info(
  self,
) {
  self
}

///|
pub extend FontsContract_FontInfo with IsFontsContract_FontInfo::{
  as_fonts_contract_font_info,
}

///|
pub impl @JavaLang.IsObject for FontsContract_FontInfo with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FontsContract_FontInfo with @JavaLang.IsObject::{as_object}

///|
let m_fonts_contract_font_info__axes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/FontsContract$FontInfo", b"getAxes", b"()[Landroid/graphics/fonts/FontVariationAxis;",
  false,
)

///|
/// Returns the list of axes associated to this font.
/// Docs: <https://developer.android.com/reference/android/provider/FontsContract.FontInfo#getAxes()>
pub fn FontsContract_FontInfo::axes(
  self : FontsContract_FontInfo,
) -> @JniRuntime.JObjectArray[@AndroidGraphicsFonts.FontVariationAxis]? {
  let value = m_fonts_contract_font_info__axes.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_fonts_contract_font_info__is_italic : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/FontsContract$FontInfo", b"isItalic", b"()Z", false,
)

///|
/// Returns whether this font is italic.
/// Docs: <https://developer.android.com/reference/android/provider/FontsContract.FontInfo#isItalic()>
pub fn FontsContract_FontInfo::is_italic(self : FontsContract_FontInfo) -> Bool {
  let value = m_fonts_contract_font_info__is_italic.invoke_bool_0(self.0)
  value
}

///|
let m_fonts_contract_font_info__result_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/FontsContract$FontInfo", b"getResultCode", b"()I", false,
)

///|
/// Returns result code.
/// Docs: <https://developer.android.com/reference/android/provider/FontsContract.FontInfo#getResultCode()>
pub fn FontsContract_FontInfo::result_code(
  self : FontsContract_FontInfo,
) -> Int32 {
  let value = m_fonts_contract_font_info__result_code.invoke_i32_0(self.0)
  value
}

///|
let m_fonts_contract_font_info__ttc_index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/FontsContract$FontInfo", b"getTtcIndex", b"()I", false,
)

///|
/// Returns the index to be used to access this font when accessing a TTC file.
/// Docs: <https://developer.android.com/reference/android/provider/FontsContract.FontInfo#getTtcIndex()>
pub fn FontsContract_FontInfo::ttc_index(
  self : FontsContract_FontInfo,
) -> Int32 {
  let value = m_fonts_contract_font_info__ttc_index.invoke_i32_0(self.0)
  value
}

///|
let m_fonts_contract_font_info__uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/FontsContract$FontInfo", b"getUri", b"()Landroid/net/Uri;",
  false,
)

///|
/// Returns a URI associated to this record.
/// Docs: <https://developer.android.com/reference/android/provider/FontsContract.FontInfo#getUri()>
pub fn FontsContract_FontInfo::uri(
  self : FontsContract_FontInfo,
) -> @AndroidNet.Uri {
  let value = m_fonts_contract_font_info__uri.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidNet.Uri::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidNet.Uri::from_jobject(obj)
  }
}

///|
let m_fonts_contract_font_info__weight : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/FontsContract$FontInfo", b"getWeight", b"()I", false,
)

///|
/// Returns the weight value for this font.
/// Docs: <https://developer.android.com/reference/android/provider/FontsContract.FontInfo#getWeight()>
pub fn FontsContract_FontInfo::weight(self : FontsContract_FontInfo) -> Int32 {
  let value = m_fonts_contract_font_info__weight.invoke_i32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] FontsContract_FontInfo::cast(
  obj : T,
) -> FontsContract_FontInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
