///|
/// Compatibility library for NotificationManager with fallbacks for older platforms.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationManagerCompat>
/// java: androidx.core.app.NotificationManagerCompat
pub struct NotificationManagerCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NotificationManagerCompat with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NotificationManagerCompat with fn from_jobject(
  obj,
) {
  NotificationManagerCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for NotificationManagerCompat with fn static_class_name() {
  Some(b"androidx/core/app/NotificationManagerCompat")
}

///|
pub impl Eq for NotificationManagerCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NotificationManagerCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NotificationManagerCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NotificationManagerCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NotificationManagerCompat with Eq::{equal, not_equal}

///|
pub extend NotificationManagerCompat with Hash::{hash_combine, hash}

///|
pub extend NotificationManagerCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for NotificationManagerCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NotificationManagerCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NotificationManagerCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsNotificationManagerCompat {
  fn as_notification_manager_compat(Self) -> NotificationManagerCompat
}

///|
pub impl IsNotificationManagerCompat for NotificationManagerCompat with fn as_notification_manager_compat(
  self,
) {
  self
}

///|
pub extend NotificationManagerCompat with IsNotificationManagerCompat::{
  as_notification_manager_compat,
}

///|
pub impl @JavaLang.IsObject for NotificationManagerCompat with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NotificationManagerCompat with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationManagerCompat#ACTION_BIND_SIDE_CHANNEL>
pub const NotificationManagerCompat_ACTION_BIND_SIDE_CHANNEL : String = "android.support.BIND_NOTIFICATION_SIDE_CHANNEL"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationManagerCompat#EXTRA_USE_SIDE_CHANNEL>
pub const NotificationManagerCompat_EXTRA_USE_SIDE_CHANNEL : String = "android.support.useSideChannel"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationManagerCompat#IMPORTANCE_DEFAULT>
pub const NotificationManagerCompat_IMPORTANCE_DEFAULT : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationManagerCompat#IMPORTANCE_HIGH>
pub const NotificationManagerCompat_IMPORTANCE_HIGH : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationManagerCompat#IMPORTANCE_LOW>
pub const NotificationManagerCompat_IMPORTANCE_LOW : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationManagerCompat#IMPORTANCE_MAX>
pub const NotificationManagerCompat_IMPORTANCE_MAX : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationManagerCompat#IMPORTANCE_MIN>
pub const NotificationManagerCompat_IMPORTANCE_MIN : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationManagerCompat#IMPORTANCE_NONE>
pub const NotificationManagerCompat_IMPORTANCE_NONE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationManagerCompat#IMPORTANCE_UNSPECIFIED>
pub const NotificationManagerCompat_IMPORTANCE_UNSPECIFIED : Int32 = -1000

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationManagerCompat#INTERRUPTION_FILTER_ALARMS>
pub const NotificationManagerCompat_INTERRUPTION_FILTER_ALARMS : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationManagerCompat#INTERRUPTION_FILTER_ALL>
pub const NotificationManagerCompat_INTERRUPTION_FILTER_ALL : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationManagerCompat#INTERRUPTION_FILTER_NONE>
pub const NotificationManagerCompat_INTERRUPTION_FILTER_NONE : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationManagerCompat#INTERRUPTION_FILTER_PRIORITY>
pub const NotificationManagerCompat_INTERRUPTION_FILTER_PRIORITY : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationManagerCompat#INTERRUPTION_FILTER_UNKNOWN>
pub const NotificationManagerCompat_INTERRUPTION_FILTER_UNKNOWN : Int32 = 0

///|
let m_notification_manager_compat__active_notifications : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationManagerCompat", b"getActiveNotifications", b"()Ljava/util/List;",
  false,
)

