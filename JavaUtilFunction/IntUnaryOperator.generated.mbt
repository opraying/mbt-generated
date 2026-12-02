/// java: java.util.function.IntUnaryOperator
/// shell: name only
pub struct IntUnaryOperator(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for IntUnaryOperator with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for IntUnaryOperator with from_jobject(obj) {
  IntUnaryOperator(obj)
}

pub impl @JniRuntime.JavaObject for IntUnaryOperator with static_class_name() {
  Some(b"java/util/function/IntUnaryOperator")
}

pub impl Eq for IntUnaryOperator with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for IntUnaryOperator with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for IntUnaryOperator with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend IntUnaryOperator with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend IntUnaryOperator with Eq::{equal, not_equal}

pub extend IntUnaryOperator with Hash::{hash_combine, hash}

pub extend IntUnaryOperator with Show::{output, to_string}

pub impl @debug.Debug for IntUnaryOperator with to_repr(self) {
  @debug.Repr::opaque_("IntUnaryOperator", @debug.Repr::literal(self.0.to_string()))
}

pub extend IntUnaryOperator with @debug.Debug::{to_repr}

pub(open) trait IsIntUnaryOperator {
  as_int_unary_operator(Self) -> IntUnaryOperator
}

pub impl IsIntUnaryOperator for IntUnaryOperator with as_int_unary_operator(self) {
  self
}

pub extend IntUnaryOperator with IsIntUnaryOperator::{as_int_unary_operator}

