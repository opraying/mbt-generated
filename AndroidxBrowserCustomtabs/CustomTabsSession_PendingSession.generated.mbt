///|
/// A class to be used instead of `CustomTabsSession` when a Custom Tab is launched before a Service connection is established.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsSession.PendingSession>
/// java: androidx.browser.customtabs.CustomTabsSession$PendingSession
pub struct CustomTabsSession_PendingSession(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CustomTabsSession_PendingSession with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CustomTabsSession_PendingSession with fn from_jobject(
  obj,
) {
  CustomTabsSession_PendingSession(obj)
}

///|
pub impl @JniRuntime.JavaObject for CustomTabsSession_PendingSession with fn static_class_name() {
  Some(b"androidx/browser/customtabs/CustomTabsSession$PendingSession")
}

///|
pub impl Eq for CustomTabsSession_PendingSession with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CustomTabsSession_PendingSession with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CustomTabsSession_PendingSession with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CustomTabsSession_PendingSession with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CustomTabsSession_PendingSession with Eq::{equal, not_equal}

///|
pub extend CustomTabsSession_PendingSession with Hash::{hash_combine, hash}

///|
pub extend CustomTabsSession_PendingSession with Show::{output, to_string}

///|
pub impl @debug.Debug for CustomTabsSession_PendingSession with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CustomTabsSession_PendingSession",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CustomTabsSession_PendingSession with @debug.Debug::{to_repr}

///|
pub(open) trait IsCustomTabsSession_PendingSession {
  fn as_custom_tabs_session_pending_session(Self) -> CustomTabsSession_PendingSession
}

///|
pub impl IsCustomTabsSession_PendingSession for CustomTabsSession_PendingSession with fn as_custom_tabs_session_pending_session(
  self,
) {
  self
}

///|
pub extend CustomTabsSession_PendingSession with IsCustomTabsSession_PendingSession::{
  as_custom_tabs_session_pending_session,
}

///|
pub impl @JavaLang.IsObject for CustomTabsSession_PendingSession with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CustomTabsSession_PendingSession with @JavaLang.IsObject::{as_object}

///|
pub fn[T : @JniRuntime.JavaObject] CustomTabsSession_PendingSession::cast(
  obj : T,
) -> CustomTabsSession_PendingSession? {
  @JniRuntime.cast(obj.as_jobject())
}
