///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Action.Emphasis>
/// java: androidx.core.app.NotificationCompat$Action$Emphasis
pub struct NotificationCompat_Action_Emphasis(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_Action_Emphasis with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_Action_Emphasis with fn from_jobject(
  obj,
) {
  NotificationCompat_Action_Emphasis(obj)
}

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_Action_Emphasis with fn static_class_name() {
  Some(b"androidx/core/app/NotificationCompat$Action$Emphasis")
}

///|
pub impl Eq for NotificationCompat_Action_Emphasis with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NotificationCompat_Action_Emphasis with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NotificationCompat_Action_Emphasis with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NotificationCompat_Action_Emphasis with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NotificationCompat_Action_Emphasis with Eq::{equal, not_equal}

///|
pub extend NotificationCompat_Action_Emphasis with Hash::{hash_combine, hash}

///|
pub extend NotificationCompat_Action_Emphasis with Show::{output, to_string}

///|
pub impl @debug.Debug for NotificationCompat_Action_Emphasis with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "NotificationCompat_Action_Emphasis",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NotificationCompat_Action_Emphasis with @debug.Debug::{to_repr}

///|
pub(open) trait IsNotificationCompat_Action_Emphasis {
  fn as_notification_compat_action_emphasis(Self) -> NotificationCompat_Action_Emphasis
}

///|
pub impl IsNotificationCompat_Action_Emphasis for NotificationCompat_Action_Emphasis with fn as_notification_compat_action_emphasis(
  self,
) {
  self
}

///|
pub extend NotificationCompat_Action_Emphasis with IsNotificationCompat_Action_Emphasis::{
  as_notification_compat_action_emphasis,
}

///|
pub impl @JavaLang.IsObject for NotificationCompat_Action_Emphasis with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NotificationCompat_Action_Emphasis with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLangAnnotation.IsAnnotation for NotificationCompat_Action_Emphasis with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend NotificationCompat_Action_Emphasis with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] NotificationCompat_Action_Emphasis::cast(
  obj : T,
) -> NotificationCompat_Action_Emphasis? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.core.app.NotificationCompat$Action$Emphasis.annotationType`.
pub fn NotificationCompat_Action_Emphasis::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> NotificationCompat_Action_Emphasis raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/core/app/NotificationCompat$Action$Emphasis"],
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
  NotificationCompat_Action_Emphasis::from_jobject(__proxy)
}
