/// java: androidx.browser.auth.AuthTabSessionToken
/// shell: name only
pub struct AuthTabSessionToken(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for AuthTabSessionToken with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for AuthTabSessionToken with from_jobject(obj) {
  AuthTabSessionToken(obj)
}

pub impl @JniRuntime.JavaObject for AuthTabSessionToken with static_class_name() {
  Some(b"androidx/browser/auth/AuthTabSessionToken")
}

pub impl Eq for AuthTabSessionToken with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for AuthTabSessionToken with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for AuthTabSessionToken with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend AuthTabSessionToken with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend AuthTabSessionToken with Eq::{equal, not_equal}

pub extend AuthTabSessionToken with Hash::{hash_combine, hash}

pub extend AuthTabSessionToken with Show::{output, to_string}

pub impl @debug.Debug for AuthTabSessionToken with to_repr(self) {
  @debug.Repr::opaque_("AuthTabSessionToken", @debug.Repr::literal(self.0.to_string()))
}

pub extend AuthTabSessionToken with @debug.Debug::{to_repr}

pub(open) trait IsAuthTabSessionToken {
  as_auth_tab_session_token(Self) -> AuthTabSessionToken
}

pub impl IsAuthTabSessionToken for AuthTabSessionToken with as_auth_tab_session_token(self) {
  self
}

pub extend AuthTabSessionToken with IsAuthTabSessionToken::{as_auth_tab_session_token}

