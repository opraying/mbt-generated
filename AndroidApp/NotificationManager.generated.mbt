///|
/// Class to notify the user of events that happen.
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager>
/// java: android.app.NotificationManager
pub struct NotificationManager(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NotificationManager with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NotificationManager with fn from_jobject(
  obj,
) {
  NotificationManager(obj)
}

///|
pub impl @JniRuntime.JavaObject for NotificationManager with fn static_class_name() {
  Some(b"android/app/NotificationManager")
}

///|
pub impl Eq for NotificationManager with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NotificationManager with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NotificationManager with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NotificationManager with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NotificationManager with Eq::{equal, not_equal}

///|
pub extend NotificationManager with Hash::{hash_combine, hash}

///|
pub extend NotificationManager with Show::{output, to_string}

///|
pub impl @debug.Debug for NotificationManager with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NotificationManager",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NotificationManager with @debug.Debug::{to_repr}

///|
pub(open) trait IsNotificationManager {
  fn as_notification_manager(Self) -> NotificationManager
}

///|
pub impl IsNotificationManager for NotificationManager with fn as_notification_manager(
  self,
) {
  self
}

///|
pub extend NotificationManager with IsNotificationManager::{
  as_notification_manager,
}

///|
pub impl @JavaLang.IsObject for NotificationManager with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NotificationManager with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager#ACTION_APP_BLOCK_STATE_CHANGED>
pub const NotificationManager_ACTION_APP_BLOCK_STATE_CHANGED : String = "android.app.action.APP_BLOCK_STATE_CHANGED"

///|
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager#ACTION_AUTOMATIC_ZEN_RULE>
pub const NotificationManager_ACTION_AUTOMATIC_ZEN_RULE : String = "android.app.action.AUTOMATIC_ZEN_RULE"

///|
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager#ACTION_AUTOMATIC_ZEN_RULE_STATUS_CHANGED>
pub const NotificationManager_ACTION_AUTOMATIC_ZEN_RULE_STATUS_CHANGED : String = "android.app.action.AUTOMATIC_ZEN_RULE_STATUS_CHANGED"

///|
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager#ACTION_CONSOLIDATED_NOTIFICATION_POLICY_CHANGED>
pub const NotificationManager_ACTION_CONSOLIDATED_NOTIFICATION_POLICY_CHANGED : String = "android.app.action.CONSOLIDATED_NOTIFICATION_POLICY_CHANGED"

///|
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager#ACTION_INTERRUPTION_FILTER_CHANGED>
pub const NotificationManager_ACTION_INTERRUPTION_FILTER_CHANGED : String = "android.app.action.INTERRUPTION_FILTER_CHANGED"

///|
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager#ACTION_NOTIFICATION_CHANNEL_BLOCK_STATE_CHANGED>
pub const NotificationManager_ACTION_NOTIFICATION_CHANNEL_BLOCK_STATE_CHANGED : String = "android.app.action.NOTIFICATION_CHANNEL_BLOCK_STATE_CHANGED"

///|
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager#ACTION_NOTIFICATION_CHANNEL_GROUP_BLOCK_STATE_CHANGED>
pub const NotificationManager_ACTION_NOTIFICATION_CHANNEL_GROUP_BLOCK_STATE_CHANGED : String = "android.app.action.NOTIFICATION_CHANNEL_GROUP_BLOCK_STATE_CHANGED"

///|
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager#ACTION_NOTIFICATION_POLICY_ACCESS_GRANTED_CHANGED>
pub const NotificationManager_ACTION_NOTIFICATION_POLICY_ACCESS_GRANTED_CHANGED : String = "android.app.action.NOTIFICATION_POLICY_ACCESS_GRANTED_CHANGED"

///|
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager#ACTION_NOTIFICATION_POLICY_CHANGED>
pub const NotificationManager_ACTION_NOTIFICATION_POLICY_CHANGED : String = "android.app.action.NOTIFICATION_POLICY_CHANGED"

///|
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager#AUTOMATIC_RULE_STATUS_ACTIVATED>
pub const NotificationManager_AUTOMATIC_RULE_STATUS_ACTIVATED : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager#AUTOMATIC_RULE_STATUS_DEACTIVATED>
pub const NotificationManager_AUTOMATIC_RULE_STATUS_DEACTIVATED : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager#AUTOMATIC_RULE_STATUS_DISABLED>
pub const NotificationManager_AUTOMATIC_RULE_STATUS_DISABLED : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager#AUTOMATIC_RULE_STATUS_ENABLED>
pub const NotificationManager_AUTOMATIC_RULE_STATUS_ENABLED : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager#AUTOMATIC_RULE_STATUS_REMOVED>
pub const NotificationManager_AUTOMATIC_RULE_STATUS_REMOVED : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager#AUTOMATIC_RULE_STATUS_UNKNOWN>
pub const NotificationManager_AUTOMATIC_RULE_STATUS_UNKNOWN : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager#BUBBLE_PREFERENCE_ALL>
pub const NotificationManager_BUBBLE_PREFERENCE_ALL : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager#BUBBLE_PREFERENCE_NONE>
pub const NotificationManager_BUBBLE_PREFERENCE_NONE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager#BUBBLE_PREFERENCE_SELECTED>
pub const NotificationManager_BUBBLE_PREFERENCE_SELECTED : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager#EXTRA_AUTOMATIC_RULE_ID>
pub const NotificationManager_EXTRA_AUTOMATIC_RULE_ID : String = "android.app.extra.AUTOMATIC_RULE_ID"

///|
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager#EXTRA_AUTOMATIC_ZEN_RULE_ID>
pub const NotificationManager_EXTRA_AUTOMATIC_ZEN_RULE_ID : String = "android.app.extra.AUTOMATIC_ZEN_RULE_ID"

///|
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager#EXTRA_AUTOMATIC_ZEN_RULE_STATUS>
pub const NotificationManager_EXTRA_AUTOMATIC_ZEN_RULE_STATUS : String = "android.app.extra.AUTOMATIC_ZEN_RULE_STATUS"

///|
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager#EXTRA_BLOCKED_STATE>
pub const NotificationManager_EXTRA_BLOCKED_STATE : String = "android.app.extra.BLOCKED_STATE"

///|
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager#EXTRA_NOTIFICATION_CHANNEL_GROUP_ID>
pub const NotificationManager_EXTRA_NOTIFICATION_CHANNEL_GROUP_ID : String = "android.app.extra.NOTIFICATION_CHANNEL_GROUP_ID"

///|
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager#EXTRA_NOTIFICATION_CHANNEL_ID>
pub const NotificationManager_EXTRA_NOTIFICATION_CHANNEL_ID : String = "android.app.extra.NOTIFICATION_CHANNEL_ID"

///|
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager#EXTRA_NOTIFICATION_POLICY>
pub const NotificationManager_EXTRA_NOTIFICATION_POLICY : String = "android.app.extra.NOTIFICATION_POLICY"

///|
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager#IMPORTANCE_DEFAULT>
pub const NotificationManager_IMPORTANCE_DEFAULT : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager#IMPORTANCE_HIGH>
pub const NotificationManager_IMPORTANCE_HIGH : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager#IMPORTANCE_LOW>
pub const NotificationManager_IMPORTANCE_LOW : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager#IMPORTANCE_MAX>
pub const NotificationManager_IMPORTANCE_MAX : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager#IMPORTANCE_MIN>
pub const NotificationManager_IMPORTANCE_MIN : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager#IMPORTANCE_NONE>
pub const NotificationManager_IMPORTANCE_NONE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager#IMPORTANCE_UNSPECIFIED>
pub const NotificationManager_IMPORTANCE_UNSPECIFIED : Int32 = -1000

///|
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager#INTERRUPTION_FILTER_ALARMS>
pub const NotificationManager_INTERRUPTION_FILTER_ALARMS : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager#INTERRUPTION_FILTER_ALL>
pub const NotificationManager_INTERRUPTION_FILTER_ALL : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager#INTERRUPTION_FILTER_NONE>
pub const NotificationManager_INTERRUPTION_FILTER_NONE : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager#INTERRUPTION_FILTER_PRIORITY>
pub const NotificationManager_INTERRUPTION_FILTER_PRIORITY : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager#INTERRUPTION_FILTER_UNKNOWN>
pub const NotificationManager_INTERRUPTION_FILTER_UNKNOWN : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager#META_DATA_AUTOMATIC_RULE_TYPE>
pub const NotificationManager_META_DATA_AUTOMATIC_RULE_TYPE : String = "android.service.zen.automatic.ruleType"

///|
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager#META_DATA_RULE_INSTANCE_LIMIT>
pub const NotificationManager_META_DATA_RULE_INSTANCE_LIMIT : String = "android.service.zen.automatic.ruleInstanceLimit"

///|
let m_notification_manager__active_notifications : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationManager", b"getActiveNotifications", b"()[Landroid/service/notification/StatusBarNotification;",
  false,
)

///|
/// Recover a list of active notifications: ones that have been posted by the calling app that have not yet been dismissed by the user or `#cancel(String, int)`ed by the app.
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager#getActiveNotifications()>
pub fn NotificationManager::active_notifications(
  self : NotificationManager,
) -> @JniRuntime.JObjectArray[@AndroidServiceNotification.StatusBarNotification]? {
  let value = m_notification_manager__active_notifications.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_notification_manager__add_automatic_zen_rule : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationManager", b"addAutomaticZenRule", b"(Landroid/app/AutomaticZenRule;)Ljava/lang/String;",
  false,
)

///|
/// Creates the given zen rule.
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager#addAutomaticZenRule(android.app.AutomaticZenRule)>
pub fn[T : IsAutomaticZenRule] NotificationManager::add_automatic_zen_rule(
  self : NotificationManager,
  automatic_zen_rule : T,
) -> String? {
  let value = m_notification_manager__add_automatic_zen_rule.invoke_string_obj(
    self.0,
    automatic_zen_rule.as_automatic_zen_rule().as_jobject(),
  )
  value
}

///|
let m_notification_manager__are_automatic_zen_rules_user_managed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationManager", b"areAutomaticZenRulesUserManaged", b"()Z",
  false,
)

