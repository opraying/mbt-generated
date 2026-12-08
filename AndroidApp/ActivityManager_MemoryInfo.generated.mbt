///|
/// Information you can retrieve about the available memory through `ActivityManager#getMemoryInfo`.
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.MemoryInfo>
/// java: android.app.ActivityManager$MemoryInfo
pub struct ActivityManager_MemoryInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ActivityManager_MemoryInfo with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActivityManager_MemoryInfo with fn from_jobject(
  obj,
) {
  ActivityManager_MemoryInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActivityManager_MemoryInfo with fn static_class_name() {
  Some(b"android/app/ActivityManager$MemoryInfo")
}

///|
pub impl Eq for ActivityManager_MemoryInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ActivityManager_MemoryInfo with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActivityManager_MemoryInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActivityManager_MemoryInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActivityManager_MemoryInfo with Eq::{equal, not_equal}

///|
pub extend ActivityManager_MemoryInfo with Hash::{hash_combine, hash}

///|
pub extend ActivityManager_MemoryInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for ActivityManager_MemoryInfo with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ActivityManager_MemoryInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActivityManager_MemoryInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsActivityManager_MemoryInfo {
  fn as_activity_manager_memory_info(Self) -> ActivityManager_MemoryInfo
}

///|
pub impl IsActivityManager_MemoryInfo for ActivityManager_MemoryInfo with fn as_activity_manager_memory_info(
  self,
) {
  self
}

///|
pub extend ActivityManager_MemoryInfo with IsActivityManager_MemoryInfo::{
  as_activity_manager_memory_info,
}

///|
pub impl @AndroidOs.IsParcelable for ActivityManager_MemoryInfo with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend ActivityManager_MemoryInfo with @AndroidOs.IsParcelable::{
  as_parcelable,
}

///|
pub impl @JavaLang.IsObject for ActivityManager_MemoryInfo with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ActivityManager_MemoryInfo with @JavaLang.IsObject::{as_object}

///|
let f_activity_manager_memory_info__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/ActivityManager$MemoryInfo", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/app/ActivityManager$MemoryInfo;>;
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.MemoryInfo#CREATOR>
pub fn ActivityManager_MemoryInfo::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_activity_manager_memory_info__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
let f_activity_manager_memory_info__advertised_mem : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/ActivityManager$MemoryInfo", b"advertisedMem", b"J", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.MemoryInfo#advertisedMem>
pub fn ActivityManager_MemoryInfo::get_advertised_mem(
  self : ActivityManager_MemoryInfo,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  f_activity_manager_memory_info__advertised_mem.get_i64(self.0)
}

///|
pub fn ActivityManager_MemoryInfo::advertised_mem_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
pub fn ActivityManager_MemoryInfo::set_advertised_mem(
  self : ActivityManager_MemoryInfo,
  value : Int64,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  f_activity_manager_memory_info__advertised_mem.set_i64(self.0, value)
}

///|
let f_activity_manager_memory_info__avail_mem : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/ActivityManager$MemoryInfo", b"availMem", b"J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.MemoryInfo#availMem>
pub fn ActivityManager_MemoryInfo::get_avail_mem(
  self : ActivityManager_MemoryInfo,
) -> Int64 {
  f_activity_manager_memory_info__avail_mem.get_i64(self.0)
}

///|
pub fn ActivityManager_MemoryInfo::set_avail_mem(
  self : ActivityManager_MemoryInfo,
  value : Int64,
) -> Unit {
  f_activity_manager_memory_info__avail_mem.set_i64(self.0, value)
}

///|
let f_activity_manager_memory_info__low_memory : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/ActivityManager$MemoryInfo", b"lowMemory", b"Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.MemoryInfo#lowMemory>
pub fn ActivityManager_MemoryInfo::get_low_memory(
  self : ActivityManager_MemoryInfo,
) -> Bool {
  f_activity_manager_memory_info__low_memory.get_bool(self.0)
}

///|
pub fn ActivityManager_MemoryInfo::set_low_memory(
  self : ActivityManager_MemoryInfo,
  value : Bool,
) -> Unit {
  f_activity_manager_memory_info__low_memory.set_bool(self.0, value)
}

///|
let f_activity_manager_memory_info__threshold : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/ActivityManager$MemoryInfo", b"threshold", b"J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.MemoryInfo#threshold>
pub fn ActivityManager_MemoryInfo::get_threshold(
  self : ActivityManager_MemoryInfo,
) -> Int64 {
  f_activity_manager_memory_info__threshold.get_i64(self.0)
}

///|
pub fn ActivityManager_MemoryInfo::set_threshold(
  self : ActivityManager_MemoryInfo,
  value : Int64,
) -> Unit {
  f_activity_manager_memory_info__threshold.set_i64(self.0, value)
}

///|
let f_activity_manager_memory_info__total_mem : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/ActivityManager$MemoryInfo", b"totalMem", b"J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.MemoryInfo#totalMem>
pub fn ActivityManager_MemoryInfo::get_total_mem(
  self : ActivityManager_MemoryInfo,
) -> Int64 {
  f_activity_manager_memory_info__total_mem.get_i64(self.0)
}

///|
pub fn ActivityManager_MemoryInfo::set_total_mem(
  self : ActivityManager_MemoryInfo,
  value : Int64,
) -> Unit {
  f_activity_manager_memory_info__total_mem.set_i64(self.0, value)
}

///|
let m_activity_manager_memory_info__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager$MemoryInfo", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.MemoryInfo#describeContents()>
pub fn ActivityManager_MemoryInfo::describe_contents(
  self : ActivityManager_MemoryInfo,
) -> Int32 {
  let value = m_activity_manager_memory_info__describe_contents.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_activity_manager_memory_info__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager$MemoryInfo", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.MemoryInfo#MemoryInfo()>
pub fn ActivityManager_MemoryInfo::new() -> ActivityManager_MemoryInfo {
  let made = m_activity_manager_memory_info__new.invoke_new_0()
  match made {
    Some(obj) => ActivityManager_MemoryInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ActivityManager_MemoryInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_activity_manager_memory_info__read_from_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager$MemoryInfo", b"readFromParcel", b"(Landroid/os/Parcel;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.MemoryInfo#readFromParcel(android.os.Parcel)>
pub fn[T : @AndroidOs.IsParcel] ActivityManager_MemoryInfo::read_from_parcel(
  self : ActivityManager_MemoryInfo,
  source : T,
) -> Unit {
  m_activity_manager_memory_info__read_from_parcel.invoke_void_obj(
    self.0,
    source.as_parcel().as_jobject(),
  )
}

///|
let m_activity_manager_memory_info__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager$MemoryInfo", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.MemoryInfo#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] ActivityManager_MemoryInfo::write_to_parcel(
  self : ActivityManager_MemoryInfo,
  dest : T,
  flags : Int32,
) -> Unit {
  m_activity_manager_memory_info__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ActivityManager_MemoryInfo::cast(
  obj : T,
) -> ActivityManager_MemoryInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