///|
/// Recover a list of active notifications: ones that have been posted by the calling app that have not yet been dismissed by the user or `#cancel(String, int)`ed by the app.
/// signature: ()Ljava/util/List<Landroid/service/notification/StatusBarNotification;>;
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationManagerCompat#getActiveNotifications()>
pub fn NotificationManagerCompat::active_notifications(
  self : NotificationManagerCompat,
) -> @JavaUtil.List[@AndroidServiceNotification.StatusBarNotification] {
  let value = m_notification_manager_compat__active_notifications.invoke_obj_0(
    self.0,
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
let m_notification_manager_compat__are_notifications_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationManagerCompat", b"areNotificationsEnabled", b"()Z",
  false,
)

///|
/// Returns whether notifications from the calling package are not blocked.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationManagerCompat#areNotificationsEnabled()>
pub fn NotificationManagerCompat::are_notifications_enabled(
  self : NotificationManagerCompat,
) -> Bool {
  let value = m_notification_manager_compat__are_notifications_enabled.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_notification_manager_compat__can_post_promoted_notifications : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationManagerCompat", b"canPostPromotedNotifications",
  b"()Z", false,
)

///|
/// Returns whether the calling app's properly formatted notifications can appear in a promoted format, which may result in higher ranking, appearances on additional surfaces, and richer presentation.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationManagerCompat#canPostPromotedNotifications()>
pub fn NotificationManagerCompat::can_post_promoted_notifications(
  self : NotificationManagerCompat,
) -> Bool {
  let value = m_notification_manager_compat__can_post_promoted_notifications.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_notification_manager_compat__can_use_full_screen_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationManagerCompat", b"canUseFullScreenIntent", b"()Z",
  false,
)

///|
/// Returns whether the calling app can send fullscreen intents.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationManagerCompat#canUseFullScreenIntent()>
pub fn NotificationManagerCompat::can_use_full_screen_intent(
  self : NotificationManagerCompat,
) -> Bool {
  let value = m_notification_manager_compat__can_use_full_screen_intent.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_notification_manager_compat__cancel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationManagerCompat", b"cancel", b"(I)V", false,
)

///|
/// Cancel a previously shown notification.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationManagerCompat#cancel(int)>
pub fn NotificationManagerCompat::cancel(
  self : NotificationManagerCompat,
  id : Int32,
) -> Unit {
  m_notification_manager_compat__cancel.invoke_void_i32(self.0, id)
}

///|
let m_notification_manager_compat__cancel_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationManagerCompat", b"cancelAll", b"()V", false,
)

///|
/// Cancel all previously shown notifications.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationManagerCompat#cancelAll()>
pub fn NotificationManagerCompat::cancel_all(
  self : NotificationManagerCompat,
) -> Unit {
  m_notification_manager_compat__cancel_all.invoke_void_0(self.0)
}

///|
let m_notification_manager_compat__cancel_string_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationManagerCompat", b"cancel", b"(Ljava/lang/String;I)V",
  false,
)

///|
/// Cancel a previously shown notification.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationManagerCompat#cancel(java.lang.String,%20int)>
pub fn NotificationManagerCompat::cancel_string_int(
  self : NotificationManagerCompat,
  tag : String?,
  id : Int32,
) -> Unit {
  let args = m_notification_manager_compat__cancel_string_int.borrow_args(2)
  args.set_string_opt(0, tag)
  args.set_i32(1, id)
  m_notification_manager_compat__cancel_string_int.invoke_void(self.0, args)
  args.drop_locals()
  m_notification_manager_compat__cancel_string_int.release_args()
}

///|
let m_notification_manager_compat__create_notification_channel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationManagerCompat", b"createNotificationChannel", b"(Landroid/app/NotificationChannel;)V",
  false,
)

///|
/// Creates a notification channel that notifications can be posted to.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationManagerCompat#createNotificationChannel(android.app.NotificationChannel)>
pub fn[T : @AndroidApp.IsNotificationChannel] NotificationManagerCompat::create_notification_channel(
  self : NotificationManagerCompat,
  channel : T,
) -> Unit {
  m_notification_manager_compat__create_notification_channel.invoke_void_obj(
    self.0,
    channel.as_notification_channel().as_jobject(),
  )
}

///|
let m_notification_manager_compat__create_notification_channel_group : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationManagerCompat", b"createNotificationChannelGroup",
  b"(Landroid/app/NotificationChannelGroup;)V", false,
)

