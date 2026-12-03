/// java: kotlinx.coroutines.CompletableDeferred
/// shell: name only
pub struct CompletableDeferred[T](@JniRuntime.JObject)

pub impl[T] @JniRuntime.JavaObject for CompletableDeferred[T] with as_jobject(self) {
  self.0
}

pub impl[T] @JniRuntime.JavaObject for CompletableDeferred[T] with from_jobject(obj) {
  CompletableDeferred(obj)
}

pub impl[T] @JniRuntime.JavaObject for CompletableDeferred[T] with static_class_name() {
  Some(b"kotlinx/coroutines/CompletableDeferred")
}

pub impl[T] Eq for CompletableDeferred[T] with equal(self, other) {
  self.0 == other.0
}

pub impl[T] Hash for CompletableDeferred[T] with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl[T] Show for CompletableDeferred[T] with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend CompletableDeferred with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend CompletableDeferred with Eq::{equal, not_equal}

pub extend CompletableDeferred with Hash::{hash_combine, hash}

pub extend CompletableDeferred with Show::{output, to_string}

pub impl[T] @debug.Debug for CompletableDeferred[T] with to_repr(self) {
  @debug.Repr::opaque_("CompletableDeferred", @debug.Repr::literal(self.0.to_string()))
}

pub extend CompletableDeferred with @debug.Debug::{to_repr}

pub(open) trait IsCompletableDeferred {
  as_completable_deferred(Self) -> CompletableDeferred[@JniRuntime.JObject]
}

pub impl[T] IsCompletableDeferred for CompletableDeferred[T] with as_completable_deferred(self) {
  CompletableDeferred::from_jobject(self.0)
}

pub extend CompletableDeferred with IsCompletableDeferred::{as_completable_deferred}

pub impl[T] IsDeferred for CompletableDeferred[T] with as_deferred(self) {
  Deferred::from_jobject(self.0)
}

pub extend CompletableDeferred with IsDeferred::{as_deferred}

pub impl[T] IsJob for CompletableDeferred[T] with as_job(self) {
  Job::from_jobject(self.0)
}

pub extend CompletableDeferred with IsJob::{as_job}

