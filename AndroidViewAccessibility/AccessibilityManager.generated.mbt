/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityManager>
/// java: android.view.accessibility.AccessibilityManager
pub struct AccessibilityManager(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for AccessibilityManager with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for AccessibilityManager with from_jobject(obj) {
  AccessibilityManager(obj)
}

pub impl @JniRuntime.JavaObject for AccessibilityManager with static_class_name() {
  Some(b"android/view/accessibility/AccessibilityManager")
}

pub impl Eq for AccessibilityManager with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for AccessibilityManager with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for AccessibilityManager with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend AccessibilityManager with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend AccessibilityManager with Eq::{equal, not_equal}

pub extend AccessibilityManager with Hash::{hash_combine, hash}

pub extend AccessibilityManager with Show::{output, to_string}

pub impl @debug.Debug for AccessibilityManager with to_repr(self) {
  @debug.Repr::opaque_("AccessibilityManager", @debug.Repr::literal(self.0.to_string()))
}

pub extend AccessibilityManager with @debug.Debug::{to_repr}

pub(open) trait IsAccessibilityManager {
  as_accessibility_manager(Self) -> AccessibilityManager
}

pub impl IsAccessibilityManager for AccessibilityManager with as_accessibility_manager(self) {
  self
}

pub extend AccessibilityManager with IsAccessibilityManager::{as_accessibility_manager}

pub impl @JavaLang.IsObject for AccessibilityManager with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend AccessibilityManager with @JavaLang.IsObject::{as_object}

/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityManager#FLAG_CONTENT_CONTROLS>
pub const AccessibilityManager_FLAG_CONTENT_CONTROLS : Int = 4

/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityManager#FLAG_CONTENT_ICONS>
pub const AccessibilityManager_FLAG_CONTENT_ICONS : Int = 1

/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityManager#FLAG_CONTENT_TEXT>
pub const AccessibilityManager_FLAG_CONTENT_TEXT : Int = 2

let m_accessibility_manager__accessibility_focus_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/accessibility/AccessibilityManager", b"getAccessibilityFocusColor", b"()I", false)
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityManager#getAccessibilityFocusColor()>
pub fn AccessibilityManager::accessibility_focus_color(self : AccessibilityManager) -> Int raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_accessibility_manager__accessibility_focus_color.invoke_i32_0(self.0)
  value
}
pub fn AccessibilityManager::accessibility_focus_color_available() -> Bool {
  @JniRuntime.api_available(31)
}

let m_accessibility_manager__accessibility_focus_stroke_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/accessibility/AccessibilityManager", b"getAccessibilityFocusStrokeWidth", b"()I", false)
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityManager#getAccessibilityFocusStrokeWidth()>
pub fn AccessibilityManager::accessibility_focus_stroke_width(self : AccessibilityManager) -> Int raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_accessibility_manager__accessibility_focus_stroke_width.invoke_i32_0(self.0)
  value
}
pub fn AccessibilityManager::accessibility_focus_stroke_width_available() -> Bool {
  @JniRuntime.api_available(31)
}

let m_accessibility_manager__accessibility_service_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/accessibility/AccessibilityManager", b"getAccessibilityServiceList", b"()Ljava/util/List;", false)
/// signature: ()Ljava/util/List<Landroid/content/pm/ServiceInfo;>;
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityManager#getAccessibilityServiceList()>
pub fn AccessibilityManager::accessibility_service_list(self : AccessibilityManager) -> @JavaUtil.List[@AndroidContentPm.ServiceInfo]? {
  let value = m_accessibility_manager__accessibility_service_list.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

let m_accessibility_manager__add_accessibility_request_preparer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/accessibility/AccessibilityManager", b"addAccessibilityRequestPreparer", b"(Landroid/view/accessibility/AccessibilityRequestPreparer;)V", false)
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityManager#addAccessibilityRequestPreparer(android.view.accessibility.AccessibilityRequestPreparer)>
pub fn[T : IsAccessibilityRequestPreparer] AccessibilityManager::add_accessibility_request_preparer(self : AccessibilityManager, preparer : T) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(27)
  m_accessibility_manager__add_accessibility_request_preparer.invoke_void_obj(self.0, preparer.as_accessibility_request_preparer().as_jobject())
}
pub fn AccessibilityManager::add_accessibility_request_preparer_available() -> Bool {
  @JniRuntime.api_available(27)
}