///|
/// Creates a group container for `NotificationChannel` objects.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationManagerCompat#createNotificationChannelGroup(android.app.NotificationChannelGroup)>
pub fn[T : @AndroidApp.IsNotificationChannelGroup] NotificationManagerCompat::create_notification_channel_group(
  self : NotificationManagerCompat,
  group : T,
) -> Unit {
  m_notification_manager_compat__create_notification_channel_group.invoke_void_obj(
    self.0,
    group.as_notification_channel_group().as_jobject(),
  )
}

///|
let m_notification_manager_compat__create_notification_channel_group_notification_channel_group_compat : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationManagerCompat", b"createNotificationChannelGroup",
  b"(Landroidx/core/app/NotificationChannelGroupCompat;)V", false,
)

///|
/// Creates a group container for `NotificationChannel` objects.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationManagerCompat#createNotificationChannelGroup(androidx.core.app.NotificationChannelGroupCompat)>
pub fn[T : IsNotificationChannelGroupCompat] NotificationManagerCompat::create_notification_channel_group_notification_channel_group_compat(
  self : NotificationManagerCompat,
  group : T,
) -> Unit {
  m_notification_manager_compat__create_notification_channel_group_notification_channel_group_compat.invoke_void_obj(
    self.0,
    group.as_notification_channel_group_compat().as_jobject(),
  )
}

///|
let m_notification_manager_compat__create_notification_channel_groups : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationManagerCompat", b"createNotificationChannelGroups",
  b"(Ljava/util/List;)V", false,
)

///|
/// Creates multiple notification channel groups.
/// signature: (Ljava/util/List<Landroid/app/NotificationChannelGroup;>;)V
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationManagerCompat#createNotificationChannelGroups(java.util.List)>
pub fn[T : @JavaUtil.IsList] NotificationManagerCompat::create_notification_channel_groups(
  self : NotificationManagerCompat,
  groups : T,
) -> Unit {
  m_notification_manager_compat__create_notification_channel_groups.invoke_void_obj(
    self.0,
    groups.as_list().as_jobject(),
  )
}

///|
let m_notification_manager_compat__create_notification_channel_groups_compat : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationManagerCompat", b"createNotificationChannelGroupsCompat",
  b"(Ljava/util/List;)V", false,
)

///|
/// Creates multiple notification channel groups.
/// signature: (Ljava/util/List<Landroidx/core/app/NotificationChannelGroupCompat;>;)V
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationManagerCompat#createNotificationChannelGroupsCompat(java.util.List)>
pub fn[T : @JavaUtil.IsList] NotificationManagerCompat::create_notification_channel_groups_compat(
  self : NotificationManagerCompat,
  groups : T,
) -> Unit {
  m_notification_manager_compat__create_notification_channel_groups_compat.invoke_void_obj(
    self.0,
    groups.as_list().as_jobject(),
  )
}

///|
let m_notification_manager_compat__create_notification_channel_notification_channel_compat : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationManagerCompat", b"createNotificationChannel", b"(Landroidx/core/app/NotificationChannelCompat;)V",
  false,
)

///|
/// Creates a notification channel that notifications can be posted to.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationManagerCompat#createNotificationChannel(androidx.core.app.NotificationChannelCompat)>
pub fn[T : IsNotificationChannelCompat] NotificationManagerCompat::create_notification_channel_notification_channel_compat(
  self : NotificationManagerCompat,
  channel : T,
) -> Unit {
  m_notification_manager_compat__create_notification_channel_notification_channel_compat.invoke_void_obj(
    self.0,
    channel.as_notification_channel_compat().as_jobject(),
  )
}

///|
let m_notification_manager_compat__create_notification_channels : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationManagerCompat", b"createNotificationChannels",
  b"(Ljava/util/List;)V", false,
)

///|
/// Creates multiple notification channels that different notifications can be posted to.
/// signature: (Ljava/util/List<Landroid/app/NotificationChannel;>;)V
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationManagerCompat#createNotificationChannels(java.util.List)>
pub fn[T : @JavaUtil.IsList] NotificationManagerCompat::create_notification_channels(
  self : NotificationManagerCompat,
  channels : T,
) -> Unit {
  m_notification_manager_compat__create_notification_channels.invoke_void_obj(
    self.0,
    channels.as_list().as_jobject(),
  )
}

