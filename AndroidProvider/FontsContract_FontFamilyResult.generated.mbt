///|
/// Object returned from `#fetchFonts`.
/// Docs: <https://developer.android.com/reference/android/provider/FontsContract.FontFamilyResult>
/// java: android.provider.FontsContract$FontFamilyResult
pub struct FontsContract_FontFamilyResult(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FontsContract_FontFamilyResult with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FontsContract_FontFamilyResult with fn from_jobject(
  obj,
) {
  FontsContract_FontFamilyResult(obj)
}

///|
pub impl @JniRuntime.JavaObject for FontsContract_FontFamilyResult with fn static_class_name() {
  Some(b"android/provider/FontsContract$FontFamilyResult")
}

///|
pub impl Eq for FontsContract_FontFamilyResult with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FontsContract_FontFamilyResult with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FontsContract_FontFamilyResult with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FontsContract_FontFamilyResult with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FontsContract_FontFamilyResult with Eq::{equal, not_equal}

///|
pub extend FontsContract_FontFamilyResult with Hash::{hash_combine, hash}

///|
pub extend FontsContract_FontFamilyResult with Show::{output, to_string}

///|
pub impl @debug.Debug for FontsContract_FontFamilyResult with fn to_repr(self) {
  @debug.Repr::opaque_(
    "FontsContract_FontFamilyResult",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend FontsContract_FontFamilyResult with @debug.Debug::{to_repr}

///|
pub(open) trait IsFontsContract_FontFamilyResult {
  fn as_fonts_contract_font_family_result(Self) -> FontsContract_FontFamilyResult
}

///|
pub impl IsFontsContract_FontFamilyResult for FontsContract_FontFamilyResult with fn as_fonts_contract_font_family_result(
  self,
) {
  self
}

///|
pub extend FontsContract_FontFamilyResult with IsFontsContract_FontFamilyResult::{
  as_fonts_contract_font_family_result,
}

///|
pub impl @JavaLang.IsObject for FontsContract_FontFamilyResult with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FontsContract_FontFamilyResult with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/FontsContract.FontFamilyResult#STATUS_OK>
pub const FontsContract_FontFamilyResult_STATUS_OK : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/provider/FontsContract.FontFamilyResult#STATUS_REJECTED>
pub const FontsContract_FontFamilyResult_STATUS_REJECTED : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/provider/FontsContract.FontFamilyResult#STATUS_UNEXPECTED_DATA_PROVIDED>
pub const FontsContract_FontFamilyResult_STATUS_UNEXPECTED_DATA_PROVIDED : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/provider/FontsContract.FontFamilyResult#STATUS_WRONG_CERTIFICATES>
pub const FontsContract_FontFamilyResult_STATUS_WRONG_CERTIFICATES : Int32 = 1

///|
let m_fonts_contract_font_family_result__fonts : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/FontsContract$FontFamilyResult", b"getFonts", b"()[Landroid/provider/FontsContract$FontInfo;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/FontsContract.FontFamilyResult#getFonts()>
pub fn FontsContract_FontFamilyResult::fonts(
  self : FontsContract_FontFamilyResult,
) -> @JniRuntime.JObjectArray[FontsContract_FontInfo] {
  let value = m_fonts_contract_font_family_result__fonts.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObjectArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObjectArray::from_jobject(obj)
  }
}

///|
let m_fonts_contract_font_family_result__status_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/FontsContract$FontFamilyResult", b"getStatusCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/FontsContract.FontFamilyResult#getStatusCode()>
pub fn FontsContract_FontFamilyResult::status_code(
  self : FontsContract_FontFamilyResult,
) -> Int32 {
  let value = m_fonts_contract_font_family_result__status_code.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] FontsContract_FontFamilyResult::cast(
  obj : T,
) -> FontsContract_FontFamilyResult? {
  @JniRuntime.cast(obj.as_jobject())
}
