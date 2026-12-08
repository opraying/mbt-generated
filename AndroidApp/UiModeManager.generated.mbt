///|
/// This class provides access to the system uimode services.
/// Docs: <https://developer.android.com/reference/android/app/UiModeManager>
/// java: android.app.UiModeManager
pub struct UiModeManager(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for UiModeManager with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UiModeManager with fn from_jobject(obj) {
  UiModeManager(obj)
}

///|
pub impl @JniRuntime.JavaObject for UiModeManager with fn static_class_name() {
  Some(b"android/app/UiModeManager")
}

///|
pub impl Eq for UiModeManager with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for UiModeManager with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UiModeManager with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UiModeManager with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UiModeManager with Eq::{equal, not_equal}

///|
pub extend UiModeManager with Hash::{hash_combine, hash}

///|
pub extend UiModeManager with Show::{output, to_string}

///|
pub impl @debug.Debug for UiModeManager with fn to_repr(self) {
  @debug.Repr::opaque_(
    "UiModeManager",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend UiModeManager with @debug.Debug::{to_repr}

///|
pub(open) trait IsUiModeManager {
  fn as_ui_mode_manager(Self) -> UiModeManager
}

///|
pub impl IsUiModeManager for UiModeManager with fn as_ui_mode_manager(self) {
  self
}

///|
pub extend UiModeManager with IsUiModeManager::{as_ui_mode_manager}

///|
pub impl @JavaLang.IsObject for UiModeManager with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend UiModeManager with @JavaLang.IsObject::{as_object}

///|
let f_ui_mode_manager__action_enter_car_mode : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/UiModeManager", b"ACTION_ENTER_CAR_MODE", b"Ljava/lang/String;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/UiModeManager#ACTION_ENTER_CAR_MODE>
pub fn UiModeManager::get_action_enter_car_mode() -> String? {
  match f_ui_mode_manager__action_enter_car_mode.get_static_obj() {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn UiModeManager::set_action_enter_car_mode(value : String) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_ui_mode_manager__action_enter_car_mode.set_static_obj(Some(held))
  @JniRuntime.keepalive(held)
}

///|
let f_ui_mode_manager__action_enter_desk_mode : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/UiModeManager", b"ACTION_ENTER_DESK_MODE", b"Ljava/lang/String;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/UiModeManager#ACTION_ENTER_DESK_MODE>
pub fn UiModeManager::get_action_enter_desk_mode() -> String? {
  match f_ui_mode_manager__action_enter_desk_mode.get_static_obj() {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn UiModeManager::set_action_enter_desk_mode(value : String) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_ui_mode_manager__action_enter_desk_mode.set_static_obj(Some(held))
  @JniRuntime.keepalive(held)
}

///|
let f_ui_mode_manager__action_exit_car_mode : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/UiModeManager", b"ACTION_EXIT_CAR_MODE", b"Ljava/lang/String;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/UiModeManager#ACTION_EXIT_CAR_MODE>
pub fn UiModeManager::get_action_exit_car_mode() -> String? {
  match f_ui_mode_manager__action_exit_car_mode.get_static_obj() {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn UiModeManager::set_action_exit_car_mode(value : String) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_ui_mode_manager__action_exit_car_mode.set_static_obj(Some(held))
  @JniRuntime.keepalive(held)
}

///|
let f_ui_mode_manager__action_exit_desk_mode : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/UiModeManager", b"ACTION_EXIT_DESK_MODE", b"Ljava/lang/String;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/UiModeManager#ACTION_EXIT_DESK_MODE>
pub fn UiModeManager::get_action_exit_desk_mode() -> String? {
  match f_ui_mode_manager__action_exit_desk_mode.get_static_obj() {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn UiModeManager::set_action_exit_desk_mode(value : String) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_ui_mode_manager__action_exit_desk_mode.set_static_obj(Some(held))
  @JniRuntime.keepalive(held)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/UiModeManager#DISABLE_CAR_MODE_GO_HOME>
pub const UiModeManager_DISABLE_CAR_MODE_GO_HOME : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/app/UiModeManager#ENABLE_CAR_MODE_ALLOW_SLEEP>
pub const UiModeManager_ENABLE_CAR_MODE_ALLOW_SLEEP : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/app/UiModeManager#ENABLE_CAR_MODE_GO_CAR_HOME>
pub const UiModeManager_ENABLE_CAR_MODE_GO_CAR_HOME : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/app/UiModeManager#MODE_NIGHT_AUTO>
pub const UiModeManager_MODE_NIGHT_AUTO : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/app/UiModeManager#MODE_NIGHT_CUSTOM>
pub const UiModeManager_MODE_NIGHT_CUSTOM : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/app/UiModeManager#MODE_NIGHT_NO>
pub const UiModeManager_MODE_NIGHT_NO : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/app/UiModeManager#MODE_NIGHT_YES>
pub const UiModeManager_MODE_NIGHT_YES : Int32 = 2

///|
let m_ui_mode_manager__add_contrast_change_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/UiModeManager", b"addContrastChangeListener", b"(Ljava/util/concurrent/Executor;Landroid/app/UiModeManager$ContrastChangeListener;)V",
  false,
)

///|
/// Registers a `ContrastChangeListener` for the current user.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/UiModeManager#addContrastChangeListener(java.util.concurrent.Executor,%20android.app.UiModeManager.ContrastChangeListener)>
pub fn[
  T0 : @JavaUtilConcurrent.IsExecutor,
  T1 : IsUiModeManager_ContrastChangeListener,
] UiModeManager::add_contrast_change_listener(
  self : UiModeManager,
  executor : T0,
  listener : T1,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_ui_mode_manager__add_contrast_change_listener.invoke_void_obj_obj(
    self.0,
    executor.as_executor().as_jobject(),
    listener.as_ui_mode_manager_contrast_change_listener().as_jobject(),
  )
}

///|
pub fn UiModeManager::add_contrast_change_listener_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_ui_mode_manager__contrast : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/UiModeManager", b"getContrast", b"()F", false,
)

///|
/// Returns the color contrast for the user.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/UiModeManager#getContrast()>
pub fn UiModeManager::contrast(
  self : UiModeManager,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_ui_mode_manager__contrast.invoke_f32_0(self.0)
  value
}

///|
pub fn UiModeManager::contrast_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_ui_mode_manager__current_mode_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/UiModeManager", b"getCurrentModeType", b"()I", false,
)

///|
/// Return the current running mode type.
/// Docs: <https://developer.android.com/reference/android/app/UiModeManager#getCurrentModeType()>
pub fn UiModeManager::current_mode_type(self : UiModeManager) -> Int32 {
  let value = m_ui_mode_manager__current_mode_type.invoke_i32_0(self.0)
  value
}

///|
let m_ui_mode_manager__custom_night_mode_end : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/UiModeManager", b"getCustomNightModeEnd", b"()Ljava/time/LocalTime;",
  false,
)

///|
/// Returns the time of the day Dark theme deactivates
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/UiModeManager#getCustomNightModeEnd()>
pub fn UiModeManager::custom_night_mode_end(
  self : UiModeManager,
) -> @JavaTime.LocalTime raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_ui_mode_manager__custom_night_mode_end.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaTime.LocalTime::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaTime.LocalTime::from_jobject(obj)
  }
}

///|
pub fn UiModeManager::custom_night_mode_end_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_ui_mode_manager__custom_night_mode_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/UiModeManager", b"getCustomNightModeStart", b"()Ljava/time/LocalTime;",
  false,
)

///|
/// Returns the time of the day Dark theme activates
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/UiModeManager#getCustomNightModeStart()>
pub fn UiModeManager::custom_night_mode_start(
  self : UiModeManager,
) -> @JavaTime.LocalTime raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_ui_mode_manager__custom_night_mode_start.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaTime.LocalTime::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaTime.LocalTime::from_jobject(obj)
  }
}

