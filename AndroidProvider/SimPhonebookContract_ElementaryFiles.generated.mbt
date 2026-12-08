///|
/// Constants for metadata about the elementary files of the SIM cards in the phone.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/SimPhonebookContract.ElementaryFiles>
/// java: android.provider.SimPhonebookContract$ElementaryFiles
pub struct SimPhonebookContract_ElementaryFiles(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SimPhonebookContract_ElementaryFiles with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SimPhonebookContract_ElementaryFiles with fn from_jobject(
  obj,
) {
  SimPhonebookContract_ElementaryFiles(obj)
}

///|
pub impl @JniRuntime.JavaObject for SimPhonebookContract_ElementaryFiles with fn static_class_name() {
  Some(b"android/provider/SimPhonebookContract$ElementaryFiles")
}

///|
pub impl Eq for SimPhonebookContract_ElementaryFiles with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SimPhonebookContract_ElementaryFiles with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SimPhonebookContract_ElementaryFiles with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SimPhonebookContract_ElementaryFiles with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SimPhonebookContract_ElementaryFiles with Eq::{equal, not_equal}

///|
pub extend SimPhonebookContract_ElementaryFiles with Hash::{hash_combine, hash}

///|
pub extend SimPhonebookContract_ElementaryFiles with Show::{output, to_string}

///|
pub impl @debug.Debug for SimPhonebookContract_ElementaryFiles with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "SimPhonebookContract_ElementaryFiles",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SimPhonebookContract_ElementaryFiles with @debug.Debug::{to_repr}

///|
pub(open) trait IsSimPhonebookContract_ElementaryFiles {
  fn as_sim_phonebook_contract_elementary_files(Self) -> SimPhonebookContract_ElementaryFiles
}

///|
pub impl IsSimPhonebookContract_ElementaryFiles for SimPhonebookContract_ElementaryFiles with fn as_sim_phonebook_contract_elementary_files(
  self,
) {
  self
}

///|
pub extend SimPhonebookContract_ElementaryFiles with IsSimPhonebookContract_ElementaryFiles::{
  as_sim_phonebook_contract_elementary_files,
}

///|
pub impl @JavaLang.IsObject for SimPhonebookContract_ElementaryFiles with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SimPhonebookContract_ElementaryFiles with @JavaLang.IsObject::{
  as_object,
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/SimPhonebookContract.ElementaryFiles#CONTENT_ITEM_TYPE>
pub const SimPhonebookContract_ElementaryFiles_CONTENT_ITEM_TYPE : String = "vnd.android.cursor.item/sim-elementary-file"

///|
/// Docs: <https://developer.android.com/reference/android/provider/SimPhonebookContract.ElementaryFiles#CONTENT_TYPE>
pub const SimPhonebookContract_ElementaryFiles_CONTENT_TYPE : String = "vnd.android.cursor.dir/sim-elementary-file"

///|
let f_sim_phonebook_contract_elementary_files__content_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/SimPhonebookContract$ElementaryFiles", b"CONTENT_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/SimPhonebookContract.ElementaryFiles#CONTENT_URI>
pub fn SimPhonebookContract_ElementaryFiles::get_content_uri() -> @AndroidNet.Uri raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  match
    f_sim_phonebook_contract_elementary_files__content_uri.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidNet.Uri::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidNet.Uri::from_jobject(obj)
  }
}

///|
pub fn SimPhonebookContract_ElementaryFiles::content_uri_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/SimPhonebookContract.ElementaryFiles#EF_ADN>
pub const SimPhonebookContract_ElementaryFiles_EF_ADN : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/provider/SimPhonebookContract.ElementaryFiles#EF_FDN>
pub const SimPhonebookContract_ElementaryFiles_EF_FDN : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/provider/SimPhonebookContract.ElementaryFiles#EF_SDN>
pub const SimPhonebookContract_ElementaryFiles_EF_SDN : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/provider/SimPhonebookContract.ElementaryFiles#EF_TYPE>
pub const SimPhonebookContract_ElementaryFiles_EF_TYPE : String = "ef_type"

///|
/// Docs: <https://developer.android.com/reference/android/provider/SimPhonebookContract.ElementaryFiles#EF_UNKNOWN>
pub const SimPhonebookContract_ElementaryFiles_EF_UNKNOWN : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/provider/SimPhonebookContract.ElementaryFiles#MAX_RECORDS>
pub const SimPhonebookContract_ElementaryFiles_MAX_RECORDS : String = "max_records"

///|
/// Docs: <https://developer.android.com/reference/android/provider/SimPhonebookContract.ElementaryFiles#NAME_MAX_LENGTH>
pub const SimPhonebookContract_ElementaryFiles_NAME_MAX_LENGTH : String = "name_max_length"

///|
/// Docs: <https://developer.android.com/reference/android/provider/SimPhonebookContract.ElementaryFiles#PHONE_NUMBER_MAX_LENGTH>
pub const SimPhonebookContract_ElementaryFiles_PHONE_NUMBER_MAX_LENGTH : String = "phone_number_max_length"

///|
/// Docs: <https://developer.android.com/reference/android/provider/SimPhonebookContract.ElementaryFiles#RECORD_COUNT>
pub const SimPhonebookContract_ElementaryFiles_RECORD_COUNT : String = "record_count"

///|
/// Docs: <https://developer.android.com/reference/android/provider/SimPhonebookContract.ElementaryFiles#SLOT_INDEX>
pub const SimPhonebookContract_ElementaryFiles_SLOT_INDEX : String = "slot_index"

///|
/// Docs: <https://developer.android.com/reference/android/provider/SimPhonebookContract.ElementaryFiles#SUBSCRIPTION_ID>
pub const SimPhonebookContract_ElementaryFiles_SUBSCRIPTION_ID : String = "subscription_id"

///|
let m_sim_phonebook_contract_elementary_files__get_item_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/SimPhonebookContract$ElementaryFiles", b"getItemUri", b"(II)Landroid/net/Uri;",
  true,
)

///|
/// Returns a content uri for a specific elementary file.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/SimPhonebookContract.ElementaryFiles#getItemUri(int,%20int)>
pub fn SimPhonebookContract_ElementaryFiles::get_item_uri(
  subscription_id : Int32,
  ef_type : Int32,
) -> @AndroidNet.Uri raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_sim_phonebook_contract_elementary_files__get_item_uri.borrow_args(
    2,
  )
  args.set_i32(0, subscription_id)
  args.set_i32(1, ef_type)
  let value = m_sim_phonebook_contract_elementary_files__get_item_uri.invoke_static_obj(
    args,
  )
  m_sim_phonebook_contract_elementary_files__get_item_uri.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidNet.Uri::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidNet.Uri::from_jobject(obj)
  }
}

///|
pub fn SimPhonebookContract_ElementaryFiles::get_item_uri_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
pub fn[T : @JniRuntime.JavaObject] SimPhonebookContract_ElementaryFiles::cast(
  obj : T,
) -> SimPhonebookContract_ElementaryFiles? {
  @JniRuntime.cast(obj.as_jobject())
}
