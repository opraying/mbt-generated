/// java: org.chromium.support_lib_boundary.IsomorphicObjectBoundaryInterface
/// shell: name only
pub struct IsomorphicObjectBoundaryInterface(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for IsomorphicObjectBoundaryInterface with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for IsomorphicObjectBoundaryInterface with from_jobject(obj) {
  IsomorphicObjectBoundaryInterface(obj)
}

pub impl @JniRuntime.JavaObject for IsomorphicObjectBoundaryInterface with static_class_name() {
  Some(b"org/chromium/support_lib_boundary/IsomorphicObjectBoundaryInterface")
}

pub impl Eq for IsomorphicObjectBoundaryInterface with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for IsomorphicObjectBoundaryInterface with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for IsomorphicObjectBoundaryInterface with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend IsomorphicObjectBoundaryInterface with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend IsomorphicObjectBoundaryInterface with Eq::{equal, not_equal}

pub extend IsomorphicObjectBoundaryInterface with Hash::{hash_combine, hash}

pub extend IsomorphicObjectBoundaryInterface with Show::{output, to_string}

pub impl @debug.Debug for IsomorphicObjectBoundaryInterface with to_repr(self) {
  @debug.Repr::opaque_("IsomorphicObjectBoundaryInterface", @debug.Repr::literal(self.0.to_string()))
}

pub extend IsomorphicObjectBoundaryInterface with @debug.Debug::{to_repr}

pub(open) trait IsIsomorphicObjectBoundaryInterface {
  as_isomorphic_object_boundary_interface(Self) -> IsomorphicObjectBoundaryInterface
}

pub impl IsIsomorphicObjectBoundaryInterface for IsomorphicObjectBoundaryInterface with as_isomorphic_object_boundary_interface(self) {
  self
}

pub extend IsomorphicObjectBoundaryInterface with IsIsomorphicObjectBoundaryInterface::{as_isomorphic_object_boundary_interface}