///|
pub fn UiModeManager::custom_night_mode_start_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_ui_mode_manager__disable_car_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/UiModeManager", b"disableCarMode", b"(I)V", false,
)

///|
/// Turn off special mode if currently in car mode.
/// Docs: <https://developer.android.com/reference/android/app/UiModeManager#disableCarMode(int)>
pub fn UiModeManager::disable_car_mode(
  self : UiModeManager,
  flags : Int32,
) -> Unit {
  m_ui_mode_manager__disable_car_mode.invoke_void_i32(self.0, flags)
}

///|
let m_ui_mode_manager__enable_car_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/UiModeManager", b"enableCarMode", b"(I)V", false,
)

///|
/// Force device into car mode, like it had been placed in the car dock.
/// Docs: <https://developer.android.com/reference/android/app/UiModeManager#enableCarMode(int)>
pub fn UiModeManager::enable_car_mode(
  self : UiModeManager,
  flags : Int32,
) -> Unit {
  m_ui_mode_manager__enable_car_mode.invoke_void_i32(self.0, flags)
}

///|
let m_ui_mode_manager__night_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/UiModeManager", b"getNightMode", b"()I", false,
)

///|
/// Returns the currently configured night mode.
/// Docs: <https://developer.android.com/reference/android/app/UiModeManager#getNightMode()>
pub fn UiModeManager::night_mode(self : UiModeManager) -> Int32 {
  let value = m_ui_mode_manager__night_mode.invoke_i32_0(self.0)
  value
}

