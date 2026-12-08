///|
/// This class is used to retrieved various statistics about the memory mappings for this process.
/// Docs: <https://developer.android.com/reference/android/os/Debug.MemoryInfo>
/// java: android.os.Debug$MemoryInfo
pub struct Debug_MemoryInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Debug_MemoryInfo with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Debug_MemoryInfo with fn from_jobject(obj) {
  Debug_MemoryInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for Debug_MemoryInfo with fn static_class_name() {
  Some(b"android/os/Debug$MemoryInfo")
}

///|
pub impl Eq for Debug_MemoryInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Debug_MemoryInfo with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Debug_MemoryInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Debug_MemoryInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Debug_MemoryInfo with Eq::{equal, not_equal}

///|
pub extend Debug_MemoryInfo with Hash::{hash_combine, hash}

///|
pub extend Debug_MemoryInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for Debug_MemoryInfo with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Debug_MemoryInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Debug_MemoryInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsDebug_MemoryInfo {
  fn as_debug_memory_info(Self) -> Debug_MemoryInfo
}

///|
pub impl IsDebug_MemoryInfo for Debug_MemoryInfo with fn as_debug_memory_info(
  self,
) {
  self
}

///|
pub extend Debug_MemoryInfo with IsDebug_MemoryInfo::{as_debug_memory_info}

///|
pub impl IsParcelable for Debug_MemoryInfo with fn as_parcelable(self) {
  Parcelable::from_jobject(self.0)
}

///|
pub extend Debug_MemoryInfo with IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for Debug_MemoryInfo with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Debug_MemoryInfo with @JavaLang.IsObject::{as_object}

///|
let f_debug_memory_info__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/os/Debug$MemoryInfo", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/os/Debug$MemoryInfo;>;
/// Docs: <https://developer.android.com/reference/android/os/Debug.MemoryInfo#CREATOR>
pub fn Debug_MemoryInfo::get_creator() -> Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_debug_memory_info__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Parcelable_Creator::from_jobject(obj)
  }
}

///|
let f_debug_memory_info__dalvik_private_dirty : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/os/Debug$MemoryInfo", b"dalvikPrivateDirty", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/Debug.MemoryInfo#dalvikPrivateDirty>
pub fn Debug_MemoryInfo::get_dalvik_private_dirty(
  self : Debug_MemoryInfo,
) -> Int32 {
  f_debug_memory_info__dalvik_private_dirty.get_i32(self.0)
}

///|
pub fn Debug_MemoryInfo::set_dalvik_private_dirty(
  self : Debug_MemoryInfo,
  value : Int32,
) -> Unit {
  f_debug_memory_info__dalvik_private_dirty.set_i32(self.0, value)
}

///|
let f_debug_memory_info__dalvik_pss : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/os/Debug$MemoryInfo", b"dalvikPss", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/Debug.MemoryInfo#dalvikPss>
pub fn Debug_MemoryInfo::get_dalvik_pss(self : Debug_MemoryInfo) -> Int32 {
  f_debug_memory_info__dalvik_pss.get_i32(self.0)
}

///|
pub fn Debug_MemoryInfo::set_dalvik_pss(
  self : Debug_MemoryInfo,
  value : Int32,
) -> Unit {
  f_debug_memory_info__dalvik_pss.set_i32(self.0, value)
}

///|
let f_debug_memory_info__dalvik_shared_dirty : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/os/Debug$MemoryInfo", b"dalvikSharedDirty", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/Debug.MemoryInfo#dalvikSharedDirty>
pub fn Debug_MemoryInfo::get_dalvik_shared_dirty(
  self : Debug_MemoryInfo,
) -> Int32 {
  f_debug_memory_info__dalvik_shared_dirty.get_i32(self.0)
}

///|
pub fn Debug_MemoryInfo::set_dalvik_shared_dirty(
  self : Debug_MemoryInfo,
  value : Int32,
) -> Unit {
  f_debug_memory_info__dalvik_shared_dirty.set_i32(self.0, value)
}

///|
let f_debug_memory_info__native_private_dirty : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/os/Debug$MemoryInfo", b"nativePrivateDirty", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/Debug.MemoryInfo#nativePrivateDirty>
pub fn Debug_MemoryInfo::get_native_private_dirty(
  self : Debug_MemoryInfo,
) -> Int32 {
  f_debug_memory_info__native_private_dirty.get_i32(self.0)
}

///|
pub fn Debug_MemoryInfo::set_native_private_dirty(
  self : Debug_MemoryInfo,
  value : Int32,
) -> Unit {
  f_debug_memory_info__native_private_dirty.set_i32(self.0, value)
}

