///|
/// java: androidx.core.app.unusedapprestrictions.IUnusedAppRestrictionsBackportCallback
/// shell: name only
pub struct IUnusedAppRestrictionsBackportCallback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for IUnusedAppRestrictionsBackportCallback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for IUnusedAppRestrictionsBackportCallback with fn from_jobject(
  obj,
) {
  IUnusedAppRestrictionsBackportCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for IUnusedAppRestrictionsBackportCallback with fn static_class_name() {
  Some(
    b"androidx/core/app/unusedapprestrictions/IUnusedAppRestrictionsBackportCallback",
  )
}

///|
pub impl Eq for IUnusedAppRestrictionsBackportCallback with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for IUnusedAppRestrictionsBackportCallback with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for IUnusedAppRestrictionsBackportCallback with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend IUnusedAppRestrictionsBackportCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend IUnusedAppRestrictionsBackportCallback with Eq::{equal, not_equal}

///|
pub extend IUnusedAppRestrictionsBackportCallback with Hash::{
  hash_combine,
  hash,
}

///|
pub extend IUnusedAppRestrictionsBackportCallback with Show::{output, to_string}

///|
pub impl @debug.Debug for IUnusedAppRestrictionsBackportCallback with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "IUnusedAppRestrictionsBackportCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend IUnusedAppRestrictionsBackportCallback with @debug.Debug::{to_repr}

///|
pub(open) trait IsIUnusedAppRestrictionsBackportCallback {
  fn as_i_unused_app_restrictions_backport_callback(Self) -> IUnusedAppRestrictionsBackportCallback
}

///|
pub impl IsIUnusedAppRestrictionsBackportCallback for IUnusedAppRestrictionsBackportCallback with fn as_i_unused_app_restrictions_backport_callback(
  self,
) {
  self
}

///|
pub extend IUnusedAppRestrictionsBackportCallback with IsIUnusedAppRestrictionsBackportCallback::{
  as_i_unused_app_restrictions_backport_callback,
}
