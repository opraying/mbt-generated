///|
/// CPU usage information per core.
/// Docs: <https://developer.android.com/reference/android/os/CpuUsageInfo>
/// java: android.os.CpuUsageInfo
pub struct CpuUsageInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CpuUsageInfo with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CpuUsageInfo with fn from_jobject(obj) {
  CpuUsageInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for CpuUsageInfo with fn static_class_name() {
  Some(b"android/os/CpuUsageInfo")
}

///|
pub impl Eq for CpuUsageInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CpuUsageInfo with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CpuUsageInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CpuUsageInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CpuUsageInfo with Eq::{equal, not_equal}

///|
pub extend CpuUsageInfo with Hash::{hash_combine, hash}

///|
pub extend CpuUsageInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for CpuUsageInfo with fn to_repr(self) {
  @debug.Repr::opaque_("CpuUsageInfo", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend CpuUsageInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsCpuUsageInfo {
  fn as_cpu_usage_info(Self) -> CpuUsageInfo
}

///|
pub impl IsCpuUsageInfo for CpuUsageInfo with fn as_cpu_usage_info(self) {
  self
}

///|
pub extend CpuUsageInfo with IsCpuUsageInfo::{as_cpu_usage_info}

///|
pub impl IsParcelable for CpuUsageInfo with fn as_parcelable(self) {
  Parcelable::from_jobject(self.0)
}

///|
pub extend CpuUsageInfo with IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for CpuUsageInfo with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CpuUsageInfo with @JavaLang.IsObject::{as_object}

///|
let f_cpu_usage_info__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/os/CpuUsageInfo", b"CREATOR", b"Landroid/os/Parcelable$Creator;", true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/os/CpuUsageInfo;>;
/// Docs: <https://developer.android.com/reference/android/os/CpuUsageInfo#CREATOR>
pub fn CpuUsageInfo::get_creator() -> Parcelable_Creator[@JniRuntime.JObject] {
  match f_cpu_usage_info__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Parcelable_Creator::from_jobject(obj)
  }
}

///|
let m_cpu_usage_info__active : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/CpuUsageInfo", b"getActive", b"()J", false,
)

///|
/// Gets the active time in milliseconds since the system last booted.
/// Docs: <https://developer.android.com/reference/android/os/CpuUsageInfo#getActive()>
pub fn CpuUsageInfo::active(self : CpuUsageInfo) -> Int64 {
  let value = m_cpu_usage_info__active.invoke_i64_0(self.0)
  value
}

///|
let m_cpu_usage_info__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/CpuUsageInfo", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/CpuUsageInfo#describeContents()>
pub fn CpuUsageInfo::describe_contents(self : CpuUsageInfo) -> Int32 {
  let value = m_cpu_usage_info__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_cpu_usage_info__total : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/CpuUsageInfo", b"getTotal", b"()J", false,
)

///|
/// Gets the total time in milliseconds that the CPU has been enabled since the system last booted.
/// Docs: <https://developer.android.com/reference/android/os/CpuUsageInfo#getTotal()>
pub fn CpuUsageInfo::total(self : CpuUsageInfo) -> Int64 {
  let value = m_cpu_usage_info__total.invoke_i64_0(self.0)
  value
}

///|
let m_cpu_usage_info__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/CpuUsageInfo", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/CpuUsageInfo#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : IsParcel] CpuUsageInfo::write_to_parcel(
  self : CpuUsageInfo,
  out : T,
  flags : Int32,
) -> Unit {
  m_cpu_usage_info__write_to_parcel.invoke_void_obj_i32(
    self.0,
    out.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] CpuUsageInfo::cast(obj : T) -> CpuUsageInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
