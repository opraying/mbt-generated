/// java: kotlinx.coroutines.CancellableContinuation
/// shell: name only
pub struct CancellableContinuation[T](@JniRuntime.JObject)

pub impl[T] @JniRuntime.JavaObject for CancellableContinuation[T] with as_jobject(self) {
  self.0
}

pub impl[T] @JniRuntime.JavaObject for CancellableContinuation[T] with from_jobject(obj) {
  CancellableContinuation(obj)
}

pub impl[T] @JniRuntime.JavaObject for CancellableContinuation[T] with static_class_name() {
  Some(b"kotlinx/coroutines/CancellableContinuation")
}

pub impl[T] Eq for CancellableContinuation[T] with equal(self, other) {
  self.0 == other.0
}

pub impl[T] Hash for CancellableContinuation[T] with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl[T] Show for CancellableContinuation[T] with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend CancellableContinuation with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend CancellableContinuation with Eq::{equal, not_equal}

pub extend CancellableContinuation with Hash::{hash_combine, hash}

pub extend CancellableContinuation with Show::{output, to_string}

pub impl[T] @debug.Debug for CancellableContinuation[T] with to_repr(self) {
  @debug.Repr::opaque_("CancellableContinuation", @debug.Repr::literal(self.0.to_string()))
}

pub extend CancellableContinuation with @debug.Debug::{to_repr}

pub(open) trait IsCancellableContinuation {
  as_cancellable_continuation(Self) -> CancellableContinuation[@JniRuntime.JObject]
}

pub impl[T] IsCancellableContinuation for CancellableContinuation[T] with as_cancellable_continuation(self) {
  CancellableContinuation::from_jobject(self.0)
}

pub extend CancellableContinuation with IsCancellableContinuation::{as_cancellable_continuation}

