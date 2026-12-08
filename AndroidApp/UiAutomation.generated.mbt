///|
/// Class for interacting with the device's UI by simulation user actions and introspection of the screen content.
/// Docs: <https://developer.android.com/reference/android/app/UiAutomation>
/// java: android.app.UiAutomation
pub struct UiAutomation(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for UiAutomation with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UiAutomation with fn from_jobject(obj) {
  UiAutomation(obj)
}

///|
pub impl @JniRuntime.JavaObject for UiAutomation with fn static_class_name() {
  Some(b"android/app/UiAutomation")
}

///|
pub impl Eq for UiAutomation with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for UiAutomation with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UiAutomation with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UiAutomation with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UiAutomation with Eq::{equal, not_equal}

///|
pub extend UiAutomation with Hash::{hash_combine, hash}

///|
pub extend UiAutomation with Show::{output, to_string}

///|
pub impl @debug.Debug for UiAutomation with fn to_repr(self) {
  @debug.Repr::opaque_("UiAutomation", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend UiAutomation with @debug.Debug::{to_repr}

///|
pub(open) trait IsUiAutomation {
  fn as_ui_automation(Self) -> UiAutomation
}

///|
pub impl IsUiAutomation for UiAutomation with fn as_ui_automation(self) {
  self
}

///|
pub extend UiAutomation with IsUiAutomation::{as_ui_automation}

///|
pub impl @JavaLang.IsObject for UiAutomation with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend UiAutomation with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/app/UiAutomation#FLAG_DONT_SUPPRESS_ACCESSIBILITY_SERVICES>
pub const UiAutomation_FLAG_DONT_SUPPRESS_ACCESSIBILITY_SERVICES : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/app/UiAutomation#FLAG_DONT_USE_ACCESSIBILITY>
pub const UiAutomation_FLAG_DONT_USE_ACCESSIBILITY : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/app/UiAutomation#ROTATION_FREEZE_0>
pub const UiAutomation_ROTATION_FREEZE_0 : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/app/UiAutomation#ROTATION_FREEZE_180>
pub const UiAutomation_ROTATION_FREEZE_180 : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/app/UiAutomation#ROTATION_FREEZE_270>
pub const UiAutomation_ROTATION_FREEZE_270 : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/app/UiAutomation#ROTATION_FREEZE_90>
pub const UiAutomation_ROTATION_FREEZE_90 : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/app/UiAutomation#ROTATION_FREEZE_CURRENT>
pub const UiAutomation_ROTATION_FREEZE_CURRENT : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/android/app/UiAutomation#ROTATION_UNFREEZE>
pub const UiAutomation_ROTATION_UNFREEZE : Int32 = -2

///|
let m_ui_automation__adopt_shell_permission_identity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/UiAutomation", b"adoptShellPermissionIdentity", b"()V", false,
)

///|
/// Adopt the permission identity of the shell UID for all permissions.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/UiAutomation#adoptShellPermissionIdentity()>
pub fn UiAutomation::adopt_shell_permission_identity(
  self : UiAutomation,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_ui_automation__adopt_shell_permission_identity.invoke_void_0(self.0)
}

///|
pub fn UiAutomation::adopt_shell_permission_identity_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_ui_automation__adopt_shell_permission_identity_array_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/UiAutomation", b"adoptShellPermissionIdentity", b"([Ljava/lang/String;)V",
  false,
)

///|
/// Adopt the permission identity of the shell UID only for the provided permissions.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/UiAutomation#adoptShellPermissionIdentity(java.lang.String[])>
pub fn UiAutomation::adopt_shell_permission_identity_array_string(
  self : UiAutomation,
  permissions : @JniRuntime.JObjectArray[@JavaLang.JString]?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let held0 = match permissions {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  m_ui_automation__adopt_shell_permission_identity_array_string.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
pub fn UiAutomation::adopt_shell_permission_identity_array_string_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_ui_automation__clear_cache : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/UiAutomation", b"clearCache", b"()Z", false,
)

///|
/// Clears the accessibility cache.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/UiAutomation#clearCache()>
pub fn UiAutomation::clear_cache(
  self : UiAutomation,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_ui_automation__clear_cache.invoke_bool_0(self.0)
  value
}

///|
pub fn UiAutomation::clear_cache_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_ui_automation__clear_window_animation_frame_stats : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/UiAutomation", b"clearWindowAnimationFrameStats", b"()V", false,
)

///|
/// Clears the window animation rendering statistics.
/// Docs: <https://developer.android.com/reference/android/app/UiAutomation#clearWindowAnimationFrameStats()>
pub fn UiAutomation::clear_window_animation_frame_stats(
  self : UiAutomation,
) -> Unit {
  m_ui_automation__clear_window_animation_frame_stats.invoke_void_0(self.0)
}

///|
let m_ui_automation__clear_window_content_frame_stats : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/UiAutomation", b"clearWindowContentFrameStats", b"(I)Z", false,
)

///|
/// Clears the frame statistics for the content of a given window.
/// Docs: <https://developer.android.com/reference/android/app/UiAutomation#clearWindowContentFrameStats(int)>
pub fn UiAutomation::clear_window_content_frame_stats(
  self : UiAutomation,
  window_id : Int32,
) -> Bool {
  let value = m_ui_automation__clear_window_content_frame_stats.invoke_bool_i32(
    self.0,
    window_id,
  )
  value
}

///|
let m_ui_automation__drop_shell_permission_identity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/UiAutomation", b"dropShellPermissionIdentity", b"()V", false,
)

