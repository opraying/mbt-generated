///|
/// The TrustedWebActivityService lives in a client app and serves requests from a Trusted Web Activity provider.
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityService>
/// java: androidx.browser.trusted.TrustedWebActivityService
pub struct TrustedWebActivityService(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TrustedWebActivityService with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TrustedWebActivityService with fn from_jobject(
  obj,
) {
  TrustedWebActivityService(obj)
}

///|
pub impl @JniRuntime.JavaObject for TrustedWebActivityService with fn static_class_name() {
  Some(b"androidx/browser/trusted/TrustedWebActivityService")
}

///|
pub impl Eq for TrustedWebActivityService with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TrustedWebActivityService with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TrustedWebActivityService with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TrustedWebActivityService with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TrustedWebActivityService with Eq::{equal, not_equal}

///|
pub extend TrustedWebActivityService with Hash::{hash_combine, hash}

///|
pub extend TrustedWebActivityService with Show::{output, to_string}

///|
pub impl @debug.Debug for TrustedWebActivityService with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TrustedWebActivityService",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TrustedWebActivityService with @debug.Debug::{to_repr}

///|
pub(open) trait IsTrustedWebActivityService {
  fn as_trusted_web_activity_service(Self) -> TrustedWebActivityService
}

///|
pub impl IsTrustedWebActivityService for TrustedWebActivityService with fn as_trusted_web_activity_service(
  self,
) {
  self
}

///|
pub extend TrustedWebActivityService with IsTrustedWebActivityService::{
  as_trusted_web_activity_service,
}

///|
pub impl @AndroidApp.IsService for TrustedWebActivityService with fn as_service(
  self,
) {
  @AndroidApp.Service::from_jobject(self.0)
}

///|
pub extend TrustedWebActivityService with @AndroidApp.IsService::{as_service}

///|
pub impl @AndroidContent.IsComponentCallbacks for TrustedWebActivityService with fn as_component_callbacks(
  self,
) {
  @AndroidContent.ComponentCallbacks::from_jobject(self.0)
}

///|
pub extend TrustedWebActivityService with @AndroidContent.IsComponentCallbacks::{
  as_component_callbacks,
}

///|
pub impl @AndroidContent.IsComponentCallbacks2 for TrustedWebActivityService with fn as_component_callbacks2(
  self,
) {
  @AndroidContent.ComponentCallbacks2::from_jobject(self.0)
}

///|
pub extend TrustedWebActivityService with @AndroidContent.IsComponentCallbacks2::{
  as_component_callbacks2,
}

///|
pub impl @AndroidContent.IsContext for TrustedWebActivityService with fn as_context(
  self,
) {
  @AndroidContent.Context::from_jobject(self.0)
}

///|
pub extend TrustedWebActivityService with @AndroidContent.IsContext::{
  as_context,
}

///|
pub impl @AndroidContent.IsContextWrapper for TrustedWebActivityService with fn as_context_wrapper(
  self,
) {
  @AndroidContent.ContextWrapper::from_jobject(self.0)
}

///|
pub extend TrustedWebActivityService with @AndroidContent.IsContextWrapper::{
  as_context_wrapper,
}

///|
pub impl @JavaLang.IsObject for TrustedWebActivityService with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TrustedWebActivityService with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityService#ACTION_TRUSTED_WEB_ACTIVITY_SERVICE>
pub const TrustedWebActivityService_ACTION_TRUSTED_WEB_ACTIVITY_SERVICE : String = "android.support.customtabs.trusted.TRUSTED_WEB_ACTIVITY_SERVICE"

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityService#KEY_SMALL_ICON_BITMAP>
pub const TrustedWebActivityService_KEY_SMALL_ICON_BITMAP : String = "android.support.customtabs.trusted.SMALL_ICON_BITMAP"

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityService#KEY_SUCCESS>
pub const TrustedWebActivityService_KEY_SUCCESS : String = "androidx.browser.trusted.SUCCESS"

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityService#META_DATA_NAME_SMALL_ICON>
pub const TrustedWebActivityService_META_DATA_NAME_SMALL_ICON : String = "android.support.customtabs.trusted.SMALL_ICON"

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityService#SMALL_ICON_NOT_SET>
pub const TrustedWebActivityService_SMALL_ICON_NOT_SET : Int32 = -1

///|
let m_trusted_web_activity_service__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/trusted/TrustedWebActivityService", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityService#TrustedWebActivityService()>
pub fn TrustedWebActivityService::new() -> TrustedWebActivityService {
  let made = m_trusted_web_activity_service__new.invoke_new_0()
  match made {
    Some(obj) => TrustedWebActivityService::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TrustedWebActivityService::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_trusted_web_activity_service__on_are_notifications_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/trusted/TrustedWebActivityService", b"onAreNotificationsEnabled",
  b"(Ljava/lang/String;)Z", false,
)

///|
/// Checks whether notifications are enabled.
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityService#onAreNotificationsEnabled(java.lang.String)>
pub fn TrustedWebActivityService::on_are_notifications_enabled(
  self : TrustedWebActivityService,
  channel_name : String,
) -> Bool {
  let args = m_trusted_web_activity_service__on_are_notifications_enabled.borrow_args(
    1,
  )
  args.set_string(0, channel_name)
  let value = m_trusted_web_activity_service__on_are_notifications_enabled.invoke_bool(
    self.0,
    args,
  )
  args.drop_locals()
  m_trusted_web_activity_service__on_are_notifications_enabled.release_args()
  value
}

///|
let m_trusted_web_activity_service__on_bind : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/trusted/TrustedWebActivityService", b"onBind", b"(Landroid/content/Intent;)Landroid/os/IBinder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityService#onBind(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] TrustedWebActivityService::on_bind(
  self : TrustedWebActivityService,
  intent : T?,
) -> @AndroidOs.IBinder? {
  let held0 = match intent {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_intent().as_jobject()
  }
  let value = m_trusted_web_activity_service__on_bind.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.IBinder::from_jobject(obj))
  }
}

///|
let m_trusted_web_activity_service__on_cancel_notification : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/trusted/TrustedWebActivityService", b"onCancelNotification",
  b"(Ljava/lang/String;I)V", false,
)

///|
/// Cancels a notification.
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityService#onCancelNotification(java.lang.String,%20int)>
pub fn TrustedWebActivityService::on_cancel_notification(
  self : TrustedWebActivityService,
  platform_tag : String,
  platform_id : Int32,
) -> Unit {
  let args = m_trusted_web_activity_service__on_cancel_notification.borrow_args(
    2,
  )
  args.set_string(0, platform_tag)
  args.set_i32(1, platform_id)
  m_trusted_web_activity_service__on_cancel_notification.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_trusted_web_activity_service__on_cancel_notification.release_args()
}

///|
let m_trusted_web_activity_service__on_create : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/trusted/TrustedWebActivityService", b"onCreate", b"()V", false,
)

///|
/// Called by the system when the service is first created.
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityService#onCreate()>
pub fn TrustedWebActivityService::on_create(
  self : TrustedWebActivityService,
) -> Unit {
  m_trusted_web_activity_service__on_create.invoke_void_0(self.0)
}

///|
let m_trusted_web_activity_service__on_extra_command : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/trusted/TrustedWebActivityService", b"onExtraCommand", b"(Ljava/lang/String;Landroid/os/Bundle;Landroidx/browser/trusted/TrustedWebActivityCallbackRemote;)Landroid/os/Bundle;",
  false,
)

///|
/// Contains a free form command from the browser.
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityService#onExtraCommand(java.lang.String,%20android.os.Bundle,%20androidx.browser.trusted.TrustedWebActivityCallbackRemote)>
pub fn[T1 : @AndroidOs.IsBundle, T2 : IsTrustedWebActivityCallbackRemote] TrustedWebActivityService::on_extra_command(
  self : TrustedWebActivityService,
  command_name : String,
  args_ : T1,
  callback_remote : T2?,
) -> @AndroidOs.Bundle? {
  let args = m_trusted_web_activity_service__on_extra_command.borrow_args(3)
  args.set_string(0, command_name)
  let held1 = args_.as_bundle().as_jobject()
  args.set_obj(1, held1)
  let held2 = match callback_remote {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_trusted_web_activity_callback_remote().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_trusted_web_activity_service__on_extra_command.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_trusted_web_activity_service__on_extra_command.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Bundle::from_jobject(obj))
  }
}

///|
let m_trusted_web_activity_service__on_get_active_notifications : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/trusted/TrustedWebActivityService", b"onGetActiveNotifications",
  b"()[Landroid/os/Parcelable;", false,
)

///|
/// Returns a list of active notifications, essentially calling NotificationManager#getActiveNotifications.
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityService#onGetActiveNotifications()>
pub fn TrustedWebActivityService::on_get_active_notifications(
  self : TrustedWebActivityService,
) -> @JniRuntime.JObjectArray[@AndroidOs.Parcelable] {
  let value = m_trusted_web_activity_service__on_get_active_notifications.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObjectArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObjectArray::from_jobject(obj)
  }
}

///|
let m_trusted_web_activity_service__on_get_small_icon_bitmap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/trusted/TrustedWebActivityService", b"onGetSmallIconBitmap",
  b"()Landroid/os/Bundle;", false,
)

