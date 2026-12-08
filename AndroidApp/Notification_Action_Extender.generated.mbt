///|
/// Extender interface for use with `Builder#extend`.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Action.Extender>
/// java: android.app.Notification$Action$Extender
pub struct Notification_Action_Extender(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Notification_Action_Extender with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Notification_Action_Extender with fn from_jobject(
  obj,
) {
  Notification_Action_Extender(obj)
}

///|
pub impl @JniRuntime.JavaObject for Notification_Action_Extender with fn static_class_name() {
  Some(b"android/app/Notification$Action$Extender")
}

///|
pub impl Eq for Notification_Action_Extender with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Notification_Action_Extender with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Notification_Action_Extender with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Notification_Action_Extender with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Notification_Action_Extender with Eq::{equal, not_equal}

///|
pub extend Notification_Action_Extender with Hash::{hash_combine, hash}

///|
pub extend Notification_Action_Extender with Show::{output, to_string}

///|
pub impl @debug.Debug for Notification_Action_Extender with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Notification_Action_Extender",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Notification_Action_Extender with @debug.Debug::{to_repr}

///|
pub(open) trait IsNotification_Action_Extender {
  fn as_notification_action_extender(Self) -> Notification_Action_Extender
}

///|
pub impl IsNotification_Action_Extender for Notification_Action_Extender with fn as_notification_action_extender(
  self,
) {
  self
}

///|
pub extend Notification_Action_Extender with IsNotification_Action_Extender::{
  as_notification_action_extender,
}

///|
pub impl @JavaLang.IsObject for Notification_Action_Extender with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Notification_Action_Extender with @JavaLang.IsObject::{as_object}

///|
let m_notification_action_extender__extend_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Action$Extender", b"extend", b"(Landroid/app/Notification$Action$Builder;)Landroid/app/Notification$Action$Builder;",
  false,
)

///|
/// Apply this extender to a notification action builder.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Action.Extender#extend(android.app.Notification.Action.Builder)>
pub fn[T : IsNotification_Action_Builder] Notification_Action_Extender::extend_(
  self : Notification_Action_Extender,
  builder : T,
) -> Notification_Action_Builder? {
  let value = m_notification_action_extender__extend_.invoke_obj_obj(
    self.0,
    builder.as_notification_action_builder().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Notification_Action_Builder::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Notification_Action_Extender::cast(
  obj : T,
) -> Notification_Action_Extender? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.app.Notification$Action$Extender.extend`.
pub fn Notification_Action_Extender::implement(
  extend_ : (Notification_Action_Builder?) -> Notification_Action_Builder? raise?,
) -> Notification_Action_Extender raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/app/Notification$Action$Extender"],
    (__sig, __args) => {
      if __sig ==
        "extend(Landroid/app/Notification$Action$Builder;)Landroid/app/Notification$Action$Builder;" &&
        __args.length() >= 1 {
        let __a0 : Notification_Action_Builder? = match __args[0] {
          None => None
          Some(obj) => Some(Notification_Action_Builder::from_jobject(obj))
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
  Notification_Action_Extender::from_jobject(__proxy)
}