let m_accessibility_manager__add_accessibility_services_state_change_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/accessibility/AccessibilityManager", b"addAccessibilityServicesStateChangeListener", b"(Landroid/view/accessibility/AccessibilityManager$AccessibilityServicesStateChangeListener;)V", false)
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityManager#addAccessibilityServicesStateChangeListener(android.view.accessibility.AccessibilityManager.AccessibilityServicesStateChangeListener)>
pub fn[T : IsAccessibilityManager_AccessibilityServicesStateChangeListener] AccessibilityManager::add_accessibility_services_state_change_listener(self : AccessibilityManager, listener : T) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_accessibility_manager__add_accessibility_services_state_change_listener.invoke_void_obj(self.0, listener.as_accessibility_manager_accessibility_services_state_change_listener().as_jobject())
}
pub fn AccessibilityManager::add_accessibility_services_state_change_listener_available() -> Bool {
  @JniRuntime.api_available(33)
}

let m_accessibility_manager__add_accessibility_services_state_change_listener_executor_accessibility_services_state_change_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/accessibility/AccessibilityManager", b"addAccessibilityServicesStateChangeListener", b"(Ljava/util/concurrent/Executor;Landroid/view/accessibility/AccessibilityManager$AccessibilityServicesStateChangeListener;)V", false)
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityManager#addAccessibilityServicesStateChangeListener(java.util.concurrent.Executor,%20android.view.accessibility.AccessibilityManager.AccessibilityServicesStateChangeListener)>
pub fn[T0 : @JavaUtilConcurrent.IsExecutor, T1 : IsAccessibilityManager_AccessibilityServicesStateChangeListener] AccessibilityManager::add_accessibility_services_state_change_listener_executor_accessibility_services_state_change_listener(self : AccessibilityManager, executor : T0, listener : T1) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_accessibility_manager__add_accessibility_services_state_change_listener_executor_accessibility_services_state_change_listener.borrow_args(2)
  let held0 = executor.as_executor().as_jobject()
  args.set_obj(0, held0)
  let held1 = listener.as_accessibility_manager_accessibility_services_state_change_listener().as_jobject()
  args.set_obj(1, held1)
  m_accessibility_manager__add_accessibility_services_state_change_listener_executor_accessibility_services_state_change_listener.invoke_void(self.0, args)
  m_accessibility_manager__add_accessibility_services_state_change_listener_executor_accessibility_services_state_change_listener.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}
pub fn AccessibilityManager::add_accessibility_services_state_change_listener_executor_accessibility_services_state_change_listener_available() -> Bool {
  @JniRuntime.api_available(33)
}

let m_accessibility_manager__add_accessibility_state_change_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/accessibility/AccessibilityManager", b"addAccessibilityStateChangeListener", b"(Landroid/view/accessibility/AccessibilityManager$AccessibilityStateChangeListener;)Z", false)
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityManager#addAccessibilityStateChangeListener(android.view.accessibility.AccessibilityManager.AccessibilityStateChangeListener)>
pub fn[T : IsAccessibilityManager_AccessibilityStateChangeListener] AccessibilityManager::add_accessibility_state_change_listener(self : AccessibilityManager, listener : T) -> Bool {
  let value = m_accessibility_manager__add_accessibility_state_change_listener.invoke_bool_obj(self.0, listener.as_accessibility_manager_accessibility_state_change_listener().as_jobject())
  value
}

let m_accessibility_manager__add_accessibility_state_change_listener_handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/accessibility/AccessibilityManager", b"addAccessibilityStateChangeListener", b"(Landroid/view/accessibility/AccessibilityManager$AccessibilityStateChangeListener;Landroid/os/Handler;)V", false)
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityManager#addAccessibilityStateChangeListener(android.view.accessibility.AccessibilityManager.AccessibilityStateChangeListener,%20android.os.Handler)>
pub fn[T0 : IsAccessibilityManager_AccessibilityStateChangeListener, T1 : @AndroidOs.IsHandler] AccessibilityManager::add_accessibility_state_change_listener_handler(self : AccessibilityManager, listener : T0, handler : T1?) -> Unit {
  let args = m_accessibility_manager__add_accessibility_state_change_listener_handler.borrow_args(2)
  let held0 = listener.as_accessibility_manager_accessibility_state_change_listener().as_jobject()
  args.set_obj(0, held0)
  let held1 = match handler {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_handler().as_jobject()
  }
  args.set_obj(1, held1)
  m_accessibility_manager__add_accessibility_state_change_listener_handler.invoke_void(self.0, args)
  m_accessibility_manager__add_accessibility_state_change_listener_handler.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

let m_accessibility_manager__add_audio_description_requested_change_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/accessibility/AccessibilityManager", b"addAudioDescriptionRequestedChangeListener", b"(Ljava/util/concurrent/Executor;Landroid/view/accessibility/AccessibilityManager$AudioDescriptionRequestedChangeListener;)V", false)
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityManager#addAudioDescriptionRequestedChangeListener(java.util.concurrent.Executor,%20android.view.accessibility.AccessibilityManager.AudioDescriptionRequestedChangeListener)>
pub fn[T0 : @JavaUtilConcurrent.IsExecutor, T1 : IsAccessibilityManager_AudioDescriptionRequestedChangeListener] AccessibilityManager::add_audio_description_requested_change_listener(self : AccessibilityManager, executor : T0, listener : T1) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_accessibility_manager__add_audio_description_requested_change_listener.borrow_args(2)
  let held0 = executor.as_executor().as_jobject()
  args.set_obj(0, held0)
  let held1 = listener.as_accessibility_manager_audio_description_requested_change_listener().as_jobject()
  args.set_obj(1, held1)
  m_accessibility_manager__add_audio_description_requested_change_listener.invoke_void(self.0, args)
  m_accessibility_manager__add_audio_description_requested_change_listener.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}