///|
/// Returns a Bundle containing a bitmap to be use as the small icon for any notifications.
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityService#onGetSmallIconBitmap()>
pub fn TrustedWebActivityService::on_get_small_icon_bitmap(
  self : TrustedWebActivityService,
) -> @AndroidOs.Bundle {
  let value = m_trusted_web_activity_service__on_get_small_icon_bitmap.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Bundle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Bundle::from_jobject(obj)
  }
}

///|
let m_trusted_web_activity_service__on_get_small_icon_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/trusted/TrustedWebActivityService", b"onGetSmallIconId", b"()I",
  false,
)

///|
/// Returns the Android resource id of a drawable to be used for the small icon of the notification.
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityService#onGetSmallIconId()>
pub fn TrustedWebActivityService::on_get_small_icon_id(
  self : TrustedWebActivityService,
) -> Int32 {
  let value = m_trusted_web_activity_service__on_get_small_icon_id.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_trusted_web_activity_service__on_notify_notification_with_channel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/trusted/TrustedWebActivityService", b"onNotifyNotificationWithChannel",
  b"(Ljava/lang/String;ILandroid/app/Notification;Ljava/lang/String;)Z", false,
)

///|
/// Displays a notification.
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityService#onNotifyNotificationWithChannel(java.lang.String,%20int,%20android.app.Notification,%20java.lang.String)>
pub fn[T : @AndroidApp.IsNotification] TrustedWebActivityService::on_notify_notification_with_channel(
  self : TrustedWebActivityService,
  platform_tag : String,
  platform_id : Int32,
  notification : T,
  channel_name : String,
) -> Bool {
  let args = m_trusted_web_activity_service__on_notify_notification_with_channel.borrow_args(
    4,
  )
  args.set_string(0, platform_tag)
  args.set_i32(1, platform_id)
  let held2 = notification.as_notification().as_jobject()
  args.set_obj(2, held2)
  args.set_string(3, channel_name)
  let value = m_trusted_web_activity_service__on_notify_notification_with_channel.invoke_bool(
    self.0,
    args,
  )
  args.drop_locals()
  m_trusted_web_activity_service__on_notify_notification_with_channel.release_args()
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_trusted_web_activity_service__on_unbind : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/trusted/TrustedWebActivityService", b"onUnbind", b"(Landroid/content/Intent;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityService#onUnbind(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] TrustedWebActivityService::on_unbind(
  self : TrustedWebActivityService,
  intent : T?,
) -> Bool {
  let held0 = match intent {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_intent().as_jobject()
  }
  let value = m_trusted_web_activity_service__on_unbind.invoke_bool_obj(
    self.0,
    held0,
  )
  value
}

///|
let m_trusted_web_activity_service__token_store : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/trusted/TrustedWebActivityService", b"getTokenStore", b"()Landroidx/browser/trusted/TokenStore;",
  false,
)

