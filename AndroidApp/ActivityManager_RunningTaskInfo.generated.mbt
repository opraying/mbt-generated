///|
/// Information you can retrieve about a particular task that is currently "running" in the system.
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.RunningTaskInfo>
/// java: android.app.ActivityManager$RunningTaskInfo
pub struct ActivityManager_RunningTaskInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ActivityManager_RunningTaskInfo with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActivityManager_RunningTaskInfo with fn from_jobject(
  obj,
) {
  ActivityManager_RunningTaskInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActivityManager_RunningTaskInfo with fn static_class_name() {
  Some(b"android/app/ActivityManager$RunningTaskInfo")
}

///|
pub impl Eq for ActivityManager_RunningTaskInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ActivityManager_RunningTaskInfo with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActivityManager_RunningTaskInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActivityManager_RunningTaskInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActivityManager_RunningTaskInfo with Eq::{equal, not_equal}

///|
pub extend ActivityManager_RunningTaskInfo with Hash::{hash_combine, hash}

///|
pub extend ActivityManager_RunningTaskInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for ActivityManager_RunningTaskInfo with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ActivityManager_RunningTaskInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActivityManager_RunningTaskInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsActivityManager_RunningTaskInfo {
  fn as_activity_manager_running_task_info(Self) -> ActivityManager_RunningTaskInfo
}

///|
pub impl IsActivityManager_RunningTaskInfo for ActivityManager_RunningTaskInfo with fn as_activity_manager_running_task_info(
  self,
) {
  self
}

///|
pub extend ActivityManager_RunningTaskInfo with IsActivityManager_RunningTaskInfo::{
  as_activity_manager_running_task_info,
}

///|
pub impl IsTaskInfo for ActivityManager_RunningTaskInfo with fn as_task_info(
  self,
) {
  TaskInfo::from_jobject(self.0)
}

///|
pub extend ActivityManager_RunningTaskInfo with IsTaskInfo::{as_task_info}

///|
pub impl @AndroidOs.IsParcelable for ActivityManager_RunningTaskInfo with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend ActivityManager_RunningTaskInfo with @AndroidOs.IsParcelable::{
  as_parcelable,
}

///|
pub impl @JavaLang.IsObject for ActivityManager_RunningTaskInfo with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ActivityManager_RunningTaskInfo with @JavaLang.IsObject::{as_object}

///|
let f_activity_manager_running_task_info__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/ActivityManager$RunningTaskInfo", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/app/ActivityManager$RunningTaskInfo;>;
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.RunningTaskInfo#CREATOR>
pub fn ActivityManager_RunningTaskInfo::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_activity_manager_running_task_info__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
let f_activity_manager_running_task_info__description : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/ActivityManager$RunningTaskInfo", b"description", b"Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.RunningTaskInfo#description>
pub fn ActivityManager_RunningTaskInfo::get_description(
  self : ActivityManager_RunningTaskInfo,
) -> @JavaLang.CharSequence? {
  match f_activity_manager_running_task_info__description.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
pub fn ActivityManager_RunningTaskInfo::set_description(
  self : ActivityManager_RunningTaskInfo,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_activity_manager_running_task_info__description.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let f_activity_manager_running_task_info__id : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/ActivityManager$RunningTaskInfo", b"id", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.RunningTaskInfo#id>
pub fn ActivityManager_RunningTaskInfo::get_id(
  self : ActivityManager_RunningTaskInfo,
) -> Int32 {
  f_activity_manager_running_task_info__id.get_i32(self.0)
}

///|
pub fn ActivityManager_RunningTaskInfo::set_id(
  self : ActivityManager_RunningTaskInfo,
  value : Int32,
) -> Unit {
  f_activity_manager_running_task_info__id.set_i32(self.0, value)
}

///|
let f_activity_manager_running_task_info__num_running : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/ActivityManager$RunningTaskInfo", b"numRunning", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.RunningTaskInfo#numRunning>
pub fn ActivityManager_RunningTaskInfo::get_num_running(
  self : ActivityManager_RunningTaskInfo,
) -> Int32 {
  f_activity_manager_running_task_info__num_running.get_i32(self.0)
}

///|
pub fn ActivityManager_RunningTaskInfo::set_num_running(
  self : ActivityManager_RunningTaskInfo,
  value : Int32,
) -> Unit {
  f_activity_manager_running_task_info__num_running.set_i32(self.0, value)
}

///|
let f_activity_manager_running_task_info__thumbnail : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/ActivityManager$RunningTaskInfo", b"thumbnail", b"Landroid/graphics/Bitmap;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.RunningTaskInfo#thumbnail>
pub fn ActivityManager_RunningTaskInfo::get_thumbnail(
  self : ActivityManager_RunningTaskInfo,
) -> @AndroidGraphics.Bitmap? {
  match f_activity_manager_running_task_info__thumbnail.get_obj(self.0) {
    None => None
    Some(obj) => Some(@AndroidGraphics.Bitmap::from_jobject(obj))
  }
}

///|
pub fn ActivityManager_RunningTaskInfo::set_thumbnail(
  self : ActivityManager_RunningTaskInfo,
  value : @AndroidGraphics.Bitmap,
) -> Unit {
  f_activity_manager_running_task_info__thumbnail.set_obj(
    self.0,
    Some(value.as_jobject()),
  )
}

///|
let m_activity_manager_running_task_info__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager$RunningTaskInfo", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.RunningTaskInfo#describeContents()>
pub fn ActivityManager_RunningTaskInfo::describe_contents(
  self : ActivityManager_RunningTaskInfo,
) -> Int32 {
  let value = m_activity_manager_running_task_info__describe_contents.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_activity_manager_running_task_info__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager$RunningTaskInfo", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.RunningTaskInfo#RunningTaskInfo()>
pub fn ActivityManager_RunningTaskInfo::new() -> ActivityManager_RunningTaskInfo {
  let made = m_activity_manager_running_task_info__new.invoke_new_0()
  match made {
    Some(obj) => ActivityManager_RunningTaskInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ActivityManager_RunningTaskInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_activity_manager_running_task_info__read_from_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager$RunningTaskInfo", b"readFromParcel", b"(Landroid/os/Parcel;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.RunningTaskInfo#readFromParcel(android.os.Parcel)>
pub fn[T : @AndroidOs.IsParcel] ActivityManager_RunningTaskInfo::read_from_parcel(
  self : ActivityManager_RunningTaskInfo,
  source : T,
) -> Unit {
  m_activity_manager_running_task_info__read_from_parcel.invoke_void_obj(
    self.0,
    source.as_parcel().as_jobject(),
  )
}

///|
let m_activity_manager_running_task_info__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager$RunningTaskInfo", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.RunningTaskInfo#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] ActivityManager_RunningTaskInfo::write_to_parcel(
  self : ActivityManager_RunningTaskInfo,
  dest : T,
  flags : Int32,
) -> Unit {
  m_activity_manager_running_task_info__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ActivityManager_RunningTaskInfo::cast(
  obj : T,
) -> ActivityManager_RunningTaskInfo? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Whether this task is visible.
/// Since: Android 32 (API 32) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/TaskInfo#isVisible()>
pub fn ActivityManager_RunningTaskInfo::is_visible(
  self : ActivityManager_RunningTaskInfo,
) -> Bool raise @JniRuntime.JniError {
  self.as_task_info().is_visible()
}

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/TaskInfo#toString()>
pub fn ActivityManager_RunningTaskInfo::to_string_(
  self : ActivityManager_RunningTaskInfo,
) -> String? raise @JniRuntime.JniError {
  self.as_task_info().to_string_()
}
