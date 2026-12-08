///|
/// Used to record various statistics about the result of a sync operation.
/// Docs: <https://developer.android.com/reference/android/content/SyncStats>
/// java: android.content.SyncStats
pub struct SyncStats(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SyncStats with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SyncStats with fn from_jobject(obj) {
  SyncStats(obj)
}

///|
pub impl @JniRuntime.JavaObject for SyncStats with fn static_class_name() {
  Some(b"android/content/SyncStats")
}

///|
pub impl Eq for SyncStats with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SyncStats with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SyncStats with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SyncStats with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SyncStats with Eq::{equal, not_equal}

///|
pub extend SyncStats with Hash::{hash_combine, hash}

///|
pub extend SyncStats with Show::{output, to_string}

///|
pub impl @debug.Debug for SyncStats with fn to_repr(self) {
  @debug.Repr::opaque_("SyncStats", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend SyncStats with @debug.Debug::{to_repr}

///|
pub(open) trait IsSyncStats {
  fn as_sync_stats(Self) -> SyncStats
}

///|
pub impl IsSyncStats for SyncStats with fn as_sync_stats(self) {
  self
}

///|
pub extend SyncStats with IsSyncStats::{as_sync_stats}

///|
pub impl @AndroidOs.IsParcelable for SyncStats with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend SyncStats with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for SyncStats with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SyncStats with @JavaLang.IsObject::{as_object}

///|
let f_sync_stats__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/SyncStats", b"CREATOR", b"Landroid/os/Parcelable$Creator;", true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/content/SyncStats;>;
/// Docs: <https://developer.android.com/reference/android/content/SyncStats#CREATOR>
pub fn SyncStats::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_sync_stats__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
let f_sync_stats__num_auth_exceptions : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/SyncStats", b"numAuthExceptions", b"J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/SyncStats#numAuthExceptions>
pub fn SyncStats::get_num_auth_exceptions(self : SyncStats) -> Int64 {
  f_sync_stats__num_auth_exceptions.get_i64(self.0)
}

///|
pub fn SyncStats::set_num_auth_exceptions(
  self : SyncStats,
  value : Int64,
) -> Unit {
  f_sync_stats__num_auth_exceptions.set_i64(self.0, value)
}

///|
let f_sync_stats__num_conflict_detected_exceptions : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/SyncStats", b"numConflictDetectedExceptions", b"J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/SyncStats#numConflictDetectedExceptions>
pub fn SyncStats::get_num_conflict_detected_exceptions(
  self : SyncStats,
) -> Int64 {
  f_sync_stats__num_conflict_detected_exceptions.get_i64(self.0)
}

///|
pub fn SyncStats::set_num_conflict_detected_exceptions(
  self : SyncStats,
  value : Int64,
) -> Unit {
  f_sync_stats__num_conflict_detected_exceptions.set_i64(self.0, value)
}

///|
let f_sync_stats__num_deletes : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/SyncStats", b"numDeletes", b"J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/SyncStats#numDeletes>
pub fn SyncStats::get_num_deletes(self : SyncStats) -> Int64 {
  f_sync_stats__num_deletes.get_i64(self.0)
}

///|
pub fn SyncStats::set_num_deletes(self : SyncStats, value : Int64) -> Unit {
  f_sync_stats__num_deletes.set_i64(self.0, value)
}

///|
let f_sync_stats__num_entries : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/SyncStats", b"numEntries", b"J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/SyncStats#numEntries>
pub fn SyncStats::get_num_entries(self : SyncStats) -> Int64 {
  f_sync_stats__num_entries.get_i64(self.0)
}

///|
pub fn SyncStats::set_num_entries(self : SyncStats, value : Int64) -> Unit {
  f_sync_stats__num_entries.set_i64(self.0, value)
}

///|
let f_sync_stats__num_inserts : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/SyncStats", b"numInserts", b"J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/SyncStats#numInserts>
pub fn SyncStats::get_num_inserts(self : SyncStats) -> Int64 {
  f_sync_stats__num_inserts.get_i64(self.0)
}

///|
pub fn SyncStats::set_num_inserts(self : SyncStats, value : Int64) -> Unit {
  f_sync_stats__num_inserts.set_i64(self.0, value)
}

///|
let f_sync_stats__num_io_exceptions : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/SyncStats", b"numIoExceptions", b"J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/SyncStats#numIoExceptions>
pub fn SyncStats::get_num_io_exceptions(self : SyncStats) -> Int64 {
  f_sync_stats__num_io_exceptions.get_i64(self.0)
}

///|
pub fn SyncStats::set_num_io_exceptions(
  self : SyncStats,
  value : Int64,
) -> Unit {
  f_sync_stats__num_io_exceptions.set_i64(self.0, value)
}

///|
let f_sync_stats__num_parse_exceptions : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/SyncStats", b"numParseExceptions", b"J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/SyncStats#numParseExceptions>
pub fn SyncStats::get_num_parse_exceptions(self : SyncStats) -> Int64 {
  f_sync_stats__num_parse_exceptions.get_i64(self.0)
}

///|
pub fn SyncStats::set_num_parse_exceptions(
  self : SyncStats,
  value : Int64,
) -> Unit {
  f_sync_stats__num_parse_exceptions.set_i64(self.0, value)
}

///|
let f_sync_stats__num_skipped_entries : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/SyncStats", b"numSkippedEntries", b"J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/SyncStats#numSkippedEntries>
pub fn SyncStats::get_num_skipped_entries(self : SyncStats) -> Int64 {
  f_sync_stats__num_skipped_entries.get_i64(self.0)
}

///|
pub fn SyncStats::set_num_skipped_entries(
  self : SyncStats,
  value : Int64,
) -> Unit {
  f_sync_stats__num_skipped_entries.set_i64(self.0, value)
}

///|
let f_sync_stats__num_updates : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/SyncStats", b"numUpdates", b"J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/SyncStats#numUpdates>
pub fn SyncStats::get_num_updates(self : SyncStats) -> Int64 {
  f_sync_stats__num_updates.get_i64(self.0)
}

///|
pub fn SyncStats::set_num_updates(self : SyncStats, value : Int64) -> Unit {
  f_sync_stats__num_updates.set_i64(self.0, value)
}

///|
let m_sync_stats__clear : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/SyncStats", b"clear", b"()V", false,
)

///|
/// Reset all the counters to 0.
/// Docs: <https://developer.android.com/reference/android/content/SyncStats#clear()>
pub fn SyncStats::clear(self : SyncStats) -> Unit {
  m_sync_stats__clear.invoke_void_0(self.0)
}

///|
let m_sync_stats__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/SyncStats", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/SyncStats#describeContents()>
pub fn SyncStats::describe_contents(self : SyncStats) -> Int32 {
  let value = m_sync_stats__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_sync_stats__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/SyncStats", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/SyncStats#SyncStats()>
pub fn SyncStats::new() -> SyncStats {
  let made = m_sync_stats__new.invoke_new_0()
  match made {
    Some(obj) => SyncStats::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SyncStats::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_sync_stats__new_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/SyncStats", b"<init>", b"(Landroid/os/Parcel;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/SyncStats#SyncStats(android.os.Parcel)>
pub fn[T : @AndroidOs.IsParcel] SyncStats::new_parcel(in_ : T) -> SyncStats {
  let made = m_sync_stats__new_parcel.invoke_new_obj(
    in_.as_parcel().as_jobject(),
  )
  match made {
    Some(obj) => SyncStats::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SyncStats::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_sync_stats__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/SyncStats", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/SyncStats#toString()>
pub fn SyncStats::to_string_(self : SyncStats) -> String? {
  let value = m_sync_stats__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_sync_stats__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/SyncStats", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/SyncStats#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] SyncStats::write_to_parcel(
  self : SyncStats,
  dest : T,
  flags : Int32,
) -> Unit {
  m_sync_stats__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] SyncStats::cast(obj : T) -> SyncStats? {
  @JniRuntime.cast(obj.as_jobject())
}
