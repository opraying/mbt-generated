///|
/// java: androidx.core.app.unusedapprestrictions.IUnusedAppRestrictionsBackportService$Stub
/// shell: name only
pub struct IUnusedAppRestrictionsBackportService_Stub(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for IUnusedAppRestrictionsBackportService_Stub with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for IUnusedAppRestrictionsBackportService_Stub with fn from_jobject(
  obj,
) {
  IUnusedAppRestrictionsBackportService_Stub(obj)
}

///|
pub impl @JniRuntime.JavaObject for IUnusedAppRestrictionsBackportService_Stub with fn static_class_name() {
  Some(
    b"androidx/core/app/unusedapprestrictions/IUnusedAppRestrictionsBackportService$Stub",
  )
}

///|
pub impl Eq for IUnusedAppRestrictionsBackportService_Stub with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for IUnusedAppRestrictionsBackportService_Stub with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for IUnusedAppRestrictionsBackportService_Stub with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend IUnusedAppRestrictionsBackportService_Stub with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend IUnusedAppRestrictionsBackportService_Stub with Eq::{
  equal,
  not_equal,
}

///|
pub extend IUnusedAppRestrictionsBackportService_Stub with Hash::{
  hash_combine,
  hash,
}

///|
pub extend IUnusedAppRestrictionsBackportService_Stub with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for IUnusedAppRestrictionsBackportService_Stub with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "IUnusedAppRestrictionsBackportService_Stub",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend IUnusedAppRestrictionsBackportService_Stub with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsIUnusedAppRestrictionsBackportService_Stub {
  fn as_i_unused_app_restrictions_backport_service_stub(Self) -> IUnusedAppRestrictionsBackportService_Stub
}

///|
pub impl IsIUnusedAppRestrictionsBackportService_Stub for IUnusedAppRestrictionsBackportService_Stub with fn as_i_unused_app_restrictions_backport_service_stub(
  self,
) {
  self
}

///|
pub extend IUnusedAppRestrictionsBackportService_Stub with IsIUnusedAppRestrictionsBackportService_Stub::{
  as_i_unused_app_restrictions_backport_service_stub,
}

///|
pub impl IsIUnusedAppRestrictionsBackportService for IUnusedAppRestrictionsBackportService_Stub with fn as_i_unused_app_restrictions_backport_service(
  self,
) {
  IUnusedAppRestrictionsBackportService::from_jobject(self.0)
}

///|
pub extend IUnusedAppRestrictionsBackportService_Stub with IsIUnusedAppRestrictionsBackportService::{
  as_i_unused_app_restrictions_backport_service,
}
