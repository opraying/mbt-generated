///|
/// Docs: <https://developer.android.com/reference/android/provider/SyncStateContract.Columns>
/// java: android.provider.SyncStateContract$Columns
pub struct SyncStateContract_Columns(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SyncStateContract_Columns with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SyncStateContract_Columns with fn from_jobject(
  obj,
) {
  SyncStateContract_Columns(obj)
}

///|
pub impl @JniRuntime.JavaObject for SyncStateContract_Columns with fn static_class_name() {
  Some(b"android/provider/SyncStateContract$Columns")
}

///|
pub impl Eq for SyncStateContract_Columns with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SyncStateContract_Columns with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SyncStateContract_Columns with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SyncStateContract_Columns with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SyncStateContract_Columns with Eq::{equal, not_equal}

///|
pub extend SyncStateContract_Columns with Hash::{hash_combine, hash}

///|
pub extend SyncStateContract_Columns with Show::{output, to_string}

///|
pub impl @debug.Debug for SyncStateContract_Columns with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SyncStateContract_Columns",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SyncStateContract_Columns with @debug.Debug::{to_repr}

///|
pub(open) trait IsSyncStateContract_Columns {
  fn as_sync_state_contract_columns(Self) -> SyncStateContract_Columns
}

///|
pub impl IsSyncStateContract_Columns for SyncStateContract_Columns with fn as_sync_state_contract_columns(
  self,
) {
  self
}

///|
pub extend SyncStateContract_Columns with IsSyncStateContract_Columns::{
  as_sync_state_contract_columns,
}

///|
pub impl IsBaseColumns for SyncStateContract_Columns with fn as_base_columns(
  self,
) {
  BaseColumns::from_jobject(self.0)
}

///|
pub extend SyncStateContract_Columns with IsBaseColumns::{as_base_columns}

///|
pub impl @JavaLang.IsObject for SyncStateContract_Columns with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SyncStateContract_Columns with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/SyncStateContract.Columns#ACCOUNT_NAME>
pub const SyncStateContract_Columns_ACCOUNT_NAME : String = "account_name"

///|
/// Docs: <https://developer.android.com/reference/android/provider/SyncStateContract.Columns#ACCOUNT_TYPE>
pub const SyncStateContract_Columns_ACCOUNT_TYPE : String = "account_type"

///|
/// Docs: <https://developer.android.com/reference/android/provider/SyncStateContract.Columns#DATA>
pub const SyncStateContract_Columns_DATA : String = "data"

///|
pub fn[T : @JniRuntime.JavaObject] SyncStateContract_Columns::cast(
  obj : T,
) -> SyncStateContract_Columns? {
  @JniRuntime.cast(obj.as_jobject())
}
