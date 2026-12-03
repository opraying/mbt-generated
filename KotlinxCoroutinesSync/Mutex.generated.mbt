/// java: kotlinx.coroutines.sync.Mutex
/// shell: name only
pub struct Mutex(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for Mutex with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for Mutex with from_jobject(obj) {
  Mutex(obj)
}

pub impl @JniRuntime.JavaObject for Mutex with static_class_name() {
  Some(b"kotlinx/coroutines/sync/Mutex")
}

pub impl Eq for Mutex with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for Mutex with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for Mutex with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend Mutex with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend Mutex with Eq::{equal, not_equal}

pub extend Mutex with Hash::{hash_combine, hash}

pub extend Mutex with Show::{output, to_string}

pub impl @debug.Debug for Mutex with to_repr(self) {
  @debug.Repr::opaque_("Mutex", @debug.Repr::literal(self.0.to_string()))
}

pub extend Mutex with @debug.Debug::{to_repr}

pub(open) trait IsMutex {
  as_mutex(Self) -> Mutex
}

pub impl IsMutex for Mutex with as_mutex(self) {
  self
}

pub extend Mutex with IsMutex::{as_mutex}

