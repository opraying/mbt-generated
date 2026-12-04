/// java: android.location.provider.ProviderProperties
/// shell: name only
pub struct ProviderProperties(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for ProviderProperties with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for ProviderProperties with from_jobject(obj) {
  ProviderProperties(obj)
}

pub impl @JniRuntime.JavaObject for ProviderProperties with static_class_name() {
  Some(b"android/location/provider/ProviderProperties")
}

pub impl Eq for ProviderProperties with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for ProviderProperties with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for ProviderProperties with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend ProviderProperties with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend ProviderProperties with Eq::{equal, not_equal}

pub extend ProviderProperties with Hash::{hash_combine, hash}

pub extend ProviderProperties with Show::{output, to_string}

pub impl @debug.Debug for ProviderProperties with to_repr(self) {
  @debug.Repr::opaque_("ProviderProperties", @debug.Repr::literal(self.0.to_string()))
}

pub extend ProviderProperties with @debug.Debug::{to_repr}

pub(open) trait IsProviderProperties {
  as_provider_properties(Self) -> ProviderProperties
}

pub impl IsProviderProperties for ProviderProperties with as_provider_properties(self) {
  self
}

pub extend ProviderProperties with IsProviderProperties::{as_provider_properties}

