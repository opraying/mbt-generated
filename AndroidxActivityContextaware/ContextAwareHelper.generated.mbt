/// java: androidx.activity.contextaware.ContextAwareHelper
/// shell: name only
pub struct ContextAwareHelper(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for ContextAwareHelper with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for ContextAwareHelper with from_jobject(obj) {
  ContextAwareHelper(obj)
}

pub impl @JniRuntime.JavaObject for ContextAwareHelper with static_class_name() {
  Some(b"androidx/activity/contextaware/ContextAwareHelper")
}

pub impl Eq for ContextAwareHelper with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for ContextAwareHelper with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for ContextAwareHelper with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend ContextAwareHelper with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend ContextAwareHelper with Eq::{equal, not_equal}

pub extend ContextAwareHelper with Hash::{hash_combine, hash}

pub extend ContextAwareHelper with Show::{output, to_string}

pub impl @debug.Debug for ContextAwareHelper with to_repr(self) {
  @debug.Repr::opaque_("ContextAwareHelper", @debug.Repr::literal(self.0.to_string()))
}

pub extend ContextAwareHelper with @debug.Debug::{to_repr}

pub(open) trait IsContextAwareHelper {
  as_context_aware_helper(Self) -> ContextAwareHelper
}

pub impl IsContextAwareHelper for ContextAwareHelper with as_context_aware_helper(self) {
  self
}

pub extend ContextAwareHelper with IsContextAwareHelper::{as_context_aware_helper}

