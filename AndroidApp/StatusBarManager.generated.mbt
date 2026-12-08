///|
/// Allows an app to control the status bar.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/StatusBarManager>
/// java: android.app.StatusBarManager
pub struct StatusBarManager(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for StatusBarManager with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for StatusBarManager with fn from_jobject(obj) {
  StatusBarManager(obj)
}

///|
pub impl @JniRuntime.JavaObject for StatusBarManager with fn static_class_name() {
  Some(b"android/app/StatusBarManager")
}

///|
pub impl Eq for StatusBarManager with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for StatusBarManager with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for StatusBarManager with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend StatusBarManager with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend StatusBarManager with Eq::{equal, not_equal}

///|
pub extend StatusBarManager with Hash::{hash_combine, hash}

///|
pub extend StatusBarManager with Show::{output, to_string}

///|
pub impl @debug.Debug for StatusBarManager with fn to_repr(self) {
  @debug.Repr::opaque_(
    "StatusBarManager",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend StatusBarManager with @debug.Debug::{to_repr}

///|
pub(open) trait IsStatusBarManager {
  fn as_status_bar_manager(Self) -> StatusBarManager
}

///|
pub impl IsStatusBarManager for StatusBarManager with fn as_status_bar_manager(
  self,
) {
  self
}

///|
pub extend StatusBarManager with IsStatusBarManager::{as_status_bar_manager}

///|
pub impl @JavaLang.IsObject for StatusBarManager with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend StatusBarManager with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/app/StatusBarManager#TILE_ADD_REQUEST_ERROR_APP_NOT_IN_FOREGROUND>
pub const StatusBarManager_TILE_ADD_REQUEST_ERROR_APP_NOT_IN_FOREGROUND : Int32 = 1004

///|
/// Docs: <https://developer.android.com/reference/android/app/StatusBarManager#TILE_ADD_REQUEST_ERROR_BAD_COMPONENT>
pub const StatusBarManager_TILE_ADD_REQUEST_ERROR_BAD_COMPONENT : Int32 = 1002

///|
/// Docs: <https://developer.android.com/reference/android/app/StatusBarManager#TILE_ADD_REQUEST_ERROR_MISMATCHED_PACKAGE>
pub const StatusBarManager_TILE_ADD_REQUEST_ERROR_MISMATCHED_PACKAGE : Int32 = 1000

///|
/// Docs: <https://developer.android.com/reference/android/app/StatusBarManager#TILE_ADD_REQUEST_ERROR_NOT_CURRENT_USER>
pub const StatusBarManager_TILE_ADD_REQUEST_ERROR_NOT_CURRENT_USER : Int32 = 1003

///|
/// Docs: <https://developer.android.com/reference/android/app/StatusBarManager#TILE_ADD_REQUEST_ERROR_NO_STATUS_BAR_SERVICE>
pub const StatusBarManager_TILE_ADD_REQUEST_ERROR_NO_STATUS_BAR_SERVICE : Int32 = 1005

///|
/// Docs: <https://developer.android.com/reference/android/app/StatusBarManager#TILE_ADD_REQUEST_ERROR_REQUEST_IN_PROGRESS>
pub const StatusBarManager_TILE_ADD_REQUEST_ERROR_REQUEST_IN_PROGRESS : Int32 = 1001

///|
/// Docs: <https://developer.android.com/reference/android/app/StatusBarManager#TILE_ADD_REQUEST_RESULT_TILE_ADDED>
pub const StatusBarManager_TILE_ADD_REQUEST_RESULT_TILE_ADDED : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/app/StatusBarManager#TILE_ADD_REQUEST_RESULT_TILE_ALREADY_ADDED>
pub const StatusBarManager_TILE_ADD_REQUEST_RESULT_TILE_ALREADY_ADDED : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/app/StatusBarManager#TILE_ADD_REQUEST_RESULT_TILE_NOT_ADDED>
pub const StatusBarManager_TILE_ADD_REQUEST_RESULT_TILE_NOT_ADDED : Int32 = 0

///|
let m_status_bar_manager__can_launch_capture_content_activity_for_note : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/StatusBarManager", b"canLaunchCaptureContentActivityForNote", b"(Landroid/app/Activity;)Z",
  false,
)

///|
/// Checks whether the supplied activity can `Activity#startActivityForResult(Intent, int)` a system activity that captures content on the screen to take a screenshot.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/StatusBarManager#canLaunchCaptureContentActivityForNote(android.app.Activity)>
pub fn[T : IsActivity] StatusBarManager::can_launch_capture_content_activity_for_note(
  self : StatusBarManager,
  activity : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_status_bar_manager__can_launch_capture_content_activity_for_note.invoke_bool_obj(
    self.0,
    activity.as_activity().as_jobject(),
  )
  value
}

///|
pub fn StatusBarManager::can_launch_capture_content_activity_for_note_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_status_bar_manager__request_add_tile_service : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/StatusBarManager", b"requestAddTileService", b"(Landroid/content/ComponentName;Ljava/lang/CharSequence;Landroid/graphics/drawable/Icon;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V",
  false,
)

///|
/// Request to the user to add a `android.service.quicksettings.TileService` to the set of current QS tiles.
/// signature: (Landroid/content/ComponentName;Ljava/lang/CharSequence;Landroid/graphics/drawable/Icon;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer<Ljava/lang/Integer;>;)V
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/StatusBarManager#requestAddTileService(android.content.ComponentName,%20java.lang.CharSequence,%20android.graphics.drawable.Icon,%20java.util.concurrent.Executor,%20java.util.function.Consumer)>
pub fn[
  T0 : @AndroidContent.IsComponentName,
  T1 : @JavaLang.ToCharSequence,
  T2 : @AndroidGraphicsDrawable.IsIcon,
  T3 : @JavaUtilConcurrent.IsExecutor,
  T4 : @JavaUtilFunction.IsConsumer,
] StatusBarManager::request_add_tile_service(
  self : StatusBarManager,
  tile_service_component_name : T0,
  tile_label : T1,
  icon : T2,
  result_executor : T3,
  result_callback : T4,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_status_bar_manager__request_add_tile_service.borrow_args(5)
  let held0 = tile_service_component_name.as_component_name().as_jobject()
  args.set_obj(0, held0)
  let held1 = tile_label.to_char_sequence()
  args.set_obj(1, held1)
  let held2 = icon.as_icon().as_jobject()
  args.set_obj(2, held2)
  let held3 = result_executor.as_executor().as_jobject()
  args.set_obj(3, held3)
  let held4 = result_callback.as_consumer().as_jobject()
  args.set_obj(4, held4)
  m_status_bar_manager__request_add_tile_service.invoke_void(self.0, args)
  m_status_bar_manager__request_add_tile_service.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
}

///|
pub fn StatusBarManager::request_add_tile_service_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject] StatusBarManager::cast(
  obj : T,
) -> StatusBarManager? {
  @JniRuntime.cast(obj.as_jobject())
}