///|
let f_debug_memory_info__native_pss : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/os/Debug$MemoryInfo", b"nativePss", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/Debug.MemoryInfo#nativePss>
pub fn Debug_MemoryInfo::get_native_pss(self : Debug_MemoryInfo) -> Int32 {
  f_debug_memory_info__native_pss.get_i32(self.0)
}

///|
pub fn Debug_MemoryInfo::set_native_pss(
  self : Debug_MemoryInfo,
  value : Int32,
) -> Unit {
  f_debug_memory_info__native_pss.set_i32(self.0, value)
}

///|
let f_debug_memory_info__native_shared_dirty : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/os/Debug$MemoryInfo", b"nativeSharedDirty", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/Debug.MemoryInfo#nativeSharedDirty>
pub fn Debug_MemoryInfo::get_native_shared_dirty(
  self : Debug_MemoryInfo,
) -> Int32 {
  f_debug_memory_info__native_shared_dirty.get_i32(self.0)
}

///|
pub fn Debug_MemoryInfo::set_native_shared_dirty(
  self : Debug_MemoryInfo,
  value : Int32,
) -> Unit {
  f_debug_memory_info__native_shared_dirty.set_i32(self.0, value)
}

///|
let f_debug_memory_info__other_private_dirty : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/os/Debug$MemoryInfo", b"otherPrivateDirty", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/Debug.MemoryInfo#otherPrivateDirty>
pub fn Debug_MemoryInfo::get_other_private_dirty(
  self : Debug_MemoryInfo,
) -> Int32 {
  f_debug_memory_info__other_private_dirty.get_i32(self.0)
}

///|
pub fn Debug_MemoryInfo::set_other_private_dirty(
  self : Debug_MemoryInfo,
  value : Int32,
) -> Unit {
  f_debug_memory_info__other_private_dirty.set_i32(self.0, value)
}

///|
let f_debug_memory_info__other_pss : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/os/Debug$MemoryInfo", b"otherPss", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/Debug.MemoryInfo#otherPss>
pub fn Debug_MemoryInfo::get_other_pss(self : Debug_MemoryInfo) -> Int32 {
  f_debug_memory_info__other_pss.get_i32(self.0)
}

///|
pub fn Debug_MemoryInfo::set_other_pss(
  self : Debug_MemoryInfo,
  value : Int32,
) -> Unit {
  f_debug_memory_info__other_pss.set_i32(self.0, value)
}

///|
let f_debug_memory_info__other_shared_dirty : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/os/Debug$MemoryInfo", b"otherSharedDirty", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/Debug.MemoryInfo#otherSharedDirty>
pub fn Debug_MemoryInfo::get_other_shared_dirty(
  self : Debug_MemoryInfo,
) -> Int32 {
  f_debug_memory_info__other_shared_dirty.get_i32(self.0)
}

///|
pub fn Debug_MemoryInfo::set_other_shared_dirty(
  self : Debug_MemoryInfo,
  value : Int32,
) -> Unit {
  f_debug_memory_info__other_shared_dirty.set_i32(self.0, value)
}

///|
let m_debug_memory_info__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Debug$MemoryInfo", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/Debug.MemoryInfo#describeContents()>
pub fn Debug_MemoryInfo::describe_contents(self : Debug_MemoryInfo) -> Int32 {
  let value = m_debug_memory_info__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_debug_memory_info__get_memory_stat : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Debug$MemoryInfo", b"getMemoryStat", b"(Ljava/lang/String;)Ljava/lang/String;",
  false,
)

///|
/// Returns the value of a particular memory statistic or `null` if no such memory statistic exists.
/// Docs: <https://developer.android.com/reference/android/os/Debug.MemoryInfo#getMemoryStat(java.lang.String)>
pub fn Debug_MemoryInfo::get_memory_stat(
  self : Debug_MemoryInfo,
  stat_name : String,
) -> String? {
  let args = m_debug_memory_info__get_memory_stat.borrow_args(1)
  args.set_string(0, stat_name)
  let value = m_debug_memory_info__get_memory_stat.invoke_string(self.0, args)
  args.drop_locals()
  m_debug_memory_info__get_memory_stat.release_args()
  value
}

///|
let m_debug_memory_info__memory_stats : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Debug$MemoryInfo", b"getMemoryStats", b"()Ljava/util/Map;", false,
)

///|
/// Returns a map of the names/values of the memory statistics that `#getMemoryStat(String)` supports.
/// signature: ()Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/android/os/Debug.MemoryInfo#getMemoryStats()>
pub fn Debug_MemoryInfo::memory_stats(
  self : Debug_MemoryInfo,
) -> @JavaUtil.Map[@JavaLang.JString, @JavaLang.JString]? {
  let value = m_debug_memory_info__memory_stats.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Map::from_jobject(obj))
  }
}

