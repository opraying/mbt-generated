///|
/// java: kotlinx.coroutines.CoroutineScope
/// shell: name only
pub struct CoroutineScope(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CoroutineScope with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CoroutineScope with fn from_jobject(obj) {
  CoroutineScope(obj)
}

///|
pub impl @JniRuntime.JavaObject for CoroutineScope with fn static_class_name() {
  Some(b"kotlinx/coroutines/CoroutineScope")
}

///|
pub impl Eq for CoroutineScope with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CoroutineScope with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CoroutineScope with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CoroutineScope with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CoroutineScope with Eq::{equal, not_equal}

///|
pub extend CoroutineScope with Hash::{hash_combine, hash}

///|
pub extend CoroutineScope with Show::{output, to_string}

///|
pub impl @debug.Debug for CoroutineScope with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CoroutineScope",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CoroutineScope with @debug.Debug::{to_repr}

///|
pub(open) trait IsCoroutineScope {
  fn as_coroutine_scope(Self) -> CoroutineScope
}

///|
pub impl IsCoroutineScope for CoroutineScope with fn as_coroutine_scope(self) {
  self
}

///|
pub extend CoroutineScope with IsCoroutineScope::{as_coroutine_scope}
