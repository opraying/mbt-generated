/// Utility class to use new APIs that were added in M (API level 23).
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/NotificationApiHelperForM>
/// java: androidx.browser.trusted.NotificationApiHelperForM
pub struct NotificationApiHelperForM(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for NotificationApiHelperForM with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for NotificationApiHelperForM with from_jobject(obj) {
  NotificationApiHelperForM(obj)
}

pub impl @JniRuntime.JavaObject for NotificationApiHelperForM with static_class_name() {
  Some(b"androidx/browser/trusted/NotificationApiHelperForM")
}

pub impl Eq for NotificationApiHelperForM with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for NotificationApiHelperForM with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for NotificationApiHelperForM with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend NotificationApiHelperForM with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend NotificationApiHelperForM with Eq::{equal, not_equal}

pub extend NotificationApiHelperForM with Hash::{hash_combine, hash}

pub extend NotificationApiHelperForM with Show::{output, to_string}

pub impl @debug.Debug for NotificationApiHelperForM with to_repr(self) {
  @debug.Repr::opaque_("NotificationApiHelperForM", @debug.Repr::literal(self.0.to_string()))
}

pub extend NotificationApiHelperForM with @debug.Debug::{to_repr}

pub(open) trait IsNotificationApiHelperForM {
  as_notification_api_helper_for_m(Self) -> NotificationApiHelperForM
}

pub impl IsNotificationApiHelperForM for NotificationApiHelperForM with as_notification_api_helper_for_m(self) {
  self
}

pub extend NotificationApiHelperForM with IsNotificationApiHelperForM::{as_notification_api_helper_for_m}

pub impl @JavaLang.IsObject for NotificationApiHelperForM with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend NotificationApiHelperForM with @JavaLang.IsObject::{as_object}

pub fn[T : @JniRuntime.JavaObject] NotificationApiHelperForM::cast(obj : T) -> NotificationApiHelperForM? {
  @JniRuntime.cast(obj.as_jobject())
}

