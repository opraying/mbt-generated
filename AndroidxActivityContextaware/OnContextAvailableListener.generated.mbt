/// java: androidx.activity.contextaware.OnContextAvailableListener
/// shell: name only
pub struct OnContextAvailableListener(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for OnContextAvailableListener with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for OnContextAvailableListener with from_jobject(obj) {
  OnContextAvailableListener(obj)
}

pub impl @JniRuntime.JavaObject for OnContextAvailableListener with static_class_name() {
  Some(b"androidx/activity/contextaware/OnContextAvailableListener")
}

pub impl Eq for OnContextAvailableListener with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for OnContextAvailableListener with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for OnContextAvailableListener with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend OnContextAvailableListener with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend OnContextAvailableListener with Eq::{equal, not_equal}

pub extend OnContextAvailableListener with Hash::{hash_combine, hash}

pub extend OnContextAvailableListener with Show::{output, to_string}

pub impl @debug.Debug for OnContextAvailableListener with to_repr(self) {
  @debug.Repr::opaque_("OnContextAvailableListener", @debug.Repr::literal(self.0.to_string()))
}

pub extend OnContextAvailableListener with @debug.Debug::{to_repr}

pub(open) trait IsOnContextAvailableListener {
  as_on_context_available_listener(Self) -> OnContextAvailableListener
}

pub impl IsOnContextAvailableListener for OnContextAvailableListener with as_on_context_available_listener(self) {
  self
}

pub extend OnContextAvailableListener with IsOnContextAvailableListener::{as_on_context_available_listener}

