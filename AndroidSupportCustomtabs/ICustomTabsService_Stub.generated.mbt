///|
/// java: android.support.customtabs.ICustomTabsService$Stub
/// shell: name only
pub struct ICustomTabsService_Stub(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ICustomTabsService_Stub with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ICustomTabsService_Stub with fn from_jobject(
  obj,
) {
  ICustomTabsService_Stub(obj)
}

///|
pub impl @JniRuntime.JavaObject for ICustomTabsService_Stub with fn static_class_name() {
  Some(b"android/support/customtabs/ICustomTabsService$Stub")
}

///|
pub impl Eq for ICustomTabsService_Stub with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ICustomTabsService_Stub with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ICustomTabsService_Stub with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ICustomTabsService_Stub with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ICustomTabsService_Stub with Eq::{equal, not_equal}

///|
pub extend ICustomTabsService_Stub with Hash::{hash_combine, hash}

///|
pub extend ICustomTabsService_Stub with Show::{output, to_string}

///|
pub impl @debug.Debug for ICustomTabsService_Stub with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ICustomTabsService_Stub",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ICustomTabsService_Stub with @debug.Debug::{to_repr}

///|
pub(open) trait IsICustomTabsService_Stub {
  fn as_i_custom_tabs_service_stub(Self) -> ICustomTabsService_Stub
}

///|
pub impl IsICustomTabsService_Stub for ICustomTabsService_Stub with fn as_i_custom_tabs_service_stub(
  self,
) {
  self
}

///|
pub extend ICustomTabsService_Stub with IsICustomTabsService_Stub::{
  as_i_custom_tabs_service_stub,
}

///|
pub impl IsICustomTabsService for ICustomTabsService_Stub with fn as_i_custom_tabs_service(
  self,
) {
  ICustomTabsService::from_jobject(self.0)
}

///|
pub extend ICustomTabsService_Stub with IsICustomTabsService::{
  as_i_custom_tabs_service,
}
