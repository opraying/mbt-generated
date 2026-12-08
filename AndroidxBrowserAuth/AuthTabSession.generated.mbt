///|
/// java: androidx.browser.auth.AuthTabSession
/// shell: name only
pub struct AuthTabSession(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AuthTabSession with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AuthTabSession with fn from_jobject(obj) {
  AuthTabSession(obj)
}

///|
pub impl @JniRuntime.JavaObject for AuthTabSession with fn static_class_name() {
  Some(b"androidx/browser/auth/AuthTabSession")
}

///|
pub impl Eq for AuthTabSession with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AuthTabSession with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AuthTabSession with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AuthTabSession with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AuthTabSession with Eq::{equal, not_equal}

///|
pub extend AuthTabSession with Hash::{hash_combine, hash}

///|
pub extend AuthTabSession with Show::{output, to_string}

///|
pub impl @debug.Debug for AuthTabSession with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AuthTabSession",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AuthTabSession with @debug.Debug::{to_repr}

///|
pub(open) trait IsAuthTabSession {
  fn as_auth_tab_session(Self) -> AuthTabSession
}

///|
pub impl IsAuthTabSession for AuthTabSession with fn as_auth_tab_session(self) {
  self
}

///|
pub extend AuthTabSession with IsAuthTabSession::{as_auth_tab_session}