///|
let m_ui_mode_manager__remove_contrast_change_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/UiModeManager", b"removeContrastChangeListener", b"(Landroid/app/UiModeManager$ContrastChangeListener;)V",
  false,
)

///|
/// Unregisters a `ContrastChangeListener` for the current user.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/UiModeManager#removeContrastChangeListener(android.app.UiModeManager.ContrastChangeListener)>
pub fn[T : IsUiModeManager_ContrastChangeListener] UiModeManager::remove_contrast_change_listener(
  self : UiModeManager,
  listener : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_ui_mode_manager__remove_contrast_change_listener.invoke_void_obj(
    self.0,
    listener.as_ui_mode_manager_contrast_change_listener().as_jobject(),
  )
}

///|
pub fn UiModeManager::remove_contrast_change_listener_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_ui_mode_manager__set_application_night_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/UiModeManager", b"setApplicationNightMode", b"(I)V", false,
)

///|
/// Sets and persist the night mode for this application.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/UiModeManager#setApplicationNightMode(int)>
pub fn UiModeManager::set_application_night_mode(
  self : UiModeManager,
  mode : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_ui_mode_manager__set_application_night_mode.invoke_void_i32(self.0, mode)
}

///|
pub fn UiModeManager::set_application_night_mode_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_ui_mode_manager__set_custom_night_mode_end : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/UiModeManager", b"setCustomNightModeEnd", b"(Ljava/time/LocalTime;)V",
  false,
)

///|
/// Sets the time of the day Dark theme deactivates
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/UiModeManager#setCustomNightModeEnd(java.time.LocalTime)>
pub fn[T : @JavaTime.IsLocalTime] UiModeManager::set_custom_night_mode_end(
  self : UiModeManager,
  time : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_ui_mode_manager__set_custom_night_mode_end.invoke_void_obj(
    self.0,
    time.as_local_time().as_jobject(),
  )
}

///|
pub fn UiModeManager::set_custom_night_mode_end_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_ui_mode_manager__set_custom_night_mode_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/UiModeManager", b"setCustomNightModeStart", b"(Ljava/time/LocalTime;)V",
  false,
)

///|
/// Sets the time of the day Dark theme activates
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/UiModeManager#setCustomNightModeStart(java.time.LocalTime)>
pub fn[T : @JavaTime.IsLocalTime] UiModeManager::set_custom_night_mode_start(
  self : UiModeManager,
  time : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_ui_mode_manager__set_custom_night_mode_start.invoke_void_obj(
    self.0,
    time.as_local_time().as_jobject(),
  )
}

///|
pub fn UiModeManager::set_custom_night_mode_start_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_ui_mode_manager__set_night_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/UiModeManager", b"setNightMode", b"(I)V", false,
)

///|
/// Sets the system-wide night mode.
/// Docs: <https://developer.android.com/reference/android/app/UiModeManager#setNightMode(int)>
pub fn UiModeManager::set_night_mode(
  self : UiModeManager,
  mode : Int32,
) -> Unit {
  m_ui_mode_manager__set_night_mode.invoke_void_i32(self.0, mode)
}

///|
pub fn[T : @JniRuntime.JavaObject] UiModeManager::cast(
  obj : T,
) -> UiModeManager? {
  @JniRuntime.cast(obj.as_jobject())
}
