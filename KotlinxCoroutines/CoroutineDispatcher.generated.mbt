/// java: kotlinx.coroutines.CoroutineDispatcher
/// shell: name only
pub struct CoroutineDispatcher(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for CoroutineDispatcher with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for CoroutineDispatcher with from_jobject(obj) {
  CoroutineDispatcher(obj)
}

pub impl @JniRuntime.JavaObject for CoroutineDispatcher with static_class_name() {
  Some(b"kotlinx/coroutines/CoroutineDispatcher")
}

pub impl Eq for CoroutineDispatcher with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for CoroutineDispatcher with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for CoroutineDispatcher with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend CoroutineDispatcher with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend CoroutineDispatcher with Eq::{equal, not_equal}

pub extend CoroutineDispatcher with Hash::{hash_combine, hash}

pub extend CoroutineDispatcher with Show::{output, to_string}

pub impl @debug.Debug for CoroutineDispatcher with to_repr(self) {
  @debug.Repr::opaque_("CoroutineDispatcher", @debug.Repr::literal(self.0.to_string()))
}

pub extend CoroutineDispatcher with @debug.Debug::{to_repr}

pub(open) trait IsCoroutineDispatcher {
  as_coroutine_dispatcher(Self) -> CoroutineDispatcher
}

pub impl IsCoroutineDispatcher for CoroutineDispatcher with as_coroutine_dispatcher(self) {
  self
}

pub extend CoroutineDispatcher with IsCoroutineDispatcher::{as_coroutine_dispatcher}

