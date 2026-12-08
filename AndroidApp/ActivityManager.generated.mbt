///|
/// This class gives information about, and interacts with, activities, services, and the containing process.
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager>
/// java: android.app.ActivityManager
pub struct ActivityManager(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ActivityManager with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActivityManager with fn from_jobject(obj) {
  ActivityManager(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActivityManager with fn static_class_name() {
  Some(b"android/app/ActivityManager")
}

///|
pub impl Eq for ActivityManager with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ActivityManager with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActivityManager with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActivityManager with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActivityManager with Eq::{equal, not_equal}

///|
pub extend ActivityManager with Hash::{hash_combine, hash}

///|
pub extend ActivityManager with Show::{output, to_string}

///|
pub impl @debug.Debug for ActivityManager with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ActivityManager",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActivityManager with @debug.Debug::{to_repr}

///|
pub(open) trait IsActivityManager {
  fn as_activity_manager(Self) -> ActivityManager
}

///|
pub impl IsActivityManager for ActivityManager with fn as_activity_manager(self) {
  self
}

///|
pub extend ActivityManager with IsActivityManager::{as_activity_manager}

///|
pub impl @JavaLang.IsObject for ActivityManager with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ActivityManager with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager#ACTION_REPORT_HEAP_LIMIT>
pub const ActivityManager_ACTION_REPORT_HEAP_LIMIT : String = "android.app.action.REPORT_HEAP_LIMIT"

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager#LOCK_TASK_MODE_LOCKED>
pub const ActivityManager_LOCK_TASK_MODE_LOCKED : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager#LOCK_TASK_MODE_NONE>
pub const ActivityManager_LOCK_TASK_MODE_NONE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager#LOCK_TASK_MODE_PINNED>
pub const ActivityManager_LOCK_TASK_MODE_PINNED : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager#META_HOME_ALTERNATE>
pub const ActivityManager_META_HOME_ALTERNATE : String = "android.app.home.alternate"

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager#MOVE_TASK_NO_USER_ACTION>
pub const ActivityManager_MOVE_TASK_NO_USER_ACTION : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager#MOVE_TASK_WITH_HOME>
pub const ActivityManager_MOVE_TASK_WITH_HOME : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager#RECENT_IGNORE_UNAVAILABLE>
pub const ActivityManager_RECENT_IGNORE_UNAVAILABLE : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager#RECENT_WITH_EXCLUDED>
pub const ActivityManager_RECENT_WITH_EXCLUDED : Int32 = 1

///|
let m_activity_manager__add_app_task : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager", b"addAppTask", b"(Landroid/app/Activity;Landroid/content/Intent;Landroid/app/ActivityManager$TaskDescription;Landroid/graphics/Bitmap;)I",
  false,
)

///|
/// Add a new `AppTask` for the calling application.
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager#addAppTask(android.app.Activity,%20android.content.Intent,%20android.app.ActivityManager.TaskDescription,%20android.graphics.Bitmap)>
pub fn[
  T0 : IsActivity,
  T1 : @AndroidContent.IsIntent,
  T2 : IsActivityManager_TaskDescription,
  T3 : @AndroidGraphics.IsBitmap,
] ActivityManager::add_app_task(
  self : ActivityManager,
  activity : T0,
  intent : T1,
  description : T2?,
  thumbnail : T3,
) -> Int32 {
  let args = m_activity_manager__add_app_task.borrow_args(4)
  let held0 = activity.as_activity().as_jobject()
  args.set_obj(0, held0)
  let held1 = intent.as_intent().as_jobject()
  args.set_obj(1, held1)
  let held2 = match description {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_activity_manager_task_description().as_jobject()
  }
  args.set_obj(2, held2)
  let held3 = thumbnail.as_bitmap().as_jobject()
  args.set_obj(3, held3)
  let value = m_activity_manager__add_app_task.invoke_i32(self.0, args)
  m_activity_manager__add_app_task.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  value
}

///|
let m_activity_manager__add_application_start_info_completion_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager", b"addApplicationStartInfoCompletionListener", b"(Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V",
  false,
)

///|
/// Adds a callback to be notified when the `ApplicationStartInfo` records of this startup are complete.
/// signature: (Ljava/util/concurrent/Executor;Ljava/util/function/Consumer<Landroid/app/ApplicationStartInfo;>;)V
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager#addApplicationStartInfoCompletionListener(java.util.concurrent.Executor,%20java.util.function.Consumer)>
pub fn[T0 : @JavaUtilConcurrent.IsExecutor, T1 : @JavaUtilFunction.IsConsumer] ActivityManager::add_application_start_info_completion_listener(
  self : ActivityManager,
  executor : T0,
  listener : T1,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_activity_manager__add_application_start_info_completion_listener.invoke_void_obj_obj(
    self.0,
    executor.as_executor().as_jobject(),
    listener.as_consumer().as_jobject(),
  )
}

///|
pub fn ActivityManager::add_application_start_info_completion_listener_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_activity_manager__add_start_info_timestamp : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager", b"addStartInfoTimestamp", b"(IJ)V", false,
)

///|
/// Adds an optional developer supplied timestamp to the calling apps most recent `ApplicationStartInfo`.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager#addStartInfoTimestamp(int,%20long)>
pub fn ActivityManager::add_start_info_timestamp(
  self : ActivityManager,
  key : Int32,
  timestamp_ns : Int64,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_activity_manager__add_start_info_timestamp.borrow_args(2)
  args.set_i32(0, key)
  args.set_i64(1, timestamp_ns)
  m_activity_manager__add_start_info_timestamp.invoke_void(self.0, args)
  m_activity_manager__add_start_info_timestamp.release_args()
}

///|
pub fn ActivityManager::add_start_info_timestamp_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_activity_manager__app_not_responding : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager", b"appNotResponding", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Method for the app to tell system that it's wedged and would like to trigger an ANR.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager#appNotResponding(java.lang.String)>
pub fn ActivityManager::app_not_responding(
  self : ActivityManager,
  reason : String,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_activity_manager__app_not_responding.borrow_args(1)
  args.set_string(0, reason)
  m_activity_manager__app_not_responding.invoke_void(self.0, args)
  args.drop_locals()
  m_activity_manager__app_not_responding.release_args()
}

///|
pub fn ActivityManager::app_not_responding_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_activity_manager__app_task_thumbnail_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager", b"getAppTaskThumbnailSize", b"()Landroid/util/Size;",
  false,
)

