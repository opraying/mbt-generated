///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.SemanticStyle>
/// java: androidx.core.app.NotificationCompat$SemanticStyle
pub struct NotificationCompat_SemanticStyle(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_SemanticStyle with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_SemanticStyle with fn from_jobject(
  obj,
) {
  NotificationCompat_SemanticStyle(obj)
}

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_SemanticStyle with fn static_class_name() {
  Some(b"androidx/core/app/NotificationCompat$SemanticStyle")
}

///|
pub impl Eq for NotificationCompat_SemanticStyle with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NotificationCompat_SemanticStyle with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NotificationCompat_SemanticStyle with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NotificationCompat_SemanticStyle with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NotificationCompat_SemanticStyle with Eq::{equal, not_equal}

///|
pub extend NotificationCompat_SemanticStyle with Hash::{hash_combine, hash}

///|
pub extend NotificationCompat_SemanticStyle with Show::{output, to_string}

///|
pub impl @debug.Debug for NotificationCompat_SemanticStyle with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NotificationCompat_SemanticStyle",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NotificationCompat_SemanticStyle with @debug.Debug::{to_repr}

///|
pub(open) trait IsNotificationCompat_SemanticStyle {
  fn as_notification_compat_semantic_style(Self) -> NotificationCompat_SemanticStyle
}

///|
pub impl IsNotificationCompat_SemanticStyle for NotificationCompat_SemanticStyle with fn as_notification_compat_semantic_style(
  self,
) {
  self
}

///|
pub extend NotificationCompat_SemanticStyle with IsNotificationCompat_SemanticStyle::{
  as_notification_compat_semantic_style,
}

///|
pub impl @JavaLang.IsObject for NotificationCompat_SemanticStyle with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NotificationCompat_SemanticStyle with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLangAnnotation.IsAnnotation for NotificationCompat_SemanticStyle with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend NotificationCompat_SemanticStyle with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] NotificationCompat_SemanticStyle::cast(
  obj : T,
) -> NotificationCompat_SemanticStyle? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.core.app.NotificationCompat$SemanticStyle.annotationType`.
pub fn NotificationCompat_SemanticStyle::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> NotificationCompat_SemanticStyle raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/core/app/NotificationCompat$SemanticStyle"],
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
  NotificationCompat_SemanticStyle::from_jobject(__proxy)
}