pub fn AccessibilityManager::add_audio_description_requested_change_listener_available() -> Bool {
  @JniRuntime.api_available(33)
}

let m_accessibility_manager__add_touch_exploration_state_change_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/accessibility/AccessibilityManager", b"addTouchExplorationStateChangeListener", b"(Landroid/view/accessibility/AccessibilityManager$TouchExplorationStateChangeListener;)Z", false)
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityManager#addTouchExplorationStateChangeListener(android.view.accessibility.AccessibilityManager.TouchExplorationStateChangeListener)>
pub fn[T : IsAccessibilityManager_TouchExplorationStateChangeListener] AccessibilityManager::add_touch_exploration_state_change_listener(self : AccessibilityManager, listener : T) -> Bool {
  let value = m_accessibility_manager__add_touch_exploration_state_change_listener.invoke_bool_obj(self.0, listener.as_accessibility_manager_touch_exploration_state_change_listener().as_jobject())
  value
}

let m_accessibility_manager__add_touch_exploration_state_change_listener_handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/accessibility/AccessibilityManager", b"addTouchExplorationStateChangeListener", b"(Landroid/view/accessibility/AccessibilityManager$TouchExplorationStateChangeListener;Landroid/os/Handler;)V", false)
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityManager#addTouchExplorationStateChangeListener(android.view.accessibility.AccessibilityManager.TouchExplorationStateChangeListener,%20android.os.Handler)>
pub fn[T0 : IsAccessibilityManager_TouchExplorationStateChangeListener, T1 : @AndroidOs.IsHandler] AccessibilityManager::add_touch_exploration_state_change_listener_handler(self : AccessibilityManager, listener : T0, handler : T1?) -> Unit {
  let args = m_accessibility_manager__add_touch_exploration_state_change_listener_handler.borrow_args(2)
  let held0 = listener.as_accessibility_manager_touch_exploration_state_change_listener().as_jobject()
  args.set_obj(0, held0)
  let held1 = match handler {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_handler().as_jobject()
  }
  args.set_obj(1, held1)
  m_accessibility_manager__add_touch_exploration_state_change_listener_handler.invoke_void(self.0, args)
  m_accessibility_manager__add_touch_exploration_state_change_listener_handler.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

let m_accessibility_manager__get_enabled_accessibility_service_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/accessibility/AccessibilityManager", b"getEnabledAccessibilityServiceList", b"(I)Ljava/util/List;", false)
/// signature: (I)Ljava/util/List<Landroid/accessibilityservice/AccessibilityServiceInfo;>;
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityManager#getEnabledAccessibilityServiceList(int)>
pub fn AccessibilityManager::get_enabled_accessibility_service_list(self : AccessibilityManager, feedback_type_flags : Int) -> @JavaUtil.List[@AndroidAccessibilityservice.AccessibilityServiceInfo]? {
  let value = m_accessibility_manager__get_enabled_accessibility_service_list.invoke_obj_i32(self.0, feedback_type_flags)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

let m_accessibility_manager__get_recommended_timeout_millis : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/accessibility/AccessibilityManager", b"getRecommendedTimeoutMillis", b"(II)I", false)
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityManager#getRecommendedTimeoutMillis(int,%20int)>
pub fn AccessibilityManager::get_recommended_timeout_millis(self : AccessibilityManager, original_timeout : Int, ui_content_flags : Int) -> Int raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_accessibility_manager__get_recommended_timeout_millis.borrow_args(2)
  args.set_i32(0, original_timeout)
  args.set_i32(1, ui_content_flags)
  let value = m_accessibility_manager__get_recommended_timeout_millis.invoke_i32(self.0, args)
  m_accessibility_manager__get_recommended_timeout_millis.release_args()
  value
}
pub fn AccessibilityManager::get_recommended_timeout_millis_available() -> Bool {
  @JniRuntime.api_available(29)
}

let m_accessibility_manager__installed_accessibility_service_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/accessibility/AccessibilityManager", b"getInstalledAccessibilityServiceList", b"()Ljava/util/List;", false)
/// signature: ()Ljava/util/List<Landroid/accessibilityservice/AccessibilityServiceInfo;>;
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityManager#getInstalledAccessibilityServiceList()>
pub fn AccessibilityManager::installed_accessibility_service_list(self : AccessibilityManager) -> @JavaUtil.List[@AndroidAccessibilityservice.AccessibilityServiceInfo]? {
  let value = m_accessibility_manager__installed_accessibility_service_list.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

let m_accessibility_manager__interrupt : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/accessibility/AccessibilityManager", b"interrupt", b"()V", false)
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityManager#interrupt()>
pub fn AccessibilityManager::interrupt(self : AccessibilityManager) -> Unit {
  m_accessibility_manager__interrupt.invoke_void_0(self.0)
}

let m_accessibility_manager__is_accessibility_button_supported : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/accessibility/AccessibilityManager", b"isAccessibilityButtonSupported", b"()Z", true)
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityManager#isAccessibilityButtonSupported()>
pub fn AccessibilityManager::is_accessibility_button_supported() -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(27)
  let value = m_accessibility_manager__is_accessibility_button_supported.invoke_static_bool_0()
  value
}
pub fn AccessibilityManager::is_accessibility_button_supported_available() -> Bool {
  @JniRuntime.api_available(27)
}

let m_accessibility_manager__is_audio_description_requested : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/accessibility/AccessibilityManager", b"isAudioDescriptionRequested", b"()Z", false)
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityManager#isAudioDescriptionRequested()>
pub fn AccessibilityManager::is_audio_description_requested(self : AccessibilityManager) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_accessibility_manager__is_audio_description_requested.invoke_bool_0(self.0)
  value
}
pub fn AccessibilityManager::is_audio_description_requested_available() -> Bool {
  @JniRuntime.api_available(33)
}

