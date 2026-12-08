///|
/// Helper class to add Android TV extensions to notifications.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Notification.TvExtender>
/// java: android.app.Notification$TvExtender
pub struct Notification_TvExtender(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Notification_TvExtender with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Notification_TvExtender with fn from_jobject(
  obj,
) {
  Notification_TvExtender(obj)
}

///|
pub impl @JniRuntime.JavaObject for Notification_TvExtender with fn static_class_name() {
  Some(b"android/app/Notification$TvExtender")
}

///|
pub impl Eq for Notification_TvExtender with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Notification_TvExtender with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Notification_TvExtender with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Notification_TvExtender with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Notification_TvExtender with Eq::{equal, not_equal}

///|
pub extend Notification_TvExtender with Hash::{hash_combine, hash}

///|
pub extend Notification_TvExtender with Show::{output, to_string}

///|
pub impl @debug.Debug for Notification_TvExtender with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Notification_TvExtender",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Notification_TvExtender with @debug.Debug::{to_repr}

///|
pub(open) trait IsNotification_TvExtender {
  fn as_notification_tv_extender(Self) -> Notification_TvExtender
}

///|
pub impl IsNotification_TvExtender for Notification_TvExtender with fn as_notification_tv_extender(
  self,
) {
  self
}

///|
pub extend Notification_TvExtender with IsNotification_TvExtender::{
  as_notification_tv_extender,
}

///|
pub impl IsNotification_Extender for Notification_TvExtender with fn as_notification_extender(
  self,
) {
  Notification_Extender::from_jobject(self.0)
}

///|
pub extend Notification_TvExtender with IsNotification_Extender::{
  as_notification_extender,
}

///|
pub impl @JavaLang.IsObject for Notification_TvExtender with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Notification_TvExtender with @JavaLang.IsObject::{as_object}

///|
let m_notification_tv_extender__channel_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$TvExtender", b"getChannelId", b"()Ljava/lang/String;",
  false,
)

///|
/// Returns the id of the channel this notification posts to on TV.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Notification.TvExtender#getChannelId()>
pub fn Notification_TvExtender::channel_id(
  self : Notification_TvExtender,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_notification_tv_extender__channel_id.invoke_string_0(self.0)
  value
}

///|
pub fn Notification_TvExtender::channel_id_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_notification_tv_extender__content_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$TvExtender", b"getContentIntent", b"()Landroid/app/PendingIntent;",
  false,
)

///|
/// Returns the TV-specific content intent.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Notification.TvExtender#getContentIntent()>
pub fn Notification_TvExtender::content_intent(
  self : Notification_TvExtender,
) -> PendingIntent? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_notification_tv_extender__content_intent.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(PendingIntent::from_jobject(obj))
  }
}

///|
pub fn Notification_TvExtender::content_intent_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_notification_tv_extender__delete_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$TvExtender", b"getDeleteIntent", b"()Landroid/app/PendingIntent;",
  false,
)

///|
/// Returns the TV-specific delete intent.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Notification.TvExtender#getDeleteIntent()>
pub fn Notification_TvExtender::delete_intent(
  self : Notification_TvExtender,
) -> PendingIntent? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_notification_tv_extender__delete_intent.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(PendingIntent::from_jobject(obj))
  }
}

///|
pub fn Notification_TvExtender::delete_intent_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_notification_tv_extender__extend_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$TvExtender", b"extend", b"(Landroid/app/Notification$Builder;)Landroid/app/Notification$Builder;",
  false,
)

///|
/// Apply a TV extension to a notification that is being built.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Notification.TvExtender#extend(android.app.Notification.Builder)>
pub fn[T : IsNotification_Builder] Notification_TvExtender::extend_(
  self : Notification_TvExtender,
  builder : T,
) -> Notification_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_notification_tv_extender__extend_.invoke_obj_obj(
    self.0,
    builder.as_notification_builder().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_Builder::from_jobject(obj)
  }
}

///|
pub fn Notification_TvExtender::extend__available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_notification_tv_extender__is_available_on_tv : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$TvExtender", b"isAvailableOnTv", b"()Z", false,
)

///|
/// Returns true if this notification should be shown on TV.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Notification.TvExtender#isAvailableOnTv()>
pub fn Notification_TvExtender::is_available_on_tv(
  self : Notification_TvExtender,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_notification_tv_extender__is_available_on_tv.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn Notification_TvExtender::is_available_on_tv_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_notification_tv_extender__is_suppress_show_over_apps : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$TvExtender", b"isSuppressShowOverApps", b"()Z", false,
)

///|
/// Returns true if this notification should not show messages over top of apps outside of the launcher.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Notification.TvExtender#isSuppressShowOverApps()>
pub fn Notification_TvExtender::is_suppress_show_over_apps(
  self : Notification_TvExtender,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_notification_tv_extender__is_suppress_show_over_apps.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn Notification_TvExtender::is_suppress_show_over_apps_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_notification_tv_extender__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$TvExtender", b"<init>", b"()V", false,
)

