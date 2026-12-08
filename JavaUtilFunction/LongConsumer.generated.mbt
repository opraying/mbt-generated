///|
/// java: java.util.function.LongConsumer
/// shell: name only
pub struct LongConsumer(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LongConsumer with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LongConsumer with fn from_jobject(obj) {
  LongConsumer(obj)
}

///|
pub impl @JniRuntime.JavaObject for LongConsumer with fn static_class_name() {
  Some(b"java/util/function/LongConsumer")
}

///|
pub impl Eq for LongConsumer with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LongConsumer with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LongConsumer with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LongConsumer with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LongConsumer with Eq::{equal, not_equal}

///|
pub extend LongConsumer with Hash::{hash_combine, hash}

///|
pub extend LongConsumer with Show::{output, to_string}

///|
pub impl @debug.Debug for LongConsumer with fn to_repr(self) {
  @debug.Repr::opaque_("LongConsumer", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend LongConsumer with @debug.Debug::{to_repr}

///|
pub(open) trait IsLongConsumer {
  fn as_long_consumer(Self) -> LongConsumer
}

///|
pub impl IsLongConsumer for LongConsumer with fn as_long_consumer(self) {
  self
}

///|
pub extend LongConsumer with IsLongConsumer::{as_long_consumer}
