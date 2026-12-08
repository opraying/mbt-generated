///|
/// Well-known extras used by `NotificationCompat` for backwards compatibility.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompatExtras>
/// java: androidx.core.app.NotificationCompatExtras
pub struct NotificationCompatExtras(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NotificationCompatExtras with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NotificationCompatExtras with fn from_jobject(
  obj,
) {
  NotificationCompatExtras(obj)
}

///|
pub impl @JniRuntime.JavaObject for NotificationCompatExtras with fn static_class_name() {
  Some(b"androidx/core/app/NotificationCompatExtras")
}

///|
pub impl Eq for NotificationCompatExtras with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NotificationCompatExtras with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NotificationCompatExtras with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NotificationCompatExtras with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NotificationCompatExtras with Eq::{equal, not_equal}

///|
pub extend NotificationCompatExtras with Hash::{hash_combine, hash}

///|
pub extend NotificationCompatExtras with Show::{output, to_string}

///|
pub impl @debug.Debug for NotificationCompatExtras with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NotificationCompatExtras",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NotificationCompatExtras with @debug.Debug::{to_repr}

///|
pub(open) trait IsNotificationCompatExtras {
  fn as_notification_compat_extras(Self) -> NotificationCompatExtras
}

///|
pub impl IsNotificationCompatExtras for NotificationCompatExtras with fn as_notification_compat_extras(
  self,
) {
  self
}

///|
pub extend NotificationCompatExtras with IsNotificationCompatExtras::{
  as_notification_compat_extras,
}

///|
pub impl @JavaLang.IsObject for NotificationCompatExtras with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NotificationCompatExtras with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompatExtras#EXTRA_ACTION_EXTRAS>
pub const NotificationCompatExtras_EXTRA_ACTION_EXTRAS : String = "android.support.actionExtras"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompatExtras#EXTRA_GROUP_KEY>
pub const NotificationCompatExtras_EXTRA_GROUP_KEY : String = "android.support.groupKey"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompatExtras#EXTRA_GROUP_SUMMARY>
pub const NotificationCompatExtras_EXTRA_GROUP_SUMMARY : String = "android.support.isGroupSummary"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompatExtras#EXTRA_LOCAL_ONLY>
pub const NotificationCompatExtras_EXTRA_LOCAL_ONLY : String = "android.support.localOnly"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompatExtras#EXTRA_REMOTE_INPUTS>
pub const NotificationCompatExtras_EXTRA_REMOTE_INPUTS : String = "android.support.remoteInputs"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompatExtras#EXTRA_SORT_KEY>
pub const NotificationCompatExtras_EXTRA_SORT_KEY : String = "android.support.sortKey"

///|
pub fn[T : @JniRuntime.JavaObject] NotificationCompatExtras::cast(
  obj : T,
) -> NotificationCompatExtras? {
  @JniRuntime.cast(obj.as_jobject())
}
