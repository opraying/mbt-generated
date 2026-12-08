///|
/// The AppTask allows you to manage your own application's tasks.
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.AppTask>
/// java: android.app.ActivityManager$AppTask
pub struct ActivityManager_AppTask(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ActivityManager_AppTask with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActivityManager_AppTask with fn from_jobject(
  obj,
) {
  ActivityManager_AppTask(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActivityManager_AppTask with fn static_class_name() {
  Some(b"android/app/ActivityManager$AppTask")
}

///|
pub impl Eq for ActivityManager_AppTask with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ActivityManager_AppTask with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActivityManager_AppTask with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActivityManager_AppTask with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActivityManager_AppTask with Eq::{equal, not_equal}

///|
pub extend ActivityManager_AppTask with Hash::{hash_combine, hash}

///|
pub extend ActivityManager_AppTask with Show::{output, to_string}

///|
pub impl @debug.Debug for ActivityManager_AppTask with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ActivityManager_AppTask",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActivityManager_AppTask with @debug.Debug::{to_repr}

///|
pub(open) trait IsActivityManager_AppTask {
  fn as_activity_manager_app_task(Self) -> ActivityManager_AppTask
}

///|
pub impl IsActivityManager_AppTask for ActivityManager_AppTask with fn as_activity_manager_app_task(
  self,
) {
  self
}

///|
pub extend ActivityManager_AppTask with IsActivityManager_AppTask::{
  as_activity_manager_app_task,
}

///|
pub impl @JavaLang.IsObject for ActivityManager_AppTask with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ActivityManager_AppTask with @JavaLang.IsObject::{as_object}

///|
let m_activity_manager_app_task__finish_and_remove_task : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager$AppTask", b"finishAndRemoveTask", b"()V", false,
)

///|
/// Finishes all activities in this task and removes it from the recent tasks list.
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.AppTask#finishAndRemoveTask()>
pub fn ActivityManager_AppTask::finish_and_remove_task(
  self : ActivityManager_AppTask,
) -> Unit {
  m_activity_manager_app_task__finish_and_remove_task.invoke_void_0(self.0)
}

///|
let m_activity_manager_app_task__move_to_front : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager$AppTask", b"moveToFront", b"()V", false,
)

///|
/// Bring this task to the foreground.
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.AppTask#moveToFront()>
pub fn ActivityManager_AppTask::move_to_front(
  self : ActivityManager_AppTask,
) -> Unit {
  m_activity_manager_app_task__move_to_front.invoke_void_0(self.0)
}

///|
let m_activity_manager_app_task__set_exclude_from_recents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager$AppTask", b"setExcludeFromRecents", b"(Z)V", false,
)

///|
/// Modify the `Intent#FLAG_ACTIVITY_EXCLUDE_FROM_RECENTS` flag in the root Intent of this AppTask.
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.AppTask#setExcludeFromRecents(boolean)>
pub fn ActivityManager_AppTask::set_exclude_from_recents(
  self : ActivityManager_AppTask,
  exclude : Bool,
) -> Unit {
  m_activity_manager_app_task__set_exclude_from_recents.invoke_void_bool(
    self.0,
    exclude,
  )
}

///|
let m_activity_manager_app_task__start_activity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager$AppTask", b"startActivity", b"(Landroid/content/Context;Landroid/content/Intent;Landroid/os/Bundle;)V",
  false,
)

///|
/// Start an activity in this task.
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.AppTask#startActivity(android.content.Context,%20android.content.Intent,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T1 : @AndroidContent.IsIntent,
  T2 : @AndroidOs.IsBundle,
] ActivityManager_AppTask::start_activity(
  self : ActivityManager_AppTask,
  context : T0,
  intent : T1,
  options : T2,
) -> Unit {
  let args = m_activity_manager_app_task__start_activity.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = intent.as_intent().as_jobject()
  args.set_obj(1, held1)
  let held2 = options.as_bundle().as_jobject()
  args.set_obj(2, held2)
  m_activity_manager_app_task__start_activity.invoke_void(self.0, args)
  m_activity_manager_app_task__start_activity.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_activity_manager_app_task__task_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager$AppTask", b"getTaskInfo", b"()Landroid/app/ActivityManager$RecentTaskInfo;",
  false,
)

///|
/// Get the RecentTaskInfo associated with this task.
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.AppTask#getTaskInfo()>
pub fn ActivityManager_AppTask::task_info(
  self : ActivityManager_AppTask,
) -> ActivityManager_RecentTaskInfo? {
  let value = m_activity_manager_app_task__task_info.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ActivityManager_RecentTaskInfo::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ActivityManager_AppTask::cast(
  obj : T,
) -> ActivityManager_AppTask? {
  @JniRuntime.cast(obj.as_jobject())
}