///|
let m_notification_manager_compat__create_notification_channels_compat : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationManagerCompat", b"createNotificationChannelsCompat",
  b"(Ljava/util/List;)V", false,
)

///|
/// Creates multiple notification channels that different notifications can be posted to.
/// signature: (Ljava/util/List<Landroidx/core/app/NotificationChannelCompat;>;)V
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationManagerCompat#createNotificationChannelsCompat(java.util.List)>
pub fn[T : @JavaUtil.IsList] NotificationManagerCompat::create_notification_channels_compat(
  self : NotificationManagerCompat,
  channels : T,
) -> Unit {
  m_notification_manager_compat__create_notification_channels_compat.invoke_void_obj(
    self.0,
    channels.as_list().as_jobject(),
  )
}

///|
let m_notification_manager_compat__current_interruption_filter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationManagerCompat", b"getCurrentInterruptionFilter",
  b"()I", false,
)

///|
/// Gets the current notification interruption filter.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationManagerCompat#getCurrentInterruptionFilter()>
pub fn NotificationManagerCompat::current_interruption_filter(
  self : NotificationManagerCompat,
) -> Int32 {
  let value = m_notification_manager_compat__current_interruption_filter.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_notification_manager_compat__delete_notification_channel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationManagerCompat", b"deleteNotificationChannel", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Deletes the given notification channel.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationManagerCompat#deleteNotificationChannel(java.lang.String)>
pub fn NotificationManagerCompat::delete_notification_channel(
  self : NotificationManagerCompat,
  channel_id : String,
) -> Unit {
  let args = m_notification_manager_compat__delete_notification_channel.borrow_args(
    1,
  )
  args.set_string(0, channel_id)
  m_notification_manager_compat__delete_notification_channel.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_notification_manager_compat__delete_notification_channel.release_args()
}

///|
let m_notification_manager_compat__delete_notification_channel_group : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationManagerCompat", b"deleteNotificationChannelGroup",
  b"(Ljava/lang/String;)V", false,
)

///|
/// Deletes the given notification channel group, and all notification channels that belong to it.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationManagerCompat#deleteNotificationChannelGroup(java.lang.String)>
pub fn NotificationManagerCompat::delete_notification_channel_group(
  self : NotificationManagerCompat,
  group_id : String,
) -> Unit {
  let args = m_notification_manager_compat__delete_notification_channel_group.borrow_args(
    1,
  )
  args.set_string(0, group_id)
  m_notification_manager_compat__delete_notification_channel_group.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_notification_manager_compat__delete_notification_channel_group.release_args()
}

///|
let m_notification_manager_compat__delete_unlisted_notification_channels : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationManagerCompat", b"deleteUnlistedNotificationChannels",
  b"(Ljava/util/Collection;)V", false,
)

///|
/// Deletes notification channels for which ids are NOT given.
/// signature: (Ljava/util/Collection<Ljava/lang/String;>;)V
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationManagerCompat#deleteUnlistedNotificationChannels(java.util.Collection)>
pub fn[T : @JavaUtil.IsCollection] NotificationManagerCompat::delete_unlisted_notification_channels(
  self : NotificationManagerCompat,
  channel_ids : T,
) -> Unit {
  m_notification_manager_compat__delete_unlisted_notification_channels.invoke_void_obj(
    self.0,
    channel_ids.as_collection().as_jobject(),
  )
}

///|
let m_notification_manager_compat__from : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationManagerCompat", b"from", b"(Landroid/content/Context;)Landroidx/core/app/NotificationManagerCompat;",
  true,
)

///|
/// Get a `NotificationManagerCompat` instance for a provided context.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationManagerCompat#from(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] NotificationManagerCompat::from(
  context : T,
) -> NotificationManagerCompat {
  let value = m_notification_manager_compat__from.invoke_static_obj_obj(
    context.as_context().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationManagerCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationManagerCompat::from_jobject(obj)
  }
}

