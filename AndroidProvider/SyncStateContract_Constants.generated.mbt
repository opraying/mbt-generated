///|
/// Docs: <https://developer.android.com/reference/android/provider/SyncStateContract.Constants>
/// java: android.provider.SyncStateContract$Constants
pub struct SyncStateContract_Constants(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SyncStateContract_Constants with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SyncStateContract_Constants with fn from_jobject(
  obj,
) {
  SyncStateContract_Constants(obj)
}

///|
pub impl @JniRuntime.JavaObject for SyncStateContract_Constants with fn static_class_name() {
  Some(b"android/provider/SyncStateContract$Constants")
}

///|
pub impl Eq for SyncStateContract_Constants with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SyncStateContract_Constants with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SyncStateContract_Constants with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SyncStateContract_Constants with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SyncStateContract_Constants with Eq::{equal, not_equal}

///|
pub extend SyncStateContract_Constants with Hash::{hash_combine, hash}

///|
pub extend SyncStateContract_Constants with Show::{output, to_string}

///|
pub impl @debug.Debug for SyncStateContract_Constants with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SyncStateContract_Constants",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SyncStateContract_Constants with @debug.Debug::{to_repr}

///|
pub(open) trait IsSyncStateContract_Constants {
  fn as_sync_state_contract_constants(Self) -> SyncStateContract_Constants
}

///|
pub impl IsSyncStateContract_Constants for SyncStateContract_Constants with fn as_sync_state_contract_constants(
  self,
) {
  self
}

///|
pub extend SyncStateContract_Constants with IsSyncStateContract_Constants::{
  as_sync_state_contract_constants,
}

///|
pub impl IsBaseColumns for SyncStateContract_Constants with fn as_base_columns(
  self,
) {
  BaseColumns::from_jobject(self.0)
}

///|
pub extend SyncStateContract_Constants with IsBaseColumns::{as_base_columns}

///|
pub impl IsSyncStateContract_Columns for SyncStateContract_Constants with fn as_sync_state_contract_columns(
  self,
) {
  SyncStateContract_Columns::from_jobject(self.0)
}

///|
pub extend SyncStateContract_Constants with IsSyncStateContract_Columns::{
  as_sync_state_contract_columns,
}

///|
pub impl @JavaLang.IsObject for SyncStateContract_Constants with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SyncStateContract_Constants with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/SyncStateContract.Constants#CONTENT_DIRECTORY>
pub const SyncStateContract_Constants_CONTENT_DIRECTORY : String = "syncstate"

///|
let m_sync_state_contract_constants__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/SyncStateContract$Constants", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/SyncStateContract.Constants#Constants()>
pub fn SyncStateContract_Constants::new() -> SyncStateContract_Constants {
  let made = m_sync_state_contract_constants__new.invoke_new_0()
  match made {
    Some(obj) => SyncStateContract_Constants::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SyncStateContract_Constants::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] SyncStateContract_Constants::cast(
  obj : T,
) -> SyncStateContract_Constants? {
  @JniRuntime.cast(obj.as_jobject())
}