///|
/// Return the current design dimensions for `AppTask` thumbnails, for use with `#addAppTask`.
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager#getAppTaskThumbnailSize()>
pub fn ActivityManager::app_task_thumbnail_size(
  self : ActivityManager,
) -> @AndroidUtil.Size? {
  let value = m_activity_manager__app_task_thumbnail_size.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidUtil.Size::from_jobject(obj))
  }
}

///|
let m_activity_manager__app_tasks : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager", b"getAppTasks", b"()Ljava/util/List;", false,
)

///|
/// Get the list of tasks associated with the calling application.
/// signature: ()Ljava/util/List<Landroid/app/ActivityManager$AppTask;>;
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager#getAppTasks()>
pub fn ActivityManager::app_tasks(
  self : ActivityManager,
) -> @JavaUtil.List[ActivityManager_AppTask]? {
  let value = m_activity_manager__app_tasks.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
let m_activity_manager__clear_application_user_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager", b"clearApplicationUserData", b"()Z", false,
)

///|
/// Permits an application to erase its own data from disk.
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager#clearApplicationUserData()>
pub fn ActivityManager::clear_application_user_data(
  self : ActivityManager,
) -> Bool {
  let value = m_activity_manager__clear_application_user_data.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_activity_manager__clear_watch_heap_limit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager", b"clearWatchHeapLimit", b"()V", false,
)