///|
/// Create a `TvExtender` with default options.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Notification.TvExtender#TvExtender()>
pub fn Notification_TvExtender::new() -> Notification_TvExtender raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let made = m_notification_tv_extender__new.invoke_new_0()
  match made {
    Some(obj) => Notification_TvExtender::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Notification_TvExtender::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn Notification_TvExtender::new_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_notification_tv_extender__new_notification : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$TvExtender", b"<init>", b"(Landroid/app/Notification;)V",
  false,
)

///|
/// Create a `TvExtender` from the TvExtender options of an existing Notification.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Notification.TvExtender#TvExtender(android.app.Notification)>
pub fn[T : IsNotification] Notification_TvExtender::new_notification(
  notif : T,
) -> Notification_TvExtender raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let made = m_notification_tv_extender__new_notification.invoke_new_obj(
    notif.as_notification().as_jobject(),
  )
  match made {
    Some(obj) => Notification_TvExtender::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Notification_TvExtender::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn Notification_TvExtender::new_notification_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_notification_tv_extender__set_channel_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$TvExtender", b"setChannelId", b"(Ljava/lang/String;)Landroid/app/Notification$TvExtender;",
  false,
)

///|
/// Specifies the channel the notification should be delivered on when shown on TV.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Notification.TvExtender#setChannelId(java.lang.String)>
pub fn Notification_TvExtender::set_channel_id(
  self : Notification_TvExtender,
  channel_id : String?,
) -> Notification_TvExtender raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_notification_tv_extender__set_channel_id.borrow_args(1)
  args.set_string_opt(0, channel_id)
  let value = m_notification_tv_extender__set_channel_id.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_notification_tv_extender__set_channel_id.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_TvExtender::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_TvExtender::from_jobject(obj)
  }
}

///|
pub fn Notification_TvExtender::set_channel_id_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_notification_tv_extender__set_content_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$TvExtender", b"setContentIntent", b"(Landroid/app/PendingIntent;)Landroid/app/Notification$TvExtender;",
  false,
)

///|
/// Supplies a `PendingIntent` to be sent when the notification is selected on TV.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Notification.TvExtender#setContentIntent(android.app.PendingIntent)>
pub fn[T : IsPendingIntent] Notification_TvExtender::set_content_intent(
  self : Notification_TvExtender,
  intent : T?,
) -> Notification_TvExtender raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let held0 = match intent {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_pending_intent().as_jobject()
  }
  let value = m_notification_tv_extender__set_content_intent.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_TvExtender::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_TvExtender::from_jobject(obj)
  }
}

///|
pub fn Notification_TvExtender::set_content_intent_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_notification_tv_extender__set_delete_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$TvExtender", b"setDeleteIntent", b"(Landroid/app/PendingIntent;)Landroid/app/Notification$TvExtender;",
  false,
)

///|
/// Supplies a `PendingIntent` to send when the notification is cleared explicitly by the user on TV.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Notification.TvExtender#setDeleteIntent(android.app.PendingIntent)>
pub fn[T : IsPendingIntent] Notification_TvExtender::set_delete_intent(
  self : Notification_TvExtender,
  intent : T?,
) -> Notification_TvExtender raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let held0 = match intent {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_pending_intent().as_jobject()
  }
  let value = m_notification_tv_extender__set_delete_intent.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_TvExtender::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_TvExtender::from_jobject(obj)
  }
}

///|
pub fn Notification_TvExtender::set_delete_intent_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_notification_tv_extender__set_suppress_show_over_apps : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$TvExtender", b"setSuppressShowOverApps", b"(Z)Landroid/app/Notification$TvExtender;",
  false,
)

///|
/// Specifies whether this notification should suppress showing a message over top of apps outside of the launcher.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Notification.TvExtender#setSuppressShowOverApps(boolean)>
pub fn Notification_TvExtender::set_suppress_show_over_apps(
  self : Notification_TvExtender,
  suppress : Bool,
) -> Notification_TvExtender raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_notification_tv_extender__set_suppress_show_over_apps.borrow_args(
    1,
  )
  args.set_bool(0, suppress)
  let value = m_notification_tv_extender__set_suppress_show_over_apps.invoke_obj(
    self.0,
    args,
  )
  m_notification_tv_extender__set_suppress_show_over_apps.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_TvExtender::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_TvExtender::from_jobject(obj)
  }
}

///|
pub fn Notification_TvExtender::set_suppress_show_over_apps_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
pub fn[T : @JniRuntime.JavaObject] Notification_TvExtender::cast(
  obj : T,
) -> Notification_TvExtender? {
  @JniRuntime.cast(obj.as_jobject())
}
