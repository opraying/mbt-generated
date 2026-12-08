///|
/// This class is used to communicate the results of a sync operation to the SyncManager.
/// Docs: <https://developer.android.com/reference/android/content/SyncResult>
/// java: android.content.SyncResult
pub struct SyncResult(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SyncResult with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SyncResult with fn from_jobject(obj) {
  SyncResult(obj)
}

///|
pub impl @JniRuntime.JavaObject for SyncResult with fn static_class_name() {
  Some(b"android/content/SyncResult")
}

///|
pub impl Eq for SyncResult with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SyncResult with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SyncResult with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SyncResult with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SyncResult with Eq::{equal, not_equal}

///|
pub extend SyncResult with Hash::{hash_combine, hash}

///|
pub extend SyncResult with Show::{output, to_string}

///|
pub impl @debug.Debug for SyncResult with fn to_repr(self) {
  @debug.Repr::opaque_("SyncResult", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend SyncResult with @debug.Debug::{to_repr}

///|
pub(open) trait IsSyncResult {
  fn as_sync_result(Self) -> SyncResult
}

///|
pub impl IsSyncResult for SyncResult with fn as_sync_result(self) {
  self
}

///|
pub extend SyncResult with IsSyncResult::{as_sync_result}

///|
pub impl @AndroidOs.IsParcelable for SyncResult with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend SyncResult with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for SyncResult with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SyncResult with @JavaLang.IsObject::{as_object}

///|
let f_sync_result__already_in_progress : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/SyncResult", b"ALREADY_IN_PROGRESS", b"Landroid/content/SyncResult;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/SyncResult#ALREADY_IN_PROGRESS>
pub fn SyncResult::get_already_in_progress() -> SyncResult? {
  match f_sync_result__already_in_progress.get_static_obj() {
    None => None
    Some(obj) => Some(SyncResult::from_jobject(obj))
  }
}

///|
let f_sync_result__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/SyncResult", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/content/SyncResult;>;
/// Docs: <https://developer.android.com/reference/android/content/SyncResult#CREATOR>
pub fn SyncResult::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_sync_result__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
let f_sync_result__database_error : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/SyncResult", b"databaseError", b"Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/SyncResult#databaseError>
pub fn SyncResult::get_database_error(self : SyncResult) -> Bool {
  f_sync_result__database_error.get_bool(self.0)
}

///|
pub fn SyncResult::set_database_error(self : SyncResult, value : Bool) -> Unit {
  f_sync_result__database_error.set_bool(self.0, value)
}

///|
let f_sync_result__delay_until : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/SyncResult", b"delayUntil", b"J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/SyncResult#delayUntil>
pub fn SyncResult::get_delay_until(self : SyncResult) -> Int64 {
  f_sync_result__delay_until.get_i64(self.0)
}

///|
pub fn SyncResult::set_delay_until(self : SyncResult, value : Int64) -> Unit {
  f_sync_result__delay_until.set_i64(self.0, value)
}

///|
let f_sync_result__full_sync_requested : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/SyncResult", b"fullSyncRequested", b"Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/SyncResult#fullSyncRequested>
pub fn SyncResult::get_full_sync_requested(self : SyncResult) -> Bool {
  f_sync_result__full_sync_requested.get_bool(self.0)
}

///|
pub fn SyncResult::set_full_sync_requested(
  self : SyncResult,
  value : Bool,
) -> Unit {
  f_sync_result__full_sync_requested.set_bool(self.0, value)
}

///|
let f_sync_result__more_records_to_get : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/SyncResult", b"moreRecordsToGet", b"Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/SyncResult#moreRecordsToGet>
pub fn SyncResult::get_more_records_to_get(self : SyncResult) -> Bool {
  f_sync_result__more_records_to_get.get_bool(self.0)
}

///|
pub fn SyncResult::set_more_records_to_get(
  self : SyncResult,
  value : Bool,
) -> Unit {
  f_sync_result__more_records_to_get.set_bool(self.0, value)
}

///|
let f_sync_result__partial_sync_unavailable : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/SyncResult", b"partialSyncUnavailable", b"Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/SyncResult#partialSyncUnavailable>
pub fn SyncResult::get_partial_sync_unavailable(self : SyncResult) -> Bool {
  f_sync_result__partial_sync_unavailable.get_bool(self.0)
}

///|
pub fn SyncResult::set_partial_sync_unavailable(
  self : SyncResult,
  value : Bool,
) -> Unit {
  f_sync_result__partial_sync_unavailable.set_bool(self.0, value)
}

///|
let f_sync_result__stats : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/SyncResult", b"stats", b"Landroid/content/SyncStats;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/SyncResult#stats>
pub fn SyncResult::get_stats(self : SyncResult) -> SyncStats? {
  match f_sync_result__stats.get_obj(self.0) {
    None => None
    Some(obj) => Some(SyncStats::from_jobject(obj))
  }
}

///|
let f_sync_result__sync_already_in_progress : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/SyncResult", b"syncAlreadyInProgress", b"Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/SyncResult#syncAlreadyInProgress>
pub fn SyncResult::get_sync_already_in_progress(self : SyncResult) -> Bool {
  f_sync_result__sync_already_in_progress.get_bool(self.0)
}

///|
let f_sync_result__too_many_deletions : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/SyncResult", b"tooManyDeletions", b"Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/SyncResult#tooManyDeletions>
pub fn SyncResult::get_too_many_deletions(self : SyncResult) -> Bool {
  f_sync_result__too_many_deletions.get_bool(self.0)
}

///|
pub fn SyncResult::set_too_many_deletions(
  self : SyncResult,
  value : Bool,
) -> Unit {
  f_sync_result__too_many_deletions.set_bool(self.0, value)
}

///|
let f_sync_result__too_many_retries : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/SyncResult", b"tooManyRetries", b"Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/SyncResult#tooManyRetries>
pub fn SyncResult::get_too_many_retries(self : SyncResult) -> Bool {
  f_sync_result__too_many_retries.get_bool(self.0)
}

///|
pub fn SyncResult::set_too_many_retries(
  self : SyncResult,
  value : Bool,
) -> Unit {
  f_sync_result__too_many_retries.set_bool(self.0, value)
}

///|
let m_sync_result__clear : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/SyncResult", b"clear", b"()V", false,
)

///|
/// Clears the SyncResult to a clean state.
/// Docs: <https://developer.android.com/reference/android/content/SyncResult#clear()>
pub fn SyncResult::clear(self : SyncResult) -> Unit {
  m_sync_result__clear.invoke_void_0(self.0)
}

///|
let m_sync_result__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/SyncResult", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/SyncResult#describeContents()>
pub fn SyncResult::describe_contents(self : SyncResult) -> Int32 {
  let value = m_sync_result__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_sync_result__has_error : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/SyncResult", b"hasError", b"()Z", false,
)

///|
/// A convenience method for determining of the SyncResult indicates that an error occurred.
/// Docs: <https://developer.android.com/reference/android/content/SyncResult#hasError()>
pub fn SyncResult::has_error(self : SyncResult) -> Bool {
  let value = m_sync_result__has_error.invoke_bool_0(self.0)
  value
}

///|
let m_sync_result__has_hard_error : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/SyncResult", b"hasHardError", b"()Z", false,
)

///|
/// Convenience method for determining if the SyncResult indicates that a hard error occurred.
/// Docs: <https://developer.android.com/reference/android/content/SyncResult#hasHardError()>
pub fn SyncResult::has_hard_error(self : SyncResult) -> Bool {
  let value = m_sync_result__has_hard_error.invoke_bool_0(self.0)
  value
}

///|
let m_sync_result__has_soft_error : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/SyncResult", b"hasSoftError", b"()Z", false,
)