///|
/// Returns true if users can independently and fully manage `AutomaticZenRule` rules.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager#areAutomaticZenRulesUserManaged()>
pub fn NotificationManager::are_automatic_zen_rules_user_managed(
  self : NotificationManager,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_notification_manager__are_automatic_zen_rules_user_managed.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn NotificationManager::are_automatic_zen_rules_user_managed_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_notification_manager__are_bubbles_allowed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationManager", b"areBubblesAllowed", b"()Z", false,
)

///|
/// Gets whether all notifications posted by this app can appear outside of the notification shade, floating over other apps' content.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager#areBubblesAllowed()>
pub fn NotificationManager::are_bubbles_allowed(
  self : NotificationManager,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_notification_manager__are_bubbles_allowed.invoke_bool_0(self.0)
  value
}

///|
pub fn NotificationManager::are_bubbles_allowed_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_notification_manager__are_bubbles_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationManager", b"areBubblesEnabled", b"()Z", false,
)

///|
/// Returns whether bubbles are enabled at the feature level for the current user.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager#areBubblesEnabled()>
pub fn NotificationManager::are_bubbles_enabled(
  self : NotificationManager,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_notification_manager__are_bubbles_enabled.invoke_bool_0(self.0)
  value
}

///|
pub fn NotificationManager::are_bubbles_enabled_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_notification_manager__are_notifications_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationManager", b"areNotificationsEnabled", b"()Z", false,
)