///|
/// Clear a heap watch limit previously set by `#setWatchHeapLimit(long)`.
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager#clearWatchHeapLimit()>
pub fn ActivityManager::clear_watch_heap_limit(self : ActivityManager) -> Unit {
  m_activity_manager__clear_watch_heap_limit.invoke_void_0(self.0)
}

///|
let m_activity_manager__device_configuration_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager", b"getDeviceConfigurationInfo", b"()Landroid/content/pm/ConfigurationInfo;",
  false,
)

///|
/// Get the device configuration attributes.
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager#getDeviceConfigurationInfo()>
pub fn ActivityManager::device_configuration_info(
  self : ActivityManager,
) -> @AndroidContentPm.ConfigurationInfo? {
  let value = m_activity_manager__device_configuration_info.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidContentPm.ConfigurationInfo::from_jobject(obj))
  }
}

///|
let m_activity_manager__dump_package_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager", b"dumpPackageState", b"(Ljava/io/FileDescriptor;Ljava/lang/String;)V",
  false,
)

///|
/// Perform a system dump of various state associated with the given application package name.
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager#dumpPackageState(java.io.FileDescriptor,%20java.lang.String)>
pub fn[T : @JavaIo.IsFileDescriptor] ActivityManager::dump_package_state(
  self : ActivityManager,
  fd : T,
  package_name : String,
) -> Unit {
  let args = m_activity_manager__dump_package_state.borrow_args(2)
  let held0 = fd.as_file_descriptor().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, package_name)
  m_activity_manager__dump_package_state.invoke_void(self.0, args)
  args.drop_locals()
  m_activity_manager__dump_package_state.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_activity_manager__get_historical_process_exit_reasons : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager", b"getHistoricalProcessExitReasons", b"(Ljava/lang/String;II)Ljava/util/List;",
  false,
)

///|
/// Return a list of `ApplicationExitInfo` records containing the reasons for the most recent app deaths.
/// signature: (Ljava/lang/String;II)Ljava/util/List<Landroid/app/ApplicationExitInfo;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager#getHistoricalProcessExitReasons(java.lang.String,%20int,%20int)>
pub fn ActivityManager::get_historical_process_exit_reasons(
  self : ActivityManager,
  package_name : String?,
  pid : Int32,
  max_num : Int32,
) -> @JavaUtil.List[ApplicationExitInfo] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_activity_manager__get_historical_process_exit_reasons.borrow_args(
    3,
  )
  args.set_string_opt(0, package_name)
  args.set_i32(1, pid)
  args.set_i32(2, max_num)
  let value = m_activity_manager__get_historical_process_exit_reasons.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_activity_manager__get_historical_process_exit_reasons.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn ActivityManager::get_historical_process_exit_reasons_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_activity_manager__get_historical_process_start_reasons : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager", b"getHistoricalProcessStartReasons", b"(I)Ljava/util/List;",
  false,
)

///|
/// Return a list of `ApplicationStartInfo` records containing the information about the most recent app startups.
/// signature: (I)Ljava/util/List<Landroid/app/ApplicationStartInfo;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager#getHistoricalProcessStartReasons(int)>
pub fn ActivityManager::get_historical_process_start_reasons(
  self : ActivityManager,
  max_num : Int32,
) -> @JavaUtil.List[ApplicationStartInfo] raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_activity_manager__get_historical_process_start_reasons.invoke_obj_i32(
    self.0,
    max_num,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn ActivityManager::get_historical_process_start_reasons_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_activity_manager__get_memory_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager", b"getMemoryInfo", b"(Landroid/app/ActivityManager$MemoryInfo;)V",
  false,
)

///|
/// Return general information about the memory state of the system.
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager#getMemoryInfo(android.app.ActivityManager.MemoryInfo)>
pub fn[T : IsActivityManager_MemoryInfo] ActivityManager::get_memory_info(
  self : ActivityManager,
  out_info : T,
) -> Unit {
  m_activity_manager__get_memory_info.invoke_void_obj(
    self.0,
    out_info.as_activity_manager_memory_info().as_jobject(),
  )
}

