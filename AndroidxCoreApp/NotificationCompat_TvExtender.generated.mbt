///|
/// Helper class to add Android TV extensions to notifications.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.TvExtender>
/// java: androidx.core.app.NotificationCompat$TvExtender
pub struct NotificationCompat_TvExtender(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_TvExtender with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_TvExtender with fn from_jobject(
  obj,
) {
  NotificationCompat_TvExtender(obj)
}

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_TvExtender with fn static_class_name() {
  Some(b"androidx/core/app/NotificationCompat$TvExtender")
}

///|
pub impl Eq for NotificationCompat_TvExtender with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NotificationCompat_TvExtender with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NotificationCompat_TvExtender with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NotificationCompat_TvExtender with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NotificationCompat_TvExtender with Eq::{equal, not_equal}

///|
pub extend NotificationCompat_TvExtender with Hash::{hash_combine, hash}

///|
pub extend NotificationCompat_TvExtender with Show::{output, to_string}

///|
pub impl @debug.Debug for NotificationCompat_TvExtender with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NotificationCompat_TvExtender",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NotificationCompat_TvExtender with @debug.Debug::{to_repr}

///|
pub(open) trait IsNotificationCompat_TvExtender {
  fn as_notification_compat_tv_extender(Self) -> NotificationCompat_TvExtender
}

///|
pub impl IsNotificationCompat_TvExtender for NotificationCompat_TvExtender with fn as_notification_compat_tv_extender(
  self,
) {
  self
}

///|
pub extend NotificationCompat_TvExtender with IsNotificationCompat_TvExtender::{
  as_notification_compat_tv_extender,
}

///|
pub impl IsNotificationCompat_Extender for NotificationCompat_TvExtender with fn as_notification_compat_extender(
  self,
) {
  NotificationCompat_Extender::from_jobject(self.0)
}

///|
pub extend NotificationCompat_TvExtender with IsNotificationCompat_Extender::{
  as_notification_compat_extender,
}

///|
pub impl @JavaLang.IsObject for NotificationCompat_TvExtender with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NotificationCompat_TvExtender with @JavaLang.IsObject::{as_object}

///|
let m_notification_compat_tv_extender__channel_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$TvExtender", b"getChannelId", b"()Ljava/lang/String;",
  false,
)

///|
/// Returns the id of the channel this notification posts to on TV.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.TvExtender#getChannelId()>
pub fn NotificationCompat_TvExtender::channel_id(
  self : NotificationCompat_TvExtender,
) -> String? {
  let value = m_notification_compat_tv_extender__channel_id.invoke_string_0(
    self.0,
  )
  value
}

///|
let m_notification_compat_tv_extender__content_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$TvExtender", b"getContentIntent", b"()Landroid/app/PendingIntent;",
  false,
)

///|
/// Returns the TV-specific content intent.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.TvExtender#getContentIntent()>
pub fn NotificationCompat_TvExtender::content_intent(
  self : NotificationCompat_TvExtender,
) -> @AndroidApp.PendingIntent? {
  let value = m_notification_compat_tv_extender__content_intent.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidApp.PendingIntent::from_jobject(obj))
  }
}

///|
let m_notification_compat_tv_extender__delete_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$TvExtender", b"getDeleteIntent", b"()Landroid/app/PendingIntent;",
  false,
)

///|
/// Returns the TV-specific delete intent.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.TvExtender#getDeleteIntent()>
pub fn NotificationCompat_TvExtender::delete_intent(
  self : NotificationCompat_TvExtender,
) -> @AndroidApp.PendingIntent? {
  let value = m_notification_compat_tv_extender__delete_intent.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidApp.PendingIntent::from_jobject(obj))
  }
}

///|
let m_notification_compat_tv_extender__extend_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$TvExtender", b"extend", b"(Landroidx/core/app/NotificationCompat$Builder;)Landroidx/core/app/NotificationCompat$Builder;",
  false,
)

///|
/// Apply a TV extension to a notification that is being built.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.TvExtender#extend(androidx.core.app.NotificationCompat.Builder)>
pub fn[T : IsNotificationCompat_Builder] NotificationCompat_TvExtender::extend_(
  self : NotificationCompat_TvExtender,
  builder : T,
) -> NotificationCompat_Builder? {
  let value = m_notification_compat_tv_extender__extend_.invoke_obj_obj(
    self.0,
    builder.as_notification_compat_builder().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(NotificationCompat_Builder::from_jobject(obj))
  }
}

///|
let m_notification_compat_tv_extender__is_available_on_tv : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$TvExtender", b"isAvailableOnTv", b"()Z",
  false,
)

///|
/// Returns true if this notification should be shown on TV.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.TvExtender#isAvailableOnTv()>
pub fn NotificationCompat_TvExtender::is_available_on_tv(
  self : NotificationCompat_TvExtender,
) -> Bool {
  let value = m_notification_compat_tv_extender__is_available_on_tv.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_notification_compat_tv_extender__is_suppress_show_over_apps : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$TvExtender", b"isSuppressShowOverApps",
  b"()Z", false,
)

