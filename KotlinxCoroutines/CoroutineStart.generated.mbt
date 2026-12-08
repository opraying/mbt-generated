///|
/// java: kotlinx.coroutines.CoroutineStart
/// shell: name only
pub struct CoroutineStart(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CoroutineStart with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CoroutineStart with fn from_jobject(obj) {
  CoroutineStart(obj)
}

///|
pub impl @JniRuntime.JavaObject for CoroutineStart with fn static_class_name() {
  Some(b"kotlinx/coroutines/CoroutineStart")
}

///|
pub impl Eq for CoroutineStart with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CoroutineStart with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CoroutineStart with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CoroutineStart with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CoroutineStart with Eq::{equal, not_equal}

///|
pub extend CoroutineStart with Hash::{hash_combine, hash}

///|
pub extend CoroutineStart with Show::{output, to_string}

///|
pub impl @debug.Debug for CoroutineStart with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CoroutineStart",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CoroutineStart with @debug.Debug::{to_repr}

///|
pub(open) trait IsCoroutineStart {
  fn as_coroutine_start(Self) -> CoroutineStart
}

///|
pub impl IsCoroutineStart for CoroutineStart with fn as_coroutine_start(self) {
  self
}

///|
pub extend CoroutineStart with IsCoroutineStart::{as_coroutine_start}