///|
/// Returns whether notifications from the calling package are enabled.
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager#areNotificationsEnabled()>
pub fn NotificationManager::are_notifications_enabled(
  self : NotificationManager,
) -> Bool {
  let value = m_notification_manager__are_notifications_enabled.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_notification_manager__are_notifications_paused : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationManager", b"areNotificationsPaused", b"()Z", false,
)

///|
/// Returns whether notifications from this package are temporarily hidden.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager#areNotificationsPaused()>
pub fn NotificationManager::are_notifications_paused(
  self : NotificationManager,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_notification_manager__are_notifications_paused.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn NotificationManager::are_notifications_paused_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_notification_manager__automatic_zen_rules : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationManager", b"getAutomaticZenRules", b"()Ljava/util/Map;",
  false,
)

///|
/// Returns AutomaticZenRules owned by the caller.
/// signature: ()Ljava/util/Map<Ljava/lang/String;Landroid/app/AutomaticZenRule;>;
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager#getAutomaticZenRules()>
pub fn NotificationManager::automatic_zen_rules(
  self : NotificationManager,
) -> @JavaUtil.Map[@JavaLang.JString, AutomaticZenRule]? {
  let value = m_notification_manager__automatic_zen_rules.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Map::from_jobject(obj))
  }
}

///|
let m_notification_manager__bubble_preference : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationManager", b"getBubblePreference", b"()I", false,
)

///|
/// Gets the bubble preference for the app.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager#getBubblePreference()>
pub fn NotificationManager::bubble_preference(
  self : NotificationManager,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_notification_manager__bubble_preference.invoke_i32_0(self.0)
  value
}

///|
pub fn NotificationManager::bubble_preference_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_notification_manager__can_notify_as_package : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationManager", b"canNotifyAsPackage", b"(Ljava/lang/String;)Z",
  false,
)

///|
/// Returns whether you are allowed to post notifications on behalf of a given package, with `#notifyAsPackage(String, String, int, Notification)`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager#canNotifyAsPackage(java.lang.String)>
pub fn NotificationManager::can_notify_as_package(
  self : NotificationManager,
  pkg : String,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_notification_manager__can_notify_as_package.borrow_args(1)
  args.set_string(0, pkg)
  let value = m_notification_manager__can_notify_as_package.invoke_bool(
    self.0,
    args,
  )
  args.drop_locals()
  m_notification_manager__can_notify_as_package.release_args()
  value
}

