///|
/// java: org.chromium.support_lib_boundary.DropDataContentProviderBoundaryInterface
/// shell: name only
pub struct DropDataContentProviderBoundaryInterface(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DropDataContentProviderBoundaryInterface with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DropDataContentProviderBoundaryInterface with fn from_jobject(
  obj,
) {
  DropDataContentProviderBoundaryInterface(obj)
}

///|
pub impl @JniRuntime.JavaObject for DropDataContentProviderBoundaryInterface with fn static_class_name() {
  Some(
    b"org/chromium/support_lib_boundary/DropDataContentProviderBoundaryInterface",
  )
}

///|
pub impl Eq for DropDataContentProviderBoundaryInterface with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for DropDataContentProviderBoundaryInterface with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DropDataContentProviderBoundaryInterface with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DropDataContentProviderBoundaryInterface with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DropDataContentProviderBoundaryInterface with Eq::{equal, not_equal}

///|
pub extend DropDataContentProviderBoundaryInterface with Hash::{
  hash_combine,
  hash,
}

///|
pub extend DropDataContentProviderBoundaryInterface with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for DropDataContentProviderBoundaryInterface with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DropDataContentProviderBoundaryInterface",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DropDataContentProviderBoundaryInterface with @debug.Debug::{to_repr}

///|
pub(open) trait IsDropDataContentProviderBoundaryInterface {
  fn as_drop_data_content_provider_boundary_interface(Self) -> DropDataContentProviderBoundaryInterface
}

///|
pub impl IsDropDataContentProviderBoundaryInterface for DropDataContentProviderBoundaryInterface with fn as_drop_data_content_provider_boundary_interface(
  self,
) {
  self
}

///|
pub extend DropDataContentProviderBoundaryInterface with IsDropDataContentProviderBoundaryInterface::{
  as_drop_data_content_provider_boundary_interface,
}