///|
let m_activity_manager__get_my_memory_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager", b"getMyMemoryState", b"(Landroid/app/ActivityManager$RunningAppProcessInfo;)V",
  true,
)

///|
/// Return global memory state information for the calling process.
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager#getMyMemoryState(android.app.ActivityManager.RunningAppProcessInfo)>
pub fn[T : IsActivityManager_RunningAppProcessInfo] ActivityManager::get_my_memory_state(
  out_state : T,
) -> Unit {
  m_activity_manager__get_my_memory_state.invoke_static_void_obj(
    out_state.as_activity_manager_running_app_process_info().as_jobject(),
  )
}

///|
let m_activity_manager__get_process_memory_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager", b"getProcessMemoryInfo", b"([I)[Landroid/os/Debug$MemoryInfo;",
  false,
)

///|
/// Return information about the memory usage of one or more processes.
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager#getProcessMemoryInfo(int[])>
pub fn ActivityManager::get_process_memory_info(
  self : ActivityManager,
  pids : @JniRuntime.JIntArray,
) -> @JniRuntime.JObjectArray[@AndroidOs.Debug_MemoryInfo]? {
  let value = m_activity_manager__get_process_memory_info.invoke_obj_obj(
    self.0,
    pids.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_activity_manager__get_recent_tasks : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager", b"getRecentTasks", b"(II)Ljava/util/List;", false,
)

///|
/// Return a list of the tasks that the user has recently launched, with the most recent being first and older ones after in order.
/// signature: (II)Ljava/util/List<Landroid/app/ActivityManager$RecentTaskInfo;>;
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager#getRecentTasks(int,%20int)>
pub fn ActivityManager::get_recent_tasks(
  self : ActivityManager,
  max_num : Int32,
  flags : Int32,
) -> @JavaUtil.List[ActivityManager_RecentTaskInfo]? {
  let value = m_activity_manager__get_recent_tasks.invoke_obj_i32_i32(
    self.0,
    max_num,
    flags,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
let m_activity_manager__get_running_service_control_panel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager", b"getRunningServiceControlPanel", b"(Landroid/content/ComponentName;)Landroid/app/PendingIntent;",
  false,
)

///|
/// Returns a PendingIntent you can start to show a control panel for the given running service.
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager#getRunningServiceControlPanel(android.content.ComponentName)>
pub fn[T : @AndroidContent.IsComponentName] ActivityManager::get_running_service_control_panel(
  self : ActivityManager,
  service : T,
) -> PendingIntent? {
  let value = m_activity_manager__get_running_service_control_panel.invoke_obj_obj(
    self.0,
    service.as_component_name().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(PendingIntent::from_jobject(obj))
  }
}

///|
let m_activity_manager__get_running_services : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager", b"getRunningServices", b"(I)Ljava/util/List;",
  false,
)

///|
/// Return a list of the services that are currently running.
/// signature: (I)Ljava/util/List<Landroid/app/ActivityManager$RunningServiceInfo;>;
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager#getRunningServices(int)>
pub fn ActivityManager::get_running_services(
  self : ActivityManager,
  max_num : Int32,
) -> @JavaUtil.List[ActivityManager_RunningServiceInfo]? {
  let value = m_activity_manager__get_running_services.invoke_obj_i32(
    self.0,
    max_num,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
let m_activity_manager__get_running_tasks : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager", b"getRunningTasks", b"(I)Ljava/util/List;", false,
)

///|
/// Return a list of the tasks that are currently running, with the most recent being first and older ones after in order.
/// signature: (I)Ljava/util/List<Landroid/app/ActivityManager$RunningTaskInfo;>;
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager#getRunningTasks(int)>
pub fn ActivityManager::get_running_tasks(
  self : ActivityManager,
  max_num : Int32,
) -> @JavaUtil.List[ActivityManager_RunningTaskInfo]? {
  let value = m_activity_manager__get_running_tasks.invoke_obj_i32(
    self.0,
    max_num,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
let m_activity_manager__is_activity_start_allowed_on_display : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager", b"isActivityStartAllowedOnDisplay", b"(Landroid/content/Context;ILandroid/content/Intent;)Z",
  false,
)

///|
/// Check if the context is allowed to start an activity on specified display.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager#isActivityStartAllowedOnDisplay(android.content.Context,%20int,%20android.content.Intent)>
pub fn[T0 : @AndroidContent.IsContext, T2 : @AndroidContent.IsIntent] ActivityManager::is_activity_start_allowed_on_display(
  self : ActivityManager,
  context : T0,
  display_id : Int32,
  intent : T2,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_activity_manager__is_activity_start_allowed_on_display.borrow_args(
    3,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, display_id)
  let held2 = intent.as_intent().as_jobject()
  args.set_obj(2, held2)
  let value = m_activity_manager__is_activity_start_allowed_on_display.invoke_bool(
    self.0,
    args,
  )
  m_activity_manager__is_activity_start_allowed_on_display.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  value
}

///|
pub fn ActivityManager::is_activity_start_allowed_on_display_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_activity_manager__is_background_restricted : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager", b"isBackgroundRestricted", b"()Z", false,
)

///|
/// Query whether the user has enabled background restrictions for this app.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager#isBackgroundRestricted()>
pub fn ActivityManager::is_background_restricted(
  self : ActivityManager,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_activity_manager__is_background_restricted.invoke_bool_0(self.0)
  value
}

///|
pub fn ActivityManager::is_background_restricted_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_activity_manager__is_in_lock_task_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager", b"isInLockTaskMode", b"()Z", false,
)

///|
/// Return whether currently in lock task mode.
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager#isInLockTaskMode()>
pub fn ActivityManager::is_in_lock_task_mode(self : ActivityManager) -> Bool {
  let value = m_activity_manager__is_in_lock_task_mode.invoke_bool_0(self.0)
  value
}

///|
let m_activity_manager__is_low_memory_kill_report_supported : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager", b"isLowMemoryKillReportSupported", b"()Z", true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager#isLowMemoryKillReportSupported()>
pub fn ActivityManager::is_low_memory_kill_report_supported() -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_activity_manager__is_low_memory_kill_report_supported.invoke_static_bool_0()
  value
}

///|
pub fn ActivityManager::is_low_memory_kill_report_supported_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_activity_manager__is_low_ram_device : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager", b"isLowRamDevice", b"()Z", false,
)

