///|
/// This API is not generally intended for third party application developers.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaSession2Service.MediaNotification>
/// java: android.media.MediaSession2Service$MediaNotification
pub struct MediaSession2Service_MediaNotification(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaSession2Service_MediaNotification with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaSession2Service_MediaNotification with fn from_jobject(
  obj,
) {
  MediaSession2Service_MediaNotification(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaSession2Service_MediaNotification with fn static_class_name() {
  Some(b"android/media/MediaSession2Service$MediaNotification")
}

///|
pub impl Eq for MediaSession2Service_MediaNotification with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for MediaSession2Service_MediaNotification with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaSession2Service_MediaNotification with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaSession2Service_MediaNotification with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaSession2Service_MediaNotification with Eq::{equal, not_equal}

///|
pub extend MediaSession2Service_MediaNotification with Hash::{
  hash_combine,
  hash,
}

///|
pub extend MediaSession2Service_MediaNotification with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaSession2Service_MediaNotification with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "MediaSession2Service_MediaNotification",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaSession2Service_MediaNotification with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaSession2Service_MediaNotification {
  fn as_media_session2service_media_notification(Self) -> MediaSession2Service_MediaNotification
}

///|
pub impl IsMediaSession2Service_MediaNotification for MediaSession2Service_MediaNotification with fn as_media_session2service_media_notification(
  self,
) {
  self
}

///|
pub extend MediaSession2Service_MediaNotification with IsMediaSession2Service_MediaNotification::{
  as_media_session2service_media_notification,
}

///|
pub impl @JavaLang.IsObject for MediaSession2Service_MediaNotification with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaSession2Service_MediaNotification with @JavaLang.IsObject::{
  as_object,
}

///|
let m_media_session2service_media_notification__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaSession2Service$MediaNotification", b"<init>", b"(ILandroid/app/Notification;)V",
  false,
)

///|
/// Default constructor
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaSession2Service.MediaNotification#MediaNotification(int,%20android.app.Notification)>
pub fn MediaSession2Service_MediaNotification::new(
  notification_id : Int32,
  notification : @JniRuntime.JObject,
) -> MediaSession2Service_MediaNotification raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_media_session2service_media_notification__new.borrow_args(2)
  args.set_i32(0, notification_id)
  let held1 = notification.as_jobject()
  args.set_obj(1, held1)
  let made = m_media_session2service_media_notification__new.invoke_new(args)
  m_media_session2service_media_notification__new.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => MediaSession2Service_MediaNotification::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MediaSession2Service_MediaNotification::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn MediaSession2Service_MediaNotification::new_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_media_session2service_media_notification__notification : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaSession2Service$MediaNotification", b"getNotification", b"()Landroid/app/Notification;",
  false,
)

///|
/// Gets the notification.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaSession2Service.MediaNotification#getNotification()>
pub fn MediaSession2Service_MediaNotification::notification(
  self : MediaSession2Service_MediaNotification,
) -> @JniRuntime.JObject raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_media_session2service_media_notification__notification.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObject::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObject::from_jobject(obj)
  }
}

///|
pub fn MediaSession2Service_MediaNotification::notification_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_media_session2service_media_notification__notification_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaSession2Service$MediaNotification", b"getNotificationId",
  b"()I", false,
)

///|
/// Gets the id of the notification.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaSession2Service.MediaNotification#getNotificationId()>
pub fn MediaSession2Service_MediaNotification::notification_id(
  self : MediaSession2Service_MediaNotification,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_media_session2service_media_notification__notification_id.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn MediaSession2Service_MediaNotification::notification_id_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaSession2Service_MediaNotification::cast(
  obj : T,
) -> MediaSession2Service_MediaNotification? {
  @JniRuntime.cast(obj.as_jobject())
}