///|
/// Drop the shell permission identity adopted by a previous call to `#adoptShellPermissionIdentity()`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/UiAutomation#dropShellPermissionIdentity()>
pub fn UiAutomation::drop_shell_permission_identity(
  self : UiAutomation,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_ui_automation__drop_shell_permission_identity.invoke_void_0(self.0)
}

///|
pub fn UiAutomation::drop_shell_permission_identity_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_ui_automation__execute_and_wait_for_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/UiAutomation", b"executeAndWaitForEvent", b"(Ljava/lang/Runnable;Landroid/app/UiAutomation$AccessibilityEventFilter;J)Landroid/view/accessibility/AccessibilityEvent;",
  false,
)

///|
/// Executes a command and waits for a specific accessibility event up to a given wait timeout.
/// Docs: <https://developer.android.com/reference/android/app/UiAutomation#executeAndWaitForEvent(java.lang.Runnable,%20android.app.UiAutomation.AccessibilityEventFilter,%20long)>
pub fn[T0 : @JavaLang.IsRunnable, T1 : IsUiAutomation_AccessibilityEventFilter] UiAutomation::execute_and_wait_for_event(
  self : UiAutomation,
  command : T0,
  filter : T1,
  timeout_millis : Int64,
) -> @AndroidViewAccessibility.AccessibilityEvent? raise @JniRuntime.JniError {
  let args = m_ui_automation__execute_and_wait_for_event.borrow_args(3)
  let held0 = command.as_runnable().as_jobject()
  args.set_obj(0, held0)
  let held1 = filter.as_ui_automation_accessibility_event_filter().as_jobject()
  args.set_obj(1, held1)
  args.set_i64(2, timeout_millis)
  let value = m_ui_automation__execute_and_wait_for_event.invoke_obj(
    self.0,
    args,
  )
  m_ui_automation__execute_and_wait_for_event.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidViewAccessibility.AccessibilityEvent::from_jobject(obj))
  }
}

///|
let m_ui_automation__execute_shell_command : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/UiAutomation", b"executeShellCommand", b"(Ljava/lang/String;)Landroid/os/ParcelFileDescriptor;",
  false,
)

///|
/// Executes a shell command.
/// Docs: <https://developer.android.com/reference/android/app/UiAutomation#executeShellCommand(java.lang.String)>
pub fn UiAutomation::execute_shell_command(
  self : UiAutomation,
  command : String,
) -> @AndroidOs.ParcelFileDescriptor? {
  let args = m_ui_automation__execute_shell_command.borrow_args(1)
  args.set_string(0, command)
  let value = m_ui_automation__execute_shell_command.invoke_obj(self.0, args)
  args.drop_locals()
  m_ui_automation__execute_shell_command.release_args()
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.ParcelFileDescriptor::from_jobject(obj))
  }
}

///|
let m_ui_automation__execute_shell_command_rw : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/UiAutomation", b"executeShellCommandRw", b"(Ljava/lang/String;)[Landroid/os/ParcelFileDescriptor;",
  false,
)