///|
/// Returns true if this is a low-RAM device.
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager#isLowRamDevice()>
pub fn ActivityManager::is_low_ram_device(self : ActivityManager) -> Bool {
  let value = m_activity_manager__is_low_ram_device.invoke_bool_0(self.0)
  value
}

///|
let m_activity_manager__is_running_in_test_harness : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager", b"isRunningInTestHarness", b"()Z", true,
)

///|
/// Returns "true" if device is running in a test harness.
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager#isRunningInTestHarness()>
pub fn ActivityManager::is_running_in_test_harness() -> Bool {
  let value = m_activity_manager__is_running_in_test_harness.invoke_static_bool_0()
  value
}

///|
let m_activity_manager__is_running_in_user_test_harness : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager", b"isRunningInUserTestHarness", b"()Z", true,
)

///|
/// Returns "true" if the device is running in Test Harness Mode.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager#isRunningInUserTestHarness()>
pub fn ActivityManager::is_running_in_user_test_harness() -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_activity_manager__is_running_in_user_test_harness.invoke_static_bool_0()
  value
}

///|
pub fn ActivityManager::is_running_in_user_test_harness_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_activity_manager__is_user_a_monkey : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager", b"isUserAMonkey", b"()Z", true,
)

///|
/// Returns "true" if the user interface is currently being messed with by a monkey.
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager#isUserAMonkey()>
pub fn ActivityManager::is_user_a_monkey() -> Bool {
  let value = m_activity_manager__is_user_a_monkey.invoke_static_bool_0()
  value
}

