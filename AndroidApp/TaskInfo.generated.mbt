///|
/// Stores information about a particular Task.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/TaskInfo>
/// java: android.app.TaskInfo
pub struct TaskInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TaskInfo with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TaskInfo with fn from_jobject(obj) {
  TaskInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for TaskInfo with fn static_class_name() {
  Some(b"android/app/TaskInfo")
}

///|
pub impl Eq for TaskInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TaskInfo with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TaskInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TaskInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TaskInfo with Eq::{equal, not_equal}

///|
pub extend TaskInfo with Hash::{hash_combine, hash}

///|
pub extend TaskInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for TaskInfo with fn to_repr(self) {
  @debug.Repr::opaque_("TaskInfo", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend TaskInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsTaskInfo {
  fn as_task_info(Self) -> TaskInfo
}

///|
pub impl IsTaskInfo for TaskInfo with fn as_task_info(self) {
  self
}

///|
pub extend TaskInfo with IsTaskInfo::{as_task_info}

///|
pub impl @JavaLang.IsObject for TaskInfo with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TaskInfo with @JavaLang.IsObject::{as_object}

///|
let f_task_info__base_activity : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/TaskInfo", b"baseActivity", b"Landroid/content/ComponentName;", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/TaskInfo#baseActivity>
pub fn TaskInfo::get_base_activity(
  self : TaskInfo,
) -> @AndroidContent.ComponentName? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match f_task_info__base_activity.get_obj(self.0) {
    None => None
    Some(obj) => Some(@AndroidContent.ComponentName::from_jobject(obj))
  }
}

///|
pub fn TaskInfo::base_activity_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
pub fn TaskInfo::set_base_activity(
  self : TaskInfo,
  value : @AndroidContent.ComponentName?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  f_task_info__base_activity.set_obj(
    self.0,
    match value {
      None => Some(@JniRuntime.null_object())
      Some(obj) => Some(obj.as_jobject())
    },
  )
}

///|
let f_task_info__base_intent : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/TaskInfo", b"baseIntent", b"Landroid/content/Intent;", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/TaskInfo#baseIntent>
pub fn TaskInfo::get_base_intent(
  self : TaskInfo,
) -> @AndroidContent.Intent raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match f_task_info__base_intent.get_obj(self.0) {
    None => {
      @JniRuntime.abort_null()
      @AndroidContent.Intent::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidContent.Intent::from_jobject(obj)
  }
}

///|
pub fn TaskInfo::base_intent_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
pub fn TaskInfo::set_base_intent(
  self : TaskInfo,
  value : @AndroidContent.Intent,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  f_task_info__base_intent.set_obj(self.0, Some(value.as_jobject()))
}

///|
let f_task_info__is_running : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/TaskInfo", b"isRunning", b"Z", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/TaskInfo#isRunning>
pub fn TaskInfo::get_is_running(
  self : TaskInfo,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  f_task_info__is_running.get_bool(self.0)
}

///|
pub fn TaskInfo::is_running_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
pub fn TaskInfo::set_is_running(
  self : TaskInfo,
  value : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  f_task_info__is_running.set_bool(self.0, value)
}

///|
let f_task_info__num_activities : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/TaskInfo", b"numActivities", b"I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/TaskInfo#numActivities>
pub fn TaskInfo::get_num_activities(
  self : TaskInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  f_task_info__num_activities.get_i32(self.0)
}

///|
pub fn TaskInfo::num_activities_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
pub fn TaskInfo::set_num_activities(
  self : TaskInfo,
  value : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  f_task_info__num_activities.set_i32(self.0, value)
}

///|
let f_task_info__orig_activity : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/TaskInfo", b"origActivity", b"Landroid/content/ComponentName;", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/TaskInfo#origActivity>
pub fn TaskInfo::get_orig_activity(
  self : TaskInfo,
) -> @AndroidContent.ComponentName? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match f_task_info__orig_activity.get_obj(self.0) {
    None => None
    Some(obj) => Some(@AndroidContent.ComponentName::from_jobject(obj))
  }
}

///|
pub fn TaskInfo::orig_activity_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
pub fn TaskInfo::set_orig_activity(
  self : TaskInfo,
  value : @AndroidContent.ComponentName?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  f_task_info__orig_activity.set_obj(
    self.0,
    match value {
      None => Some(@JniRuntime.null_object())
      Some(obj) => Some(obj.as_jobject())
    },
  )
}

///|
let f_task_info__task_description : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/TaskInfo", b"taskDescription", b"Landroid/app/ActivityManager$TaskDescription;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/TaskInfo#taskDescription>
pub fn TaskInfo::get_task_description(
  self : TaskInfo,
) -> ActivityManager_TaskDescription? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match f_task_info__task_description.get_obj(self.0) {
    None => None
    Some(obj) => Some(ActivityManager_TaskDescription::from_jobject(obj))
  }
}

///|
pub fn TaskInfo::task_description_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
pub fn TaskInfo::set_task_description(
  self : TaskInfo,
  value : ActivityManager_TaskDescription?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  f_task_info__task_description.set_obj(
    self.0,
    match value {
      None => Some(@JniRuntime.null_object())
      Some(obj) => Some(obj.as_jobject())
    },
  )
}

///|
let f_task_info__task_id : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/TaskInfo", b"taskId", b"I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/TaskInfo#taskId>
pub fn TaskInfo::get_task_id(
  self : TaskInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  f_task_info__task_id.get_i32(self.0)
}

///|
pub fn TaskInfo::task_id_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
pub fn TaskInfo::set_task_id(
  self : TaskInfo,
  value : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  f_task_info__task_id.set_i32(self.0, value)
}

///|
let f_task_info__top_activity : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/TaskInfo", b"topActivity", b"Landroid/content/ComponentName;", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/TaskInfo#topActivity>
pub fn TaskInfo::get_top_activity(
  self : TaskInfo,
) -> @AndroidContent.ComponentName? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match f_task_info__top_activity.get_obj(self.0) {
    None => None
    Some(obj) => Some(@AndroidContent.ComponentName::from_jobject(obj))
  }
}

///|
pub fn TaskInfo::top_activity_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
pub fn TaskInfo::set_top_activity(
  self : TaskInfo,
  value : @AndroidContent.ComponentName?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  f_task_info__top_activity.set_obj(
    self.0,
    match value {
      None => Some(@JniRuntime.null_object())
      Some(obj) => Some(obj.as_jobject())
    },
  )
}

///|
let m_task_info__is_visible : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/TaskInfo", b"isVisible", b"()Z", false,
)

///|
/// Whether this task is visible.
/// Since: Android 32 (API 32) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/TaskInfo#isVisible()>
pub fn TaskInfo::is_visible(self : TaskInfo) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(32)
  let value = m_task_info__is_visible.invoke_bool_0(self.0)
  value
}

///|
pub fn TaskInfo::is_visible_available() -> Bool {
  @JniRuntime.api_available(32)
}

///|
let m_task_info__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/TaskInfo", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/TaskInfo#toString()>
pub fn TaskInfo::to_string_(
  self : TaskInfo,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_task_info__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn TaskInfo::to_string__available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] TaskInfo::cast(obj : T) -> TaskInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