///|
pub fn NotificationManager::can_notify_as_package_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_notification_manager__can_use_full_screen_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationManager", b"canUseFullScreenIntent", b"()Z", false,
)

///|
/// Returns whether the calling app can send fullscreen intents.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager#canUseFullScreenIntent()>
pub fn NotificationManager::can_use_full_screen_intent(
  self : NotificationManager,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_notification_manager__can_use_full_screen_intent.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn NotificationManager::can_use_full_screen_intent_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_notification_manager__cancel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationManager", b"cancel", b"(I)V", false,
)

///|
/// Cancels a previously posted notification.
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager#cancel(int)>
pub fn NotificationManager::cancel(
  self : NotificationManager,
  id : Int32,
) -> Unit {
  m_notification_manager__cancel.invoke_void_i32(self.0, id)
}

///|
let m_notification_manager__cancel_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationManager", b"cancelAll", b"()V", false,
)

///|
/// Cancel all previously shown notifications.
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager#cancelAll()>
pub fn NotificationManager::cancel_all(self : NotificationManager) -> Unit {
  m_notification_manager__cancel_all.invoke_void_0(self.0)
}

///|
let m_notification_manager__cancel_as_package : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationManager", b"cancelAsPackage", b"(Ljava/lang/String;Ljava/lang/String;I)V",
  false,
)

///|
/// Cancels a previously posted notification.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager#cancelAsPackage(java.lang.String,%20java.lang.String,%20int)>
pub fn NotificationManager::cancel_as_package(
  self : NotificationManager,
  target_package : String,
  tag : String?,
  id : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_notification_manager__cancel_as_package.borrow_args(3)
  args.set_string(0, target_package)
  args.set_string_opt(1, tag)
  args.set_i32(2, id)
  m_notification_manager__cancel_as_package.invoke_void(self.0, args)
  args.drop_locals()
  m_notification_manager__cancel_as_package.release_args()
}

///|
pub fn NotificationManager::cancel_as_package_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_notification_manager__cancel_string_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationManager", b"cancel", b"(Ljava/lang/String;I)V", false,
)

///|
/// Cancels a previously posted notification.
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager#cancel(java.lang.String,%20int)>
pub fn NotificationManager::cancel_string_int(
  self : NotificationManager,
  tag : String?,
  id : Int32,
) -> Unit {
  let args = m_notification_manager__cancel_string_int.borrow_args(2)
  args.set_string_opt(0, tag)
  args.set_i32(1, id)
  m_notification_manager__cancel_string_int.invoke_void(self.0, args)
  args.drop_locals()
  m_notification_manager__cancel_string_int.release_args()
}

///|
let m_notification_manager__consolidated_notification_policy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationManager", b"getConsolidatedNotificationPolicy", b"()Landroid/app/NotificationManager$Policy;",
  false,
)

///|
/// Returns the currently applied notification policy.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager#getConsolidatedNotificationPolicy()>
pub fn NotificationManager::consolidated_notification_policy(
  self : NotificationManager,
) -> NotificationManager_Policy raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_notification_manager__consolidated_notification_policy.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationManager_Policy::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationManager_Policy::from_jobject(obj)
  }
}

///|
pub fn NotificationManager::consolidated_notification_policy_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_notification_manager__create_notification_channel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationManager", b"createNotificationChannel", b"(Landroid/app/NotificationChannel;)V",
  false,
)

///|
/// Creates a notification channel that notifications can be posted to.
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager#createNotificationChannel(android.app.NotificationChannel)>
pub fn[T : IsNotificationChannel] NotificationManager::create_notification_channel(
  self : NotificationManager,
  channel : T,
) -> Unit {
  m_notification_manager__create_notification_channel.invoke_void_obj(
    self.0,
    channel.as_notification_channel().as_jobject(),
  )
}

///|
let m_notification_manager__create_notification_channel_group : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationManager", b"createNotificationChannelGroup", b"(Landroid/app/NotificationChannelGroup;)V",
  false,
)

///|
/// Creates a group container for `NotificationChannel` objects.
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager#createNotificationChannelGroup(android.app.NotificationChannelGroup)>
pub fn[T : IsNotificationChannelGroup] NotificationManager::create_notification_channel_group(
  self : NotificationManager,
  group : T,
) -> Unit {
  m_notification_manager__create_notification_channel_group.invoke_void_obj(
    self.0,
    group.as_notification_channel_group().as_jobject(),
  )
}

///|
let m_notification_manager__create_notification_channel_groups : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationManager", b"createNotificationChannelGroups", b"(Ljava/util/List;)V",
  false,
)