///|
/// Executes a shell command.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/UiAutomation#executeShellCommandRw(java.lang.String)>
pub fn UiAutomation::execute_shell_command_rw(
  self : UiAutomation,
  command : String,
) -> @JniRuntime.JObjectArray[@AndroidOs.ParcelFileDescriptor] raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_ui_automation__execute_shell_command_rw.borrow_args(1)
  args.set_string(0, command)
  let value = m_ui_automation__execute_shell_command_rw.invoke_obj(self.0, args)
  args.drop_locals()
  m_ui_automation__execute_shell_command_rw.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObjectArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObjectArray::from_jobject(obj)
  }
}

///|
pub fn UiAutomation::execute_shell_command_rw_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_ui_automation__execute_shell_command_rwe : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/UiAutomation", b"executeShellCommandRwe", b"(Ljava/lang/String;)[Landroid/os/ParcelFileDescriptor;",
  false,
)

///|
/// Executes a shell command.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/UiAutomation#executeShellCommandRwe(java.lang.String)>
pub fn UiAutomation::execute_shell_command_rwe(
  self : UiAutomation,
  command : String,
) -> @JniRuntime.JObjectArray[@AndroidOs.ParcelFileDescriptor] raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_ui_automation__execute_shell_command_rwe.borrow_args(1)
  args.set_string(0, command)
  let value = m_ui_automation__execute_shell_command_rwe.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_ui_automation__execute_shell_command_rwe.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObjectArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObjectArray::from_jobject(obj)
  }
}

///|
pub fn UiAutomation::execute_shell_command_rwe_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_ui_automation__find_focus : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/UiAutomation", b"findFocus", b"(I)Landroid/view/accessibility/AccessibilityNodeInfo;",
  false,
)

///|
/// Find the view that has the specified focus type.
/// Docs: <https://developer.android.com/reference/android/app/UiAutomation#findFocus(int)>
pub fn UiAutomation::find_focus(
  self : UiAutomation,
  focus : Int32,
) -> @AndroidViewAccessibility.AccessibilityNodeInfo? {
  let value = m_ui_automation__find_focus.invoke_obj_i32(self.0, focus)
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidViewAccessibility.AccessibilityNodeInfo::from_jobject(obj))
  }
}

///|
let m_ui_automation__get_window_content_frame_stats : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/UiAutomation", b"getWindowContentFrameStats", b"(I)Landroid/view/WindowContentFrameStats;",
  false,
)

///|
/// Gets the frame statistics for a given window.
/// Docs: <https://developer.android.com/reference/android/app/UiAutomation#getWindowContentFrameStats(int)>
pub fn UiAutomation::get_window_content_frame_stats(
  self : UiAutomation,
  window_id : Int32,
) -> @AndroidView.WindowContentFrameStats? {
  let value = m_ui_automation__get_window_content_frame_stats.invoke_obj_i32(
    self.0,
    window_id,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidView.WindowContentFrameStats::from_jobject(obj))
  }
}

///|
let m_ui_automation__grant_runtime_permission : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/UiAutomation", b"grantRuntimePermission", b"(Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Grants a runtime permission to a package.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/UiAutomation#grantRuntimePermission(java.lang.String,%20java.lang.String)>
pub fn UiAutomation::grant_runtime_permission(
  self : UiAutomation,
  package_name : String,
  permission : String,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_ui_automation__grant_runtime_permission.borrow_args(2)
  args.set_string(0, package_name)
  args.set_string(1, permission)
  m_ui_automation__grant_runtime_permission.invoke_void(self.0, args)
  args.drop_locals()
  m_ui_automation__grant_runtime_permission.release_args()
}

///|
pub fn UiAutomation::grant_runtime_permission_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_ui_automation__grant_runtime_permission_as_user : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/UiAutomation", b"grantRuntimePermissionAsUser", b"(Ljava/lang/String;Ljava/lang/String;Landroid/os/UserHandle;)V",
  false,
)

