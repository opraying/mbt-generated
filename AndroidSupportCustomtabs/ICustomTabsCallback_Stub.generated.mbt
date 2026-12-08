///|
/// java: android.support.customtabs.ICustomTabsCallback$Stub
/// shell: name only
pub struct ICustomTabsCallback_Stub(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ICustomTabsCallback_Stub with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ICustomTabsCallback_Stub with fn from_jobject(
  obj,
) {
  ICustomTabsCallback_Stub(obj)
}

///|
pub impl @JniRuntime.JavaObject for ICustomTabsCallback_Stub with fn static_class_name() {
  Some(b"android/support/customtabs/ICustomTabsCallback$Stub")
}

///|
pub impl Eq for ICustomTabsCallback_Stub with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ICustomTabsCallback_Stub with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ICustomTabsCallback_Stub with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ICustomTabsCallback_Stub with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ICustomTabsCallback_Stub with Eq::{equal, not_equal}

///|
pub extend ICustomTabsCallback_Stub with Hash::{hash_combine, hash}

///|
pub extend ICustomTabsCallback_Stub with Show::{output, to_string}

///|
pub impl @debug.Debug for ICustomTabsCallback_Stub with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ICustomTabsCallback_Stub",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ICustomTabsCallback_Stub with @debug.Debug::{to_repr}

///|
pub(open) trait IsICustomTabsCallback_Stub {
  fn as_i_custom_tabs_callback_stub(Self) -> ICustomTabsCallback_Stub
}

///|
pub impl IsICustomTabsCallback_Stub for ICustomTabsCallback_Stub with fn as_i_custom_tabs_callback_stub(
  self,
) {
  self
}

///|
pub extend ICustomTabsCallback_Stub with IsICustomTabsCallback_Stub::{
  as_i_custom_tabs_callback_stub,
}

///|
pub impl IsICustomTabsCallback for ICustomTabsCallback_Stub with fn as_i_custom_tabs_callback(
  self,
) {
  ICustomTabsCallback::from_jobject(self.0)
}

///|
pub extend ICustomTabsCallback_Stub with IsICustomTabsCallback::{
  as_i_custom_tabs_callback,
}