///|
let m_notification_manager_compat__get_enabled_listener_packages : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationManagerCompat", b"getEnabledListenerPackages",
  b"(Landroid/content/Context;)Ljava/util/Set;", true,
)

///|
/// Get the set of packages that have an enabled notification listener component within them.
/// signature: (Landroid/content/Context;)Ljava/util/Set<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationManagerCompat#getEnabledListenerPackages(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] NotificationManagerCompat::get_enabled_listener_packages(
  context : T,
) -> @JavaUtil.Set[@JavaLang.JString] {
  let value = m_notification_manager_compat__get_enabled_listener_packages.invoke_static_obj_obj(
    context.as_context().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Set::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Set::from_jobject(obj)
  }
}

///|
let m_notification_manager_compat__get_notification_channel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationManagerCompat", b"getNotificationChannel", b"(Ljava/lang/String;)Landroid/app/NotificationChannel;",
  false,
)

///|
/// Returns the notification channel settings for a given channel id.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationManagerCompat#getNotificationChannel(java.lang.String)>
pub fn NotificationManagerCompat::get_notification_channel(
  self : NotificationManagerCompat,
  channel_id : String,
) -> @AndroidApp.NotificationChannel? {
  let args = m_notification_manager_compat__get_notification_channel.borrow_args(
    1,
  )
  args.set_string(0, channel_id)
  let value = m_notification_manager_compat__get_notification_channel.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_notification_manager_compat__get_notification_channel.release_args()
  match value {
    None => None
    Some(obj) => Some(@AndroidApp.NotificationChannel::from_jobject(obj))
  }
}

///|
let m_notification_manager_compat__get_notification_channel_compat : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationManagerCompat", b"getNotificationChannelCompat",
  b"(Ljava/lang/String;)Landroidx/core/app/NotificationChannelCompat;", false,
)

///|
/// Returns the notification channel settings for a given channel id.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationManagerCompat#getNotificationChannelCompat(java.lang.String)>
pub fn NotificationManagerCompat::get_notification_channel_compat(
  self : NotificationManagerCompat,
  channel_id : String,
) -> NotificationChannelCompat? {
  let args = m_notification_manager_compat__get_notification_channel_compat.borrow_args(
    1,
  )
  args.set_string(0, channel_id)
  let value = m_notification_manager_compat__get_notification_channel_compat.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_notification_manager_compat__get_notification_channel_compat.release_args()
  match value {
    None => None
    Some(obj) => Some(NotificationChannelCompat::from_jobject(obj))
  }
}

///|
let m_notification_manager_compat__get_notification_channel_compat_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationManagerCompat", b"getNotificationChannelCompat",
  b"(Ljava/lang/String;Ljava/lang/String;)Landroidx/core/app/NotificationChannelCompat;",
  false,
)

///|
/// Returns the notification channel settings for a given channel and `ShortcutInfo#getId() conversation id`.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationManagerCompat#getNotificationChannelCompat(java.lang.String,%20java.lang.String)>
pub fn NotificationManagerCompat::get_notification_channel_compat_string(
  self : NotificationManagerCompat,
  channel_id : String,
  conversation_id : String,
) -> NotificationChannelCompat? {
  let args = m_notification_manager_compat__get_notification_channel_compat_string.borrow_args(
    2,
  )
  args.set_string(0, channel_id)
  args.set_string(1, conversation_id)
  let value = m_notification_manager_compat__get_notification_channel_compat_string.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_notification_manager_compat__get_notification_channel_compat_string.release_args()
  match value {
    None => None
    Some(obj) => Some(NotificationChannelCompat::from_jobject(obj))
  }
}

///|
let m_notification_manager_compat__get_notification_channel_group : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationManagerCompat", b"getNotificationChannelGroup",
  b"(Ljava/lang/String;)Landroid/app/NotificationChannelGroup;", false,
)