///|
/// Grants a runtime permission to a package for a user.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/UiAutomation#grantRuntimePermissionAsUser(java.lang.String,%20java.lang.String,%20android.os.UserHandle)>
pub fn[T : @AndroidOs.IsUserHandle] UiAutomation::grant_runtime_permission_as_user(
  self : UiAutomation,
  package_name : String,
  permission : String,
  user_handle : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_ui_automation__grant_runtime_permission_as_user.borrow_args(3)
  args.set_string(0, package_name)
  args.set_string(1, permission)
  let held2 = user_handle.as_user_handle().as_jobject()
  args.set_obj(2, held2)
  m_ui_automation__grant_runtime_permission_as_user.invoke_void(self.0, args)
  args.drop_locals()
  m_ui_automation__grant_runtime_permission_as_user.release_args()
  @JniRuntime.keepalive(held2)
}

///|
pub fn UiAutomation::grant_runtime_permission_as_user_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_ui_automation__inject_input_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/UiAutomation", b"injectInputEvent", b"(Landroid/view/InputEvent;Z)Z",
  false,
)

///|
/// A method for injecting an arbitrary input event.
/// Docs: <https://developer.android.com/reference/android/app/UiAutomation#injectInputEvent(android.view.InputEvent,%20boolean)>
pub fn[T : @AndroidView.IsInputEvent] UiAutomation::inject_input_event(
  self : UiAutomation,
  event : T,
  sync : Bool,
) -> Bool {
  let value = m_ui_automation__inject_input_event.invoke_bool_obj_bool(
    self.0,
    event.as_input_event().as_jobject(),
    sync,
  )
  value
}

///|
let m_ui_automation__perform_global_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/UiAutomation", b"performGlobalAction", b"(I)Z", false,
)

///|
/// Performs a global action.
/// Docs: <https://developer.android.com/reference/android/app/UiAutomation#performGlobalAction(int)>
pub fn UiAutomation::perform_global_action(
  self : UiAutomation,
  action : Int32,
) -> Bool {
  let value = m_ui_automation__perform_global_action.invoke_bool_i32(
    self.0,
    action,
  )
  value
}

///|
let m_ui_automation__revoke_runtime_permission : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/UiAutomation", b"revokeRuntimePermission", b"(Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Revokes a runtime permission from a package.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/UiAutomation#revokeRuntimePermission(java.lang.String,%20java.lang.String)>
pub fn UiAutomation::revoke_runtime_permission(
  self : UiAutomation,
  package_name : String,
  permission : String,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_ui_automation__revoke_runtime_permission.borrow_args(2)
  args.set_string(0, package_name)
  args.set_string(1, permission)
  m_ui_automation__revoke_runtime_permission.invoke_void(self.0, args)
  args.drop_locals()
  m_ui_automation__revoke_runtime_permission.release_args()
}

///|
pub fn UiAutomation::revoke_runtime_permission_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_ui_automation__revoke_runtime_permission_as_user : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/UiAutomation", b"revokeRuntimePermissionAsUser", b"(Ljava/lang/String;Ljava/lang/String;Landroid/os/UserHandle;)V",
  false,
)

///|
/// Revokes a runtime permission from a package.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/UiAutomation#revokeRuntimePermissionAsUser(java.lang.String,%20java.lang.String,%20android.os.UserHandle)>
pub fn[T : @AndroidOs.IsUserHandle] UiAutomation::revoke_runtime_permission_as_user(
  self : UiAutomation,
  package_name : String,
  permission : String,
  user_handle : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_ui_automation__revoke_runtime_permission_as_user.borrow_args(3)
  args.set_string(0, package_name)
  args.set_string(1, permission)
  let held2 = user_handle.as_user_handle().as_jobject()
  args.set_obj(2, held2)
  m_ui_automation__revoke_runtime_permission_as_user.invoke_void(self.0, args)
  args.drop_locals()
  m_ui_automation__revoke_runtime_permission_as_user.release_args()
  @JniRuntime.keepalive(held2)
}

///|
pub fn UiAutomation::revoke_runtime_permission_as_user_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_ui_automation__root_in_active_window : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/UiAutomation", b"getRootInActiveWindow", b"()Landroid/view/accessibility/AccessibilityNodeInfo;",
  false,
)

///|
/// Gets the root `AccessibilityNodeInfo` in the active window.
/// Docs: <https://developer.android.com/reference/android/app/UiAutomation#getRootInActiveWindow()>
pub fn UiAutomation::root_in_active_window(
  self : UiAutomation,
) -> @AndroidViewAccessibility.AccessibilityNodeInfo? {
  let value = m_ui_automation__root_in_active_window.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidViewAccessibility.AccessibilityNodeInfo::from_jobject(obj))
  }
}

