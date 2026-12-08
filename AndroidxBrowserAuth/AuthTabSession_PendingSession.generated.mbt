///|
/// java: androidx.browser.auth.AuthTabSession$PendingSession
/// shell: name only
pub struct AuthTabSession_PendingSession(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AuthTabSession_PendingSession with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AuthTabSession_PendingSession with fn from_jobject(
  obj,
) {
  AuthTabSession_PendingSession(obj)
}

///|
pub impl @JniRuntime.JavaObject for AuthTabSession_PendingSession with fn static_class_name() {
  Some(b"androidx/browser/auth/AuthTabSession$PendingSession")
}

///|
pub impl Eq for AuthTabSession_PendingSession with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AuthTabSession_PendingSession with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AuthTabSession_PendingSession with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AuthTabSession_PendingSession with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AuthTabSession_PendingSession with Eq::{equal, not_equal}

///|
pub extend AuthTabSession_PendingSession with Hash::{hash_combine, hash}

///|
pub extend AuthTabSession_PendingSession with Show::{output, to_string}

///|
pub impl @debug.Debug for AuthTabSession_PendingSession with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AuthTabSession_PendingSession",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AuthTabSession_PendingSession with @debug.Debug::{to_repr}

///|
pub(open) trait IsAuthTabSession_PendingSession {
  fn as_auth_tab_session_pending_session(Self) -> AuthTabSession_PendingSession
}

///|
pub impl IsAuthTabSession_PendingSession for AuthTabSession_PendingSession with fn as_auth_tab_session_pending_session(
  self,
) {
  self
}

///|
pub extend AuthTabSession_PendingSession with IsAuthTabSession_PendingSession::{
  as_auth_tab_session_pending_session,
}
