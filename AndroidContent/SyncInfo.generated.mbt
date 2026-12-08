///|
/// Information about the sync operation that is currently underway.
/// Docs: <https://developer.android.com/reference/android/content/SyncInfo>
/// java: android.content.SyncInfo
pub struct SyncInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SyncInfo with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SyncInfo with fn from_jobject(obj) {
  SyncInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for SyncInfo with fn static_class_name() {
  Some(b"android/content/SyncInfo")
}

///|
pub impl Eq for SyncInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SyncInfo with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SyncInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SyncInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SyncInfo with Eq::{equal, not_equal}

///|
pub extend SyncInfo with Hash::{hash_combine, hash}

///|
pub extend SyncInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for SyncInfo with fn to_repr(self) {
  @debug.Repr::opaque_("SyncInfo", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend SyncInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsSyncInfo {
  fn as_sync_info(Self) -> SyncInfo
}

///|
pub impl IsSyncInfo for SyncInfo with fn as_sync_info(self) {
  self
}

///|
pub extend SyncInfo with IsSyncInfo::{as_sync_info}

///|
pub impl @AndroidOs.IsParcelable for SyncInfo with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend SyncInfo with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for SyncInfo with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SyncInfo with @JavaLang.IsObject::{as_object}

///|
let f_sync_info__account : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/SyncInfo", b"account", b"Landroid/accounts/Account;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/SyncInfo#account>
pub fn SyncInfo::get_account(self : SyncInfo) -> @AndroidAccounts.Account? {
  match f_sync_info__account.get_obj(self.0) {
    None => None
    Some(obj) => Some(@AndroidAccounts.Account::from_jobject(obj))
  }
}

///|
let f_sync_info__authority : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/SyncInfo", b"authority", b"Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/SyncInfo#authority>
pub fn SyncInfo::get_authority(self : SyncInfo) -> String? {
  match f_sync_info__authority.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
let f_sync_info__start_time : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/SyncInfo", b"startTime", b"J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/SyncInfo#startTime>
pub fn SyncInfo::get_start_time(self : SyncInfo) -> Int64 {
  f_sync_info__start_time.get_i64(self.0)
}

///|
let m_sync_info__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/SyncInfo", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/SyncInfo#describeContents()>
pub fn SyncInfo::describe_contents(self : SyncInfo) -> Int32 {
  let value = m_sync_info__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_sync_info__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/SyncInfo", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/SyncInfo#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] SyncInfo::write_to_parcel(
  self : SyncInfo,
  parcel : T,
  flags : Int32,
) -> Unit {
  m_sync_info__write_to_parcel.invoke_void_obj_i32(
    self.0,
    parcel.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] SyncInfo::cast(obj : T) -> SyncInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
