///|
/// Information you can retrieve about a running process.
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.RunningAppProcessInfo>
/// java: android.app.ActivityManager$RunningAppProcessInfo
pub struct ActivityManager_RunningAppProcessInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ActivityManager_RunningAppProcessInfo with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActivityManager_RunningAppProcessInfo with fn from_jobject(
  obj,
) {
  ActivityManager_RunningAppProcessInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActivityManager_RunningAppProcessInfo with fn static_class_name() {
  Some(b"android/app/ActivityManager$RunningAppProcessInfo")
}

///|
pub impl Eq for ActivityManager_RunningAppProcessInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ActivityManager_RunningAppProcessInfo with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActivityManager_RunningAppProcessInfo with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActivityManager_RunningAppProcessInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActivityManager_RunningAppProcessInfo with Eq::{equal, not_equal}

///|
pub extend ActivityManager_RunningAppProcessInfo with Hash::{hash_combine, hash}

///|
pub extend ActivityManager_RunningAppProcessInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for ActivityManager_RunningAppProcessInfo with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ActivityManager_RunningAppProcessInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActivityManager_RunningAppProcessInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsActivityManager_RunningAppProcessInfo {
  fn as_activity_manager_running_app_process_info(Self) -> ActivityManager_RunningAppProcessInfo
}

///|
pub impl IsActivityManager_RunningAppProcessInfo for ActivityManager_RunningAppProcessInfo with fn as_activity_manager_running_app_process_info(
  self,
) {
  self
}

///|
pub extend ActivityManager_RunningAppProcessInfo with IsActivityManager_RunningAppProcessInfo::{
  as_activity_manager_running_app_process_info,
}

///|
pub impl @AndroidOs.IsParcelable for ActivityManager_RunningAppProcessInfo with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend ActivityManager_RunningAppProcessInfo with @AndroidOs.IsParcelable::{
  as_parcelable,
}

///|
pub impl @JavaLang.IsObject for ActivityManager_RunningAppProcessInfo with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ActivityManager_RunningAppProcessInfo with @JavaLang.IsObject::{
  as_object,
}

///|
let f_activity_manager_running_app_process_info__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/ActivityManager$RunningAppProcessInfo", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/app/ActivityManager$RunningAppProcessInfo;>;
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.RunningAppProcessInfo#CREATOR>
pub fn ActivityManager_RunningAppProcessInfo::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_activity_manager_running_app_process_info__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.RunningAppProcessInfo#IMPORTANCE_BACKGROUND>
pub const ActivityManager_RunningAppProcessInfo_IMPORTANCE_BACKGROUND : Int32 = 400

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.RunningAppProcessInfo#IMPORTANCE_CACHED>
pub const ActivityManager_RunningAppProcessInfo_IMPORTANCE_CACHED : Int32 = 400

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.RunningAppProcessInfo#IMPORTANCE_CANT_SAVE_STATE>
pub const ActivityManager_RunningAppProcessInfo_IMPORTANCE_CANT_SAVE_STATE : Int32 = 350

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.RunningAppProcessInfo#IMPORTANCE_EMPTY>
pub const ActivityManager_RunningAppProcessInfo_IMPORTANCE_EMPTY : Int32 = 500

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.RunningAppProcessInfo#IMPORTANCE_FOREGROUND>
pub const ActivityManager_RunningAppProcessInfo_IMPORTANCE_FOREGROUND : Int32 = 100

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.RunningAppProcessInfo#IMPORTANCE_FOREGROUND_SERVICE>
pub const ActivityManager_RunningAppProcessInfo_IMPORTANCE_FOREGROUND_SERVICE : Int32 = 125

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.RunningAppProcessInfo#IMPORTANCE_GONE>
pub const ActivityManager_RunningAppProcessInfo_IMPORTANCE_GONE : Int32 = 1000

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.RunningAppProcessInfo#IMPORTANCE_PERCEPTIBLE>
pub const ActivityManager_RunningAppProcessInfo_IMPORTANCE_PERCEPTIBLE : Int32 = 230

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.RunningAppProcessInfo#IMPORTANCE_PERCEPTIBLE_PRE_26>
pub const ActivityManager_RunningAppProcessInfo_IMPORTANCE_PERCEPTIBLE_PRE_26 : Int32 = 130

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.RunningAppProcessInfo#IMPORTANCE_SERVICE>
pub const ActivityManager_RunningAppProcessInfo_IMPORTANCE_SERVICE : Int32 = 300

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.RunningAppProcessInfo#IMPORTANCE_TOP_SLEEPING>
pub const ActivityManager_RunningAppProcessInfo_IMPORTANCE_TOP_SLEEPING : Int32 = 325

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.RunningAppProcessInfo#IMPORTANCE_TOP_SLEEPING_PRE_28>
pub const ActivityManager_RunningAppProcessInfo_IMPORTANCE_TOP_SLEEPING_PRE_28 : Int32 = 150

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.RunningAppProcessInfo#IMPORTANCE_VISIBLE>
pub const ActivityManager_RunningAppProcessInfo_IMPORTANCE_VISIBLE : Int32 = 200

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.RunningAppProcessInfo#REASON_PROVIDER_IN_USE>
pub const ActivityManager_RunningAppProcessInfo_REASON_PROVIDER_IN_USE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.RunningAppProcessInfo#REASON_SERVICE_IN_USE>
pub const ActivityManager_RunningAppProcessInfo_REASON_SERVICE_IN_USE : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.RunningAppProcessInfo#REASON_UNKNOWN>
pub const ActivityManager_RunningAppProcessInfo_REASON_UNKNOWN : Int32 = 0

///|
let f_activity_manager_running_app_process_info__importance : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/ActivityManager$RunningAppProcessInfo", b"importance", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.RunningAppProcessInfo#importance>
pub fn ActivityManager_RunningAppProcessInfo::get_importance(
  self : ActivityManager_RunningAppProcessInfo,
) -> Int32 {
  f_activity_manager_running_app_process_info__importance.get_i32(self.0)
}

///|
pub fn ActivityManager_RunningAppProcessInfo::set_importance(
  self : ActivityManager_RunningAppProcessInfo,
  value : Int32,
) -> Unit {
  f_activity_manager_running_app_process_info__importance.set_i32(self.0, value)
}

///|
let f_activity_manager_running_app_process_info__importance_reason_code : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/ActivityManager$RunningAppProcessInfo", b"importanceReasonCode",
  b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.RunningAppProcessInfo#importanceReasonCode>
pub fn ActivityManager_RunningAppProcessInfo::get_importance_reason_code(
  self : ActivityManager_RunningAppProcessInfo,
) -> Int32 {
  f_activity_manager_running_app_process_info__importance_reason_code.get_i32(
    self.0,
  )
}

///|
pub fn ActivityManager_RunningAppProcessInfo::set_importance_reason_code(
  self : ActivityManager_RunningAppProcessInfo,
  value : Int32,
) -> Unit {
  f_activity_manager_running_app_process_info__importance_reason_code.set_i32(
    self.0,
    value,
  )
}

///|
let f_activity_manager_running_app_process_info__importance_reason_component : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/ActivityManager$RunningAppProcessInfo", b"importanceReasonComponent",
  b"Landroid/content/ComponentName;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.RunningAppProcessInfo#importanceReasonComponent>
pub fn ActivityManager_RunningAppProcessInfo::get_importance_reason_component(
  self : ActivityManager_RunningAppProcessInfo,
) -> @AndroidContent.ComponentName? {
  match
    f_activity_manager_running_app_process_info__importance_reason_component.get_obj(
      self.0,
    ) {
    None => None
    Some(obj) => Some(@AndroidContent.ComponentName::from_jobject(obj))
  }
}

///|
pub fn ActivityManager_RunningAppProcessInfo::set_importance_reason_component(
  self : ActivityManager_RunningAppProcessInfo,
  value : @AndroidContent.ComponentName,
) -> Unit {
  f_activity_manager_running_app_process_info__importance_reason_component.set_obj(
    self.0,
    Some(value.as_jobject()),
  )
}

///|
let f_activity_manager_running_app_process_info__importance_reason_pid : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/ActivityManager$RunningAppProcessInfo", b"importanceReasonPid", b"I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.RunningAppProcessInfo#importanceReasonPid>
pub fn ActivityManager_RunningAppProcessInfo::get_importance_reason_pid(
  self : ActivityManager_RunningAppProcessInfo,
) -> Int32 {
  f_activity_manager_running_app_process_info__importance_reason_pid.get_i32(
    self.0,
  )
}

///|
pub fn ActivityManager_RunningAppProcessInfo::set_importance_reason_pid(
  self : ActivityManager_RunningAppProcessInfo,
  value : Int32,
) -> Unit {
  f_activity_manager_running_app_process_info__importance_reason_pid.set_i32(
    self.0,
    value,
  )
}

///|
let f_activity_manager_running_app_process_info__last_trim_level : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/ActivityManager$RunningAppProcessInfo", b"lastTrimLevel", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.RunningAppProcessInfo#lastTrimLevel>
pub fn ActivityManager_RunningAppProcessInfo::get_last_trim_level(
  self : ActivityManager_RunningAppProcessInfo,
) -> Int32 {
  f_activity_manager_running_app_process_info__last_trim_level.get_i32(self.0)
}

///|
pub fn ActivityManager_RunningAppProcessInfo::set_last_trim_level(
  self : ActivityManager_RunningAppProcessInfo,
  value : Int32,
) -> Unit {
  f_activity_manager_running_app_process_info__last_trim_level.set_i32(
    self.0,
    value,
  )
}

///|
let f_activity_manager_running_app_process_info__lru : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/ActivityManager$RunningAppProcessInfo", b"lru", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.RunningAppProcessInfo#lru>
pub fn ActivityManager_RunningAppProcessInfo::get_lru(
  self : ActivityManager_RunningAppProcessInfo,
) -> Int32 {
  f_activity_manager_running_app_process_info__lru.get_i32(self.0)
}

///|
pub fn ActivityManager_RunningAppProcessInfo::set_lru(
  self : ActivityManager_RunningAppProcessInfo,
  value : Int32,
) -> Unit {
  f_activity_manager_running_app_process_info__lru.set_i32(self.0, value)
}

///|
let f_activity_manager_running_app_process_info__pid : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/ActivityManager$RunningAppProcessInfo", b"pid", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.RunningAppProcessInfo#pid>
pub fn ActivityManager_RunningAppProcessInfo::get_pid(
  self : ActivityManager_RunningAppProcessInfo,
) -> Int32 {
  f_activity_manager_running_app_process_info__pid.get_i32(self.0)
}

///|
pub fn ActivityManager_RunningAppProcessInfo::set_pid(
  self : ActivityManager_RunningAppProcessInfo,
  value : Int32,
) -> Unit {
  f_activity_manager_running_app_process_info__pid.set_i32(self.0, value)
}

///|
let f_activity_manager_running_app_process_info__pkg_list : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/ActivityManager$RunningAppProcessInfo", b"pkgList", b"[Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.RunningAppProcessInfo#pkgList>
pub fn ActivityManager_RunningAppProcessInfo::get_pkg_list(
  self : ActivityManager_RunningAppProcessInfo,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  match f_activity_manager_running_app_process_info__pkg_list.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn ActivityManager_RunningAppProcessInfo::set_pkg_list(
  self : ActivityManager_RunningAppProcessInfo,
  value : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> Unit {
  f_activity_manager_running_app_process_info__pkg_list.set_obj(
    self.0,
    Some(value.as_jobject()),
  )
}

///|
let f_activity_manager_running_app_process_info__process_name : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/ActivityManager$RunningAppProcessInfo", b"processName", b"Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.RunningAppProcessInfo#processName>
pub fn ActivityManager_RunningAppProcessInfo::get_process_name(
  self : ActivityManager_RunningAppProcessInfo,
) -> String? {
  match
    f_activity_manager_running_app_process_info__process_name.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn ActivityManager_RunningAppProcessInfo::set_process_name(
  self : ActivityManager_RunningAppProcessInfo,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_activity_manager_running_app_process_info__process_name.set_obj(
    self.0,
    Some(held),
  )
  @JniRuntime.keepalive(held)
}

///|
let f_activity_manager_running_app_process_info__uid : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/ActivityManager$RunningAppProcessInfo", b"uid", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.RunningAppProcessInfo#uid>
pub fn ActivityManager_RunningAppProcessInfo::get_uid(
  self : ActivityManager_RunningAppProcessInfo,
) -> Int32 {
  f_activity_manager_running_app_process_info__uid.get_i32(self.0)
}

///|
pub fn ActivityManager_RunningAppProcessInfo::set_uid(
  self : ActivityManager_RunningAppProcessInfo,
  value : Int32,
) -> Unit {
  f_activity_manager_running_app_process_info__uid.set_i32(self.0, value)
}

///|
let m_activity_manager_running_app_process_info__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager$RunningAppProcessInfo", b"describeContents", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.RunningAppProcessInfo#describeContents()>
pub fn ActivityManager_RunningAppProcessInfo::describe_contents(
  self : ActivityManager_RunningAppProcessInfo,
) -> Int32 {
  let value = m_activity_manager_running_app_process_info__describe_contents.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_activity_manager_running_app_process_info__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager$RunningAppProcessInfo", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.RunningAppProcessInfo#RunningAppProcessInfo()>
pub fn ActivityManager_RunningAppProcessInfo::new() -> ActivityManager_RunningAppProcessInfo {
  let made = m_activity_manager_running_app_process_info__new.invoke_new_0()
  match made {
    Some(obj) => ActivityManager_RunningAppProcessInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ActivityManager_RunningAppProcessInfo::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_activity_manager_running_app_process_info__new_string_int_array_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager$RunningAppProcessInfo", b"<init>", b"(Ljava/lang/String;I[Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.RunningAppProcessInfo#RunningAppProcessInfo(java.lang.String,%20int,%20java.lang.String[])>
pub fn ActivityManager_RunningAppProcessInfo::new_string_int_array_string(
  p_process_name : String,
  p_pid : Int32,
  p_arr : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> ActivityManager_RunningAppProcessInfo {
  let args = m_activity_manager_running_app_process_info__new_string_int_array_string.borrow_args(
    3,
  )
  args.set_string(0, p_process_name)
  args.set_i32(1, p_pid)
  let held2 = p_arr.as_jobject()
  args.set_obj(2, held2)
  let made = m_activity_manager_running_app_process_info__new_string_int_array_string.invoke_new(
    args,
  )
  args.drop_locals()
  m_activity_manager_running_app_process_info__new_string_int_array_string.release_args()
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => ActivityManager_RunningAppProcessInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ActivityManager_RunningAppProcessInfo::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_activity_manager_running_app_process_info__read_from_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager$RunningAppProcessInfo", b"readFromParcel", b"(Landroid/os/Parcel;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.RunningAppProcessInfo#readFromParcel(android.os.Parcel)>
pub fn[T : @AndroidOs.IsParcel] ActivityManager_RunningAppProcessInfo::read_from_parcel(
  self : ActivityManager_RunningAppProcessInfo,
  source : T,
) -> Unit {
  m_activity_manager_running_app_process_info__read_from_parcel.invoke_void_obj(
    self.0,
    source.as_parcel().as_jobject(),
  )
}

///|
let m_activity_manager_running_app_process_info__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager$RunningAppProcessInfo", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.RunningAppProcessInfo#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] ActivityManager_RunningAppProcessInfo::write_to_parcel(
  self : ActivityManager_RunningAppProcessInfo,
  dest : T,
  flags : Int32,
) -> Unit {
  m_activity_manager_running_app_process_info__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ActivityManager_RunningAppProcessInfo::cast(
  obj : T,
) -> ActivityManager_RunningAppProcessInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
