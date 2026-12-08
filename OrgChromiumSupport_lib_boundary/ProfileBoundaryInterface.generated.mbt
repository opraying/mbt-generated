///|
/// java: org.chromium.support_lib_boundary.ProfileBoundaryInterface
/// shell: name only
pub struct ProfileBoundaryInterface(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ProfileBoundaryInterface with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ProfileBoundaryInterface with fn from_jobject(
  obj,
) {
  ProfileBoundaryInterface(obj)
}

///|
pub impl @JniRuntime.JavaObject for ProfileBoundaryInterface with fn static_class_name() {
  Some(b"org/chromium/support_lib_boundary/ProfileBoundaryInterface")
}

///|
pub impl Eq for ProfileBoundaryInterface with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ProfileBoundaryInterface with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ProfileBoundaryInterface with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ProfileBoundaryInterface with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ProfileBoundaryInterface with Eq::{equal, not_equal}

///|
pub extend ProfileBoundaryInterface with Hash::{hash_combine, hash}

///|
pub extend ProfileBoundaryInterface with Show::{output, to_string}

///|
pub impl @debug.Debug for ProfileBoundaryInterface with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ProfileBoundaryInterface",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ProfileBoundaryInterface with @debug.Debug::{to_repr}

///|
pub(open) trait IsProfileBoundaryInterface {
  fn as_profile_boundary_interface(Self) -> ProfileBoundaryInterface
}

///|
pub impl IsProfileBoundaryInterface for ProfileBoundaryInterface with fn as_profile_boundary_interface(
  self,
) {
  self
}

///|
pub extend ProfileBoundaryInterface with IsProfileBoundaryInterface::{
  as_profile_boundary_interface,
}