///|
/// Creates multiple notification channel groups.
/// signature: (Ljava/util/List<Landroid/app/NotificationChannelGroup;>;)V
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager#createNotificationChannelGroups(java.util.List)>
pub fn[T : @JavaUtil.IsList] NotificationManager::create_notification_channel_groups(
  self : NotificationManager,
  groups : T,
) -> Unit {
  m_notification_manager__create_notification_channel_groups.invoke_void_obj(
    self.0,
    groups.as_list().as_jobject(),
  )
}

///|
let m_notification_manager__create_notification_channels : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationManager", b"createNotificationChannels", b"(Ljava/util/List;)V",
  false,
)

///|
/// Creates multiple notification channels that different notifications can be posted to.
/// signature: (Ljava/util/List<Landroid/app/NotificationChannel;>;)V
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager#createNotificationChannels(java.util.List)>
pub fn[T : @JavaUtil.IsList] NotificationManager::create_notification_channels(
  self : NotificationManager,
  channels : T,
) -> Unit {
  m_notification_manager__create_notification_channels.invoke_void_obj(
    self.0,
    channels.as_list().as_jobject(),
  )
}

///|
let m_notification_manager__current_interruption_filter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationManager", b"getCurrentInterruptionFilter", b"()I", false,
)

///|
/// Gets the current notification interruption filter.
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager#getCurrentInterruptionFilter()>
pub fn NotificationManager::current_interruption_filter(
  self : NotificationManager,
) -> Int32 {
  let value = m_notification_manager__current_interruption_filter.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_notification_manager__delete_notification_channel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationManager", b"deleteNotificationChannel", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Deletes the given notification channel.
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager#deleteNotificationChannel(java.lang.String)>
pub fn NotificationManager::delete_notification_channel(
  self : NotificationManager,
  channel_id : String,
) -> Unit {
  let args = m_notification_manager__delete_notification_channel.borrow_args(1)
  args.set_string(0, channel_id)
  m_notification_manager__delete_notification_channel.invoke_void(self.0, args)
  args.drop_locals()
  m_notification_manager__delete_notification_channel.release_args()
}

///|
let m_notification_manager__delete_notification_channel_group : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationManager", b"deleteNotificationChannelGroup", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Deletes the given notification channel group, and all notification channels that belong to it.
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager#deleteNotificationChannelGroup(java.lang.String)>
pub fn NotificationManager::delete_notification_channel_group(
  self : NotificationManager,
  group_id : String,
) -> Unit {
  let args = m_notification_manager__delete_notification_channel_group.borrow_args(
    1,
  )
  args.set_string(0, group_id)
  m_notification_manager__delete_notification_channel_group.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_notification_manager__delete_notification_channel_group.release_args()
}

///|
let m_notification_manager__get_automatic_zen_rule : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationManager", b"getAutomaticZenRule", b"(Ljava/lang/String;)Landroid/app/AutomaticZenRule;",
  false,
)

///|
/// Returns the AutomaticZenRule with the given id, if it exists and the caller has access.
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager#getAutomaticZenRule(java.lang.String)>
pub fn NotificationManager::get_automatic_zen_rule(
  self : NotificationManager,
  id : String,
) -> AutomaticZenRule? {
  let args = m_notification_manager__get_automatic_zen_rule.borrow_args(1)
  args.set_string(0, id)
  let value = m_notification_manager__get_automatic_zen_rule.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_notification_manager__get_automatic_zen_rule.release_args()
  match value {
    None => None
    Some(obj) => Some(AutomaticZenRule::from_jobject(obj))
  }
}

///|
let m_notification_manager__get_automatic_zen_rule_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationManager", b"getAutomaticZenRuleState", b"(Ljava/lang/String;)I",
  false,
)

///|
/// Returns the current activation state of an `AutomaticZenRule`.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager#getAutomaticZenRuleState(java.lang.String)>
pub fn NotificationManager::get_automatic_zen_rule_state(
  self : NotificationManager,
  id : String,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_notification_manager__get_automatic_zen_rule_state.borrow_args(1)
  args.set_string(0, id)
  let value = m_notification_manager__get_automatic_zen_rule_state.invoke_i32(
    self.0,
    args,
  )
  args.drop_locals()
  m_notification_manager__get_automatic_zen_rule_state.release_args()
  value
}

///|
pub fn NotificationManager::get_automatic_zen_rule_state_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_notification_manager__get_notification_channel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationManager", b"getNotificationChannel", b"(Ljava/lang/String;)Landroid/app/NotificationChannel;",
  false,
)

