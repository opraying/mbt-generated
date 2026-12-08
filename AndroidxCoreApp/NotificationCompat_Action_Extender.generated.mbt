///|
/// Extender interface for use with `Builder#extend`.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Action.Extender>
/// java: androidx.core.app.NotificationCompat$Action$Extender
pub struct NotificationCompat_Action_Extender(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_Action_Extender with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_Action_Extender with fn from_jobject(
  obj,
) {
  NotificationCompat_Action_Extender(obj)
}

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_Action_Extender with fn static_class_name() {
  Some(b"androidx/core/app/NotificationCompat$Action$Extender")
}

///|
pub impl Eq for NotificationCompat_Action_Extender with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NotificationCompat_Action_Extender with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NotificationCompat_Action_Extender with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NotificationCompat_Action_Extender with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NotificationCompat_Action_Extender with Eq::{equal, not_equal}

///|
pub extend NotificationCompat_Action_Extender with Hash::{hash_combine, hash}

///|
pub extend NotificationCompat_Action_Extender with Show::{output, to_string}

///|
pub impl @debug.Debug for NotificationCompat_Action_Extender with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "NotificationCompat_Action_Extender",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NotificationCompat_Action_Extender with @debug.Debug::{to_repr}

///|
pub(open) trait IsNotificationCompat_Action_Extender {
  fn as_notification_compat_action_extender(Self) -> NotificationCompat_Action_Extender
}

///|
pub impl IsNotificationCompat_Action_Extender for NotificationCompat_Action_Extender with fn as_notification_compat_action_extender(
  self,
) {
  self
}

///|
pub extend NotificationCompat_Action_Extender with IsNotificationCompat_Action_Extender::{
  as_notification_compat_action_extender,
}

///|
pub impl @JavaLang.IsObject for NotificationCompat_Action_Extender with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NotificationCompat_Action_Extender with @JavaLang.IsObject::{
  as_object,
}

///|
let m_notification_compat_action_extender__extend_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Action$Extender", b"extend", b"(Landroidx/core/app/NotificationCompat$Action$Builder;)Landroidx/core/app/NotificationCompat$Action$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Action.Extender#extend(androidx.core.app.NotificationCompat.Action.Builder)>
pub fn[T : IsNotificationCompat_Action_Builder] NotificationCompat_Action_Extender::extend_(
  self : NotificationCompat_Action_Extender,
  builder : T,
) -> NotificationCompat_Action_Builder? {
  let value = m_notification_compat_action_extender__extend_.invoke_obj_obj(
    self.0,
    builder.as_notification_compat_action_builder().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(NotificationCompat_Action_Builder::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] NotificationCompat_Action_Extender::cast(
  obj : T,
) -> NotificationCompat_Action_Extender? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.core.app.NotificationCompat$Action$Extender.extend`.
pub fn NotificationCompat_Action_Extender::implement(
  extend_ : (NotificationCompat_Action_Builder?) -> NotificationCompat_Action_Builder? raise?,
) -> NotificationCompat_Action_Extender raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/core/app/NotificationCompat$Action$Extender"],
    (__sig, __args) => {
      if __sig ==
        "extend(Landroidx/core/app/NotificationCompat$Action$Builder;)Landroidx/core/app/NotificationCompat$Action$Builder;" &&
        __args.length() >= 1 {
        let __a0 : NotificationCompat_Action_Builder? = match __args[0] {
          None => None
          Some(obj) =>
            Some(NotificationCompat_Action_Builder::from_jobject(obj))
        }
        match extend_(__a0) {
          None => None
          Some(__v) => Some(__v.as_jobject())
        }
      } else {
        None
      }
    },
  )
  NotificationCompat_Action_Extender::from_jobject(__proxy)
}
