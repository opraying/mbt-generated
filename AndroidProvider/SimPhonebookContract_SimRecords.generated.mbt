///|
/// Constants for the contact records on a SIM card.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/SimPhonebookContract.SimRecords>
/// java: android.provider.SimPhonebookContract$SimRecords
pub struct SimPhonebookContract_SimRecords(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SimPhonebookContract_SimRecords with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SimPhonebookContract_SimRecords with fn from_jobject(
  obj,
) {
  SimPhonebookContract_SimRecords(obj)
}

///|
pub impl @JniRuntime.JavaObject for SimPhonebookContract_SimRecords with fn static_class_name() {
  Some(b"android/provider/SimPhonebookContract$SimRecords")
}

///|
pub impl Eq for SimPhonebookContract_SimRecords with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SimPhonebookContract_SimRecords with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SimPhonebookContract_SimRecords with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SimPhonebookContract_SimRecords with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SimPhonebookContract_SimRecords with Eq::{equal, not_equal}

///|
pub extend SimPhonebookContract_SimRecords with Hash::{hash_combine, hash}

///|
pub extend SimPhonebookContract_SimRecords with Show::{output, to_string}

///|
pub impl @debug.Debug for SimPhonebookContract_SimRecords with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SimPhonebookContract_SimRecords",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SimPhonebookContract_SimRecords with @debug.Debug::{to_repr}

///|
pub(open) trait IsSimPhonebookContract_SimRecords {
  fn as_sim_phonebook_contract_sim_records(Self) -> SimPhonebookContract_SimRecords
}

///|
pub impl IsSimPhonebookContract_SimRecords for SimPhonebookContract_SimRecords with fn as_sim_phonebook_contract_sim_records(
  self,
) {
  self
}

///|
pub extend SimPhonebookContract_SimRecords with IsSimPhonebookContract_SimRecords::{
  as_sim_phonebook_contract_sim_records,
}

///|
pub impl @JavaLang.IsObject for SimPhonebookContract_SimRecords with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SimPhonebookContract_SimRecords with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/SimPhonebookContract.SimRecords#CONTENT_ITEM_TYPE>
pub const SimPhonebookContract_SimRecords_CONTENT_ITEM_TYPE : String = "vnd.android.cursor.item/sim-contact_v2"

///|
/// Docs: <https://developer.android.com/reference/android/provider/SimPhonebookContract.SimRecords#CONTENT_TYPE>
pub const SimPhonebookContract_SimRecords_CONTENT_TYPE : String = "vnd.android.cursor.dir/sim-contact_v2"

///|
/// Docs: <https://developer.android.com/reference/android/provider/SimPhonebookContract.SimRecords#ELEMENTARY_FILE_TYPE>
pub const SimPhonebookContract_SimRecords_ELEMENTARY_FILE_TYPE : String = "elementary_file_type"

///|
/// Docs: <https://developer.android.com/reference/android/provider/SimPhonebookContract.SimRecords#ERROR_NAME_UNSUPPORTED>
pub const SimPhonebookContract_SimRecords_ERROR_NAME_UNSUPPORTED : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/android/provider/SimPhonebookContract.SimRecords#NAME>
pub const SimPhonebookContract_SimRecords_NAME : String = "name"

///|
/// Docs: <https://developer.android.com/reference/android/provider/SimPhonebookContract.SimRecords#PHONE_NUMBER>
pub const SimPhonebookContract_SimRecords_PHONE_NUMBER : String = "phone_number"

///|
/// Docs: <https://developer.android.com/reference/android/provider/SimPhonebookContract.SimRecords#RECORD_NUMBER>
pub const SimPhonebookContract_SimRecords_RECORD_NUMBER : String = "record_number"

///|
/// Docs: <https://developer.android.com/reference/android/provider/SimPhonebookContract.SimRecords#SUBSCRIPTION_ID>
pub const SimPhonebookContract_SimRecords_SUBSCRIPTION_ID : String = "subscription_id"

///|
let m_sim_phonebook_contract_sim_records__get_content_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/SimPhonebookContract$SimRecords", b"getContentUri", b"(II)Landroid/net/Uri;",
  true,
)

///|
/// Returns the content Uri for the specified elementary file on the specified SIM.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/SimPhonebookContract.SimRecords#getContentUri(int,%20int)>
pub fn SimPhonebookContract_SimRecords::get_content_uri(
  subscription_id : Int32,
  ef_type : Int32,
) -> @AndroidNet.Uri raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_sim_phonebook_contract_sim_records__get_content_uri.borrow_args(
    2,
  )
  args.set_i32(0, subscription_id)
  args.set_i32(1, ef_type)
  let value = m_sim_phonebook_contract_sim_records__get_content_uri.invoke_static_obj(
    args,
  )
  m_sim_phonebook_contract_sim_records__get_content_uri.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidNet.Uri::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidNet.Uri::from_jobject(obj)
  }
}

///|
pub fn SimPhonebookContract_SimRecords::get_content_uri_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_sim_phonebook_contract_sim_records__get_encoded_name_length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/SimPhonebookContract$SimRecords", b"getEncodedNameLength", b"(Landroid/content/ContentResolver;Ljava/lang/String;)I",
  true,
)

///|
/// Returns the number of bytes required to encode the specified name when it is stored on the SIM.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/SimPhonebookContract.SimRecords#getEncodedNameLength(android.content.ContentResolver,%20java.lang.String)>
pub fn[T : @AndroidContent.IsContentResolver] SimPhonebookContract_SimRecords::get_encoded_name_length(
  resolver : T,
  name : String,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_sim_phonebook_contract_sim_records__get_encoded_name_length.borrow_args(
    2,
  )
  let held0 = resolver.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, name)
  let value = m_sim_phonebook_contract_sim_records__get_encoded_name_length.invoke_static_i32(
    args,
  )
  args.drop_locals()
  m_sim_phonebook_contract_sim_records__get_encoded_name_length.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
pub fn SimPhonebookContract_SimRecords::get_encoded_name_length_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_sim_phonebook_contract_sim_records__get_item_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/SimPhonebookContract$SimRecords", b"getItemUri", b"(III)Landroid/net/Uri;",
  true,
)

///|
/// Content Uri for the specific SIM record with the provided `#RECORD_NUMBER`.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/SimPhonebookContract.SimRecords#getItemUri(int,%20int,%20int)>
pub fn SimPhonebookContract_SimRecords::get_item_uri(
  subscription_id : Int32,
  ef_type : Int32,
  record_number : Int32,
) -> @AndroidNet.Uri raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_sim_phonebook_contract_sim_records__get_item_uri.borrow_args(3)
  args.set_i32(0, subscription_id)
  args.set_i32(1, ef_type)
  args.set_i32(2, record_number)
  let value = m_sim_phonebook_contract_sim_records__get_item_uri.invoke_static_obj(
    args,
  )
  m_sim_phonebook_contract_sim_records__get_item_uri.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidNet.Uri::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidNet.Uri::from_jobject(obj)
  }
}

///|
pub fn SimPhonebookContract_SimRecords::get_item_uri_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
pub fn[T : @JniRuntime.JavaObject] SimPhonebookContract_SimRecords::cast(
  obj : T,
) -> SimPhonebookContract_SimRecords? {
  @JniRuntime.cast(obj.as_jobject())
}