let m_accessibility_manager__is_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/accessibility/AccessibilityManager", b"isEnabled", b"()Z", false)
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityManager#isEnabled()>
pub fn AccessibilityManager::is_enabled(self : AccessibilityManager) -> Bool {
  let value = m_accessibility_manager__is_enabled.invoke_bool_0(self.0)
  value
}

let m_accessibility_manager__is_request_from_accessibility_tool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/accessibility/AccessibilityManager", b"isRequestFromAccessibilityTool", b"()Z", false)
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityManager#isRequestFromAccessibilityTool()>
pub fn AccessibilityManager::is_request_from_accessibility_tool(self : AccessibilityManager) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_accessibility_manager__is_request_from_accessibility_tool.invoke_bool_0(self.0)
  value
}
pub fn AccessibilityManager::is_request_from_accessibility_tool_available() -> Bool {
  @JniRuntime.api_available(34)
}

let m_accessibility_manager__is_touch_exploration_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/accessibility/AccessibilityManager", b"isTouchExplorationEnabled", b"()Z", false)
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityManager#isTouchExplorationEnabled()>
pub fn AccessibilityManager::is_touch_exploration_enabled(self : AccessibilityManager) -> Bool {
  let value = m_accessibility_manager__is_touch_exploration_enabled.invoke_bool_0(self.0)
  value
}

let m_accessibility_manager__remove_accessibility_request_preparer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/accessibility/AccessibilityManager", b"removeAccessibilityRequestPreparer", b"(Landroid/view/accessibility/AccessibilityRequestPreparer;)V", false)
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityManager#removeAccessibilityRequestPreparer(android.view.accessibility.AccessibilityRequestPreparer)>
pub fn[T : IsAccessibilityRequestPreparer] AccessibilityManager::remove_accessibility_request_preparer(self : AccessibilityManager, preparer : T) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(27)
  m_accessibility_manager__remove_accessibility_request_preparer.invoke_void_obj(self.0, preparer.as_accessibility_request_preparer().as_jobject())
}
pub fn AccessibilityManager::remove_accessibility_request_preparer_available() -> Bool {
  @JniRuntime.api_available(27)
}

