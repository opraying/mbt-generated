///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.StreamType>
/// java: androidx.core.app.NotificationCompat$StreamType
pub struct NotificationCompat_StreamType(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_StreamType with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_StreamType with fn from_jobject(
  obj,
) {
  NotificationCompat_StreamType(obj)
}

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_StreamType with fn static_class_name() {
  Some(b"androidx/core/app/NotificationCompat$StreamType")
}

///|
pub impl Eq for NotificationCompat_StreamType with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NotificationCompat_StreamType with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NotificationCompat_StreamType with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NotificationCompat_StreamType with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NotificationCompat_StreamType with Eq::{equal, not_equal}

///|
pub extend NotificationCompat_StreamType with Hash::{hash_combine, hash}

///|
pub extend NotificationCompat_StreamType with Show::{output, to_string}

///|
pub impl @debug.Debug for NotificationCompat_StreamType with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NotificationCompat_StreamType",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NotificationCompat_StreamType with @debug.Debug::{to_repr}

///|
pub(open) trait IsNotificationCompat_StreamType {
  fn as_notification_compat_stream_type(Self) -> NotificationCompat_StreamType
}

///|
pub impl IsNotificationCompat_StreamType for NotificationCompat_StreamType with fn as_notification_compat_stream_type(
  self,
) {
  self
}

///|
pub extend NotificationCompat_StreamType with IsNotificationCompat_StreamType::{
  as_notification_compat_stream_type,
}

///|
pub impl @JavaLang.IsObject for NotificationCompat_StreamType with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NotificationCompat_StreamType with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLangAnnotation.IsAnnotation for NotificationCompat_StreamType with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend NotificationCompat_StreamType with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] NotificationCompat_StreamType::cast(
  obj : T,
) -> NotificationCompat_StreamType? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.core.app.NotificationCompat$StreamType.annotationType`.
pub fn NotificationCompat_StreamType::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> NotificationCompat_StreamType raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/core/app/NotificationCompat$StreamType"],
    (__sig, _args) => {
      if __sig == "annotationType()Ljava/lang/Class;" {
        match annotation_type() {
          None => None
          Some(__v) => Some(__v.as_jobject())
        }
      } else {
        None
      }
    },
  )
  NotificationCompat_StreamType::from_jobject(__proxy)
}
