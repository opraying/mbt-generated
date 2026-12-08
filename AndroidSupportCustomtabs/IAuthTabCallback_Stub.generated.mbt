///|
/// java: android.support.customtabs.IAuthTabCallback$Stub
/// shell: name only
pub struct IAuthTabCallback_Stub(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for IAuthTabCallback_Stub with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for IAuthTabCallback_Stub with fn from_jobject(
  obj,
) {
  IAuthTabCallback_Stub(obj)
}

///|
pub impl @JniRuntime.JavaObject for IAuthTabCallback_Stub with fn static_class_name() {
  Some(b"android/support/customtabs/IAuthTabCallback$Stub")
}

///|
pub impl Eq for IAuthTabCallback_Stub with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for IAuthTabCallback_Stub with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for IAuthTabCallback_Stub with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend IAuthTabCallback_Stub with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend IAuthTabCallback_Stub with Eq::{equal, not_equal}

///|
pub extend IAuthTabCallback_Stub with Hash::{hash_combine, hash}

///|
pub extend IAuthTabCallback_Stub with Show::{output, to_string}

///|
pub impl @debug.Debug for IAuthTabCallback_Stub with fn to_repr(self) {
  @debug.Repr::opaque_(
    "IAuthTabCallback_Stub",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend IAuthTabCallback_Stub with @debug.Debug::{to_repr}

///|
pub(open) trait IsIAuthTabCallback_Stub {
  fn as_i_auth_tab_callback_stub(Self) -> IAuthTabCallback_Stub
}

///|
pub impl IsIAuthTabCallback_Stub for IAuthTabCallback_Stub with fn as_i_auth_tab_callback_stub(
  self,
) {
  self
}

///|
pub extend IAuthTabCallback_Stub with IsIAuthTabCallback_Stub::{
  as_i_auth_tab_callback_stub,
}

///|
pub impl IsIAuthTabCallback for IAuthTabCallback_Stub with fn as_i_auth_tab_callback(
  self,
) {
  IAuthTabCallback::from_jobject(self.0)
}

///|
pub extend IAuthTabCallback_Stub with IsIAuthTabCallback::{
  as_i_auth_tab_callback,
}
