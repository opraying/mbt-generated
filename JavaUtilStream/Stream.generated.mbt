/// java: java.util.stream.Stream
/// shell: name only
pub struct Stream[T](@JniRuntime.JObject)

pub impl[T] @JniRuntime.JavaObject for Stream[T] with as_jobject(self) {
  self.0
}

pub impl[T] @JniRuntime.JavaObject for Stream[T] with from_jobject(obj) {
  Stream(obj)
}

pub impl[T] @JniRuntime.JavaObject for Stream[T] with static_class_name() {
  Some(b"java/util/stream/Stream")
}

pub impl[T] Eq for Stream[T] with equal(self, other) {
  self.0 == other.0
}

pub impl[T] Hash for Stream[T] with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl[T] Show for Stream[T] with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend Stream with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend Stream with Eq::{equal, not_equal}

pub extend Stream with Hash::{hash_combine, hash}

pub extend Stream with Show::{output, to_string}

pub impl[T] @debug.Debug for Stream[T] with to_repr(self) {
  @debug.Repr::opaque_("Stream", @debug.Repr::literal(self.0.to_string()))
}

pub extend Stream with @debug.Debug::{to_repr}

pub(open) trait IsStream {
  as_stream(Self) -> Stream[@JniRuntime.JObject]
}

pub impl[T] IsStream for Stream[T] with as_stream(self) {
  Stream::from_jobject(self.0)
}

pub extend Stream with IsStream::{as_stream}

pub impl[T] IsBaseStream for Stream[T] with as_base_stream(self) {
  BaseStream::from_jobject(self.0)
}

pub extend Stream with IsBaseStream::{as_base_stream}

