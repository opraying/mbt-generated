///|
/// java: java.util.function.IntConsumer
/// shell: name only
pub struct IntConsumer(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for IntConsumer with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for IntConsumer with fn from_jobject(obj) {
  IntConsumer(obj)
}

///|
pub impl @JniRuntime.JavaObject for IntConsumer with fn static_class_name() {
  Some(b"java/util/function/IntConsumer")
}

///|
pub impl Eq for IntConsumer with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for IntConsumer with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for IntConsumer with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend IntConsumer with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend IntConsumer with Eq::{equal, not_equal}

///|
pub extend IntConsumer with Hash::{hash_combine, hash}

///|
pub extend IntConsumer with Show::{output, to_string}

///|
pub impl @debug.Debug for IntConsumer with fn to_repr(self) {
  @debug.Repr::opaque_("IntConsumer", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend IntConsumer with @debug.Debug::{to_repr}

///|
pub(open) trait IsIntConsumer {
  fn as_int_consumer(Self) -> IntConsumer
}

///|
pub impl IsIntConsumer for IntConsumer with fn as_int_consumer(self) {
  self
}

///|
pub extend IntConsumer with IsIntConsumer::{as_int_consumer}
