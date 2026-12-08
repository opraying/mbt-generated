///|
/// Information you can retrieve about any processes that are in an error condition.
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.ProcessErrorStateInfo>
/// java: android.app.ActivityManager$ProcessErrorStateInfo
pub struct ActivityManager_ProcessErrorStateInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ActivityManager_ProcessErrorStateInfo with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActivityManager_ProcessErrorStateInfo with fn from_jobject(
  obj,
) {
  ActivityManager_ProcessErrorStateInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActivityManager_ProcessErrorStateInfo with fn static_class_name() {
  Some(b"android/app/ActivityManager$ProcessErrorStateInfo")
}

///|
pub impl Eq for ActivityManager_ProcessErrorStateInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ActivityManager_ProcessErrorStateInfo with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActivityManager_ProcessErrorStateInfo with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActivityManager_ProcessErrorStateInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActivityManager_ProcessErrorStateInfo with Eq::{equal, not_equal}

///|
pub extend ActivityManager_ProcessErrorStateInfo with Hash::{hash_combine, hash}

///|
pub extend ActivityManager_ProcessErrorStateInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for ActivityManager_ProcessErrorStateInfo with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ActivityManager_ProcessErrorStateInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActivityManager_ProcessErrorStateInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsActivityManager_ProcessErrorStateInfo {
  fn as_activity_manager_process_error_state_info(Self) -> ActivityManager_ProcessErrorStateInfo
}

///|
pub impl IsActivityManager_ProcessErrorStateInfo for ActivityManager_ProcessErrorStateInfo with fn as_activity_manager_process_error_state_info(
  self,
) {
  self
}

///|
pub extend ActivityManager_ProcessErrorStateInfo with IsActivityManager_ProcessErrorStateInfo::{
  as_activity_manager_process_error_state_info,
}

///|
pub impl @AndroidOs.IsParcelable for ActivityManager_ProcessErrorStateInfo with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend ActivityManager_ProcessErrorStateInfo with @AndroidOs.IsParcelable::{
  as_parcelable,
}

///|
pub impl @JavaLang.IsObject for ActivityManager_ProcessErrorStateInfo with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ActivityManager_ProcessErrorStateInfo with @JavaLang.IsObject::{
  as_object,
}

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.ProcessErrorStateInfo#CRASHED>
pub const ActivityManager_ProcessErrorStateInfo_CRASHED : Int32 = 1

///|
let f_activity_manager_process_error_state_info__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/ActivityManager$ProcessErrorStateInfo", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/app/ActivityManager$ProcessErrorStateInfo;>;
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.ProcessErrorStateInfo#CREATOR>
pub fn ActivityManager_ProcessErrorStateInfo::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_activity_manager_process_error_state_info__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.ProcessErrorStateInfo#NOT_RESPONDING>
pub const ActivityManager_ProcessErrorStateInfo_NOT_RESPONDING : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.ProcessErrorStateInfo#NO_ERROR>
pub const ActivityManager_ProcessErrorStateInfo_NO_ERROR : Int32 = 0

///|
let f_activity_manager_process_error_state_info__condition : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/ActivityManager$ProcessErrorStateInfo", b"condition", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.ProcessErrorStateInfo#condition>
pub fn ActivityManager_ProcessErrorStateInfo::get_condition(
  self : ActivityManager_ProcessErrorStateInfo,
) -> Int32 {
  f_activity_manager_process_error_state_info__condition.get_i32(self.0)
}

///|
pub fn ActivityManager_ProcessErrorStateInfo::set_condition(
  self : ActivityManager_ProcessErrorStateInfo,
  value : Int32,
) -> Unit {
  f_activity_manager_process_error_state_info__condition.set_i32(self.0, value)
}

///|
let f_activity_manager_process_error_state_info__crash_data : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/ActivityManager$ProcessErrorStateInfo", b"crashData", b"[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.ProcessErrorStateInfo#crashData>
pub fn ActivityManager_ProcessErrorStateInfo::get_crash_data(
  self : ActivityManager_ProcessErrorStateInfo,
) -> @JniRuntime.JByteArray? {
  match
    f_activity_manager_process_error_state_info__crash_data.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
pub fn ActivityManager_ProcessErrorStateInfo::set_crash_data(
  self : ActivityManager_ProcessErrorStateInfo,
  value : @JniRuntime.JByteArray,
) -> Unit {
  f_activity_manager_process_error_state_info__crash_data.set_obj(
    self.0,
    Some(value.as_jobject()),
  )
}

///|
let f_activity_manager_process_error_state_info__long_msg : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/ActivityManager$ProcessErrorStateInfo", b"longMsg", b"Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.ProcessErrorStateInfo#longMsg>
pub fn ActivityManager_ProcessErrorStateInfo::get_long_msg(
  self : ActivityManager_ProcessErrorStateInfo,
) -> String? {
  match f_activity_manager_process_error_state_info__long_msg.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn ActivityManager_ProcessErrorStateInfo::set_long_msg(
  self : ActivityManager_ProcessErrorStateInfo,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_activity_manager_process_error_state_info__long_msg.set_obj(
    self.0,
    Some(held),
  )
  @JniRuntime.keepalive(held)
}

///|
let f_activity_manager_process_error_state_info__pid : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/ActivityManager$ProcessErrorStateInfo", b"pid", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.ProcessErrorStateInfo#pid>
pub fn ActivityManager_ProcessErrorStateInfo::get_pid(
  self : ActivityManager_ProcessErrorStateInfo,
) -> Int32 {
  f_activity_manager_process_error_state_info__pid.get_i32(self.0)
}

///|
pub fn ActivityManager_ProcessErrorStateInfo::set_pid(
  self : ActivityManager_ProcessErrorStateInfo,
  value : Int32,
) -> Unit {
  f_activity_manager_process_error_state_info__pid.set_i32(self.0, value)
}

///|
let f_activity_manager_process_error_state_info__process_name : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/ActivityManager$ProcessErrorStateInfo", b"processName", b"Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.ProcessErrorStateInfo#processName>
pub fn ActivityManager_ProcessErrorStateInfo::get_process_name(
  self : ActivityManager_ProcessErrorStateInfo,
) -> String? {
  match
    f_activity_manager_process_error_state_info__process_name.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn ActivityManager_ProcessErrorStateInfo::set_process_name(
  self : ActivityManager_ProcessErrorStateInfo,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_activity_manager_process_error_state_info__process_name.set_obj(
    self.0,
    Some(held),
  )
  @JniRuntime.keepalive(held)
}

///|
let f_activity_manager_process_error_state_info__short_msg : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/ActivityManager$ProcessErrorStateInfo", b"shortMsg", b"Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.ProcessErrorStateInfo#shortMsg>
pub fn ActivityManager_ProcessErrorStateInfo::get_short_msg(
  self : ActivityManager_ProcessErrorStateInfo,
) -> String? {
  match f_activity_manager_process_error_state_info__short_msg.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn ActivityManager_ProcessErrorStateInfo::set_short_msg(
  self : ActivityManager_ProcessErrorStateInfo,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_activity_manager_process_error_state_info__short_msg.set_obj(
    self.0,
    Some(held),
  )
  @JniRuntime.keepalive(held)
}

///|
let f_activity_manager_process_error_state_info__stack_trace : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/ActivityManager$ProcessErrorStateInfo", b"stackTrace", b"Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.ProcessErrorStateInfo#stackTrace>
pub fn ActivityManager_ProcessErrorStateInfo::get_stack_trace(
  self : ActivityManager_ProcessErrorStateInfo,
) -> String? {
  match
    f_activity_manager_process_error_state_info__stack_trace.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn ActivityManager_ProcessErrorStateInfo::set_stack_trace(
  self : ActivityManager_ProcessErrorStateInfo,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_activity_manager_process_error_state_info__stack_trace.set_obj(
    self.0,
    Some(held),
  )
  @JniRuntime.keepalive(held)
}

///|
let f_activity_manager_process_error_state_info__tag : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/ActivityManager$ProcessErrorStateInfo", b"tag", b"Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.ProcessErrorStateInfo#tag>
pub fn ActivityManager_ProcessErrorStateInfo::get_tag(
  self : ActivityManager_ProcessErrorStateInfo,
) -> String? {
  match f_activity_manager_process_error_state_info__tag.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn ActivityManager_ProcessErrorStateInfo::set_tag(
  self : ActivityManager_ProcessErrorStateInfo,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_activity_manager_process_error_state_info__tag.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let f_activity_manager_process_error_state_info__uid : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/ActivityManager$ProcessErrorStateInfo", b"uid", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.ProcessErrorStateInfo#uid>
pub fn ActivityManager_ProcessErrorStateInfo::get_uid(
  self : ActivityManager_ProcessErrorStateInfo,
) -> Int32 {
  f_activity_manager_process_error_state_info__uid.get_i32(self.0)
}

///|
pub fn ActivityManager_ProcessErrorStateInfo::set_uid(
  self : ActivityManager_ProcessErrorStateInfo,
  value : Int32,
) -> Unit {
  f_activity_manager_process_error_state_info__uid.set_i32(self.0, value)
}

///|
let m_activity_manager_process_error_state_info__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager$ProcessErrorStateInfo", b"describeContents", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.ProcessErrorStateInfo#describeContents()>
pub fn ActivityManager_ProcessErrorStateInfo::describe_contents(
  self : ActivityManager_ProcessErrorStateInfo,
) -> Int32 {
  let value = m_activity_manager_process_error_state_info__describe_contents.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_activity_manager_process_error_state_info__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager$ProcessErrorStateInfo", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.ProcessErrorStateInfo#ProcessErrorStateInfo()>
pub fn ActivityManager_ProcessErrorStateInfo::new() -> ActivityManager_ProcessErrorStateInfo {
  let made = m_activity_manager_process_error_state_info__new.invoke_new_0()
  match made {
    Some(obj) => ActivityManager_ProcessErrorStateInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ActivityManager_ProcessErrorStateInfo::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_activity_manager_process_error_state_info__read_from_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager$ProcessErrorStateInfo", b"readFromParcel", b"(Landroid/os/Parcel;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.ProcessErrorStateInfo#readFromParcel(android.os.Parcel)>
pub fn[T : @AndroidOs.IsParcel] ActivityManager_ProcessErrorStateInfo::read_from_parcel(
  self : ActivityManager_ProcessErrorStateInfo,
  source : T,
) -> Unit {
  m_activity_manager_process_error_state_info__read_from_parcel.invoke_void_obj(
    self.0,
    source.as_parcel().as_jobject(),
  )
}

///|
let m_activity_manager_process_error_state_info__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager$ProcessErrorStateInfo", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.ProcessErrorStateInfo#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] ActivityManager_ProcessErrorStateInfo::write_to_parcel(
  self : ActivityManager_ProcessErrorStateInfo,
  dest : T,
  flags : Int32,
) -> Unit {
  m_activity_manager_process_error_state_info__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ActivityManager_ProcessErrorStateInfo::cast(
  obj : T,
) -> ActivityManager_ProcessErrorStateInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
