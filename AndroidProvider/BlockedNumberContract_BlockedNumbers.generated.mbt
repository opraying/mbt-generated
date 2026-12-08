///|
/// Constants to interact with the blocked numbers list.
/// Docs: <https://developer.android.com/reference/android/provider/BlockedNumberContract.BlockedNumbers>
/// java: android.provider.BlockedNumberContract$BlockedNumbers
pub struct BlockedNumberContract_BlockedNumbers(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BlockedNumberContract_BlockedNumbers with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BlockedNumberContract_BlockedNumbers with fn from_jobject(
  obj,
) {
  BlockedNumberContract_BlockedNumbers(obj)
}

///|
pub impl @JniRuntime.JavaObject for BlockedNumberContract_BlockedNumbers with fn static_class_name() {
  Some(b"android/provider/BlockedNumberContract$BlockedNumbers")
}

///|
pub impl Eq for BlockedNumberContract_BlockedNumbers with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BlockedNumberContract_BlockedNumbers with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BlockedNumberContract_BlockedNumbers with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BlockedNumberContract_BlockedNumbers with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BlockedNumberContract_BlockedNumbers with Eq::{equal, not_equal}

///|
pub extend BlockedNumberContract_BlockedNumbers with Hash::{hash_combine, hash}

///|
pub extend BlockedNumberContract_BlockedNumbers with Show::{output, to_string}

///|
pub impl @debug.Debug for BlockedNumberContract_BlockedNumbers with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "BlockedNumberContract_BlockedNumbers",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BlockedNumberContract_BlockedNumbers with @debug.Debug::{to_repr}

///|
pub(open) trait IsBlockedNumberContract_BlockedNumbers {
  fn as_blocked_number_contract_blocked_numbers(Self) -> BlockedNumberContract_BlockedNumbers
}

///|
pub impl IsBlockedNumberContract_BlockedNumbers for BlockedNumberContract_BlockedNumbers with fn as_blocked_number_contract_blocked_numbers(
  self,
) {
  self
}

///|
pub extend BlockedNumberContract_BlockedNumbers with IsBlockedNumberContract_BlockedNumbers::{
  as_blocked_number_contract_blocked_numbers,
}

///|
pub impl @JavaLang.IsObject for BlockedNumberContract_BlockedNumbers with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BlockedNumberContract_BlockedNumbers with @JavaLang.IsObject::{
  as_object,
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/BlockedNumberContract.BlockedNumbers#COLUMN_E164_NUMBER>
pub const BlockedNumberContract_BlockedNumbers_COLUMN_E164_NUMBER : String = "e164_number"

///|
/// Docs: <https://developer.android.com/reference/android/provider/BlockedNumberContract.BlockedNumbers#COLUMN_ID>
pub const BlockedNumberContract_BlockedNumbers_COLUMN_ID : String = "_id"

///|
/// Docs: <https://developer.android.com/reference/android/provider/BlockedNumberContract.BlockedNumbers#COLUMN_ORIGINAL_NUMBER>
pub const BlockedNumberContract_BlockedNumbers_COLUMN_ORIGINAL_NUMBER : String = "original_number"

///|
/// Docs: <https://developer.android.com/reference/android/provider/BlockedNumberContract.BlockedNumbers#CONTENT_ITEM_TYPE>
pub const BlockedNumberContract_BlockedNumbers_CONTENT_ITEM_TYPE : String = "vnd.android.cursor.item/blocked_number"

///|
/// Docs: <https://developer.android.com/reference/android/provider/BlockedNumberContract.BlockedNumbers#CONTENT_TYPE>
pub const BlockedNumberContract_BlockedNumbers_CONTENT_TYPE : String = "vnd.android.cursor.dir/blocked_number"

///|
let f_blocked_number_contract_blocked_numbers__content_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/BlockedNumberContract$BlockedNumbers", b"CONTENT_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/BlockedNumberContract.BlockedNumbers#CONTENT_URI>
pub fn BlockedNumberContract_BlockedNumbers::get_content_uri() -> @AndroidNet.Uri? {
  match
    f_blocked_number_contract_blocked_numbers__content_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] BlockedNumberContract_BlockedNumbers::cast(
  obj : T,
) -> BlockedNumberContract_BlockedNumbers? {
  @JniRuntime.cast(obj.as_jobject())
}
