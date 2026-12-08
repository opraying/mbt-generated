///|
/// java: java.util.stream.LongStream
/// shell: name only
pub struct LongStream(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LongStream with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LongStream with fn from_jobject(obj) {
  LongStream(obj)
}

///|
pub impl @JniRuntime.JavaObject for LongStream with fn static_class_name() {
  Some(b"java/util/stream/LongStream")
}

///|
pub impl Eq for LongStream with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LongStream with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LongStream with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LongStream with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LongStream with Eq::{equal, not_equal}

///|
pub extend LongStream with Hash::{hash_combine, hash}

///|
pub extend LongStream with Show::{output, to_string}

///|
pub impl @debug.Debug for LongStream with fn to_repr(self) {
  @debug.Repr::opaque_("LongStream", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend LongStream with @debug.Debug::{to_repr}

///|
pub(open) trait IsLongStream {
  fn as_long_stream(Self) -> LongStream
}

///|
pub impl IsLongStream for LongStream with fn as_long_stream(self) {
  self
}

///|
pub extend LongStream with IsLongStream::{as_long_stream}

///|
pub impl IsBaseStream for LongStream with fn as_base_stream(self) {
  BaseStream::from_jobject(self.0)
}

///|
pub extend LongStream with IsBaseStream::{as_base_stream}
