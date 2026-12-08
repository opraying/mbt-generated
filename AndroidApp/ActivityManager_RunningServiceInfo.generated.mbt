///|
/// Information you can retrieve about a particular Service that is currently running in the system.
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.RunningServiceInfo>
/// java: android.app.ActivityManager$RunningServiceInfo
pub struct ActivityManager_RunningServiceInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ActivityManager_RunningServiceInfo with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActivityManager_RunningServiceInfo with fn from_jobject(
  obj,
) {
  ActivityManager_RunningServiceInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActivityManager_RunningServiceInfo with fn static_class_name() {
  Some(b"android/app/ActivityManager$RunningServiceInfo")
}

///|
pub impl Eq for ActivityManager_RunningServiceInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ActivityManager_RunningServiceInfo with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActivityManager_RunningServiceInfo with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActivityManager_RunningServiceInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActivityManager_RunningServiceInfo with Eq::{equal, not_equal}

///|
pub extend ActivityManager_RunningServiceInfo with Hash::{hash_combine, hash}

///|
pub extend ActivityManager_RunningServiceInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for ActivityManager_RunningServiceInfo with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ActivityManager_RunningServiceInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActivityManager_RunningServiceInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsActivityManager_RunningServiceInfo {
  fn as_activity_manager_running_service_info(Self) -> ActivityManager_RunningServiceInfo
}

///|
pub impl IsActivityManager_RunningServiceInfo for ActivityManager_RunningServiceInfo with fn as_activity_manager_running_service_info(
  self,
) {
  self
}

///|
pub extend ActivityManager_RunningServiceInfo with IsActivityManager_RunningServiceInfo::{
  as_activity_manager_running_service_info,
}

///|
pub impl @AndroidOs.IsParcelable for ActivityManager_RunningServiceInfo with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend ActivityManager_RunningServiceInfo with @AndroidOs.IsParcelable::{
  as_parcelable,
}

///|
pub impl @JavaLang.IsObject for ActivityManager_RunningServiceInfo with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ActivityManager_RunningServiceInfo with @JavaLang.IsObject::{
  as_object,
}

///|
let f_activity_manager_running_service_info__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/ActivityManager$RunningServiceInfo", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/app/ActivityManager$RunningServiceInfo;>;
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.RunningServiceInfo#CREATOR>
pub fn ActivityManager_RunningServiceInfo::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_activity_manager_running_service_info__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.RunningServiceInfo#FLAG_FOREGROUND>
pub const ActivityManager_RunningServiceInfo_FLAG_FOREGROUND : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.RunningServiceInfo#FLAG_PERSISTENT_PROCESS>
pub const ActivityManager_RunningServiceInfo_FLAG_PERSISTENT_PROCESS : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.RunningServiceInfo#FLAG_STARTED>
pub const ActivityManager_RunningServiceInfo_FLAG_STARTED : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.RunningServiceInfo#FLAG_SYSTEM_PROCESS>
pub const ActivityManager_RunningServiceInfo_FLAG_SYSTEM_PROCESS : Int32 = 4

///|
let f_activity_manager_running_service_info__active_since : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/ActivityManager$RunningServiceInfo", b"activeSince", b"J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.RunningServiceInfo#activeSince>
pub fn ActivityManager_RunningServiceInfo::get_active_since(
  self : ActivityManager_RunningServiceInfo,
) -> Int64 {
  f_activity_manager_running_service_info__active_since.get_i64(self.0)
}

///|
pub fn ActivityManager_RunningServiceInfo::set_active_since(
  self : ActivityManager_RunningServiceInfo,
  value : Int64,
) -> Unit {
  f_activity_manager_running_service_info__active_since.set_i64(self.0, value)
}

///|
let f_activity_manager_running_service_info__client_count : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/ActivityManager$RunningServiceInfo", b"clientCount", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.RunningServiceInfo#clientCount>
pub fn ActivityManager_RunningServiceInfo::get_client_count(
  self : ActivityManager_RunningServiceInfo,
) -> Int32 {
  f_activity_manager_running_service_info__client_count.get_i32(self.0)
}

///|
pub fn ActivityManager_RunningServiceInfo::set_client_count(
  self : ActivityManager_RunningServiceInfo,
  value : Int32,
) -> Unit {
  f_activity_manager_running_service_info__client_count.set_i32(self.0, value)
}

///|
let f_activity_manager_running_service_info__client_label : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/ActivityManager$RunningServiceInfo", b"clientLabel", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.RunningServiceInfo#clientLabel>
pub fn ActivityManager_RunningServiceInfo::get_client_label(
  self : ActivityManager_RunningServiceInfo,
) -> Int32 {
  f_activity_manager_running_service_info__client_label.get_i32(self.0)
}

///|
pub fn ActivityManager_RunningServiceInfo::set_client_label(
  self : ActivityManager_RunningServiceInfo,
  value : Int32,
) -> Unit {
  f_activity_manager_running_service_info__client_label.set_i32(self.0, value)
}

///|
let f_activity_manager_running_service_info__client_package : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/ActivityManager$RunningServiceInfo", b"clientPackage", b"Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.RunningServiceInfo#clientPackage>
pub fn ActivityManager_RunningServiceInfo::get_client_package(
  self : ActivityManager_RunningServiceInfo,
) -> String? {
  match
    f_activity_manager_running_service_info__client_package.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn ActivityManager_RunningServiceInfo::set_client_package(
  self : ActivityManager_RunningServiceInfo,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_activity_manager_running_service_info__client_package.set_obj(
    self.0,
    Some(held),
  )
  @JniRuntime.keepalive(held)
}

///|
let f_activity_manager_running_service_info__crash_count : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/ActivityManager$RunningServiceInfo", b"crashCount", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.RunningServiceInfo#crashCount>
pub fn ActivityManager_RunningServiceInfo::get_crash_count(
  self : ActivityManager_RunningServiceInfo,
) -> Int32 {
  f_activity_manager_running_service_info__crash_count.get_i32(self.0)
}

///|
pub fn ActivityManager_RunningServiceInfo::set_crash_count(
  self : ActivityManager_RunningServiceInfo,
  value : Int32,
) -> Unit {
  f_activity_manager_running_service_info__crash_count.set_i32(self.0, value)
}

///|
let f_activity_manager_running_service_info__flags : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/ActivityManager$RunningServiceInfo", b"flags", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.RunningServiceInfo#flags>
pub fn ActivityManager_RunningServiceInfo::get_flags(
  self : ActivityManager_RunningServiceInfo,
) -> Int32 {
  f_activity_manager_running_service_info__flags.get_i32(self.0)
}

///|
pub fn ActivityManager_RunningServiceInfo::set_flags(
  self : ActivityManager_RunningServiceInfo,
  value : Int32,
) -> Unit {
  f_activity_manager_running_service_info__flags.set_i32(self.0, value)
}

///|
let f_activity_manager_running_service_info__foreground : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/ActivityManager$RunningServiceInfo", b"foreground", b"Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.RunningServiceInfo#foreground>
pub fn ActivityManager_RunningServiceInfo::get_foreground(
  self : ActivityManager_RunningServiceInfo,
) -> Bool {
  f_activity_manager_running_service_info__foreground.get_bool(self.0)
}

///|
pub fn ActivityManager_RunningServiceInfo::set_foreground(
  self : ActivityManager_RunningServiceInfo,
  value : Bool,
) -> Unit {
  f_activity_manager_running_service_info__foreground.set_bool(self.0, value)
}

///|
let f_activity_manager_running_service_info__last_activity_time : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/ActivityManager$RunningServiceInfo", b"lastActivityTime", b"J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.RunningServiceInfo#lastActivityTime>
pub fn ActivityManager_RunningServiceInfo::get_last_activity_time(
  self : ActivityManager_RunningServiceInfo,
) -> Int64 {
  f_activity_manager_running_service_info__last_activity_time.get_i64(self.0)
}

///|
pub fn ActivityManager_RunningServiceInfo::set_last_activity_time(
  self : ActivityManager_RunningServiceInfo,
  value : Int64,
) -> Unit {
  f_activity_manager_running_service_info__last_activity_time.set_i64(
    self.0,
    value,
  )
}

///|
let f_activity_manager_running_service_info__pid : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/ActivityManager$RunningServiceInfo", b"pid", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.RunningServiceInfo#pid>
pub fn ActivityManager_RunningServiceInfo::get_pid(
  self : ActivityManager_RunningServiceInfo,
) -> Int32 {
  f_activity_manager_running_service_info__pid.get_i32(self.0)
}

///|
pub fn ActivityManager_RunningServiceInfo::set_pid(
  self : ActivityManager_RunningServiceInfo,
  value : Int32,
) -> Unit {
  f_activity_manager_running_service_info__pid.set_i32(self.0, value)
}

///|
let f_activity_manager_running_service_info__process : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/ActivityManager$RunningServiceInfo", b"process", b"Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.RunningServiceInfo#process>
pub fn ActivityManager_RunningServiceInfo::get_process(
  self : ActivityManager_RunningServiceInfo,
) -> String? {
  match f_activity_manager_running_service_info__process.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn ActivityManager_RunningServiceInfo::set_process(
  self : ActivityManager_RunningServiceInfo,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_activity_manager_running_service_info__process.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let f_activity_manager_running_service_info__restarting : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/ActivityManager$RunningServiceInfo", b"restarting", b"J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.RunningServiceInfo#restarting>
pub fn ActivityManager_RunningServiceInfo::get_restarting(
  self : ActivityManager_RunningServiceInfo,
) -> Int64 {
  f_activity_manager_running_service_info__restarting.get_i64(self.0)
}

///|
pub fn ActivityManager_RunningServiceInfo::set_restarting(
  self : ActivityManager_RunningServiceInfo,
  value : Int64,
) -> Unit {
  f_activity_manager_running_service_info__restarting.set_i64(self.0, value)
}

///|
let f_activity_manager_running_service_info__service : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/ActivityManager$RunningServiceInfo", b"service", b"Landroid/content/ComponentName;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.RunningServiceInfo#service>
pub fn ActivityManager_RunningServiceInfo::get_service(
  self : ActivityManager_RunningServiceInfo,
) -> @AndroidContent.ComponentName? {
  match f_activity_manager_running_service_info__service.get_obj(self.0) {
    None => None
    Some(obj) => Some(@AndroidContent.ComponentName::from_jobject(obj))
  }
}

///|
pub fn ActivityManager_RunningServiceInfo::set_service(
  self : ActivityManager_RunningServiceInfo,
  value : @AndroidContent.ComponentName,
) -> Unit {
  f_activity_manager_running_service_info__service.set_obj(
    self.0,
    Some(value.as_jobject()),
  )
}

///|
let f_activity_manager_running_service_info__started : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/ActivityManager$RunningServiceInfo", b"started", b"Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.RunningServiceInfo#started>
pub fn ActivityManager_RunningServiceInfo::get_started(
  self : ActivityManager_RunningServiceInfo,
) -> Bool {
  f_activity_manager_running_service_info__started.get_bool(self.0)
}

///|
pub fn ActivityManager_RunningServiceInfo::set_started(
  self : ActivityManager_RunningServiceInfo,
  value : Bool,
) -> Unit {
  f_activity_manager_running_service_info__started.set_bool(self.0, value)
}

///|
let f_activity_manager_running_service_info__uid : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/ActivityManager$RunningServiceInfo", b"uid", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.RunningServiceInfo#uid>
pub fn ActivityManager_RunningServiceInfo::get_uid(
  self : ActivityManager_RunningServiceInfo,
) -> Int32 {
  f_activity_manager_running_service_info__uid.get_i32(self.0)
}

///|
pub fn ActivityManager_RunningServiceInfo::set_uid(
  self : ActivityManager_RunningServiceInfo,
  value : Int32,
) -> Unit {
  f_activity_manager_running_service_info__uid.set_i32(self.0, value)
}

///|
let m_activity_manager_running_service_info__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager$RunningServiceInfo", b"describeContents", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.RunningServiceInfo#describeContents()>
pub fn ActivityManager_RunningServiceInfo::describe_contents(
  self : ActivityManager_RunningServiceInfo,
) -> Int32 {
  let value = m_activity_manager_running_service_info__describe_contents.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_activity_manager_running_service_info__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager$RunningServiceInfo", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.RunningServiceInfo#RunningServiceInfo()>
pub fn ActivityManager_RunningServiceInfo::new() -> ActivityManager_RunningServiceInfo {
  let made = m_activity_manager_running_service_info__new.invoke_new_0()
  match made {
    Some(obj) => ActivityManager_RunningServiceInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ActivityManager_RunningServiceInfo::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_activity_manager_running_service_info__read_from_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager$RunningServiceInfo", b"readFromParcel", b"(Landroid/os/Parcel;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.RunningServiceInfo#readFromParcel(android.os.Parcel)>
pub fn[T : @AndroidOs.IsParcel] ActivityManager_RunningServiceInfo::read_from_parcel(
  self : ActivityManager_RunningServiceInfo,
  source : T,
) -> Unit {
  m_activity_manager_running_service_info__read_from_parcel.invoke_void_obj(
    self.0,
    source.as_parcel().as_jobject(),
  )
}

///|
let m_activity_manager_running_service_info__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager$RunningServiceInfo", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.RunningServiceInfo#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] ActivityManager_RunningServiceInfo::write_to_parcel(
  self : ActivityManager_RunningServiceInfo,
  dest : T,
  flags : Int32,
) -> Unit {
  m_activity_manager_running_service_info__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ActivityManager_RunningServiceInfo::cast(
  obj : T,
) -> ActivityManager_RunningServiceInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
