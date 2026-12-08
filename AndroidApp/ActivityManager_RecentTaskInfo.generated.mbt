///|
/// Information you can retrieve about tasks that the user has most recently started or visited.
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.RecentTaskInfo>
/// java: android.app.ActivityManager$RecentTaskInfo
pub struct ActivityManager_RecentTaskInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ActivityManager_RecentTaskInfo with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActivityManager_RecentTaskInfo with fn from_jobject(
  obj,
) {
  ActivityManager_RecentTaskInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActivityManager_RecentTaskInfo with fn static_class_name() {
  Some(b"android/app/ActivityManager$RecentTaskInfo")
}

///|
pub impl Eq for ActivityManager_RecentTaskInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ActivityManager_RecentTaskInfo with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActivityManager_RecentTaskInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActivityManager_RecentTaskInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActivityManager_RecentTaskInfo with Eq::{equal, not_equal}

///|
pub extend ActivityManager_RecentTaskInfo with Hash::{hash_combine, hash}

///|
pub extend ActivityManager_RecentTaskInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for ActivityManager_RecentTaskInfo with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ActivityManager_RecentTaskInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActivityManager_RecentTaskInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsActivityManager_RecentTaskInfo {
  fn as_activity_manager_recent_task_info(Self) -> ActivityManager_RecentTaskInfo
}

///|
pub impl IsActivityManager_RecentTaskInfo for ActivityManager_RecentTaskInfo with fn as_activity_manager_recent_task_info(
  self,
) {
  self
}

///|
pub extend ActivityManager_RecentTaskInfo with IsActivityManager_RecentTaskInfo::{
  as_activity_manager_recent_task_info,
}

///|
pub impl IsTaskInfo for ActivityManager_RecentTaskInfo with fn as_task_info(
  self,
) {
  TaskInfo::from_jobject(self.0)
}

///|
pub extend ActivityManager_RecentTaskInfo with IsTaskInfo::{as_task_info}

///|
pub impl @AndroidOs.IsParcelable for ActivityManager_RecentTaskInfo with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend ActivityManager_RecentTaskInfo with @AndroidOs.IsParcelable::{
  as_parcelable,
}

///|
pub impl @JavaLang.IsObject for ActivityManager_RecentTaskInfo with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ActivityManager_RecentTaskInfo with @JavaLang.IsObject::{as_object}

///|
let f_activity_manager_recent_task_info__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/ActivityManager$RecentTaskInfo", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/app/ActivityManager$RecentTaskInfo;>;
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.RecentTaskInfo#CREATOR>
pub fn ActivityManager_RecentTaskInfo::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_activity_manager_recent_task_info__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
let f_activity_manager_recent_task_info__affiliated_task_id : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/ActivityManager$RecentTaskInfo", b"affiliatedTaskId", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.RecentTaskInfo#affiliatedTaskId>
pub fn ActivityManager_RecentTaskInfo::get_affiliated_task_id(
  self : ActivityManager_RecentTaskInfo,
) -> Int32 {
  f_activity_manager_recent_task_info__affiliated_task_id.get_i32(self.0)
}

///|
pub fn ActivityManager_RecentTaskInfo::set_affiliated_task_id(
  self : ActivityManager_RecentTaskInfo,
  value : Int32,
) -> Unit {
  f_activity_manager_recent_task_info__affiliated_task_id.set_i32(self.0, value)
}

///|
let f_activity_manager_recent_task_info__description : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/ActivityManager$RecentTaskInfo", b"description", b"Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.RecentTaskInfo#description>
pub fn ActivityManager_RecentTaskInfo::get_description(
  self : ActivityManager_RecentTaskInfo,
) -> @JavaLang.CharSequence? {
  match f_activity_manager_recent_task_info__description.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
pub fn ActivityManager_RecentTaskInfo::set_description(
  self : ActivityManager_RecentTaskInfo,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_activity_manager_recent_task_info__description.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let f_activity_manager_recent_task_info__id : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/ActivityManager$RecentTaskInfo", b"id", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.RecentTaskInfo#id>
pub fn ActivityManager_RecentTaskInfo::get_id(
  self : ActivityManager_RecentTaskInfo,
) -> Int32 {
  f_activity_manager_recent_task_info__id.get_i32(self.0)
}

///|
pub fn ActivityManager_RecentTaskInfo::set_id(
  self : ActivityManager_RecentTaskInfo,
  value : Int32,
) -> Unit {
  f_activity_manager_recent_task_info__id.set_i32(self.0, value)
}

///|
let f_activity_manager_recent_task_info__persistent_id : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/ActivityManager$RecentTaskInfo", b"persistentId", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.RecentTaskInfo#persistentId>
pub fn ActivityManager_RecentTaskInfo::get_persistent_id(
  self : ActivityManager_RecentTaskInfo,
) -> Int32 {
  f_activity_manager_recent_task_info__persistent_id.get_i32(self.0)
}

///|
pub fn ActivityManager_RecentTaskInfo::set_persistent_id(
  self : ActivityManager_RecentTaskInfo,
  value : Int32,
) -> Unit {
  f_activity_manager_recent_task_info__persistent_id.set_i32(self.0, value)
}

///|
let m_activity_manager_recent_task_info__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager$RecentTaskInfo", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.RecentTaskInfo#describeContents()>
pub fn ActivityManager_RecentTaskInfo::describe_contents(
  self : ActivityManager_RecentTaskInfo,
) -> Int32 {
  let value = m_activity_manager_recent_task_info__describe_contents.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_activity_manager_recent_task_info__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager$RecentTaskInfo", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.RecentTaskInfo#RecentTaskInfo()>
pub fn ActivityManager_RecentTaskInfo::new() -> ActivityManager_RecentTaskInfo {
  let made = m_activity_manager_recent_task_info__new.invoke_new_0()
  match made {
    Some(obj) => ActivityManager_RecentTaskInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ActivityManager_RecentTaskInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_activity_manager_recent_task_info__read_from_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager$RecentTaskInfo", b"readFromParcel", b"(Landroid/os/Parcel;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.RecentTaskInfo#readFromParcel(android.os.Parcel)>
pub fn[T : @AndroidOs.IsParcel] ActivityManager_RecentTaskInfo::read_from_parcel(
  self : ActivityManager_RecentTaskInfo,
  source : T,
) -> Unit {
  m_activity_manager_recent_task_info__read_from_parcel.invoke_void_obj(
    self.0,
    source.as_parcel().as_jobject(),
  )
}

///|
let m_activity_manager_recent_task_info__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager$RecentTaskInfo", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.RecentTaskInfo#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] ActivityManager_RecentTaskInfo::write_to_parcel(
  self : ActivityManager_RecentTaskInfo,
  dest : T,
  flags : Int32,
) -> Unit {
  m_activity_manager_recent_task_info__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ActivityManager_RecentTaskInfo::cast(
  obj : T,
) -> ActivityManager_RecentTaskInfo? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Whether this task is visible.
/// Since: Android 32 (API 32) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/TaskInfo#isVisible()>
pub fn ActivityManager_RecentTaskInfo::is_visible(
  self : ActivityManager_RecentTaskInfo,
) -> Bool raise @JniRuntime.JniError {
  self.as_task_info().is_visible()
}

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/TaskInfo#toString()>
pub fn ActivityManager_RecentTaskInfo::to_string_(
  self : ActivityManager_RecentTaskInfo,
) -> String? raise @JniRuntime.JniError {
  self.as_task_info().to_string_()
}
