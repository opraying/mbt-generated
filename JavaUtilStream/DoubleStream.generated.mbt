///|
/// java: java.util.stream.DoubleStream
/// shell: name only
pub struct DoubleStream(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DoubleStream with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DoubleStream with fn from_jobject(obj) {
  DoubleStream(obj)
}

///|
pub impl @JniRuntime.JavaObject for DoubleStream with fn static_class_name() {
  Some(b"java/util/stream/DoubleStream")
}

///|
pub impl Eq for DoubleStream with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DoubleStream with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DoubleStream with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DoubleStream with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DoubleStream with Eq::{equal, not_equal}

///|
pub extend DoubleStream with Hash::{hash_combine, hash}

///|
pub extend DoubleStream with Show::{output, to_string}

///|
pub impl @debug.Debug for DoubleStream with fn to_repr(self) {
  @debug.Repr::opaque_("DoubleStream", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend DoubleStream with @debug.Debug::{to_repr}

///|
pub(open) trait IsDoubleStream {
  fn as_double_stream(Self) -> DoubleStream
}

///|
pub impl IsDoubleStream for DoubleStream with fn as_double_stream(self) {
  self
}

///|
pub extend DoubleStream with IsDoubleStream::{as_double_stream}

///|
pub impl IsBaseStream for DoubleStream with fn as_base_stream(self) {
  BaseStream::from_jobject(self.0)
}

///|
pub extend DoubleStream with IsBaseStream::{as_base_stream}
