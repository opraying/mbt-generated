///|
/// java: java.util.stream.IntStream
/// shell: name only
pub struct IntStream(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for IntStream with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for IntStream with fn from_jobject(obj) {
  IntStream(obj)
}

///|
pub impl @JniRuntime.JavaObject for IntStream with fn static_class_name() {
  Some(b"java/util/stream/IntStream")
}

///|
pub impl Eq for IntStream with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for IntStream with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for IntStream with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend IntStream with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend IntStream with Eq::{equal, not_equal}

///|
pub extend IntStream with Hash::{hash_combine, hash}

///|
pub extend IntStream with Show::{output, to_string}

///|
pub impl @debug.Debug for IntStream with fn to_repr(self) {
  @debug.Repr::opaque_("IntStream", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend IntStream with @debug.Debug::{to_repr}

///|
pub(open) trait IsIntStream {
  fn as_int_stream(Self) -> IntStream
}

///|
pub impl IsIntStream for IntStream with fn as_int_stream(self) {
  self
}

///|
pub extend IntStream with IsIntStream::{as_int_stream}

///|
pub impl IsBaseStream for IntStream with fn as_base_stream(self) {
  BaseStream::from_jobject(self.0)
}

///|
pub extend IntStream with IsBaseStream::{as_base_stream}
