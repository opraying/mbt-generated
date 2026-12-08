///|
/// java: androidx.browser.auth.AuthTabCallback
/// shell: name only
pub struct AuthTabCallback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AuthTabCallback with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AuthTabCallback with fn from_jobject(obj) {
  AuthTabCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for AuthTabCallback with fn static_class_name() {
  Some(b"androidx/browser/auth/AuthTabCallback")
}

///|
pub impl Eq for AuthTabCallback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AuthTabCallback with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AuthTabCallback with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AuthTabCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AuthTabCallback with Eq::{equal, not_equal}

///|
pub extend AuthTabCallback with Hash::{hash_combine, hash}

///|
pub extend AuthTabCallback with Show::{output, to_string}

///|
pub impl @debug.Debug for AuthTabCallback with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AuthTabCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AuthTabCallback with @debug.Debug::{to_repr}

///|
pub(open) trait IsAuthTabCallback {
  fn as_auth_tab_callback(Self) -> AuthTabCallback
}

///|
pub impl IsAuthTabCallback for AuthTabCallback with fn as_auth_tab_callback(
  self,
) {
  self
}

///|
pub extend AuthTabCallback with IsAuthTabCallback::{as_auth_tab_callback}