///|
/// Returns the notification channel settings for a given channel id.
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager#getNotificationChannel(java.lang.String)>
pub fn NotificationManager::get_notification_channel(
  self : NotificationManager,
  channel_id : String,
) -> NotificationChannel? {
  let args = m_notification_manager__get_notification_channel.borrow_args(1)
  args.set_string(0, channel_id)
  let value = m_notification_manager__get_notification_channel.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_notification_manager__get_notification_channel.release_args()
  match value {
    None => None
    Some(obj) => Some(NotificationChannel::from_jobject(obj))
  }
}

///|
let m_notification_manager__get_notification_channel_group : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationManager", b"getNotificationChannelGroup", b"(Ljava/lang/String;)Landroid/app/NotificationChannelGroup;",
  false,
)

///|
/// Returns the notification channel group settings for a given channel group id.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager#getNotificationChannelGroup(java.lang.String)>
pub fn NotificationManager::get_notification_channel_group(
  self : NotificationManager,
  channel_group_id : String,
) -> NotificationChannelGroup? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_notification_manager__get_notification_channel_group.borrow_args(
    1,
  )
  args.set_string(0, channel_group_id)
  let value = m_notification_manager__get_notification_channel_group.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_notification_manager__get_notification_channel_group.release_args()
  match value {
    None => None
    Some(obj) => Some(NotificationChannelGroup::from_jobject(obj))
  }
}

///|
pub fn NotificationManager::get_notification_channel_group_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_notification_manager__get_notification_channel_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationManager", b"getNotificationChannel", b"(Ljava/lang/String;Ljava/lang/String;)Landroid/app/NotificationChannel;",
  false,
)

///|
/// Returns the notification channel settings for a given channel and `ShortcutInfo#getId() conversation id`.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager#getNotificationChannel(java.lang.String,%20java.lang.String)>
pub fn NotificationManager::get_notification_channel_string(
  self : NotificationManager,
  channel_id : String,
  conversation_id : String,
) -> NotificationChannel? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_notification_manager__get_notification_channel_string.borrow_args(
    2,
  )
  args.set_string(0, channel_id)
  args.set_string(1, conversation_id)
  let value = m_notification_manager__get_notification_channel_string.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_notification_manager__get_notification_channel_string.release_args()
  match value {
    None => None
    Some(obj) => Some(NotificationChannel::from_jobject(obj))
  }
}

///|
pub fn NotificationManager::get_notification_channel_string_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_notification_manager__importance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationManager", b"getImportance", b"()I", false,
)

///|
/// Returns the user specified importance for notifications from the calling package.
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager#getImportance()>
pub fn NotificationManager::importance(self : NotificationManager) -> Int32 {
  let value = m_notification_manager__importance.invoke_i32_0(self.0)
  value
}

///|
let m_notification_manager__is_notification_listener_access_granted : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationManager", b"isNotificationListenerAccessGranted", b"(Landroid/content/ComponentName;)Z",
  false,
)

///|
/// Checks whether the user has approved a given `android.service.notification.NotificationListenerService`.
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager#isNotificationListenerAccessGranted(android.content.ComponentName)>
pub fn[T : @AndroidContent.IsComponentName] NotificationManager::is_notification_listener_access_granted(
  self : NotificationManager,
  listener : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(27)
  let value = m_notification_manager__is_notification_listener_access_granted.invoke_bool_obj(
    self.0,
    listener.as_component_name().as_jobject(),
  )
  value
}

///|
pub fn NotificationManager::is_notification_listener_access_granted_available() -> Bool {
  @JniRuntime.api_available(27)
}

///|
let m_notification_manager__is_notification_policy_access_granted : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationManager", b"isNotificationPolicyAccessGranted", b"()Z",
  false,
)

///|
/// Checks the ability to modify notification do not disturb policy for the calling package.
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager#isNotificationPolicyAccessGranted()>
pub fn NotificationManager::is_notification_policy_access_granted(
  self : NotificationManager,
) -> Bool {
  let value = m_notification_manager__is_notification_policy_access_granted.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_notification_manager__matches_call_filter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationManager", b"matchesCallFilter", b"(Landroid/net/Uri;)Z",
  false,
)

///|
/// Returns whether a call from the provided URI is permitted to notify the user.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager#matchesCallFilter(android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] NotificationManager::matches_call_filter(
  self : NotificationManager,
  uri : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_notification_manager__matches_call_filter.invoke_bool_obj(
    self.0,
    uri.as_uri().as_jobject(),
  )
  value
}

///|
pub fn NotificationManager::matches_call_filter_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_notification_manager__notification_channel_groups : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationManager", b"getNotificationChannelGroups", b"()Ljava/util/List;",
  false,
)

