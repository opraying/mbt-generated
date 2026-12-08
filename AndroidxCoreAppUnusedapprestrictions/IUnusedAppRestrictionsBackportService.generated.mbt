///|
/// java: androidx.core.app.unusedapprestrictions.IUnusedAppRestrictionsBackportService
/// shell: name only
pub struct IUnusedAppRestrictionsBackportService(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for IUnusedAppRestrictionsBackportService with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for IUnusedAppRestrictionsBackportService with fn from_jobject(
  obj,
) {
  IUnusedAppRestrictionsBackportService(obj)
}

///|
pub impl @JniRuntime.JavaObject for IUnusedAppRestrictionsBackportService with fn static_class_name() {
  Some(
    b"androidx/core/app/unusedapprestrictions/IUnusedAppRestrictionsBackportService",
  )
}

///|
pub impl Eq for IUnusedAppRestrictionsBackportService with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for IUnusedAppRestrictionsBackportService with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for IUnusedAppRestrictionsBackportService with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend IUnusedAppRestrictionsBackportService with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend IUnusedAppRestrictionsBackportService with Eq::{equal, not_equal}

///|
pub extend IUnusedAppRestrictionsBackportService with Hash::{hash_combine, hash}

///|
pub extend IUnusedAppRestrictionsBackportService with Show::{output, to_string}

///|
pub impl @debug.Debug for IUnusedAppRestrictionsBackportService with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "IUnusedAppRestrictionsBackportService",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend IUnusedAppRestrictionsBackportService with @debug.Debug::{to_repr}

///|
pub(open) trait IsIUnusedAppRestrictionsBackportService {
  fn as_i_unused_app_restrictions_backport_service(Self) -> IUnusedAppRestrictionsBackportService
}

///|
pub impl IsIUnusedAppRestrictionsBackportService for IUnusedAppRestrictionsBackportService with fn as_i_unused_app_restrictions_backport_service(
  self,
) {
  self
}

///|
pub extend IUnusedAppRestrictionsBackportService with IsIUnusedAppRestrictionsBackportService::{
  as_i_unused_app_restrictions_backport_service,
}
