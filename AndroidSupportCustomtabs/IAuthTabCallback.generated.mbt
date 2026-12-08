///|
/// java: android.support.customtabs.IAuthTabCallback
/// shell: name only
pub struct IAuthTabCallback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for IAuthTabCallback with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for IAuthTabCallback with fn from_jobject(obj) {
  IAuthTabCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for IAuthTabCallback with fn static_class_name() {
  Some(b"android/support/customtabs/IAuthTabCallback")
}

///|
pub impl Eq for IAuthTabCallback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for IAuthTabCallback with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for IAuthTabCallback with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend IAuthTabCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend IAuthTabCallback with Eq::{equal, not_equal}

///|
pub extend IAuthTabCallback with Hash::{hash_combine, hash}

///|
pub extend IAuthTabCallback with Show::{output, to_string}

///|
pub impl @debug.Debug for IAuthTabCallback with fn to_repr(self) {
  @debug.Repr::opaque_(
    "IAuthTabCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend IAuthTabCallback with @debug.Debug::{to_repr}

///|
pub(open) trait IsIAuthTabCallback {
  fn as_i_auth_tab_callback(Self) -> IAuthTabCallback
}

///|
pub impl IsIAuthTabCallback for IAuthTabCallback with fn as_i_auth_tab_callback(
  self,
) {
  self
}

///|
pub extend IAuthTabCallback with IsIAuthTabCallback::{as_i_auth_tab_callback}