///|
/// Returns all notification channel groups belonging to the calling app.
/// signature: ()Ljava/util/List<Landroid/app/NotificationChannelGroup;>;
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager#getNotificationChannelGroups()>
pub fn NotificationManager::notification_channel_groups(
  self : NotificationManager,
) -> @JavaUtil.List[NotificationChannelGroup]? {
  let value = m_notification_manager__notification_channel_groups.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
let m_notification_manager__notification_channels : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationManager", b"getNotificationChannels", b"()Ljava/util/List;",
  false,
)

///|
/// Returns all notification channels belonging to the calling package.
/// signature: ()Ljava/util/List<Landroid/app/NotificationChannel;>;
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager#getNotificationChannels()>
pub fn NotificationManager::notification_channels(
  self : NotificationManager,
) -> @JavaUtil.List[NotificationChannel]? {
  let value = m_notification_manager__notification_channels.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
let m_notification_manager__notification_delegate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationManager", b"getNotificationDelegate", b"()Ljava/lang/String;",
  false,
)

///|
/// Returns the `#setNotificationDelegate(String) delegate` that can post notifications on your behalf, if there currently is one.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager#getNotificationDelegate()>
pub fn NotificationManager::notification_delegate(
  self : NotificationManager,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_notification_manager__notification_delegate.invoke_string_0(
    self.0,
  )
  value
}

///|
pub fn NotificationManager::notification_delegate_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_notification_manager__notification_policy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationManager", b"getNotificationPolicy", b"()Landroid/app/NotificationManager$Policy;",
  false,
)

///|
/// Gets the current user-specified default notification policy.
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager#getNotificationPolicy()>
pub fn NotificationManager::notification_policy(
  self : NotificationManager,
) -> NotificationManager_Policy? {
  let value = m_notification_manager__notification_policy.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(NotificationManager_Policy::from_jobject(obj))
  }
}

///|
let m_notification_manager__notify : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationManager", b"notify", b"(ILandroid/app/Notification;)V",
  false,
)

///|
/// Post a notification to be shown in the status bar.
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager#notify(int,%20android.app.Notification)>
pub fn[T : IsNotification] NotificationManager::notify(
  self : NotificationManager,
  id : Int32,
  notification : T,
) -> Unit {
  m_notification_manager__notify.invoke_void_i32_obj(
    self.0,
    id,
    notification.as_notification().as_jobject(),
  )
}

///|
let m_notification_manager__notify_as_package : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationManager", b"notifyAsPackage", b"(Ljava/lang/String;Ljava/lang/String;ILandroid/app/Notification;)V",
  false,
)

///|
/// Posts a notification as a specified package to be shown in the status bar.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager#notifyAsPackage(java.lang.String,%20java.lang.String,%20int,%20android.app.Notification)>
pub fn[T : IsNotification] NotificationManager::notify_as_package(
  self : NotificationManager,
  target_package : String,
  tag : String?,
  id : Int32,
  notification : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_notification_manager__notify_as_package.borrow_args(4)
  args.set_string(0, target_package)
  args.set_string_opt(1, tag)
  args.set_i32(2, id)
  let held3 = notification.as_notification().as_jobject()
  args.set_obj(3, held3)
  m_notification_manager__notify_as_package.invoke_void(self.0, args)
  args.drop_locals()
  m_notification_manager__notify_as_package.release_args()
  @JniRuntime.keepalive(held3)
}

///|
pub fn NotificationManager::notify_as_package_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_notification_manager__notify_string_int_notification : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationManager", b"notify", b"(Ljava/lang/String;ILandroid/app/Notification;)V",
  false,
)

///|
/// Posts a notification to be shown in the status bar.
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager#notify(java.lang.String,%20int,%20android.app.Notification)>
pub fn[T : IsNotification] NotificationManager::notify_string_int_notification(
  self : NotificationManager,
  tag : String,
  id : Int32,
  notification : T,
) -> Unit {
  let args = m_notification_manager__notify_string_int_notification.borrow_args(
    3,
  )
  args.set_string(0, tag)
  args.set_i32(1, id)
  let held2 = notification.as_notification().as_jobject()
  args.set_obj(2, held2)
  m_notification_manager__notify_string_int_notification.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_notification_manager__notify_string_int_notification.release_args()
  @JniRuntime.keepalive(held2)
}

///|
let m_notification_manager__remove_automatic_zen_rule : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationManager", b"removeAutomaticZenRule", b"(Ljava/lang/String;)Z",
  false,
)

///|
/// Deletes the automatic zen rule with the given id.
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager#removeAutomaticZenRule(java.lang.String)>
pub fn NotificationManager::remove_automatic_zen_rule(
  self : NotificationManager,
  id : String,
) -> Bool {
  let args = m_notification_manager__remove_automatic_zen_rule.borrow_args(1)
  args.set_string(0, id)
  let value = m_notification_manager__remove_automatic_zen_rule.invoke_bool(
    self.0,
    args,
  )
  args.drop_locals()
  m_notification_manager__remove_automatic_zen_rule.release_args()
  value
}

