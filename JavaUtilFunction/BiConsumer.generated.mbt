/// java: java.util.function.BiConsumer
/// shell: name only
pub struct BiConsumer[T, U](@JniRuntime.JObject)

pub impl[T, U] @JniRuntime.JavaObject for BiConsumer[T, U] with as_jobject(self) {
  self.0
}

pub impl[T, U] @JniRuntime.JavaObject for BiConsumer[T, U] with from_jobject(obj) {
  BiConsumer(obj)
}

pub impl[T, U] @JniRuntime.JavaObject for BiConsumer[T, U] with static_class_name() {
  Some(b"java/util/function/BiConsumer")
}

pub impl[T, U] Eq for BiConsumer[T, U] with equal(self, other) {
  self.0 == other.0
}

pub impl[T, U] Hash for BiConsumer[T, U] with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl[T, U] Show for BiConsumer[T, U] with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend BiConsumer with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend BiConsumer with Eq::{equal, not_equal}

pub extend BiConsumer with Hash::{hash_combine, hash}

pub extend BiConsumer with Show::{output, to_string}

pub impl[T, U] @debug.Debug for BiConsumer[T, U] with to_repr(self) {
  @debug.Repr::opaque_("BiConsumer", @debug.Repr::literal(self.0.to_string()))
}

pub extend BiConsumer with @debug.Debug::{to_repr}

pub(open) trait IsBiConsumer {
  as_bi_consumer(Self) -> BiConsumer[@JniRuntime.JObject, @JniRuntime.JObject]
}

pub impl[T, U] IsBiConsumer for BiConsumer[T, U] with as_bi_consumer(self) {
  BiConsumer::from_jobject(self.0)
}

pub extend BiConsumer with IsBiConsumer::{as_bi_consumer}

