/// java: java.util.function.LongBinaryOperator
/// shell: name only
pub struct LongBinaryOperator(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for LongBinaryOperator with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for LongBinaryOperator with from_jobject(obj) {
  LongBinaryOperator(obj)
}

pub impl @JniRuntime.JavaObject for LongBinaryOperator with static_class_name() {
  Some(b"java/util/function/LongBinaryOperator")
}

pub impl Eq for LongBinaryOperator with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for LongBinaryOperator with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for LongBinaryOperator with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend LongBinaryOperator with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend LongBinaryOperator with Eq::{equal, not_equal}

pub extend LongBinaryOperator with Hash::{hash_combine, hash}

pub extend LongBinaryOperator with Show::{output, to_string}

pub impl @debug.Debug for LongBinaryOperator with to_repr(self) {
  @debug.Repr::opaque_("LongBinaryOperator", @debug.Repr::literal(self.0.to_string()))
}

pub extend LongBinaryOperator with @debug.Debug::{to_repr}

pub(open) trait IsLongBinaryOperator {
  as_long_binary_operator(Self) -> LongBinaryOperator
}

pub impl IsLongBinaryOperator for LongBinaryOperator with as_long_binary_operator(self) {
  self
}

pub extend LongBinaryOperator with IsLongBinaryOperator::{as_long_binary_operator}

