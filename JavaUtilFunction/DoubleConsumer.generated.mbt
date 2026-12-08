///|
/// java: java.util.function.DoubleConsumer
/// shell: name only
pub struct DoubleConsumer(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DoubleConsumer with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DoubleConsumer with fn from_jobject(obj) {
  DoubleConsumer(obj)
}

///|
pub impl @JniRuntime.JavaObject for DoubleConsumer with fn static_class_name() {
  Some(b"java/util/function/DoubleConsumer")
}

///|
pub impl Eq for DoubleConsumer with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DoubleConsumer with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DoubleConsumer with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DoubleConsumer with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DoubleConsumer with Eq::{equal, not_equal}

///|
pub extend DoubleConsumer with Hash::{hash_combine, hash}

///|
pub extend DoubleConsumer with Show::{output, to_string}

///|
pub impl @debug.Debug for DoubleConsumer with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DoubleConsumer",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DoubleConsumer with @debug.Debug::{to_repr}

///|
pub(open) trait IsDoubleConsumer {
  fn as_double_consumer(Self) -> DoubleConsumer
}

///|
pub impl IsDoubleConsumer for DoubleConsumer with fn as_double_consumer(self) {
  self
}

///|
pub extend DoubleConsumer with IsDoubleConsumer::{as_double_consumer}