///|
let m_notification_manager__set_automatic_zen_rule_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationManager", b"setAutomaticZenRuleState", b"(Ljava/lang/String;Landroid/service/notification/Condition;)V",
  false,
)

///|
/// Informs the notification manager that the state of an `AutomaticZenRule` has changed.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager#setAutomaticZenRuleState(java.lang.String,%20android.service.notification.Condition)>
pub fn[T : @AndroidServiceNotification.IsCondition] NotificationManager::set_automatic_zen_rule_state(
  self : NotificationManager,
  id : String,
  condition : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_notification_manager__set_automatic_zen_rule_state.borrow_args(2)
  args.set_string(0, id)
  let held1 = condition.as_condition().as_jobject()
  args.set_obj(1, held1)
  m_notification_manager__set_automatic_zen_rule_state.invoke_void(self.0, args)
  args.drop_locals()
  m_notification_manager__set_automatic_zen_rule_state.release_args()
  @JniRuntime.keepalive(held1)
}

///|
pub fn NotificationManager::set_automatic_zen_rule_state_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_notification_manager__set_interruption_filter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationManager", b"setInterruptionFilter", b"(I)V", false,
)

///|
/// Sets the current notification interruption filter.
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager#setInterruptionFilter(int)>
pub fn NotificationManager::set_interruption_filter(
  self : NotificationManager,
  interruption_filter : Int32,
) -> Unit {
  m_notification_manager__set_interruption_filter.invoke_void_i32(
    self.0,
    interruption_filter,
  )
}

///|
let m_notification_manager__set_notification_delegate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationManager", b"setNotificationDelegate", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Allows a package to post notifications on your behalf using `#notifyAsPackage(String, String, int, Notification)`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager#setNotificationDelegate(java.lang.String)>
pub fn NotificationManager::set_notification_delegate(
  self : NotificationManager,
  delegate : String?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_notification_manager__set_notification_delegate.borrow_args(1)
  args.set_string_opt(0, delegate)
  m_notification_manager__set_notification_delegate.invoke_void(self.0, args)
  args.drop_locals()
  m_notification_manager__set_notification_delegate.release_args()
}

///|
pub fn NotificationManager::set_notification_delegate_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_notification_manager__set_notification_policy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationManager", b"setNotificationPolicy", b"(Landroid/app/NotificationManager$Policy;)V",
  false,
)

///|
/// Sets the current notification policy (which applies when `#setInterruptionFilter` is called with the `#INTERRUPTION_FILTER_PRIORITY` value).
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager#setNotificationPolicy(android.app.NotificationManager.Policy)>
pub fn[T : IsNotificationManager_Policy] NotificationManager::set_notification_policy(
  self : NotificationManager,
  policy : T,
) -> Unit {
  m_notification_manager__set_notification_policy.invoke_void_obj(
    self.0,
    policy.as_notification_manager_policy().as_jobject(),
  )
}

///|
let m_notification_manager__should_hide_silent_status_bar_icons : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationManager", b"shouldHideSilentStatusBarIcons", b"()Z",
  false,
)

///|
/// Returns whether the user wants silent notifications (see `#IMPORTANCE_LOW` to appear in the status bar.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager#shouldHideSilentStatusBarIcons()>
pub fn NotificationManager::should_hide_silent_status_bar_icons(
  self : NotificationManager,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_notification_manager__should_hide_silent_status_bar_icons.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn NotificationManager::should_hide_silent_status_bar_icons_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_notification_manager__update_automatic_zen_rule : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationManager", b"updateAutomaticZenRule", b"(Ljava/lang/String;Landroid/app/AutomaticZenRule;)Z",
  false,
)

///|
/// Updates the given zen rule.
/// Docs: <https://developer.android.com/reference/android/app/NotificationManager#updateAutomaticZenRule(java.lang.String,%20android.app.AutomaticZenRule)>
pub fn[T : IsAutomaticZenRule] NotificationManager::update_automatic_zen_rule(
  self : NotificationManager,
  id : String,
  automatic_zen_rule : T,
) -> Bool {
  let args = m_notification_manager__update_automatic_zen_rule.borrow_args(2)
  args.set_string(0, id)
  let held1 = automatic_zen_rule.as_automatic_zen_rule().as_jobject()
  args.set_obj(1, held1)
  let value = m_notification_manager__update_automatic_zen_rule.invoke_bool(
    self.0,
    args,
  )
  args.drop_locals()
  m_notification_manager__update_automatic_zen_rule.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] NotificationManager::cast(
  obj : T,
) -> NotificationManager? {
  @JniRuntime.cast(obj.as_jobject())
}
