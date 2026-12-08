///|
/// Defines the constants used in a response from a Font Provider.
/// Docs: <https://developer.android.com/reference/android/provider/FontsContract.Columns>
/// java: android.provider.FontsContract$Columns
pub struct FontsContract_Columns(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FontsContract_Columns with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FontsContract_Columns with fn from_jobject(
  obj,
) {
  FontsContract_Columns(obj)
}

///|
pub impl @JniRuntime.JavaObject for FontsContract_Columns with fn static_class_name() {
  Some(b"android/provider/FontsContract$Columns")
}

///|
pub impl Eq for FontsContract_Columns with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FontsContract_Columns with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FontsContract_Columns with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FontsContract_Columns with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FontsContract_Columns with Eq::{equal, not_equal}

///|
pub extend FontsContract_Columns with Hash::{hash_combine, hash}

///|
pub extend FontsContract_Columns with Show::{output, to_string}

///|
pub impl @debug.Debug for FontsContract_Columns with fn to_repr(self) {
  @debug.Repr::opaque_(
    "FontsContract_Columns",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend FontsContract_Columns with @debug.Debug::{to_repr}

///|
pub(open) trait IsFontsContract_Columns {
  fn as_fonts_contract_columns(Self) -> FontsContract_Columns
}

///|
pub impl IsFontsContract_Columns for FontsContract_Columns with fn as_fonts_contract_columns(
  self,
) {
  self
}

///|
pub extend FontsContract_Columns with IsFontsContract_Columns::{
  as_fonts_contract_columns,
}

///|
pub impl IsBaseColumns for FontsContract_Columns with fn as_base_columns(self) {
  BaseColumns::from_jobject(self.0)
}

///|
pub extend FontsContract_Columns with IsBaseColumns::{as_base_columns}

///|
pub impl @JavaLang.IsObject for FontsContract_Columns with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FontsContract_Columns with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/FontsContract.Columns#FILE_ID>
pub const FontsContract_Columns_FILE_ID : String = "file_id"

///|
/// Docs: <https://developer.android.com/reference/android/provider/FontsContract.Columns#ITALIC>
pub const FontsContract_Columns_ITALIC : String = "font_italic"

///|
/// Docs: <https://developer.android.com/reference/android/provider/FontsContract.Columns#RESULT_CODE>
pub const FontsContract_Columns_RESULT_CODE : String = "result_code"

///|
/// Docs: <https://developer.android.com/reference/android/provider/FontsContract.Columns#RESULT_CODE_FONT_NOT_FOUND>
pub const FontsContract_Columns_RESULT_CODE_FONT_NOT_FOUND : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/provider/FontsContract.Columns#RESULT_CODE_FONT_UNAVAILABLE>
pub const FontsContract_Columns_RESULT_CODE_FONT_UNAVAILABLE : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/provider/FontsContract.Columns#RESULT_CODE_MALFORMED_QUERY>
pub const FontsContract_Columns_RESULT_CODE_MALFORMED_QUERY : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/provider/FontsContract.Columns#RESULT_CODE_OK>
pub const FontsContract_Columns_RESULT_CODE_OK : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/provider/FontsContract.Columns#TTC_INDEX>
pub const FontsContract_Columns_TTC_INDEX : String = "font_ttc_index"

///|
/// Docs: <https://developer.android.com/reference/android/provider/FontsContract.Columns#VARIATION_SETTINGS>
pub const FontsContract_Columns_VARIATION_SETTINGS : String = "font_variation_settings"

///|
/// Docs: <https://developer.android.com/reference/android/provider/FontsContract.Columns#WEIGHT>
pub const FontsContract_Columns_WEIGHT : String = "font_weight"

///|
pub fn[T : @JniRuntime.JavaObject] FontsContract_Columns::cast(
  obj : T,
) -> FontsContract_Columns? {
  @JniRuntime.cast(obj.as_jobject())
}