///|
let m_ui_automation__service_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/UiAutomation", b"getServiceInfo", b"()Landroid/accessibilityservice/AccessibilityServiceInfo;",
  false,
)

///|
/// Gets the an `AccessibilityServiceInfo` describing this UiAutomation.
/// Docs: <https://developer.android.com/reference/android/app/UiAutomation#getServiceInfo()>
pub fn UiAutomation::service_info(
  self : UiAutomation,
) -> @AndroidAccessibilityservice.AccessibilityServiceInfo? {
  let value = m_ui_automation__service_info.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) =>
      Some(
        @AndroidAccessibilityservice.AccessibilityServiceInfo::from_jobject(obj),
      )
  }
}

///|
let m_ui_automation__set_animation_scale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/UiAutomation", b"setAnimationScale", b"(F)V", false,
)

///|
/// Sets the system settings values that control the scaling factor for animations.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/UiAutomation#setAnimationScale(float)>
pub fn UiAutomation::set_animation_scale(
  self : UiAutomation,
  scale : Float,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_ui_automation__set_animation_scale.invoke_void_f32(self.0, scale)
}

///|
pub fn UiAutomation::set_animation_scale_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_ui_automation__set_on_accessibility_event_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/UiAutomation", b"setOnAccessibilityEventListener", b"(Landroid/app/UiAutomation$OnAccessibilityEventListener;)V",
  false,
)

///|
/// Sets a callback for observing the stream of `AccessibilityEvent`s.
/// Docs: <https://developer.android.com/reference/android/app/UiAutomation#setOnAccessibilityEventListener(android.app.UiAutomation.OnAccessibilityEventListener)>
pub fn[T : IsUiAutomation_OnAccessibilityEventListener] UiAutomation::set_on_accessibility_event_listener(
  self : UiAutomation,
  listener : T,
) -> Unit {
  m_ui_automation__set_on_accessibility_event_listener.invoke_void_obj(
    self.0,
    listener.as_ui_automation_on_accessibility_event_listener().as_jobject(),
  )
}

///|
let m_ui_automation__set_rotation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/UiAutomation", b"setRotation", b"(I)Z", false,
)

///|
/// Sets the device rotation.
/// Docs: <https://developer.android.com/reference/android/app/UiAutomation#setRotation(int)>
pub fn UiAutomation::set_rotation(
  self : UiAutomation,
  rotation : Int32,
) -> Bool {
  let value = m_ui_automation__set_rotation.invoke_bool_i32(self.0, rotation)
  value
}

///|
let m_ui_automation__set_run_as_monkey : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/UiAutomation", b"setRunAsMonkey", b"(Z)V", false,
)

///|
/// Sets whether this UiAutomation to run in a "monkey" mode.
/// Docs: <https://developer.android.com/reference/android/app/UiAutomation#setRunAsMonkey(boolean)>
pub fn UiAutomation::set_run_as_monkey(
  self : UiAutomation,
  enable : Bool,
) -> Unit {
  m_ui_automation__set_run_as_monkey.invoke_void_bool(self.0, enable)
}

///|
let m_ui_automation__set_service_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/UiAutomation", b"setServiceInfo", b"(Landroid/accessibilityservice/AccessibilityServiceInfo;)V",
  false,
)

///|
/// Sets the `AccessibilityServiceInfo` that describes how this UiAutomation will be handled by the platform accessibility layer.
/// Docs: <https://developer.android.com/reference/android/app/UiAutomation#setServiceInfo(android.accessibilityservice.AccessibilityServiceInfo)>
pub fn[T : @AndroidAccessibilityservice.IsAccessibilityServiceInfo] UiAutomation::set_service_info(
  self : UiAutomation,
  info : T,
) -> Unit {
  m_ui_automation__set_service_info.invoke_void_obj(
    self.0,
    info.as_accessibility_service_info().as_jobject(),
  )
}

///|
let m_ui_automation__take_screenshot : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/UiAutomation", b"takeScreenshot", b"()Landroid/graphics/Bitmap;",
  false,
)

///|
/// Takes a screenshot.
/// Docs: <https://developer.android.com/reference/android/app/UiAutomation#takeScreenshot()>
pub fn UiAutomation::take_screenshot(
  self : UiAutomation,
) -> @AndroidGraphics.Bitmap? {
  let value = m_ui_automation__take_screenshot.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Bitmap::from_jobject(obj))
  }
}