///|
let m_activity_manager__kill_background_processes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager", b"killBackgroundProcesses", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Have the system immediately kill all background processes associated with the given package.
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager#killBackgroundProcesses(java.lang.String)>
pub fn ActivityManager::kill_background_processes(
  self : ActivityManager,
  package_name : String,
) -> Unit {
  let args = m_activity_manager__kill_background_processes.borrow_args(1)
  args.set_string(0, package_name)
  m_activity_manager__kill_background_processes.invoke_void(self.0, args)
  args.drop_locals()
  m_activity_manager__kill_background_processes.release_args()
}

///|
let m_activity_manager__large_memory_class : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager", b"getLargeMemoryClass", b"()I", false,
)

///|
/// Return the approximate per-application memory class of the current device when an application is running with a large heap.
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager#getLargeMemoryClass()>
pub fn ActivityManager::large_memory_class(self : ActivityManager) -> Int32 {
  let value = m_activity_manager__large_memory_class.invoke_i32_0(self.0)
  value
}

///|
let m_activity_manager__launcher_large_icon_density : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager", b"getLauncherLargeIconDensity", b"()I", false,
)

///|
/// Get the preferred density of icons for the launcher.
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager#getLauncherLargeIconDensity()>
pub fn ActivityManager::launcher_large_icon_density(
  self : ActivityManager,
) -> Int32 {
  let value = m_activity_manager__launcher_large_icon_density.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_activity_manager__launcher_large_icon_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager", b"getLauncherLargeIconSize", b"()I", false,
)

///|
/// Get the preferred launcher icon size.
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager#getLauncherLargeIconSize()>
pub fn ActivityManager::launcher_large_icon_size(
  self : ActivityManager,
) -> Int32 {
  let value = m_activity_manager__launcher_large_icon_size.invoke_i32_0(self.0)
  value
}

///|
let m_activity_manager__lock_task_mode_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager", b"getLockTaskModeState", b"()I", false,
)

///|
/// Return the current state of task locking.
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager#getLockTaskModeState()>
pub fn ActivityManager::lock_task_mode_state(self : ActivityManager) -> Int32 {
  let value = m_activity_manager__lock_task_mode_state.invoke_i32_0(self.0)
  value
}

///|
let m_activity_manager__memory_class : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager", b"getMemoryClass", b"()I", false,
)

///|
/// Return the approximate per-application memory class of the current device.
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager#getMemoryClass()>
pub fn ActivityManager::memory_class(self : ActivityManager) -> Int32 {
  let value = m_activity_manager__memory_class.invoke_i32_0(self.0)
  value
}

///|
let m_activity_manager__move_task_to_front : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager", b"moveTaskToFront", b"(II)V", false,
)

///|
/// Equivalent to calling `#moveTaskToFront(int, int, Bundle)` with a null options argument.
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager#moveTaskToFront(int,%20int)>
pub fn ActivityManager::move_task_to_front(
  self : ActivityManager,
  task_id : Int32,
  flags : Int32,
) -> Unit {
  m_activity_manager__move_task_to_front.invoke_void_i32_i32(
    self.0,
    task_id,
    flags,
  )
}

///|
let m_activity_manager__move_task_to_front_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager", b"moveTaskToFront", b"(IILandroid/os/Bundle;)V",
  false,
)

///|
/// Ask that the task associated with a given task ID be moved to the front of the stack, so it is now visible to the user.
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager#moveTaskToFront(int,%20int,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] ActivityManager::move_task_to_front_bundle(
  self : ActivityManager,
  task_id : Int32,
  flags : Int32,
  options : T,
) -> Unit {
  let args = m_activity_manager__move_task_to_front_bundle.borrow_args(3)
  args.set_i32(0, task_id)
  args.set_i32(1, flags)
  let held2 = options.as_bundle().as_jobject()
  args.set_obj(2, held2)
  m_activity_manager__move_task_to_front_bundle.invoke_void(self.0, args)
  m_activity_manager__move_task_to_front_bundle.release_args()
  @JniRuntime.keepalive(held2)
}

