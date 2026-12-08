///|
/// java: org.chromium.support_lib_boundary.FeatureFlagHolderBoundaryInterface
/// shell: name only
pub struct FeatureFlagHolderBoundaryInterface(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FeatureFlagHolderBoundaryInterface with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FeatureFlagHolderBoundaryInterface with fn from_jobject(
  obj,
) {
  FeatureFlagHolderBoundaryInterface(obj)
}

///|
pub impl @JniRuntime.JavaObject for FeatureFlagHolderBoundaryInterface with fn static_class_name() {
  Some(b"org/chromium/support_lib_boundary/FeatureFlagHolderBoundaryInterface")
}

///|
pub impl Eq for FeatureFlagHolderBoundaryInterface with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FeatureFlagHolderBoundaryInterface with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FeatureFlagHolderBoundaryInterface with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FeatureFlagHolderBoundaryInterface with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FeatureFlagHolderBoundaryInterface with Eq::{equal, not_equal}

///|
pub extend FeatureFlagHolderBoundaryInterface with Hash::{hash_combine, hash}

///|
pub extend FeatureFlagHolderBoundaryInterface with Show::{output, to_string}

///|
pub impl @debug.Debug for FeatureFlagHolderBoundaryInterface with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "FeatureFlagHolderBoundaryInterface",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend FeatureFlagHolderBoundaryInterface with @debug.Debug::{to_repr}

///|
pub(open) trait IsFeatureFlagHolderBoundaryInterface {
  fn as_feature_flag_holder_boundary_interface(Self) -> FeatureFlagHolderBoundaryInterface
}

///|
pub impl IsFeatureFlagHolderBoundaryInterface for FeatureFlagHolderBoundaryInterface with fn as_feature_flag_holder_boundary_interface(
  self,
) {
  self
}

///|
pub extend FeatureFlagHolderBoundaryInterface with IsFeatureFlagHolderBoundaryInterface::{
  as_feature_flag_holder_boundary_interface,
}
