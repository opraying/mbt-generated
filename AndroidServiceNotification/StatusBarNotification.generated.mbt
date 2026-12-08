///|
/// java: android.service.notification.StatusBarNotification
/// shell: name only
pub struct StatusBarNotification(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for StatusBarNotification with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for StatusBarNotification with fn from_jobject(
  obj,
) {
  StatusBarNotification(obj)
}

///|
pub impl @JniRuntime.JavaObject for StatusBarNotification with fn static_class_name() {
  Some(b"android/service/notification/StatusBarNotification")
}

///|
pub impl Eq for StatusBarNotification with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for StatusBarNotification with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for StatusBarNotification with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend StatusBarNotification with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend StatusBarNotification with Eq::{equal, not_equal}

///|
pub extend StatusBarNotification with Hash::{hash_combine, hash}

///|
pub extend StatusBarNotification with Show::{output, to_string}

///|
pub impl @debug.Debug for StatusBarNotification with fn to_repr(self) {
  @debug.Repr::opaque_(
    "StatusBarNotification",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend StatusBarNotification with @debug.Debug::{to_repr}

///|
pub(open) trait IsStatusBarNotification {
  fn as_status_bar_notification(Self) -> StatusBarNotification
}

///|
pub impl IsStatusBarNotification for StatusBarNotification with fn as_status_bar_notification(
  self,
) {
  self
}

///|
pub extend StatusBarNotification with IsStatusBarNotification::{
  as_status_bar_notification,
}
