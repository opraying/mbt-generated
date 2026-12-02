/// java: java.util.stream.IntStream
/// shell: name only
pub struct IntStream(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for IntStream with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for IntStream with from_jobject(obj) {
  IntStream(obj)
}

pub impl @JniRuntime.JavaObject for IntStream with static_class_name() {
  Some(b"java/util/stream/IntStream")
}

pub impl Eq for IntStream with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for IntStream with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for IntStream with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend IntStream with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend IntStream with Eq::{equal, not_equal}

pub extend IntStream with Hash::{hash_combine, hash}

pub extend IntStream with Show::{output, to_string}

pub impl @debug.Debug for IntStream with to_repr(self) {
  @debug.Repr::opaque_("IntStream", @debug.Repr::literal(self.0.to_string()))
}

pub extend IntStream with @debug.Debug::{to_repr}

pub(open) trait IsIntStream {
  as_int_stream(Self) -> IntStream
}

pub impl IsIntStream for IntStream with as_int_stream(self) {
  self
}

pub extend IntStream with IsIntStream::{as_int_stream}

pub impl IsBaseStream for IntStream with as_base_stream(self) {
  BaseStream::from_jobject(self.0)
}

pub extend IntStream with IsBaseStream::{as_base_stream}

