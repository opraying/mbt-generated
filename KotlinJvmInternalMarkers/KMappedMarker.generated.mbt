/// java: kotlin.jvm.internal.markers.KMappedMarker
/// shell: name only
pub struct KMappedMarker(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for KMappedMarker with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for KMappedMarker with from_jobject(obj) {
  KMappedMarker(obj)
}

pub impl @JniRuntime.JavaObject for KMappedMarker with static_class_name() {
  Some(b"kotlin/jvm/internal/markers/KMappedMarker")
}

pub impl Eq for KMappedMarker with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for KMappedMarker with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for KMappedMarker with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend KMappedMarker with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend KMappedMarker with Eq::{equal, not_equal}

pub extend KMappedMarker with Hash::{hash_combine, hash}

pub extend KMappedMarker with Show::{output, to_string}

pub impl @debug.Debug for KMappedMarker with to_repr(self) {
  @debug.Repr::opaque_("KMappedMarker", @debug.Repr::literal(self.0.to_string()))
}

pub extend KMappedMarker with @debug.Debug::{to_repr}

pub(open) trait IsKMappedMarker {
  as_k_mapped_marker(Self) -> KMappedMarker
}

pub impl IsKMappedMarker for KMappedMarker with as_k_mapped_marker(self) {
  self
}

pub extend KMappedMarker with IsKMappedMarker::{as_k_mapped_marker}