///|
/// Convenience method for determining if the SyncResult indicates that a soft error occurred.
/// Docs: <https://developer.android.com/reference/android/content/SyncResult#hasSoftError()>
pub fn SyncResult::has_soft_error(self : SyncResult) -> Bool {
  let value = m_sync_result__has_soft_error.invoke_bool_0(self.0)
  value
}

///|
let m_sync_result__made_some_progress : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/SyncResult", b"madeSomeProgress", b"()Z", false,
)

///|
/// Convenience method for determining if the Sync should be rescheduled after failing for some reason.
/// Docs: <https://developer.android.com/reference/android/content/SyncResult#madeSomeProgress()>
pub fn SyncResult::made_some_progress(self : SyncResult) -> Bool {
  let value = m_sync_result__made_some_progress.invoke_bool_0(self.0)
  value
}

///|
let m_sync_result__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/SyncResult", b"<init>", b"()V", false,
)

///|
/// Create a "clean" SyncResult.
/// Docs: <https://developer.android.com/reference/android/content/SyncResult#SyncResult()>
pub fn SyncResult::new() -> SyncResult {
  let made = m_sync_result__new.invoke_new_0()
  match made {
    Some(obj) => SyncResult::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SyncResult::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_sync_result__to_debug_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/SyncResult", b"toDebugString", b"()Ljava/lang/String;", false,
)

///|
/// Generates a debugging string indicating the status.
/// Docs: <https://developer.android.com/reference/android/content/SyncResult#toDebugString()>
pub fn SyncResult::to_debug_string(self : SyncResult) -> String? {
  let value = m_sync_result__to_debug_string.invoke_string_0(self.0)
  value
}

///|
let m_sync_result__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/SyncResult", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/SyncResult#toString()>
pub fn SyncResult::to_string_(self : SyncResult) -> String? {
  let value = m_sync_result__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_sync_result__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/SyncResult", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/SyncResult#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] SyncResult::write_to_parcel(
  self : SyncResult,
  parcel : T,
  flags : Int32,
) -> Unit {
  m_sync_result__write_to_parcel.invoke_void_obj_i32(
    self.0,
    parcel.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] SyncResult::cast(obj : T) -> SyncResult? {
  @JniRuntime.cast(obj.as_jobject())
}
