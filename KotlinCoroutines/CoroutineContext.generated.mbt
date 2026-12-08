///|
/// java: kotlin.coroutines.CoroutineContext
/// shell: name only
pub struct CoroutineContext(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CoroutineContext with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CoroutineContext with fn from_jobject(obj) {
  CoroutineContext(obj)
}

///|
pub impl @JniRuntime.JavaObject for CoroutineContext with fn static_class_name() {
  Some(b"kotlin/coroutines/CoroutineContext")
}

///|
pub impl Eq for CoroutineContext with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CoroutineContext with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CoroutineContext with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CoroutineContext with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CoroutineContext with Eq::{equal, not_equal}

///|
pub extend CoroutineContext with Hash::{hash_combine, hash}

///|
pub extend CoroutineContext with Show::{output, to_string}

///|
pub impl @debug.Debug for CoroutineContext with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CoroutineContext",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CoroutineContext with @debug.Debug::{to_repr}

///|
pub(open) trait IsCoroutineContext {
  fn as_coroutine_context(Self) -> CoroutineContext
}

///|
pub impl IsCoroutineContext for CoroutineContext with fn as_coroutine_context(
  self,
) {
  self
}

///|
pub extend CoroutineContext with IsCoroutineContext::{as_coroutine_context}
