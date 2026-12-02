/// java: androidx.work.impl.utils.NetworkRequestCompat
/// shell: name only
pub struct NetworkRequestCompat(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for NetworkRequestCompat with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for NetworkRequestCompat with from_jobject(obj) {
  NetworkRequestCompat(obj)
}

pub impl @JniRuntime.JavaObject for NetworkRequestCompat with static_class_name() {
  Some(b"androidx/work/impl/utils/NetworkRequestCompat")
}

pub impl Eq for NetworkRequestCompat with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for NetworkRequestCompat with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for NetworkRequestCompat with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend NetworkRequestCompat with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend NetworkRequestCompat with Eq::{equal, not_equal}

pub extend NetworkRequestCompat with Hash::{hash_combine, hash}

pub extend NetworkRequestCompat with Show::{output, to_string}

pub impl @debug.Debug for NetworkRequestCompat with to_repr(self) {
  @debug.Repr::opaque_("NetworkRequestCompat", @debug.Repr::literal(self.0.to_string()))
}

pub extend NetworkRequestCompat with @debug.Debug::{to_repr}

pub(open) trait IsNetworkRequestCompat {
  as_network_request_compat(Self) -> NetworkRequestCompat
}

pub impl IsNetworkRequestCompat for NetworkRequestCompat with as_network_request_compat(self) {
  self
}

pub extend NetworkRequestCompat with IsNetworkRequestCompat::{as_network_request_compat}

