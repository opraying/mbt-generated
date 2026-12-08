///|
/// Extender interface for use with `Builder#extend`.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Extender>
/// java: android.app.Notification$Extender
pub struct Notification_Extender(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Notification_Extender with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Notification_Extender with fn from_jobject(
  obj,
) {
  Notification_Extender(obj)
}

///|
pub impl @JniRuntime.JavaObject for Notification_Extender with fn static_class_name() {
  Some(b"android/app/Notification$Extender")
}

///|
pub impl Eq for Notification_Extender with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Notification_Extender with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Notification_Extender with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Notification_Extender with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Notification_Extender with Eq::{equal, not_equal}

///|
pub extend Notification_Extender with Hash::{hash_combine, hash}

///|
pub extend Notification_Extender with Show::{output, to_string}

///|
pub impl @debug.Debug for Notification_Extender with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Notification_Extender",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Notification_Extender with @debug.Debug::{to_repr}

///|
pub(open) trait IsNotification_Extender {
  fn as_notification_extender(Self) -> Notification_Extender
}

///|
pub impl IsNotification_Extender for Notification_Extender with fn as_notification_extender(
  self,
) {
  self
}

///|
pub extend Notification_Extender with IsNotification_Extender::{
  as_notification_extender,
}

///|
pub impl @JavaLang.IsObject for Notification_Extender with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Notification_Extender with @JavaLang.IsObject::{as_object}

///|
let m_notification_extender__extend_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Extender", b"extend", b"(Landroid/app/Notification$Builder;)Landroid/app/Notification$Builder;",
  false,
)

///|
/// Apply this extender to a notification builder.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Extender#extend(android.app.Notification.Builder)>
pub fn[T : IsNotification_Builder] Notification_Extender::extend_(
  self : Notification_Extender,
  builder : T,
) -> Notification_Builder? {
  let value = m_notification_extender__extend_.invoke_obj_obj(
    self.0,
    builder.as_notification_builder().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Notification_Builder::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Notification_Extender::cast(
  obj : T,
) -> Notification_Extender? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.app.Notification$Extender.extend`.
pub fn Notification_Extender::implement(
  extend_ : (Notification_Builder?) -> Notification_Builder? raise?,
) -> Notification_Extender raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/app/Notification$Extender"],
    (__sig, __args) => {
      if __sig ==
        "extend(Landroid/app/Notification$Builder;)Landroid/app/Notification$Builder;" &&
        __args.length() >= 1 {
        let __a0 : Notification_Builder? = match __args[0] {
          None => None
          Some(obj) => Some(Notification_Builder::from_jobject(obj))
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
  Notification_Extender::from_jobject(__proxy)
}
