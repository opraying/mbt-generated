/// java: java.util.function.IntToLongFunction
/// shell: name only
pub struct IntToLongFunction(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for IntToLongFunction with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for IntToLongFunction with from_jobject(obj) {
  IntToLongFunction(obj)
}

pub impl @JniRuntime.JavaObject for IntToLongFunction with static_class_name() {
  Some(b"java/util/function/IntToLongFunction")
}

pub impl Eq for IntToLongFunction with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for IntToLongFunction with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for IntToLongFunction with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend IntToLongFunction with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend IntToLongFunction with Eq::{equal, not_equal}

pub extend IntToLongFunction with Hash::{hash_combine, hash}

pub extend IntToLongFunction with Show::{output, to_string}

pub impl @debug.Debug for IntToLongFunction with to_repr(self) {
  @debug.Repr::opaque_("IntToLongFunction", @debug.Repr::literal(self.0.to_string()))
}

pub extend IntToLongFunction with @debug.Debug::{to_repr}

pub(open) trait IsIntToLongFunction {
  as_int_to_long_function(Self) -> IntToLongFunction
}

pub impl IsIntToLongFunction for IntToLongFunction with as_int_to_long_function(self) {
  self
}

pub extend IntToLongFunction with IsIntToLongFunction::{as_int_to_long_function}

