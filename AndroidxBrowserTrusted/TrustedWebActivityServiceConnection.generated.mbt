///|
/// TrustedWebActivityServiceConnection is used by a Trusted Web Activity provider to wrap calls to the `TrustedWebActivityService` in the client app.
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityServiceConnection>
/// java: androidx.browser.trusted.TrustedWebActivityServiceConnection
pub struct TrustedWebActivityServiceConnection(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TrustedWebActivityServiceConnection with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TrustedWebActivityServiceConnection with fn from_jobject(
  obj,
) {
  TrustedWebActivityServiceConnection(obj)
}

///|
pub impl @JniRuntime.JavaObject for TrustedWebActivityServiceConnection with fn static_class_name() {
  Some(b"androidx/browser/trusted/TrustedWebActivityServiceConnection")
}

///|
pub impl Eq for TrustedWebActivityServiceConnection with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TrustedWebActivityServiceConnection with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TrustedWebActivityServiceConnection with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TrustedWebActivityServiceConnection with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TrustedWebActivityServiceConnection with Eq::{equal, not_equal}

///|
pub extend TrustedWebActivityServiceConnection with Hash::{hash_combine, hash}

///|
pub extend TrustedWebActivityServiceConnection with Show::{output, to_string}

///|
pub impl @debug.Debug for TrustedWebActivityServiceConnection with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "TrustedWebActivityServiceConnection",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TrustedWebActivityServiceConnection with @debug.Debug::{to_repr}

///|
pub(open) trait IsTrustedWebActivityServiceConnection {
  fn as_trusted_web_activity_service_connection(Self) -> TrustedWebActivityServiceConnection
}

///|
pub impl IsTrustedWebActivityServiceConnection for TrustedWebActivityServiceConnection with fn as_trusted_web_activity_service_connection(
  self,
) {
  self
}

///|
pub extend TrustedWebActivityServiceConnection with IsTrustedWebActivityServiceConnection::{
  as_trusted_web_activity_service_connection,
}

///|
pub impl @JavaLang.IsObject for TrustedWebActivityServiceConnection with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TrustedWebActivityServiceConnection with @JavaLang.IsObject::{
  as_object,
}

///|
let m_trusted_web_activity_service_connection__active_notifications : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/trusted/TrustedWebActivityServiceConnection", b"getActiveNotifications",
  b"()[Landroid/os/Parcelable;", false,
)

///|
/// Gets the notifications shown by the Trusted Web Activity client.
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityServiceConnection#getActiveNotifications()>
pub fn TrustedWebActivityServiceConnection::active_notifications(
  self : TrustedWebActivityServiceConnection,
) -> @JniRuntime.JObjectArray[@AndroidOs.Parcelable] raise @JniRuntime.JniError {
  let value = m_trusted_web_activity_service_connection__active_notifications.invoke_obj_0(
    self.0,
  )
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObjectArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObjectArray::from_jobject(obj)
  }
}

///|
let m_trusted_web_activity_service_connection__are_notifications_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/trusted/TrustedWebActivityServiceConnection", b"areNotificationsEnabled",
  b"(Ljava/lang/String;)Z", false,
)

///|
/// Checks whether notifications are enabled.
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityServiceConnection#areNotificationsEnabled(java.lang.String)>
pub fn TrustedWebActivityServiceConnection::are_notifications_enabled(
  self : TrustedWebActivityServiceConnection,
  channel_name : String,
) -> Bool raise @JniRuntime.JniError {
  let args = m_trusted_web_activity_service_connection__are_notifications_enabled.borrow_args(
    1,
  )
  args.set_string(0, channel_name)
  let value = m_trusted_web_activity_service_connection__are_notifications_enabled.invoke_bool(
    self.0,
    args,
  )
  args.drop_locals()
  m_trusted_web_activity_service_connection__are_notifications_enabled.release_args()
  @JniRuntime.check_jni()
  value
}

///|
let m_trusted_web_activity_service_connection__cancel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/trusted/TrustedWebActivityServiceConnection", b"cancel", b"(Ljava/lang/String;I)V",
  false,
)

///|
/// Requests a notification be cancelled.
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityServiceConnection#cancel(java.lang.String,%20int)>
pub fn TrustedWebActivityServiceConnection::cancel(
  self : TrustedWebActivityServiceConnection,
  platform_tag : String,
  platform_id : Int32,
) -> Unit raise @JniRuntime.JniError {
  let args = m_trusted_web_activity_service_connection__cancel.borrow_args(2)
  args.set_string(0, platform_tag)
  args.set_i32(1, platform_id)
  m_trusted_web_activity_service_connection__cancel.invoke_void(self.0, args)
  args.drop_locals()
  m_trusted_web_activity_service_connection__cancel.release_args()
  @JniRuntime.check_jni()
}