///|
/// Returns the notification channel group settings for a given channel group id.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationManagerCompat#getNotificationChannelGroup(java.lang.String)>
pub fn NotificationManagerCompat::get_notification_channel_group(
  self : NotificationManagerCompat,
  channel_group_id : String,
) -> @AndroidApp.NotificationChannelGroup? {
  let args = m_notification_manager_compat__get_notification_channel_group.borrow_args(
    1,
  )
  args.set_string(0, channel_group_id)
  let value = m_notification_manager_compat__get_notification_channel_group.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_notification_manager_compat__get_notification_channel_group.release_args()
  match value {
    None => None
    Some(obj) => Some(@AndroidApp.NotificationChannelGroup::from_jobject(obj))
  }
}

///|
let m_notification_manager_compat__get_notification_channel_group_compat : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationManagerCompat", b"getNotificationChannelGroupCompat",
  b"(Ljava/lang/String;)Landroidx/core/app/NotificationChannelGroupCompat;", false,
)

///|
/// Returns the notification channel group settings for a given channel group id.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationManagerCompat#getNotificationChannelGroupCompat(java.lang.String)>
pub fn NotificationManagerCompat::get_notification_channel_group_compat(
  self : NotificationManagerCompat,
  channel_group_id : String,
) -> NotificationChannelGroupCompat? {
  let args = m_notification_manager_compat__get_notification_channel_group_compat.borrow_args(
    1,
  )
  args.set_string(0, channel_group_id)
  let value = m_notification_manager_compat__get_notification_channel_group_compat.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_notification_manager_compat__get_notification_channel_group_compat.release_args()
  match value {
    None => None
    Some(obj) => Some(NotificationChannelGroupCompat::from_jobject(obj))
  }
}

///|
let m_notification_manager_compat__get_notification_channel_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationManagerCompat", b"getNotificationChannel", b"(Ljava/lang/String;Ljava/lang/String;)Landroid/app/NotificationChannel;",
  false,
)

///|
/// Returns the notification channel settings for a given channel and `ShortcutInfo#getId() conversation id`.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationManagerCompat#getNotificationChannel(java.lang.String,%20java.lang.String)>
pub fn NotificationManagerCompat::get_notification_channel_string(
  self : NotificationManagerCompat,
  channel_id : String,
  conversation_id : String,
) -> @AndroidApp.NotificationChannel? {
  let args = m_notification_manager_compat__get_notification_channel_string.borrow_args(
    2,
  )
  args.set_string(0, channel_id)
  args.set_string(1, conversation_id)
  let value = m_notification_manager_compat__get_notification_channel_string.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_notification_manager_compat__get_notification_channel_string.release_args()
  match value {
    None => None
    Some(obj) => Some(@AndroidApp.NotificationChannel::from_jobject(obj))
  }
}

///|
let m_notification_manager_compat__importance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationManagerCompat", b"getImportance", b"()I", false,
)

///|
/// Returns the user specified importance for notifications from the calling package.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationManagerCompat#getImportance()>
pub fn NotificationManagerCompat::importance(
  self : NotificationManagerCompat,
) -> Int32 {
  let value = m_notification_manager_compat__importance.invoke_i32_0(self.0)
  value
}

///|
let m_notification_manager_compat__notification_channel_groups : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationManagerCompat", b"getNotificationChannelGroups",
  b"()Ljava/util/List;", false,
)