///|
let m_debug_memory_info__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Debug$MemoryInfo", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/Debug.MemoryInfo#MemoryInfo()>
pub fn Debug_MemoryInfo::new() -> Debug_MemoryInfo {
  let made = m_debug_memory_info__new.invoke_new_0()
  match made {
    Some(obj) => Debug_MemoryInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Debug_MemoryInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_debug_memory_info__read_from_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Debug$MemoryInfo", b"readFromParcel", b"(Landroid/os/Parcel;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/Debug.MemoryInfo#readFromParcel(android.os.Parcel)>
pub fn[T : IsParcel] Debug_MemoryInfo::read_from_parcel(
  self : Debug_MemoryInfo,
  source : T,
) -> Unit {
  m_debug_memory_info__read_from_parcel.invoke_void_obj(
    self.0,
    source.as_parcel().as_jobject(),
  )
}

///|
let m_debug_memory_info__total_private_clean : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Debug$MemoryInfo", b"getTotalPrivateClean", b"()I", false,
)

///|
/// Return total shared clean memory usage in kB.
/// Docs: <https://developer.android.com/reference/android/os/Debug.MemoryInfo#getTotalPrivateClean()>
pub fn Debug_MemoryInfo::total_private_clean(self : Debug_MemoryInfo) -> Int32 {
  let value = m_debug_memory_info__total_private_clean.invoke_i32_0(self.0)
  value
}

///|
let m_debug_memory_info__total_private_dirty : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Debug$MemoryInfo", b"getTotalPrivateDirty", b"()I", false,
)

///|
/// Return total private dirty memory usage in kB.
/// Docs: <https://developer.android.com/reference/android/os/Debug.MemoryInfo#getTotalPrivateDirty()>
pub fn Debug_MemoryInfo::total_private_dirty(self : Debug_MemoryInfo) -> Int32 {
  let value = m_debug_memory_info__total_private_dirty.invoke_i32_0(self.0)
  value
}

///|
let m_debug_memory_info__total_pss : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Debug$MemoryInfo", b"getTotalPss", b"()I", false,
)

///|
/// Return total PSS memory usage in kB.
/// Docs: <https://developer.android.com/reference/android/os/Debug.MemoryInfo#getTotalPss()>
pub fn Debug_MemoryInfo::total_pss(self : Debug_MemoryInfo) -> Int32 {
  let value = m_debug_memory_info__total_pss.invoke_i32_0(self.0)
  value
}

///|
let m_debug_memory_info__total_shared_clean : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Debug$MemoryInfo", b"getTotalSharedClean", b"()I", false,
)

///|
/// Return total shared clean memory usage in kB.
/// Docs: <https://developer.android.com/reference/android/os/Debug.MemoryInfo#getTotalSharedClean()>
pub fn Debug_MemoryInfo::total_shared_clean(self : Debug_MemoryInfo) -> Int32 {
  let value = m_debug_memory_info__total_shared_clean.invoke_i32_0(self.0)
  value
}

///|
let m_debug_memory_info__total_shared_dirty : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Debug$MemoryInfo", b"getTotalSharedDirty", b"()I", false,
)

///|
/// Return total shared dirty memory usage in kB.
/// Docs: <https://developer.android.com/reference/android/os/Debug.MemoryInfo#getTotalSharedDirty()>
pub fn Debug_MemoryInfo::total_shared_dirty(self : Debug_MemoryInfo) -> Int32 {
  let value = m_debug_memory_info__total_shared_dirty.invoke_i32_0(self.0)
  value
}

///|
let m_debug_memory_info__total_swappable_pss : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Debug$MemoryInfo", b"getTotalSwappablePss", b"()I", false,
)

///|
/// Return total PSS memory usage in kB mapping a file of one of the following extension: .so, .jar, .apk, .ttf, .dex, .odex, .oat, .art .
/// Docs: <https://developer.android.com/reference/android/os/Debug.MemoryInfo#getTotalSwappablePss()>
pub fn Debug_MemoryInfo::total_swappable_pss(self : Debug_MemoryInfo) -> Int32 {
  let value = m_debug_memory_info__total_swappable_pss.invoke_i32_0(self.0)
  value
}

///|
let m_debug_memory_info__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Debug$MemoryInfo", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/Debug.MemoryInfo#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : IsParcel] Debug_MemoryInfo::write_to_parcel(
  self : Debug_MemoryInfo,
  dest : T,
  flags : Int32,
) -> Unit {
  m_debug_memory_info__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] Debug_MemoryInfo::cast(
  obj : T,
) -> Debug_MemoryInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