///|
/// Returns true if this notification should not show messages over top of apps outside of the launcher.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.TvExtender#isSuppressShowOverApps()>
pub fn NotificationCompat_TvExtender::is_suppress_show_over_apps(
  self : NotificationCompat_TvExtender,
) -> Bool {
  let value = m_notification_compat_tv_extender__is_suppress_show_over_apps.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_notification_compat_tv_extender__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$TvExtender", b"<init>", b"()V", false,
)

///|
/// Create a `TvExtender` with default options.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.TvExtender#TvExtender()>
pub fn NotificationCompat_TvExtender::new() -> NotificationCompat_TvExtender {
  let made = m_notification_compat_tv_extender__new.invoke_new_0()
  match made {
    Some(obj) => NotificationCompat_TvExtender::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_TvExtender::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_notification_compat_tv_extender__new_notification : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$TvExtender", b"<init>", b"(Landroid/app/Notification;)V",
  false,
)

///|
/// Create a `TvExtender` from the TvExtender options of an existing Notification.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.TvExtender#TvExtender(android.app.Notification)>
pub fn[T : @AndroidApp.IsNotification] NotificationCompat_TvExtender::new_notification(
  notif : T,
) -> NotificationCompat_TvExtender {
  let made = m_notification_compat_tv_extender__new_notification.invoke_new_obj(
    notif.as_notification().as_jobject(),
  )
  match made {
    Some(obj) => NotificationCompat_TvExtender::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_TvExtender::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_notification_compat_tv_extender__set_channel_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$TvExtender", b"setChannelId", b"(Ljava/lang/String;)Landroidx/core/app/NotificationCompat$TvExtender;",
  false,
)

///|
/// Specifies the channel the notification should be delivered on when shown on TV.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.TvExtender#setChannelId(java.lang.String)>
pub fn NotificationCompat_TvExtender::set_channel_id(
  self : NotificationCompat_TvExtender,
  channel_id : String?,
) -> NotificationCompat_TvExtender {
  let args = m_notification_compat_tv_extender__set_channel_id.borrow_args(1)
  args.set_string_opt(0, channel_id)
  let value = m_notification_compat_tv_extender__set_channel_id.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_notification_compat_tv_extender__set_channel_id.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_TvExtender::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_TvExtender::from_jobject(obj)
  }
}

///|
let m_notification_compat_tv_extender__set_content_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$TvExtender", b"setContentIntent", b"(Landroid/app/PendingIntent;)Landroidx/core/app/NotificationCompat$TvExtender;",
  false,
)

///|
/// Supplies a `PendingIntent` to be sent when the notification is selected on TV.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.TvExtender#setContentIntent(android.app.PendingIntent)>
pub fn[T : @AndroidApp.IsPendingIntent] NotificationCompat_TvExtender::set_content_intent(
  self : NotificationCompat_TvExtender,
  intent : T?,
) -> NotificationCompat_TvExtender {
  let held0 = match intent {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_pending_intent().as_jobject()
  }
  let value = m_notification_compat_tv_extender__set_content_intent.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_TvExtender::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_TvExtender::from_jobject(obj)
  }
}

///|
let m_notification_compat_tv_extender__set_delete_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$TvExtender", b"setDeleteIntent", b"(Landroid/app/PendingIntent;)Landroidx/core/app/NotificationCompat$TvExtender;",
  false,
)

///|
/// Supplies a `PendingIntent` to send when the notification is cleared explicitly by the user on TV.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.TvExtender#setDeleteIntent(android.app.PendingIntent)>
pub fn[T : @AndroidApp.IsPendingIntent] NotificationCompat_TvExtender::set_delete_intent(
  self : NotificationCompat_TvExtender,
  intent : T?,
) -> NotificationCompat_TvExtender {
  let held0 = match intent {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_pending_intent().as_jobject()
  }
  let value = m_notification_compat_tv_extender__set_delete_intent.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_TvExtender::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_TvExtender::from_jobject(obj)
  }
}

///|
let m_notification_compat_tv_extender__set_suppress_show_over_apps : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$TvExtender", b"setSuppressShowOverApps",
  b"(Z)Landroidx/core/app/NotificationCompat$TvExtender;", false,
)

///|
/// Specifies whether this notification should suppress showing a message over top of apps outside of the launcher.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.TvExtender#setSuppressShowOverApps(boolean)>
pub fn NotificationCompat_TvExtender::set_suppress_show_over_apps(
  self : NotificationCompat_TvExtender,
  suppress : Bool,
) -> NotificationCompat_TvExtender {
  let args = m_notification_compat_tv_extender__set_suppress_show_over_apps.borrow_args(
    1,
  )
  args.set_bool(0, suppress)
  let value = m_notification_compat_tv_extender__set_suppress_show_over_apps.invoke_obj(
    self.0,
    args,
  )
  m_notification_compat_tv_extender__set_suppress_show_over_apps.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_TvExtender::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_TvExtender::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] NotificationCompat_TvExtender::cast(
  obj : T,
) -> NotificationCompat_TvExtender? {
  @JniRuntime.cast(obj.as_jobject())
}