///|
/// Returns all notification channel groups belonging to the calling app or an empty list on older SDKs which don't support Notification Channels.
/// signature: ()Ljava/util/List<Landroid/app/NotificationChannelGroup;>;
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationManagerCompat#getNotificationChannelGroups()>
pub fn NotificationManagerCompat::notification_channel_groups(
  self : NotificationManagerCompat,
) -> @JavaUtil.List[@AndroidApp.NotificationChannelGroup] {
  let value = m_notification_manager_compat__notification_channel_groups.invoke_obj_0(
    self.0,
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
let m_notification_manager_compat__notification_channel_groups_compat : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationManagerCompat", b"getNotificationChannelGroupsCompat",
  b"()Ljava/util/List;", false,
)

///|
/// Returns all notification channel groups belonging to the calling app or an empty list on older SDKs which don't support Notification Channels.
/// signature: ()Ljava/util/List<Landroidx/core/app/NotificationChannelGroupCompat;>;
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationManagerCompat#getNotificationChannelGroupsCompat()>
pub fn NotificationManagerCompat::notification_channel_groups_compat(
  self : NotificationManagerCompat,
) -> @JavaUtil.List[NotificationChannelGroupCompat] {
  let value = m_notification_manager_compat__notification_channel_groups_compat.invoke_obj_0(
    self.0,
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
let m_notification_manager_compat__notification_channels : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationManagerCompat", b"getNotificationChannels", b"()Ljava/util/List;",
  false,
)

///|
/// Returns all notification channels belonging to the calling app or an empty list on older SDKs which don't support Notification Channels.
/// signature: ()Ljava/util/List<Landroid/app/NotificationChannel;>;
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationManagerCompat#getNotificationChannels()>
pub fn NotificationManagerCompat::notification_channels(
  self : NotificationManagerCompat,
) -> @JavaUtil.List[@AndroidApp.NotificationChannel] {
  let value = m_notification_manager_compat__notification_channels.invoke_obj_0(
    self.0,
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
let m_notification_manager_compat__notification_channels_compat : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationManagerCompat", b"getNotificationChannelsCompat",
  b"()Ljava/util/List;", false,
)

///|
/// Returns all notification channels belonging to the calling app or an empty list on older SDKs which don't support Notification Channels.
/// signature: ()Ljava/util/List<Landroidx/core/app/NotificationChannelCompat;>;
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationManagerCompat#getNotificationChannelsCompat()>
pub fn NotificationManagerCompat::notification_channels_compat(
  self : NotificationManagerCompat,
) -> @JavaUtil.List[NotificationChannelCompat] {
  let value = m_notification_manager_compat__notification_channels_compat.invoke_obj_0(
    self.0,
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
let m_notification_manager_compat__notify : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationManagerCompat", b"notify", b"(Ljava/util/List;)V",
  false,
)

///|
/// Post a number of notifications, to be shown in the status bar, stream, etc.
/// signature: (Ljava/util/List<Landroidx/core/app/NotificationManagerCompat$NotificationWithIdAndTag;>;)V
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationManagerCompat#notify(java.util.List)>
pub fn[T : @JavaUtil.IsList] NotificationManagerCompat::notify(
  self : NotificationManagerCompat,
  notification_with_id_and_tags : T,
) -> Unit {
  m_notification_manager_compat__notify.invoke_void_obj(
    self.0,
    notification_with_id_and_tags.as_list().as_jobject(),
  )
}

///|
let m_notification_manager_compat__notify_int_notification : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationManagerCompat", b"notify", b"(ILandroid/app/Notification;)V",
  false,
)

///|
/// Post a notification to be shown in the status bar, stream, etc.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationManagerCompat#notify(int,%20android.app.Notification)>
pub fn[T : @AndroidApp.IsNotification] NotificationManagerCompat::notify_int_notification(
  self : NotificationManagerCompat,
  id : Int32,
  notification : T,
) -> Unit {
  m_notification_manager_compat__notify_int_notification.invoke_void_i32_obj(
    self.0,
    id,
    notification.as_notification().as_jobject(),
  )
}

///|
let m_notification_manager_compat__notify_string_int_notification : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationManagerCompat", b"notify", b"(Ljava/lang/String;ILandroid/app/Notification;)V",
  false,
)

///|
/// Post a notification to be shown in the status bar, stream, etc.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationManagerCompat#notify(java.lang.String,%20int,%20android.app.Notification)>
pub fn[T : @AndroidApp.IsNotification] NotificationManagerCompat::notify_string_int_notification(
  self : NotificationManagerCompat,
  tag : String?,
  id : Int32,
  notification : T,
) -> Unit {
  let args = m_notification_manager_compat__notify_string_int_notification.borrow_args(
    3,
  )
  args.set_string_opt(0, tag)
  args.set_i32(1, id)
  let held2 = notification.as_notification().as_jobject()
  args.set_obj(2, held2)
  m_notification_manager_compat__notify_string_int_notification.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_notification_manager_compat__notify_string_int_notification.release_args()
  @JniRuntime.keepalive(held2)
}

///|
pub fn[T : @JniRuntime.JavaObject] NotificationManagerCompat::cast(
  obj : T,
) -> NotificationManagerCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
