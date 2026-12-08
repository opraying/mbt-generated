///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.CallStyle.CallType>
/// java: androidx.core.app.NotificationCompat$CallStyle$CallType
pub struct NotificationCompat_CallStyle_CallType(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_CallStyle_CallType with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_CallStyle_CallType with fn from_jobject(
  obj,
) {
  NotificationCompat_CallStyle_CallType(obj)
}

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_CallStyle_CallType with fn static_class_name() {
  Some(b"androidx/core/app/NotificationCompat$CallStyle$CallType")
}

///|
pub impl Eq for NotificationCompat_CallStyle_CallType with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NotificationCompat_CallStyle_CallType with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NotificationCompat_CallStyle_CallType with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NotificationCompat_CallStyle_CallType with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NotificationCompat_CallStyle_CallType with Eq::{equal, not_equal}

///|
pub extend NotificationCompat_CallStyle_CallType with Hash::{hash_combine, hash}

///|
pub extend NotificationCompat_CallStyle_CallType with Show::{output, to_string}

///|
pub impl @debug.Debug for NotificationCompat_CallStyle_CallType with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "NotificationCompat_CallStyle_CallType",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NotificationCompat_CallStyle_CallType with @debug.Debug::{to_repr}

///|
pub(open) trait IsNotificationCompat_CallStyle_CallType {
  fn as_notification_compat_call_style_call_type(Self) -> NotificationCompat_CallStyle_CallType
}

///|
pub impl IsNotificationCompat_CallStyle_CallType for NotificationCompat_CallStyle_CallType with fn as_notification_compat_call_style_call_type(
  self,
) {
  self
}

///|
pub extend NotificationCompat_CallStyle_CallType with IsNotificationCompat_CallStyle_CallType::{
  as_notification_compat_call_style_call_type,
}

///|
pub impl @JavaLang.IsObject for NotificationCompat_CallStyle_CallType with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NotificationCompat_CallStyle_CallType with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLangAnnotation.IsAnnotation for NotificationCompat_CallStyle_CallType with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend NotificationCompat_CallStyle_CallType with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] NotificationCompat_CallStyle_CallType::cast(
  obj : T,
) -> NotificationCompat_CallStyle_CallType? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.core.app.NotificationCompat$CallStyle$CallType.annotationType`.
pub fn NotificationCompat_CallStyle_CallType::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> NotificationCompat_CallStyle_CallType raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/core/app/NotificationCompat$CallStyle$CallType"],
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
  NotificationCompat_CallStyle_CallType::from_jobject(__proxy)
}