///|
/// Returns a `TokenStore` that is used to determine whether the connecting package is allowed to connect to this service.
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityService#getTokenStore()>
pub fn TrustedWebActivityService::token_store(
  self : TrustedWebActivityService,
) -> TokenStore {
  let value = m_trusted_web_activity_service__token_store.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      TokenStore::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TokenStore::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TrustedWebActivityService::cast(
  obj : T,
) -> TrustedWebActivityService? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Return the application that owns this service.
/// Docs: <https://developer.android.com/reference/android/app/Service#getApplication()>
pub fn TrustedWebActivityService::application(
  self : TrustedWebActivityService,
) -> @AndroidApp.Application? {
  self.as_service().application()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Service#onStart(android.content.Intent,%20int)>
pub fn[T : @AndroidContent.IsIntent] TrustedWebActivityService::on_start(
  self : TrustedWebActivityService,
  intent : T,
  start_id : Int32,
) -> Unit {
  self.as_service().on_start(intent, start_id)
}

///|
/// Called by the system every time a client explicitly starts the service by calling `android.content.Context#startService`, providing the arguments it supplied and a unique integer token
/// Docs: <https://developer.android.com/reference/android/app/Service#onStartCommand(android.content.Intent,%20int,%20int)>
pub fn[T : @AndroidContent.IsIntent] TrustedWebActivityService::on_start_command(
  self : TrustedWebActivityService,
  intent : T,
  flags : Int32,
  start_id : Int32,
) -> Int32 {
  self.as_service().on_start_command(intent, flags, start_id)
}

///|
/// Called by the system to notify a Service that it is no longer used and is being removed.
/// Docs: <https://developer.android.com/reference/android/app/Service#onDestroy()>
pub fn TrustedWebActivityService::on_destroy(
  self : TrustedWebActivityService,
) -> Unit {
  self.as_service().on_destroy()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Service#onConfigurationChanged(android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] TrustedWebActivityService::on_configuration_changed(
  self : TrustedWebActivityService,
  new_config : T,
) -> Unit {
  self.as_service().on_configuration_changed(new_config)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Service#onLowMemory()>
pub fn TrustedWebActivityService::on_low_memory(
  self : TrustedWebActivityService,
) -> Unit {
  self.as_service().on_low_memory()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Service#onTrimMemory(int)>
pub fn TrustedWebActivityService::on_trim_memory(
  self : TrustedWebActivityService,
  level : Int32,
) -> Unit {
  self.as_service().on_trim_memory(level)
}

///|
/// Called when new clients have connected to the service, after it had previously been notified that all had disconnected in its `#onUnbind`.
/// Docs: <https://developer.android.com/reference/android/app/Service#onRebind(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] TrustedWebActivityService::on_rebind(
  self : TrustedWebActivityService,
  intent : T,
) -> Unit {
  self.as_service().on_rebind(intent)
}

///|
/// This is called if the service is currently running and the user has removed a task that comes from the service's application.
/// Docs: <https://developer.android.com/reference/android/app/Service#onTaskRemoved(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] TrustedWebActivityService::on_task_removed(
  self : TrustedWebActivityService,
  root_intent : T,
) -> Unit {
  self.as_service().on_task_removed(root_intent)
}

///|
/// Stop the service, if it was previously started.
/// Docs: <https://developer.android.com/reference/android/app/Service#stopSelf()>
pub fn TrustedWebActivityService::stop_self(
  self : TrustedWebActivityService,
) -> Unit {
  self.as_service().stop_self()
}

///|
/// Old version of `#stopSelfResult` that doesn't return a result.
/// Docs: <https://developer.android.com/reference/android/app/Service#stopSelf(int)>
pub fn TrustedWebActivityService::stop_self_int(
  self : TrustedWebActivityService,
  start_id : Int32,
) -> Unit {
  self.as_service().stop_self_int(start_id)
}

///|
/// Stop the service if the most recent time it was started was startId.
/// Docs: <https://developer.android.com/reference/android/app/Service#stopSelfResult(int)>
pub fn TrustedWebActivityService::stop_self_result(
  self : TrustedWebActivityService,
  start_id : Int32,
) -> Bool {
  self.as_service().stop_self_result(start_id)
}

///|
/// If your service is started (running through `Context#startService(Intent)`), then also make this service run in the foreground, supplying the ongoing notification to be shown to the
/// Docs: <https://developer.android.com/reference/android/app/Service#startForeground(int,%20android.app.Notification)>
pub fn[T : @AndroidApp.IsNotification] TrustedWebActivityService::start_foreground(
  self : TrustedWebActivityService,
  id : Int32,
  notification : T,
) -> Unit {
  self.as_service().start_foreground(id, notification)
}

///|
/// An overloaded version of `#startForeground(int, Notification)` with additional foregroundServiceType parameter.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Service#startForeground(int,%20android.app.Notification,%20int)>
pub fn[T : @AndroidApp.IsNotification] TrustedWebActivityService::start_foreground_int(
  self : TrustedWebActivityService,
  id : Int32,
  notification : T,
  foreground_service_type : Int32,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_service()
  .start_foreground_int(id, notification, foreground_service_type)
}

///|
/// Legacy version of `#stopForeground(int)`.
/// Docs: <https://developer.android.com/reference/android/app/Service#stopForeground(boolean)>
pub fn TrustedWebActivityService::stop_foreground(
  self : TrustedWebActivityService,
  remove_notification : Bool,
) -> Unit {
  self.as_service().stop_foreground(remove_notification)
}

///|
/// Remove this service from foreground state, allowing it to be killed if more memory is needed.
/// Docs: <https://developer.android.com/reference/android/app/Service#stopForeground(int)>
pub fn TrustedWebActivityService::stop_foreground_int(
  self : TrustedWebActivityService,
  notification_behavior : Int32,
) -> Unit {
  self.as_service().stop_foreground_int(notification_behavior)
}

///|
/// If the service has become a foreground service by calling `#startForeground(int, Notification)` or `#startForeground(int, Notification, int)`, `#getForegroundServiceType()` returns
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Service#getForegroundServiceType()>
pub fn TrustedWebActivityService::foreground_service_type(
  self : TrustedWebActivityService,
) -> Int32 raise @JniRuntime.JniError {
  self.as_service().foreground_service_type()
}

///|
/// Print the Service's state into the given stream.
/// Docs: <https://developer.android.com/reference/android/app/Service#dump(java.io.FileDescriptor,%20java.io.PrintWriter,%20java.lang.String[])>
pub fn[T0 : @JavaIo.IsFileDescriptor, T1 : @JavaIo.IsPrintWriter] TrustedWebActivityService::dump(
  self : TrustedWebActivityService,
  fd : T0,
  writer : T1,
  args_ : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> Unit {
  self.as_service().dump(fd, writer, args_)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Service#attachBaseContext(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] TrustedWebActivityService::attach_base_context(
  self : TrustedWebActivityService,
  new_base : T,
) -> Unit {
  self.as_service().attach_base_context(new_base)
}

///|
/// Callback called on timeout for `ServiceInfo#FOREGROUND_SERVICE_TYPE_SHORT_SERVICE`.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Service#onTimeout(int)>
pub fn TrustedWebActivityService::on_timeout(
  self : TrustedWebActivityService,
  start_id : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_service().on_timeout(start_id)
}

///|
/// Callback called when a particular foreground service type has timed out.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Service#onTimeout(int,%20int)>
pub fn TrustedWebActivityService::on_timeout_int(
  self : TrustedWebActivityService,
  start_id : Int32,
  fgs_type : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_service().on_timeout_int(start_id, fgs_type)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getBaseContext()>
pub fn TrustedWebActivityService::base_context(
  self : TrustedWebActivityService,
) -> @AndroidContent.Context? {
  self.as_context_wrapper().base_context()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getAssets()>
pub fn TrustedWebActivityService::assets(
  self : TrustedWebActivityService,
) -> @AndroidContentRes.AssetManager {
  self.as_context_wrapper().assets()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getResources()>
pub fn TrustedWebActivityService::resources(
  self : TrustedWebActivityService,
) -> @AndroidContentRes.Resources {
  self.as_context_wrapper().resources()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getContentResolver()>
pub fn TrustedWebActivityService::content_resolver(
  self : TrustedWebActivityService,
) -> @AndroidContent.ContentResolver {
  self.as_context_wrapper().content_resolver()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getMainLooper()>
pub fn TrustedWebActivityService::main_looper(
  self : TrustedWebActivityService,
) -> @AndroidOs.Looper {
  self.as_context_wrapper().main_looper()
}

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getMainExecutor()>
pub fn TrustedWebActivityService::main_executor(
  self : TrustedWebActivityService,
) -> @JavaUtilConcurrent.Executor? raise @JniRuntime.JniError {
  self.as_context_wrapper().main_executor()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getApplicationContext()>
pub fn TrustedWebActivityService::application_context(
  self : TrustedWebActivityService,
) -> @AndroidContent.Context {
  self.as_context_wrapper().application_context()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#setTheme(int)>
pub fn TrustedWebActivityService::set_theme(
  self : TrustedWebActivityService,
  resid : Int32,
) -> Unit {
  self.as_context_wrapper().set_theme(resid)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getTheme()>
pub fn TrustedWebActivityService::theme(
  self : TrustedWebActivityService,
) -> @AndroidContentRes.Resources_Theme {
  self.as_context_wrapper().theme()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getClassLoader()>
pub fn TrustedWebActivityService::class_loader(
  self : TrustedWebActivityService,
) -> @JavaLang.ClassLoader {
  self.as_context_wrapper().class_loader()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getPackageName()>
pub fn TrustedWebActivityService::package_name(
  self : TrustedWebActivityService,
) -> String {
  self.as_context_wrapper().package_name()
}

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getOpPackageName()>
pub fn TrustedWebActivityService::op_package_name(
  self : TrustedWebActivityService,
) -> String? raise @JniRuntime.JniError {
  self.as_context_wrapper().op_package_name()
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getAttributionTag()>
pub fn TrustedWebActivityService::attribution_tag(
  self : TrustedWebActivityService,
) -> String? raise @JniRuntime.JniError {
  self.as_context_wrapper().attribution_tag()
}

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getParams()>
pub fn TrustedWebActivityService::params(
  self : TrustedWebActivityService,
) -> @AndroidContent.ContextParams? raise @JniRuntime.JniError {
  self.as_context_wrapper().params()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getPackageResourcePath()>
pub fn TrustedWebActivityService::package_resource_path(
  self : TrustedWebActivityService,
) -> String? {
  self.as_context_wrapper().package_resource_path()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getPackageCodePath()>
pub fn TrustedWebActivityService::package_code_path(
  self : TrustedWebActivityService,
) -> String? {
  self.as_context_wrapper().package_code_path()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getSharedPreferences(java.lang.String,%20int)>
pub fn TrustedWebActivityService::get_shared_preferences(
  self : TrustedWebActivityService,
  name : String,
  mode : Int32,
) -> @AndroidContent.SharedPreferences {
  self.as_context_wrapper().get_shared_preferences(name, mode)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#moveSharedPreferencesFrom(android.content.Context,%20java.lang.String)>
pub fn[T : @AndroidContent.IsContext] TrustedWebActivityService::move_shared_preferences_from(
  self : TrustedWebActivityService,
  source_context : T,
  name : String,
) -> Bool {
  self.as_context_wrapper().move_shared_preferences_from(source_context, name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#deleteSharedPreferences(java.lang.String)>
pub fn TrustedWebActivityService::delete_shared_preferences(
  self : TrustedWebActivityService,
  name : String,
) -> Bool {
  self.as_context_wrapper().delete_shared_preferences(name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#openFileInput(java.lang.String)>
pub fn TrustedWebActivityService::open_file_input(
  self : TrustedWebActivityService,
  name : String,
) -> @JavaIo.FileInputStream? raise @JniRuntime.JniError {
  self.as_context_wrapper().open_file_input(name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#openFileOutput(java.lang.String,%20int)>
pub fn TrustedWebActivityService::open_file_output(
  self : TrustedWebActivityService,
  name : String,
  mode : Int32,
) -> @JavaIo.FileOutputStream? raise @JniRuntime.JniError {
  self.as_context_wrapper().open_file_output(name, mode)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#deleteFile(java.lang.String)>
pub fn TrustedWebActivityService::delete_file(
  self : TrustedWebActivityService,
  name : String,
) -> Bool {
  self.as_context_wrapper().delete_file(name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getFileStreamPath(java.lang.String)>
pub fn TrustedWebActivityService::get_file_stream_path(
  self : TrustedWebActivityService,
  name : String,
) -> @JavaIo.File? {
  self.as_context_wrapper().get_file_stream_path(name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#fileList()>
pub fn TrustedWebActivityService::file_list(
  self : TrustedWebActivityService,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  self.as_context_wrapper().file_list()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getDataDir()>
pub fn TrustedWebActivityService::data_dir(
  self : TrustedWebActivityService,
) -> @JavaIo.File? {
  self.as_context_wrapper().data_dir()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getFilesDir()>
pub fn TrustedWebActivityService::files_dir(
  self : TrustedWebActivityService,
) -> @JavaIo.File {
  self.as_context_wrapper().files_dir()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getNoBackupFilesDir()>
pub fn TrustedWebActivityService::no_backup_files_dir(
  self : TrustedWebActivityService,
) -> @JavaIo.File? {
  self.as_context_wrapper().no_backup_files_dir()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getExternalFilesDir(java.lang.String)>
pub fn TrustedWebActivityService::get_external_files_dir(
  self : TrustedWebActivityService,
  type_ : String?,
) -> @JavaIo.File? {
  self.as_context_wrapper().get_external_files_dir(type_)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getExternalFilesDirs(java.lang.String)>
pub fn TrustedWebActivityService::get_external_files_dirs(
  self : TrustedWebActivityService,
  type_ : String,
) -> @JniRuntime.JObjectArray[@JavaIo.File]? {
  self.as_context_wrapper().get_external_files_dirs(type_)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getObbDir()>
pub fn TrustedWebActivityService::obb_dir(
  self : TrustedWebActivityService,
) -> @JavaIo.File? {
  self.as_context_wrapper().obb_dir()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getObbDirs()>
pub fn TrustedWebActivityService::obb_dirs(
  self : TrustedWebActivityService,
) -> @JniRuntime.JObjectArray[@JavaIo.File]? {
  self.as_context_wrapper().obb_dirs()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getCacheDir()>
pub fn TrustedWebActivityService::cache_dir(
  self : TrustedWebActivityService,
) -> @JavaIo.File {
  self.as_context_wrapper().cache_dir()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getCodeCacheDir()>
pub fn TrustedWebActivityService::code_cache_dir(
  self : TrustedWebActivityService,
) -> @JavaIo.File? {
  self.as_context_wrapper().code_cache_dir()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getExternalCacheDir()>
pub fn TrustedWebActivityService::external_cache_dir(
  self : TrustedWebActivityService,
) -> @JavaIo.File? {
  self.as_context_wrapper().external_cache_dir()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getExternalCacheDirs()>
pub fn TrustedWebActivityService::external_cache_dirs(
  self : TrustedWebActivityService,
) -> @JniRuntime.JObjectArray[@JavaIo.File]? {
  self.as_context_wrapper().external_cache_dirs()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getExternalMediaDirs()>
pub fn TrustedWebActivityService::external_media_dirs(
  self : TrustedWebActivityService,
) -> @JniRuntime.JObjectArray[@JavaIo.File]? {
  self.as_context_wrapper().external_media_dirs()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getDir(java.lang.String,%20int)>
pub fn TrustedWebActivityService::get_dir(
  self : TrustedWebActivityService,
  name : String,
  mode : Int32,
) -> @JavaIo.File? {
  self.as_context_wrapper().get_dir(name, mode)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#moveDatabaseFrom(android.content.Context,%20java.lang.String)>
pub fn[T : @AndroidContent.IsContext] TrustedWebActivityService::move_database_from(
  self : TrustedWebActivityService,
  source_context : T,
  name : String,
) -> Bool {
  self.as_context_wrapper().move_database_from(source_context, name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#deleteDatabase(java.lang.String)>
pub fn TrustedWebActivityService::delete_database(
  self : TrustedWebActivityService,
  name : String,
) -> Bool {
  self.as_context_wrapper().delete_database(name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getDatabasePath(java.lang.String)>
pub fn TrustedWebActivityService::get_database_path(
  self : TrustedWebActivityService,
  name : String,
) -> @JavaIo.File? {
  self.as_context_wrapper().get_database_path(name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#databaseList()>
pub fn TrustedWebActivityService::database_list(
  self : TrustedWebActivityService,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  self.as_context_wrapper().database_list()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getWallpaper()>
pub fn TrustedWebActivityService::wallpaper(
  self : TrustedWebActivityService,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_context_wrapper().wallpaper()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#peekWallpaper()>
pub fn TrustedWebActivityService::peek_wallpaper(
  self : TrustedWebActivityService,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_context_wrapper().peek_wallpaper()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getWallpaperDesiredMinimumWidth()>
pub fn TrustedWebActivityService::wallpaper_desired_minimum_width(
  self : TrustedWebActivityService,
) -> Int32 {
  self.as_context_wrapper().wallpaper_desired_minimum_width()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getWallpaperDesiredMinimumHeight()>
pub fn TrustedWebActivityService::wallpaper_desired_minimum_height(
  self : TrustedWebActivityService,
) -> Int32 {
  self.as_context_wrapper().wallpaper_desired_minimum_height()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#setWallpaper(android.graphics.Bitmap)>
pub fn[T : @AndroidGraphics.IsBitmap] TrustedWebActivityService::set_wallpaper(
  self : TrustedWebActivityService,
  bitmap : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_context_wrapper().set_wallpaper(bitmap)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#setWallpaper(java.io.InputStream)>
pub fn[T : @JavaIo.IsInputStream] TrustedWebActivityService::set_wallpaper_input_stream(
  self : TrustedWebActivityService,
  data : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_context_wrapper().set_wallpaper_input_stream(data)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#clearWallpaper()>
pub fn TrustedWebActivityService::clear_wallpaper(
  self : TrustedWebActivityService,
) -> Unit raise @JniRuntime.JniError {
  self.as_context_wrapper().clear_wallpaper()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#startActivity(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] TrustedWebActivityService::start_activity(
  self : TrustedWebActivityService,
  intent : T,
) -> Unit {
  self.as_context_wrapper().start_activity(intent)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#startActivity(android.content.Intent,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidOs.IsBundle] TrustedWebActivityService::start_activity_bundle(
  self : TrustedWebActivityService,
  intent : T0,
  options : T1?,
) -> Unit {
  self.as_context_wrapper().start_activity_bundle(intent, options)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#startActivities(android.content.Intent[])>
pub fn TrustedWebActivityService::start_activities(
  self : TrustedWebActivityService,
  intents : @JniRuntime.JObjectArray[@AndroidContent.Intent],
) -> Unit {
  self.as_context_wrapper().start_activities(intents)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#startActivities(android.content.Intent[],%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] TrustedWebActivityService::start_activities_bundle(
  self : TrustedWebActivityService,
  intents : @JniRuntime.JObjectArray[@AndroidContent.Intent],
  options : T?,
) -> Unit {
  self.as_context_wrapper().start_activities_bundle(intents, options)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#startIntentSender(android.content.IntentSender,%20android.content.Intent,%20int,%20int,%20int)>
pub fn[T0 : @AndroidContent.IsIntentSender, T1 : @AndroidContent.IsIntent] TrustedWebActivityService::start_intent_sender(
  self : TrustedWebActivityService,
  intent : T0,
  fill_in_intent : T1?,
  flags_mask : Int32,
  flags_values : Int32,
  extra_flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .start_intent_sender(
    intent, fill_in_intent, flags_mask, flags_values, extra_flags,
  )
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#startIntentSender(android.content.IntentSender,%20android.content.Intent,%20int,%20int,%20int,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidContent.IsIntentSender,
  T1 : @AndroidContent.IsIntent,
  T5 : @AndroidOs.IsBundle,
] TrustedWebActivityService::start_intent_sender_bundle(
  self : TrustedWebActivityService,
  intent : T0,
  fill_in_intent : T1?,
  flags_mask : Int32,
  flags_values : Int32,
  extra_flags : Int32,
  options : T5?,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .start_intent_sender_bundle(
    intent, fill_in_intent, flags_mask, flags_values, extra_flags, options,
  )
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendBroadcast(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] TrustedWebActivityService::send_broadcast(
  self : TrustedWebActivityService,
  intent : T,
) -> Unit {
  self.as_context_wrapper().send_broadcast(intent)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendBroadcast(android.content.Intent,%20java.lang.String)>
pub fn[T : @AndroidContent.IsIntent] TrustedWebActivityService::send_broadcast_string(
  self : TrustedWebActivityService,
  intent : T,
  receiver_permission : String?,
) -> Unit {
  self.as_context_wrapper().send_broadcast_string(intent, receiver_permission)
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendBroadcast(android.content.Intent,%20java.lang.String,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsIntent, T2 : @AndroidOs.IsBundle] TrustedWebActivityService::send_broadcast_string_bundle(
  self : TrustedWebActivityService,
  intent : T0,
  receiver_permission : String?,
  options : T2?,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .send_broadcast_string_bundle(intent, receiver_permission, options)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendOrderedBroadcast(android.content.Intent,%20java.lang.String)>
pub fn[T : @AndroidContent.IsIntent] TrustedWebActivityService::send_ordered_broadcast(
  self : TrustedWebActivityService,
  intent : T,
  receiver_permission : String?,
) -> Unit {
  self.as_context_wrapper().send_ordered_broadcast(intent, receiver_permission)
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendOrderedBroadcast(android.content.Intent,%20java.lang.String,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsIntent, T2 : @AndroidOs.IsBundle] TrustedWebActivityService::send_ordered_broadcast_bundle(
  self : TrustedWebActivityService,
  intent : T0,
  receiver_permission : String?,
  options : T2?,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .send_ordered_broadcast_bundle(intent, receiver_permission, options)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendOrderedBroadcast(android.content.Intent,%20java.lang.String,%20android.content.BroadcastReceiver,%20android.os.Handler,%20int,%20java.lang.String,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T2 : @AndroidContent.IsBroadcastReceiver,
  T3 : @AndroidOs.IsHandler,
  T6 : @AndroidOs.IsBundle,
] TrustedWebActivityService::send_ordered_broadcast_broadcast_receiver_handler_int_string_bundle(
  self : TrustedWebActivityService,
  intent : T0,
  receiver_permission : String?,
  result_receiver : T2?,
  scheduler : T3?,
  initial_code : Int32,
  initial_data : String?,
  initial_extras : T6?,
) -> Unit {
  self
  .as_context_wrapper()
  .send_ordered_broadcast_broadcast_receiver_handler_int_string_bundle(
    intent, receiver_permission, result_receiver, scheduler, initial_code, initial_data,
    initial_extras,
  )
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendOrderedBroadcast(android.content.Intent,%20java.lang.String,%20android.os.Bundle,%20android.content.BroadcastReceiver,%20android.os.Handler,%20int,%20java.lang.String,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T2 : @AndroidOs.IsBundle,
  T3 : @AndroidContent.IsBroadcastReceiver,
  T4 : @AndroidOs.IsHandler,
  T7 : @AndroidOs.IsBundle,
] TrustedWebActivityService::send_ordered_broadcast_bundle_broadcast_receiver_handler_int_string_bundle(
  self : TrustedWebActivityService,
  intent : T0,
  receiver_permission : String?,
  options : T2?,
  result_receiver : T3?,
  scheduler : T4?,
  initial_code : Int32,
  initial_data : String?,
  initial_extras : T7?,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .send_ordered_broadcast_bundle_broadcast_receiver_handler_int_string_bundle(
    intent, receiver_permission, options, result_receiver, scheduler, initial_code,
    initial_data, initial_extras,
  )
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendBroadcastAsUser(android.content.Intent,%20android.os.UserHandle)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidOs.IsUserHandle] TrustedWebActivityService::send_broadcast_as_user(
  self : TrustedWebActivityService,
  intent : T0,
  user : T1,
) -> Unit {
  self.as_context_wrapper().send_broadcast_as_user(intent, user)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendBroadcastAsUser(android.content.Intent,%20android.os.UserHandle,%20java.lang.String)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidOs.IsUserHandle] TrustedWebActivityService::send_broadcast_as_user_string(
  self : TrustedWebActivityService,
  intent : T0,
  user : T1,
  receiver_permission : String,
) -> Unit {
  self
  .as_context_wrapper()
  .send_broadcast_as_user_string(intent, user, receiver_permission)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendOrderedBroadcastAsUser(android.content.Intent,%20android.os.UserHandle,%20java.lang.String,%20android.content.BroadcastReceiver,%20android.os.Handler,%20int,%20java.lang.String,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T1 : @AndroidOs.IsUserHandle,
  T3 : @AndroidContent.IsBroadcastReceiver,
  T4 : @AndroidOs.IsHandler,
  T7 : @AndroidOs.IsBundle,
] TrustedWebActivityService::send_ordered_broadcast_as_user(
  self : TrustedWebActivityService,
  intent : T0,
  user : T1,
  receiver_permission : String?,
  result_receiver : T3?,
  scheduler : T4?,
  initial_code : Int32,
  initial_data : String?,
  initial_extras : T7?,
) -> Unit {
  self
  .as_context_wrapper()
  .send_ordered_broadcast_as_user(
    intent, user, receiver_permission, result_receiver, scheduler, initial_code,
    initial_data, initial_extras,
  )
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendOrderedBroadcast(android.content.Intent,%20java.lang.String,%20java.lang.String,%20android.content.BroadcastReceiver,%20android.os.Handler,%20int,%20java.lang.String,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T3 : @AndroidContent.IsBroadcastReceiver,
  T4 : @AndroidOs.IsHandler,
  T7 : @AndroidOs.IsBundle,
] TrustedWebActivityService::send_ordered_broadcast_string_broadcast_receiver_handler_int_string_bundle(
  self : TrustedWebActivityService,
  intent : T0,
  receiver_permission : String?,
  receiver_app_op : String?,
  result_receiver : T3?,
  scheduler : T4?,
  initial_code : Int32,
  initial_data : String?,
  initial_extras : T7?,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .send_ordered_broadcast_string_broadcast_receiver_handler_int_string_bundle(
    intent, receiver_permission, receiver_app_op, result_receiver, scheduler, initial_code,
    initial_data, initial_extras,
  )
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendOrderedBroadcast(android.content.Intent,%20int,%20java.lang.String,%20java.lang.String,%20android.content.BroadcastReceiver,%20android.os.Handler,%20java.lang.String,%20android.os.Bundle,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T4 : @AndroidContent.IsBroadcastReceiver,
  T5 : @AndroidOs.IsHandler,
  T7 : @AndroidOs.IsBundle,
  T8 : @AndroidOs.IsBundle,
] TrustedWebActivityService::send_ordered_broadcast_int_string_string_broadcast_receiver_handler_string_bundle_bundle(
  self : TrustedWebActivityService,
  intent : T0,
  initial_code : Int32,
  receiver_permission : String?,
  receiver_app_op : String?,
  result_receiver : T4?,
  scheduler : T5?,
  initial_data : String?,
  initial_extras : T7?,
  options : T8?,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .send_ordered_broadcast_int_string_string_broadcast_receiver_handler_string_bundle_bundle(
    intent, initial_code, receiver_permission, receiver_app_op, result_receiver,
    scheduler, initial_data, initial_extras, options,
  )
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendStickyBroadcast(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] TrustedWebActivityService::send_sticky_broadcast(
  self : TrustedWebActivityService,
  intent : T,
) -> Unit {
  self.as_context_wrapper().send_sticky_broadcast(intent)
}

///|
/// Perform a `#sendBroadcast(Intent)` that is "sticky," meaning the Intent you are sending stays around after the broadcast is complete, so that others can quickly retrieve that data through
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendStickyBroadcast(android.content.Intent,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidOs.IsBundle] TrustedWebActivityService::send_sticky_broadcast_bundle(
  self : TrustedWebActivityService,
  intent : T0,
  options : T1?,
) -> Unit raise @JniRuntime.JniError {
  self.as_context_wrapper().send_sticky_broadcast_bundle(intent, options)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendStickyOrderedBroadcast(android.content.Intent,%20android.content.BroadcastReceiver,%20android.os.Handler,%20int,%20java.lang.String,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T1 : @AndroidContent.IsBroadcastReceiver,
  T2 : @AndroidOs.IsHandler,
  T5 : @AndroidOs.IsBundle,
] TrustedWebActivityService::send_sticky_ordered_broadcast(
  self : TrustedWebActivityService,
  intent : T0,
  result_receiver : T1?,
  scheduler : T2?,
  initial_code : Int32,
  initial_data : String?,
  initial_extras : T5?,
) -> Unit {
  self
  .as_context_wrapper()
  .send_sticky_ordered_broadcast(
    intent, result_receiver, scheduler, initial_code, initial_data, initial_extras,
  )
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#removeStickyBroadcast(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] TrustedWebActivityService::remove_sticky_broadcast(
  self : TrustedWebActivityService,
  intent : T,
) -> Unit {
  self.as_context_wrapper().remove_sticky_broadcast(intent)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendStickyBroadcastAsUser(android.content.Intent,%20android.os.UserHandle)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidOs.IsUserHandle] TrustedWebActivityService::send_sticky_broadcast_as_user(
  self : TrustedWebActivityService,
  intent : T0,
  user : T1,
) -> Unit {
  self.as_context_wrapper().send_sticky_broadcast_as_user(intent, user)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendStickyOrderedBroadcastAsUser(android.content.Intent,%20android.os.UserHandle,%20android.content.BroadcastReceiver,%20android.os.Handler,%20int,%20java.lang.String,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T1 : @AndroidOs.IsUserHandle,
  T2 : @AndroidContent.IsBroadcastReceiver,
  T3 : @AndroidOs.IsHandler,
  T6 : @AndroidOs.IsBundle,
] TrustedWebActivityService::send_sticky_ordered_broadcast_as_user(
  self : TrustedWebActivityService,
  intent : T0,
  user : T1,
  result_receiver : T2?,
  scheduler : T3?,
  initial_code : Int32,
  initial_data : String?,
  initial_extras : T6?,
) -> Unit {
  self
  .as_context_wrapper()
  .send_sticky_ordered_broadcast_as_user(
    intent, user, result_receiver, scheduler, initial_code, initial_data, initial_extras,
  )
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#removeStickyBroadcastAsUser(android.content.Intent,%20android.os.UserHandle)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidOs.IsUserHandle] TrustedWebActivityService::remove_sticky_broadcast_as_user(
  self : TrustedWebActivityService,
  intent : T0,
  user : T1,
) -> Unit {
  self.as_context_wrapper().remove_sticky_broadcast_as_user(intent, user)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#registerReceiver(android.content.BroadcastReceiver,%20android.content.IntentFilter)>
pub fn[
  T0 : @AndroidContent.IsBroadcastReceiver,
  T1 : @AndroidContent.IsIntentFilter,
] TrustedWebActivityService::register_receiver(
  self : TrustedWebActivityService,
  receiver : T0?,
  filter : T1,
) -> @AndroidContent.Intent? {
  self.as_context_wrapper().register_receiver(receiver, filter)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#registerReceiver(android.content.BroadcastReceiver,%20android.content.IntentFilter,%20int)>
pub fn[
  T0 : @AndroidContent.IsBroadcastReceiver,
  T1 : @AndroidContent.IsIntentFilter,
] TrustedWebActivityService::register_receiver_int(
  self : TrustedWebActivityService,
  receiver : T0?,
  filter : T1,
  flags : Int32,
) -> @AndroidContent.Intent? {
  self.as_context_wrapper().register_receiver_int(receiver, filter, flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#registerReceiver(android.content.BroadcastReceiver,%20android.content.IntentFilter,%20java.lang.String,%20android.os.Handler)>
pub fn[
  T0 : @AndroidContent.IsBroadcastReceiver,
  T1 : @AndroidContent.IsIntentFilter,
  T3 : @AndroidOs.IsHandler,
] TrustedWebActivityService::register_receiver_string_handler(
  self : TrustedWebActivityService,
  receiver : T0?,
  filter : T1,
  broadcast_permission : String?,
  scheduler : T3?,
) -> @AndroidContent.Intent? {
  self
  .as_context_wrapper()
  .register_receiver_string_handler(
    receiver, filter, broadcast_permission, scheduler,
  )
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#registerReceiver(android.content.BroadcastReceiver,%20android.content.IntentFilter,%20java.lang.String,%20android.os.Handler,%20int)>
pub fn[
  T0 : @AndroidContent.IsBroadcastReceiver,
  T1 : @AndroidContent.IsIntentFilter,
  T3 : @AndroidOs.IsHandler,
] TrustedWebActivityService::register_receiver_string_handler_int(
  self : TrustedWebActivityService,
  receiver : T0?,
  filter : T1,
  broadcast_permission : String?,
  scheduler : T3?,
  flags : Int32,
) -> @AndroidContent.Intent? {
  self
  .as_context_wrapper()
  .register_receiver_string_handler_int(
    receiver, filter, broadcast_permission, scheduler, flags,
  )
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#unregisterReceiver(android.content.BroadcastReceiver)>
pub fn[T : @AndroidContent.IsBroadcastReceiver] TrustedWebActivityService::unregister_receiver(
  self : TrustedWebActivityService,
  receiver : T,
) -> Unit {
  self.as_context_wrapper().unregister_receiver(receiver)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#startService(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] TrustedWebActivityService::start_service(
  self : TrustedWebActivityService,
  service : T,
) -> @AndroidContent.ComponentName? {
  self.as_context_wrapper().start_service(service)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#startForegroundService(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] TrustedWebActivityService::start_foreground_service(
  self : TrustedWebActivityService,
  service : T,
) -> @AndroidContent.ComponentName? {
  self.as_context_wrapper().start_foreground_service(service)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#stopService(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] TrustedWebActivityService::stop_service(
  self : TrustedWebActivityService,
  name : T,
) -> Bool {
  self.as_context_wrapper().stop_service(name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#bindService(android.content.Intent,%20android.content.ServiceConnection,%20int)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidContent.IsServiceConnection] TrustedWebActivityService::bind_service(
  self : TrustedWebActivityService,
  service : T0,
  conn : T1,
  flags : Int32,
) -> Bool {
  self.as_context_wrapper().bind_service(service, conn, flags)
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#bindService(android.content.Intent,%20android.content.ServiceConnection,%20android.content.Context.BindServiceFlags)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T1 : @AndroidContent.IsServiceConnection,
  T2 : @AndroidContent.IsContext_BindServiceFlags,
] TrustedWebActivityService::bind_service_bind_service_flags(
  self : TrustedWebActivityService,
  service : T0,
  conn : T1,
  flags : T2,
) -> Bool raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .bind_service_bind_service_flags(service, conn, flags)
}

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#bindService(android.content.Intent,%20int,%20java.util.concurrent.Executor,%20android.content.ServiceConnection)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T2 : @JavaUtilConcurrent.IsExecutor,
  T3 : @AndroidContent.IsServiceConnection,
] TrustedWebActivityService::bind_service_int_executor_service_connection(
  self : TrustedWebActivityService,
  service : T0,
  flags : Int32,
  executor : T2,
  conn : T3,
) -> Bool raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .bind_service_int_executor_service_connection(service, flags, executor, conn)
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#bindService(android.content.Intent,%20android.content.Context.BindServiceFlags,%20java.util.concurrent.Executor,%20android.content.ServiceConnection)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T1 : @AndroidContent.IsContext_BindServiceFlags,
  T2 : @JavaUtilConcurrent.IsExecutor,
  T3 : @AndroidContent.IsServiceConnection,
] TrustedWebActivityService::bind_service_bind_service_flags_executor_service_connection(
  self : TrustedWebActivityService,
  service : T0,
  flags : T1,
  executor : T2,
  conn : T3,
) -> Bool raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .bind_service_bind_service_flags_executor_service_connection(
    service, flags, executor, conn,
  )
}

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#bindIsolatedService(android.content.Intent,%20int,%20java.lang.String,%20java.util.concurrent.Executor,%20android.content.ServiceConnection)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T3 : @JavaUtilConcurrent.IsExecutor,
  T4 : @AndroidContent.IsServiceConnection,
] TrustedWebActivityService::bind_isolated_service(
  self : TrustedWebActivityService,
  service : T0,
  flags : Int32,
  instance_name : String,
  executor : T3,
  conn : T4,
) -> Bool raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .bind_isolated_service(service, flags, instance_name, executor, conn)
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#bindServiceAsUser(android.content.Intent,%20android.content.ServiceConnection,%20int,%20android.os.UserHandle)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T1 : @AndroidContent.IsServiceConnection,
  T3 : @AndroidOs.IsUserHandle,
] TrustedWebActivityService::bind_service_as_user(
  self : TrustedWebActivityService,
  service : T0,
  conn : T1,
  flags : Int32,
  user : T3,
) -> Bool raise @JniRuntime.JniError {
  self.as_context_wrapper().bind_service_as_user(service, conn, flags, user)
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#bindServiceAsUser(android.content.Intent,%20android.content.ServiceConnection,%20android.content.Context.BindServiceFlags,%20android.os.UserHandle)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T1 : @AndroidContent.IsServiceConnection,
  T2 : @AndroidContent.IsContext_BindServiceFlags,
  T3 : @AndroidOs.IsUserHandle,
] TrustedWebActivityService::bind_service_as_user_bind_service_flags_user_handle(
  self : TrustedWebActivityService,
  service : T0,
  conn : T1,
  flags : T2,
  user : T3,
) -> Bool raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .bind_service_as_user_bind_service_flags_user_handle(
    service, conn, flags, user,
  )
}

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#updateServiceGroup(android.content.ServiceConnection,%20int,%20int)>
pub fn[T : @AndroidContent.IsServiceConnection] TrustedWebActivityService::update_service_group(
  self : TrustedWebActivityService,
  conn : T,
  group : Int32,
  importance : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_context_wrapper().update_service_group(conn, group, importance)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#unbindService(android.content.ServiceConnection)>
pub fn[T : @AndroidContent.IsServiceConnection] TrustedWebActivityService::unbind_service(
  self : TrustedWebActivityService,
  conn : T,
) -> Unit {
  self.as_context_wrapper().unbind_service(conn)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#startInstrumentation(android.content.ComponentName,%20java.lang.String,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsComponentName, T2 : @AndroidOs.IsBundle] TrustedWebActivityService::start_instrumentation(
  self : TrustedWebActivityService,
  class_name : T0,
  profile_file : String?,
  arguments : T2?,
) -> Bool {
  self
  .as_context_wrapper()
  .start_instrumentation(class_name, profile_file, arguments)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getSystemService(java.lang.String)>
pub fn TrustedWebActivityService::get_system_service(
  self : TrustedWebActivityService,
  name : String,
) -> @JavaLang.Object? {
  self.as_context_wrapper().get_system_service(name)
}

///|
/// signature: (Ljava/lang/Class<*>;)Ljava/lang/String;
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getSystemServiceName(java.lang.Class)>
pub fn[T : @JavaLang.IsClass] TrustedWebActivityService::get_system_service_name(
  self : TrustedWebActivityService,
  service_class : T,
) -> String? {
  self.as_context_wrapper().get_system_service_name(service_class)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkPermission(java.lang.String,%20int,%20int)>
pub fn TrustedWebActivityService::check_permission(
  self : TrustedWebActivityService,
  permission : String,
  pid : Int32,
  uid : Int32,
) -> Int32 {
  self.as_context_wrapper().check_permission(permission, pid, uid)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkCallingPermission(java.lang.String)>
pub fn TrustedWebActivityService::check_calling_permission(
  self : TrustedWebActivityService,
  permission : String,
) -> Int32 {
  self.as_context_wrapper().check_calling_permission(permission)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkCallingOrSelfPermission(java.lang.String)>
pub fn TrustedWebActivityService::check_calling_or_self_permission(
  self : TrustedWebActivityService,
  permission : String,
) -> Int32 {
  self.as_context_wrapper().check_calling_or_self_permission(permission)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkSelfPermission(java.lang.String)>
pub fn TrustedWebActivityService::check_self_permission(
  self : TrustedWebActivityService,
  permission : String,
) -> Int32 {
  self.as_context_wrapper().check_self_permission(permission)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#enforcePermission(java.lang.String,%20int,%20int,%20java.lang.String)>
pub fn TrustedWebActivityService::enforce_permission(
  self : TrustedWebActivityService,
  permission : String,
  pid : Int32,
  uid : Int32,
  message : String?,
) -> Unit {
  self.as_context_wrapper().enforce_permission(permission, pid, uid, message)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#enforceCallingPermission(java.lang.String,%20java.lang.String)>
pub fn TrustedWebActivityService::enforce_calling_permission(
  self : TrustedWebActivityService,
  permission : String,
  message : String?,
) -> Unit {
  self.as_context_wrapper().enforce_calling_permission(permission, message)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#enforceCallingOrSelfPermission(java.lang.String,%20java.lang.String)>
pub fn TrustedWebActivityService::enforce_calling_or_self_permission(
  self : TrustedWebActivityService,
  permission : String,
  message : String?,
) -> Unit {
  self
  .as_context_wrapper()
  .enforce_calling_or_self_permission(permission, message)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#grantUriPermission(java.lang.String,%20android.net.Uri,%20int)>
pub fn[T : @AndroidNet.IsUri] TrustedWebActivityService::grant_uri_permission(
  self : TrustedWebActivityService,
  to_package : String,
  uri : T,
  mode_flags : Int32,
) -> Unit {
  self.as_context_wrapper().grant_uri_permission(to_package, uri, mode_flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#revokeUriPermission(android.net.Uri,%20int)>
pub fn[T : @AndroidNet.IsUri] TrustedWebActivityService::revoke_uri_permission(
  self : TrustedWebActivityService,
  uri : T,
  mode_flags : Int32,
) -> Unit {
  self.as_context_wrapper().revoke_uri_permission(uri, mode_flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#revokeUriPermission(java.lang.String,%20android.net.Uri,%20int)>
pub fn[T : @AndroidNet.IsUri] TrustedWebActivityService::revoke_uri_permission_string_uri_int(
  self : TrustedWebActivityService,
  target_package : String,
  uri : T,
  mode_flags : Int32,
) -> Unit {
  self
  .as_context_wrapper()
  .revoke_uri_permission_string_uri_int(target_package, uri, mode_flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkUriPermission(android.net.Uri,%20int,%20int,%20int)>
pub fn[T : @AndroidNet.IsUri] TrustedWebActivityService::check_uri_permission(
  self : TrustedWebActivityService,
  uri : T,
  pid : Int32,
  uid : Int32,
  mode_flags : Int32,
) -> Int32 {
  self.as_context_wrapper().check_uri_permission(uri, pid, uid, mode_flags)
}

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkContentUriPermissionFull(android.net.Uri,%20int,%20int,%20int)>
pub fn[T : @AndroidNet.IsUri] TrustedWebActivityService::check_content_uri_permission_full(
  self : TrustedWebActivityService,
  uri : T,
  pid : Int32,
  uid : Int32,
  mode_flags : Int32,
) -> Int32 raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .check_content_uri_permission_full(uri, pid, uid, mode_flags)
}

///|
/// signature: (Ljava/util/List<Landroid/net/Uri;>;III)[I
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkUriPermissions(java.util.List,%20int,%20int,%20int)>
pub fn[T : @JavaUtil.IsList] TrustedWebActivityService::check_uri_permissions(
  self : TrustedWebActivityService,
  uris : T,
  pid : Int32,
  uid : Int32,
  mode_flags : Int32,
) -> @JniRuntime.JIntArray raise @JniRuntime.JniError {
  self.as_context_wrapper().check_uri_permissions(uris, pid, uid, mode_flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkCallingUriPermission(android.net.Uri,%20int)>
pub fn[T : @AndroidNet.IsUri] TrustedWebActivityService::check_calling_uri_permission(
  self : TrustedWebActivityService,
  uri : T,
  mode_flags : Int32,
) -> Int32 {
  self.as_context_wrapper().check_calling_uri_permission(uri, mode_flags)
}

///|
/// signature: (Ljava/util/List<Landroid/net/Uri;>;I)[I
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkCallingUriPermissions(java.util.List,%20int)>
pub fn[T : @JavaUtil.IsList] TrustedWebActivityService::check_calling_uri_permissions(
  self : TrustedWebActivityService,
  uris : T,
  mode_flags : Int32,
) -> @JniRuntime.JIntArray raise @JniRuntime.JniError {
  self.as_context_wrapper().check_calling_uri_permissions(uris, mode_flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkCallingOrSelfUriPermission(android.net.Uri,%20int)>
pub fn[T : @AndroidNet.IsUri] TrustedWebActivityService::check_calling_or_self_uri_permission(
  self : TrustedWebActivityService,
  uri : T,
  mode_flags : Int32,
) -> Int32 {
  self
  .as_context_wrapper()
  .check_calling_or_self_uri_permission(uri, mode_flags)
}

///|
/// signature: (Ljava/util/List<Landroid/net/Uri;>;I)[I
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkCallingOrSelfUriPermissions(java.util.List,%20int)>
pub fn[T : @JavaUtil.IsList] TrustedWebActivityService::check_calling_or_self_uri_permissions(
  self : TrustedWebActivityService,
  uris : T,
  mode_flags : Int32,
) -> @JniRuntime.JIntArray raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .check_calling_or_self_uri_permissions(uris, mode_flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkUriPermission(android.net.Uri,%20java.lang.String,%20java.lang.String,%20int,%20int,%20int)>
pub fn[T : @AndroidNet.IsUri] TrustedWebActivityService::check_uri_permission_string_string_int_int_int(
  self : TrustedWebActivityService,
  uri : T?,
  read_permission : String?,
  write_permission : String?,
  pid : Int32,
  uid : Int32,
  mode_flags : Int32,
) -> Int32 {
  self
  .as_context_wrapper()
  .check_uri_permission_string_string_int_int_int(
    uri, read_permission, write_permission, pid, uid, mode_flags,
  )
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#enforceUriPermission(android.net.Uri,%20int,%20int,%20int,%20java.lang.String)>
pub fn[T : @AndroidNet.IsUri] TrustedWebActivityService::enforce_uri_permission(
  self : TrustedWebActivityService,
  uri : T,
  pid : Int32,
  uid : Int32,
  mode_flags : Int32,
  message : String,
) -> Unit {
  self
  .as_context_wrapper()
  .enforce_uri_permission(uri, pid, uid, mode_flags, message)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#enforceCallingUriPermission(android.net.Uri,%20int,%20java.lang.String)>
pub fn[T : @AndroidNet.IsUri] TrustedWebActivityService::enforce_calling_uri_permission(
  self : TrustedWebActivityService,
  uri : T,
  mode_flags : Int32,
  message : String,
) -> Unit {
  self
  .as_context_wrapper()
  .enforce_calling_uri_permission(uri, mode_flags, message)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#enforceCallingOrSelfUriPermission(android.net.Uri,%20int,%20java.lang.String)>
pub fn[T : @AndroidNet.IsUri] TrustedWebActivityService::enforce_calling_or_self_uri_permission(
  self : TrustedWebActivityService,
  uri : T,
  mode_flags : Int32,
  message : String,
) -> Unit {
  self
  .as_context_wrapper()
  .enforce_calling_or_self_uri_permission(uri, mode_flags, message)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#enforceUriPermission(android.net.Uri,%20java.lang.String,%20java.lang.String,%20int,%20int,%20int,%20java.lang.String)>
pub fn[T : @AndroidNet.IsUri] TrustedWebActivityService::enforce_uri_permission_string_string_int_int_int_string(
  self : TrustedWebActivityService,
  uri : T?,
  read_permission : String?,
  write_permission : String?,
  pid : Int32,
  uid : Int32,
  mode_flags : Int32,
  message : String?,
) -> Unit {
  self
  .as_context_wrapper()
  .enforce_uri_permission_string_string_int_int_int_string(
    uri, read_permission, write_permission, pid, uid, mode_flags, message,
  )
}

///|
/// signature: (Ljava/util/Collection<Ljava/lang/String;>;)V
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#revokeSelfPermissionsOnKill(java.util.Collection)>
pub fn[T : @JavaUtil.IsCollection] TrustedWebActivityService::revoke_self_permissions_on_kill(
  self : TrustedWebActivityService,
  permissions : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_context_wrapper().revoke_self_permissions_on_kill(permissions)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createPackageContext(java.lang.String,%20int)>
pub fn TrustedWebActivityService::create_package_context(
  self : TrustedWebActivityService,
  package_name : String,
  flags : Int32,
) -> @AndroidContent.Context? raise @JniRuntime.JniError {
  self.as_context_wrapper().create_package_context(package_name, flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createContextForSplit(java.lang.String)>
pub fn TrustedWebActivityService::create_context_for_split(
  self : TrustedWebActivityService,
  split_name : String,
) -> @AndroidContent.Context? raise @JniRuntime.JniError {
  self.as_context_wrapper().create_context_for_split(split_name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createConfigurationContext(android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] TrustedWebActivityService::create_configuration_context(
  self : TrustedWebActivityService,
  override_configuration : T,
) -> @AndroidContent.Context? {
  self.as_context_wrapper().create_configuration_context(override_configuration)
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createDeviceContext(int)>
pub fn TrustedWebActivityService::create_device_context(
  self : TrustedWebActivityService,
  device_id : Int32,
) -> @AndroidContent.Context raise @JniRuntime.JniError {
  self.as_context_wrapper().create_device_context(device_id)
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createWindowContext(int,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] TrustedWebActivityService::create_window_context(
  self : TrustedWebActivityService,
  type_ : Int32,
  options : T?,
) -> @AndroidContent.Context raise @JniRuntime.JniError {
  self.as_context_wrapper().create_window_context(type_, options)
}

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createContext(android.content.ContextParams)>
pub fn[T : @AndroidContent.IsContextParams] TrustedWebActivityService::create_context(
  self : TrustedWebActivityService,
  context_params : T,
) -> @AndroidContent.Context raise @JniRuntime.JniError {
  self.as_context_wrapper().create_context(context_params)
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createAttributionContext(java.lang.String)>
pub fn TrustedWebActivityService::create_attribution_context(
  self : TrustedWebActivityService,
  attribution_tag : String?,
) -> @AndroidContent.Context raise @JniRuntime.JniError {
  self.as_context_wrapper().create_attribution_context(attribution_tag)
}

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getAttributionSource()>
pub fn TrustedWebActivityService::attribution_source(
  self : TrustedWebActivityService,
) -> @AndroidContent.AttributionSource raise @JniRuntime.JniError {
  self.as_context_wrapper().attribution_source()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#isRestricted()>
pub fn TrustedWebActivityService::is_restricted(
  self : TrustedWebActivityService,
) -> Bool {
  self.as_context_wrapper().is_restricted()
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getDeviceId()>
pub fn TrustedWebActivityService::device_id(
  self : TrustedWebActivityService,
) -> Int32 raise @JniRuntime.JniError {
  self.as_context_wrapper().device_id()
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#registerDeviceIdChangeListener(java.util.concurrent.Executor,%20java.util.function.IntConsumer)>
pub fn[
  T0 : @JavaUtilConcurrent.IsExecutor,
  T1 : @JavaUtilFunction.IsIntConsumer,
] TrustedWebActivityService::register_device_id_change_listener(
  self : TrustedWebActivityService,
  executor : T0,
  listener : T1,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .register_device_id_change_listener(executor, listener)
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#unregisterDeviceIdChangeListener(java.util.function.IntConsumer)>
pub fn[T : @JavaUtilFunction.IsIntConsumer] TrustedWebActivityService::unregister_device_id_change_listener(
  self : TrustedWebActivityService,
  listener : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_context_wrapper().unregister_device_id_change_listener(listener)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createDeviceProtectedStorageContext()>
pub fn TrustedWebActivityService::create_device_protected_storage_context(
  self : TrustedWebActivityService,
) -> @AndroidContent.Context? {
  self.as_context_wrapper().create_device_protected_storage_context()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#isDeviceProtectedStorage()>
pub fn TrustedWebActivityService::is_device_protected_storage(
  self : TrustedWebActivityService,
) -> Bool {
  self.as_context_wrapper().is_device_protected_storage()
}

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#isUiContext()>
pub fn TrustedWebActivityService::is_ui_context(
  self : TrustedWebActivityService,
) -> Bool raise @JniRuntime.JniError {
  self.as_context_wrapper().is_ui_context()
}

///|
/// Add a new `ComponentCallbacks` to the base application of the Context, which will be called at the same times as the ComponentCallbacks methods of activities and other components are
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#registerComponentCallbacks(android.content.ComponentCallbacks)>
pub fn[T : @AndroidContent.IsComponentCallbacks] TrustedWebActivityService::register_component_callbacks(
  self : TrustedWebActivityService,
  callback : T,
) -> Unit {
  self.as_context_wrapper().register_component_callbacks(callback)
}

///|
/// Remove a `ComponentCallbacks` object that was previously registered with `#registerComponentCallbacks(ComponentCallbacks)`.
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#unregisterComponentCallbacks(android.content.ComponentCallbacks)>
pub fn[T : @AndroidContent.IsComponentCallbacks] TrustedWebActivityService::unregister_component_callbacks(
  self : TrustedWebActivityService,
  callback : T,
) -> Unit {
  self.as_context_wrapper().unregister_component_callbacks(callback)
}

///|
/// Return a localized, styled CharSequence from the application's package's default string table.
/// Docs: <https://developer.android.com/reference/android/content/Context#getText(int)>
pub fn TrustedWebActivityService::get_text(
  self : TrustedWebActivityService,
  res_id : Int32,
) -> @JavaLang.CharSequence {
  self.as_context().get_text(res_id)
}

///|
/// Returns a localized string from the application's package's default string table.
/// Docs: <https://developer.android.com/reference/android/content/Context#getString(int)>
pub fn TrustedWebActivityService::get_string(
  self : TrustedWebActivityService,
  res_id : Int32,
) -> String {
  self.as_context().get_string(res_id)
}

///|
/// Returns a localized formatted string from the application's package's default string table, substituting the format arguments as defined in `java.util.Formatter` and `java.lang.String#format`.
/// Docs: <https://developer.android.com/reference/android/content/Context#getString(int,%20java.lang.Object[])>
pub fn TrustedWebActivityService::get_string_array_object(
  self : TrustedWebActivityService,
  res_id : Int32,
  format_args : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> String {
  self.as_context().get_string_array_object(res_id, format_args)
}

///|
/// Returns a color associated with a particular resource ID and styled for the current theme.
/// Docs: <https://developer.android.com/reference/android/content/Context#getColor(int)>
pub fn TrustedWebActivityService::get_color(
  self : TrustedWebActivityService,
  id : Int32,
) -> Int32 {
  self.as_context().get_color(id)
}

///|
/// Returns a drawable object associated with a particular resource ID and styled for the current theme.
/// Docs: <https://developer.android.com/reference/android/content/Context#getDrawable(int)>
pub fn TrustedWebActivityService::get_drawable(
  self : TrustedWebActivityService,
  id : Int32,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_context().get_drawable(id)
}

///|
/// Returns a color state list associated with a particular resource ID and styled for the current theme.
/// Docs: <https://developer.android.com/reference/android/content/Context#getColorStateList(int)>
pub fn TrustedWebActivityService::get_color_state_list(
  self : TrustedWebActivityService,
  id : Int32,
) -> @AndroidContentRes.ColorStateList {
  self.as_context().get_color_state_list(id)
}

///|
/// Retrieve styled attribute information in this Context's theme.
/// Docs: <https://developer.android.com/reference/android/content/Context#obtainStyledAttributes(int[])>
pub fn TrustedWebActivityService::obtain_styled_attributes(
  self : TrustedWebActivityService,
  attrs : @JniRuntime.JIntArray,
) -> @AndroidContentRes.TypedArray {
  self.as_context().obtain_styled_attributes(attrs)
}

///|
/// Retrieve styled attribute information in this Context's theme.
/// Docs: <https://developer.android.com/reference/android/content/Context#obtainStyledAttributes(int,%20int[])>
pub fn TrustedWebActivityService::obtain_styled_attributes_int_array_int(
  self : TrustedWebActivityService,
  resid : Int32,
  attrs : @JniRuntime.JIntArray,
) -> @AndroidContentRes.TypedArray {
  self.as_context().obtain_styled_attributes_int_array_int(resid, attrs)
}

///|
/// Retrieve styled attribute information in this Context's theme.
/// Docs: <https://developer.android.com/reference/android/content/Context#obtainStyledAttributes(android.util.AttributeSet,%20int[])>
pub fn[T : @AndroidUtil.IsAttributeSet] TrustedWebActivityService::obtain_styled_attributes_attribute_set_array_int(
  self : TrustedWebActivityService,
  set : T?,
  attrs : @JniRuntime.JIntArray,
) -> @AndroidContentRes.TypedArray {
  self.as_context().obtain_styled_attributes_attribute_set_array_int(set, attrs)
}

///|
/// Retrieve styled attribute information in this Context's theme.
/// Docs: <https://developer.android.com/reference/android/content/Context#obtainStyledAttributes(android.util.AttributeSet,%20int[],%20int,%20int)>
pub fn[T : @AndroidUtil.IsAttributeSet] TrustedWebActivityService::obtain_styled_attributes_attribute_set_array_int_int_int(
  self : TrustedWebActivityService,
  set : T?,
  attrs : @JniRuntime.JIntArray,
  def_style_attr : Int32,
  def_style_res : Int32,
) -> @AndroidContentRes.TypedArray {
  self
  .as_context()
  .obtain_styled_attributes_attribute_set_array_int_int_int(
    set, attrs, def_style_attr, def_style_res,
  )
}

///|
/// Broadcast the given intent to all interested BroadcastReceivers, allowing an array of required permissions to be enforced.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/Context#sendBroadcastWithMultiplePermissions(android.content.Intent,%20java.lang.String[])>
pub fn[T : @AndroidContent.IsIntent] TrustedWebActivityService::send_broadcast_with_multiple_permissions(
  self : TrustedWebActivityService,
  intent : T,
  receiver_permissions : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> Unit raise @JniRuntime.JniError {
  self
  .as_context()
  .send_broadcast_with_multiple_permissions(intent, receiver_permissions)
}

///|
/// See `#bindIsolatedService(Intent, int, String, Executor,ServiceConnection)` Call `BindServiceFlags#of(long)` to obtain a BindServiceFlags object.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/Context#bindIsolatedService(android.content.Intent,%20android.content.Context.BindServiceFlags,%20java.lang.String,%20java.util.concurrent.Executor,%20android.content.ServiceConnection)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T1 : @AndroidContent.IsContext_BindServiceFlags,
  T3 : @JavaUtilConcurrent.IsExecutor,
  T4 : @AndroidContent.IsServiceConnection,
] TrustedWebActivityService::bind_isolated_service_bind_service_flags_string_executor_service_connection(
  self : TrustedWebActivityService,
  service : T0,
  flags : T1,
  instance_name : String,
  executor : T3,
  conn : T4,
) -> Bool raise @JniRuntime.JniError {
  self
  .as_context()
  .bind_isolated_service_bind_service_flags_string_executor_service_connection(
    service, flags, instance_name, executor, conn,
  )
}

///|
/// Return the handle to a system-level service by class.
/// signature: <T:Ljava/lang/Object;>(Ljava/lang/Class<TT;>;)TT;
/// Docs: <https://developer.android.com/reference/android/content/Context#getSystemService(java.lang.Class)>
pub fn[T : @JniRuntime.JavaObject] TrustedWebActivityService::get_system_service_class(
  self : TrustedWebActivityService,
  service_class : @JavaLang.Class[T],
) -> T? {
  self.as_context().get_system_service_class(service_class)
}

///|
/// Triggers the asynchronous revocation of a runtime permission.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/Context#revokeSelfPermissionOnKill(java.lang.String)>
pub fn TrustedWebActivityService::revoke_self_permission_on_kill(
  self : TrustedWebActivityService,
  perm_name : String,
) -> Unit raise @JniRuntime.JniError {
  self.as_context().revoke_self_permission_on_kill(perm_name)
}