let m_accessibility_manager__remove_accessibility_services_state_change_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/accessibility/AccessibilityManager", b"removeAccessibilityServicesStateChangeListener", b"(Landroid/view/accessibility/AccessibilityManager$AccessibilityServicesStateChangeListener;)Z", false)
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityManager#removeAccessibilityServicesStateChangeListener(android.view.accessibility.AccessibilityManager.AccessibilityServicesStateChangeListener)>
pub fn[T : IsAccessibilityManager_AccessibilityServicesStateChangeListener] AccessibilityManager::remove_accessibility_services_state_change_listener(self : AccessibilityManager, listener : T) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_accessibility_manager__remove_accessibility_services_state_change_listener.invoke_bool_obj(self.0, listener.as_accessibility_manager_accessibility_services_state_change_listener().as_jobject())
  value
}
pub fn AccessibilityManager::remove_accessibility_services_state_change_listener_available() -> Bool {
  @JniRuntime.api_available(33)
}

let m_accessibility_manager__remove_accessibility_state_change_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/accessibility/AccessibilityManager", b"removeAccessibilityStateChangeListener", b"(Landroid/view/accessibility/AccessibilityManager$AccessibilityStateChangeListener;)Z", false)
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityManager#removeAccessibilityStateChangeListener(android.view.accessibility.AccessibilityManager.AccessibilityStateChangeListener)>
pub fn[T : IsAccessibilityManager_AccessibilityStateChangeListener] AccessibilityManager::remove_accessibility_state_change_listener(self : AccessibilityManager, listener : T) -> Bool {
  let value = m_accessibility_manager__remove_accessibility_state_change_listener.invoke_bool_obj(self.0, listener.as_accessibility_manager_accessibility_state_change_listener().as_jobject())
  value
}

let m_accessibility_manager__remove_audio_description_requested_change_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/accessibility/AccessibilityManager", b"removeAudioDescriptionRequestedChangeListener", b"(Landroid/view/accessibility/AccessibilityManager$AudioDescriptionRequestedChangeListener;)Z", false)
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityManager#removeAudioDescriptionRequestedChangeListener(android.view.accessibility.AccessibilityManager.AudioDescriptionRequestedChangeListener)>
pub fn[T : IsAccessibilityManager_AudioDescriptionRequestedChangeListener] AccessibilityManager::remove_audio_description_requested_change_listener(self : AccessibilityManager, listener : T) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_accessibility_manager__remove_audio_description_requested_change_listener.invoke_bool_obj(self.0, listener.as_accessibility_manager_audio_description_requested_change_listener().as_jobject())
  value
}
pub fn AccessibilityManager::remove_audio_description_requested_change_listener_available() -> Bool {
  @JniRuntime.api_available(33)
}

let m_accessibility_manager__remove_touch_exploration_state_change_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/accessibility/AccessibilityManager", b"removeTouchExplorationStateChangeListener", b"(Landroid/view/accessibility/AccessibilityManager$TouchExplorationStateChangeListener;)Z", false)
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityManager#removeTouchExplorationStateChangeListener(android.view.accessibility.AccessibilityManager.TouchExplorationStateChangeListener)>
pub fn[T : IsAccessibilityManager_TouchExplorationStateChangeListener] AccessibilityManager::remove_touch_exploration_state_change_listener(self : AccessibilityManager, listener : T) -> Bool {
  let value = m_accessibility_manager__remove_touch_exploration_state_change_listener.invoke_bool_obj(self.0, listener.as_accessibility_manager_touch_exploration_state_change_listener().as_jobject())
  value
}

let m_accessibility_manager__send_accessibility_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/accessibility/AccessibilityManager", b"sendAccessibilityEvent", b"(Landroid/view/accessibility/AccessibilityEvent;)V", false)
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityManager#sendAccessibilityEvent(android.view.accessibility.AccessibilityEvent)>
pub fn[T : IsAccessibilityEvent] AccessibilityManager::send_accessibility_event(self : AccessibilityManager, event : T) -> Unit {
  m_accessibility_manager__send_accessibility_event.invoke_void_obj(self.0, event.as_accessibility_event().as_jobject())
}

pub fn[T : @JniRuntime.JavaObject] AccessibilityManager::cast(obj : T) -> AccessibilityManager? {
  @JniRuntime.cast(obj.as_jobject())
}