///|
let m_ui_automation__take_screenshot_window : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/UiAutomation", b"takeScreenshot", b"(Landroid/view/Window;)Landroid/graphics/Bitmap;",
  false,
)

///|
/// Used to capture a screenshot of a Window.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/UiAutomation#takeScreenshot(android.view.Window)>
pub fn[T : @AndroidView.IsWindow] UiAutomation::take_screenshot_window(
  self : UiAutomation,
  window : T,
) -> @AndroidGraphics.Bitmap? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_ui_automation__take_screenshot_window.invoke_obj_obj(
    self.0,
    window.as_window().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Bitmap::from_jobject(obj))
  }
}

///|
pub fn UiAutomation::take_screenshot_window_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_ui_automation__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/UiAutomation", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/UiAutomation#toString()>
pub fn UiAutomation::to_string_(self : UiAutomation) -> String? {
  let value = m_ui_automation__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_ui_automation__wait_for_idle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/UiAutomation", b"waitForIdle", b"(JJ)V", false,
)

///|
/// Waits for the accessibility event stream to become idle, which is not to have received an accessibility event within idleTimeoutMillis.
/// Docs: <https://developer.android.com/reference/android/app/UiAutomation#waitForIdle(long,%20long)>
pub fn UiAutomation::wait_for_idle(
  self : UiAutomation,
  idle_timeout_millis : Int64,
  global_timeout_millis : Int64,
) -> Unit raise @JniRuntime.JniError {
  let args = m_ui_automation__wait_for_idle.borrow_args(2)
  args.set_i64(0, idle_timeout_millis)
  args.set_i64(1, global_timeout_millis)
  m_ui_automation__wait_for_idle.invoke_void(self.0, args)
  m_ui_automation__wait_for_idle.release_args()
  @JniRuntime.check_jni()
}

///|
let m_ui_automation__window_animation_frame_stats : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/UiAutomation", b"getWindowAnimationFrameStats", b"()Landroid/view/WindowAnimationFrameStats;",
  false,
)

///|
/// Gets the window animation frame statistics.
/// Docs: <https://developer.android.com/reference/android/app/UiAutomation#getWindowAnimationFrameStats()>
pub fn UiAutomation::window_animation_frame_stats(
  self : UiAutomation,
) -> @AndroidView.WindowAnimationFrameStats? {
  let value = m_ui_automation__window_animation_frame_stats.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.WindowAnimationFrameStats::from_jobject(obj))
  }
}

///|
let m_ui_automation__windows : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/UiAutomation", b"getWindows", b"()Ljava/util/List;", false,
)

///|
/// Gets the windows on the screen associated with the `UiAutomation` context (usually the `android.view.Display#DEFAULT_DISPLAY default display).`
/// signature: ()Ljava/util/List<Landroid/view/accessibility/AccessibilityWindowInfo;>;
/// Docs: <https://developer.android.com/reference/android/app/UiAutomation#getWindows()>
pub fn UiAutomation::windows(
  self : UiAutomation,
) -> @JavaUtil.List[@AndroidViewAccessibility.AccessibilityWindowInfo]? {
  let value = m_ui_automation__windows.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
let m_ui_automation__windows_on_all_displays : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/UiAutomation", b"getWindowsOnAllDisplays", b"()Landroid/util/SparseArray;",
  false,
)

///|
/// Gets the windows on the screen of all displays.
/// signature: ()Landroid/util/SparseArray<Ljava/util/List<Landroid/view/accessibility/AccessibilityWindowInfo;>;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/UiAutomation#getWindowsOnAllDisplays()>
pub fn UiAutomation::windows_on_all_displays(
  self : UiAutomation,
) -> @AndroidUtil.SparseArray[
  @JavaUtil.List[@AndroidViewAccessibility.AccessibilityWindowInfo],
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_ui_automation__windows_on_all_displays.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidUtil.SparseArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidUtil.SparseArray::from_jobject(obj)
  }
}

///|
pub fn UiAutomation::windows_on_all_displays_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] UiAutomation::cast(obj : T) -> UiAutomation? {
  @JniRuntime.cast(obj.as_jobject())
}