///|
let m_trusted_web_activity_service_connection__component_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/trusted/TrustedWebActivityServiceConnection", b"getComponentName",
  b"()Landroid/content/ComponentName;", false,
)

///|
/// Gets the `ComponentName` of the connected Trusted Web Activity client app.
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityServiceConnection#getComponentName()>
pub fn TrustedWebActivityServiceConnection::component_name(
  self : TrustedWebActivityServiceConnection,
) -> @AndroidContent.ComponentName {
  let value = m_trusted_web_activity_service_connection__component_name.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidContent.ComponentName::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidContent.ComponentName::from_jobject(obj)
  }
}

///|
let m_trusted_web_activity_service_connection__notify : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/trusted/TrustedWebActivityServiceConnection", b"notify", b"(Ljava/lang/String;ILandroid/app/Notification;Ljava/lang/String;)Z",
  false,
)

///|
/// Requests a notification be shown.
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityServiceConnection#notify(java.lang.String,%20int,%20android.app.Notification,%20java.lang.String)>
pub fn[T : @AndroidApp.IsNotification] TrustedWebActivityServiceConnection::notify(
  self : TrustedWebActivityServiceConnection,
  platform_tag : String,
  platform_id : Int32,
  notification : T,
  channel : String,
) -> Bool raise @JniRuntime.JniError {
  let args = m_trusted_web_activity_service_connection__notify.borrow_args(4)
  args.set_string(0, platform_tag)
  args.set_i32(1, platform_id)
  let held2 = notification.as_notification().as_jobject()
  args.set_obj(2, held2)
  args.set_string(3, channel)
  let value = m_trusted_web_activity_service_connection__notify.invoke_bool(
    self.0,
    args,
  )
  args.drop_locals()
  m_trusted_web_activity_service_connection__notify.release_args()
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  value
}

///|
let m_trusted_web_activity_service_connection__send_extra_command : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/trusted/TrustedWebActivityServiceConnection", b"sendExtraCommand",
  b"(Ljava/lang/String;Landroid/os/Bundle;Landroidx/browser/trusted/TrustedWebActivityCallback;)Landroid/os/Bundle;",
  false,
)

///|
/// Passes a free-form command to the client.
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityServiceConnection#sendExtraCommand(java.lang.String,%20android.os.Bundle,%20androidx.browser.trusted.TrustedWebActivityCallback)>
pub fn[T1 : @AndroidOs.IsBundle, T2 : IsTrustedWebActivityCallback] TrustedWebActivityServiceConnection::send_extra_command(
  self : TrustedWebActivityServiceConnection,
  command_name : String,
  args_ : T1,
  callback : T2?,
) -> @AndroidOs.Bundle? raise @JniRuntime.JniError {
  let args = m_trusted_web_activity_service_connection__send_extra_command.borrow_args(
    3,
  )
  args.set_string(0, command_name)
  let held1 = args_.as_bundle().as_jobject()
  args.set_obj(1, held1)
  let held2 = match callback {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_trusted_web_activity_callback().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_trusted_web_activity_service_connection__send_extra_command.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_trusted_web_activity_service_connection__send_extra_command.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Bundle::from_jobject(obj))
  }
}

///|
let m_trusted_web_activity_service_connection__small_icon_bitmap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/trusted/TrustedWebActivityServiceConnection", b"getSmallIconBitmap",
  b"()Landroid/graphics/Bitmap;", false,
)

///|
/// Requests a bitmap of a small icon to be used for the notification small icon.
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityServiceConnection#getSmallIconBitmap()>
pub fn TrustedWebActivityServiceConnection::small_icon_bitmap(
  self : TrustedWebActivityServiceConnection,
) -> @AndroidGraphics.Bitmap? raise @JniRuntime.JniError {
  let value = m_trusted_web_activity_service_connection__small_icon_bitmap.invoke_obj_0(
    self.0,
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Bitmap::from_jobject(obj))
  }
}

///|
let m_trusted_web_activity_service_connection__small_icon_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/trusted/TrustedWebActivityServiceConnection", b"getSmallIconId",
  b"()I", false,
)

///|
/// Requests an Android resource id to be used for the notification small icon.
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityServiceConnection#getSmallIconId()>
pub fn TrustedWebActivityServiceConnection::small_icon_id(
  self : TrustedWebActivityServiceConnection,
) -> Int32 raise @JniRuntime.JniError {
  let value = m_trusted_web_activity_service_connection__small_icon_id.invoke_i32_0(
    self.0,
  )
  @JniRuntime.check_jni()
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] TrustedWebActivityServiceConnection::cast(
  obj : T,
) -> TrustedWebActivityServiceConnection? {
  @JniRuntime.cast(obj.as_jobject())
}
