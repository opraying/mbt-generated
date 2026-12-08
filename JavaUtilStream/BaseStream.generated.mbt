///|
/// java: java.util.stream.BaseStream
/// shell: name only
pub struct BaseStream[T, S](@JniRuntime.JObject)

///|
pub impl[T, S] @JniRuntime.JavaObject for BaseStream[T, S] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[T, S] @JniRuntime.JavaObject for BaseStream[T, S] with fn from_jobject(
  obj,
) {
  BaseStream(obj)
}

///|
pub impl[T, S] @JniRuntime.JavaObject for BaseStream[T, S] with fn static_class_name() {
  Some(b"java/util/stream/BaseStream")
}

///|
pub impl[T, S] Eq for BaseStream[T, S] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T, S] Hash for BaseStream[T, S] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T, S] Show for BaseStream[T, S] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BaseStream with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BaseStream with Eq::{equal, not_equal}

///|
pub extend BaseStream with Hash::{hash_combine, hash}

///|
pub extend BaseStream with Show::{output, to_string}

///|
pub impl[T, S] @debug.Debug for BaseStream[T, S] with fn to_repr(self) {
  @debug.Repr::opaque_("BaseStream", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend BaseStream with @debug.Debug::{to_repr}

///|
pub(open) trait IsBaseStream {
  fn as_base_stream(Self) -> BaseStream[
    @JniRuntime.JObject,
    @JniRuntime.JObject,
  ]
}

///|
pub impl[T, S] IsBaseStream for BaseStream[T, S] with fn as_base_stream(self) {
  BaseStream::from_jobject(self.0)
}

///|
pub extend BaseStream with IsBaseStream::{as_base_stream}