///|
let m_activity_manager__processes_in_error_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager", b"getProcessesInErrorState", b"()Ljava/util/List;",
  false,
)

///|
/// Returns a list of any processes that are currently in an error condition.
/// signature: ()Ljava/util/List<Landroid/app/ActivityManager$ProcessErrorStateInfo;>;
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager#getProcessesInErrorState()>
pub fn ActivityManager::processes_in_error_state(
  self : ActivityManager,
) -> @JavaUtil.List[ActivityManager_ProcessErrorStateInfo]? {
  let value = m_activity_manager__processes_in_error_state.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
let m_activity_manager__remove_application_start_info_completion_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager", b"removeApplicationStartInfoCompletionListener",
  b"(Ljava/util/function/Consumer;)V", false,
)

///|
/// Removes the provided callback set by `#addApplicationStartInfoCompletionListener`.
/// signature: (Ljava/util/function/Consumer<Landroid/app/ApplicationStartInfo;>;)V
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager#removeApplicationStartInfoCompletionListener(java.util.function.Consumer)>
pub fn[T : @JavaUtilFunction.IsConsumer] ActivityManager::remove_application_start_info_completion_listener(
  self : ActivityManager,
  listener : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_activity_manager__remove_application_start_info_completion_listener.invoke_void_obj(
    self.0,
    listener.as_consumer().as_jobject(),
  )
}

///|
pub fn ActivityManager::remove_application_start_info_completion_listener_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_activity_manager__restart_package : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager", b"restartPackage", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager#restartPackage(java.lang.String)>
pub fn ActivityManager::restart_package(
  self : ActivityManager,
  package_name : String,
) -> Unit {
  let args = m_activity_manager__restart_package.borrow_args(1)
  args.set_string(0, package_name)
  m_activity_manager__restart_package.invoke_void(self.0, args)
  args.drop_locals()
  m_activity_manager__restart_package.release_args()
}

///|
let m_activity_manager__running_app_processes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager", b"getRunningAppProcesses", b"()Ljava/util/List;",
  false,
)

///|
/// Returns a list of application processes that are running on the device.
/// signature: ()Ljava/util/List<Landroid/app/ActivityManager$RunningAppProcessInfo;>;
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager#getRunningAppProcesses()>
pub fn ActivityManager::running_app_processes(
  self : ActivityManager,
) -> @JavaUtil.List[ActivityManager_RunningAppProcessInfo]? {
  let value = m_activity_manager__running_app_processes.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
let m_activity_manager__set_process_state_summary : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager", b"setProcessStateSummary", b"([B)V", false,
)

///|
/// Set custom state data for this process.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager#setProcessStateSummary(byte[])>
pub fn ActivityManager::set_process_state_summary(
  self : ActivityManager,
  state : @JniRuntime.JByteArray?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let held0 = match state {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  m_activity_manager__set_process_state_summary.invoke_void_obj(self.0, held0)
}

///|
pub fn ActivityManager::set_process_state_summary_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_activity_manager__set_vr_thread : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager", b"setVrThread", b"(I)V", true,
)

///|
/// Enable more aggressive scheduling for latency-sensitive low-runtime VR threads.
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager#setVrThread(int)>
pub fn ActivityManager::set_vr_thread(tid : Int32) -> Unit {
  m_activity_manager__set_vr_thread.invoke_static_void_i32(tid)
}

///|
let m_activity_manager__set_watch_heap_limit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager", b"setWatchHeapLimit", b"(J)V", false,
)

///|
/// Request that the system start watching for the calling process to exceed a pss size as given here.
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager#setWatchHeapLimit(long)>
pub fn ActivityManager::set_watch_heap_limit(
  self : ActivityManager,
  pss_size : Int64,
) -> Unit {
  m_activity_manager__set_watch_heap_limit.invoke_void_i64(self.0, pss_size)
}

///|
pub fn[T : @JniRuntime.JavaObject] ActivityManager::cast(
  obj : T,
) -> ActivityManager? {
  @JniRuntime.cast(obj.as_jobject())
}
