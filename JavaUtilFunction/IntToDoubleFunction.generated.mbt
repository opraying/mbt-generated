///|
/// java: java.util.function.IntToDoubleFunction
/// shell: name only
pub struct IntToDoubleFunction(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for IntToDoubleFunction with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for IntToDoubleFunction with fn from_jobject(
  obj,
) {
  IntToDoubleFunction(obj)
}

///|
pub impl @JniRuntime.JavaObject for IntToDoubleFunction with fn static_class_name() {
  Some(b"java/util/function/IntToDoubleFunction")
}

///|
pub impl Eq for IntToDoubleFunction with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for IntToDoubleFunction with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for IntToDoubleFunction with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend IntToDoubleFunction with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend IntToDoubleFunction with Eq::{equal, not_equal}

///|
pub extend IntToDoubleFunction with Hash::{hash_combine, hash}

///|
pub extend IntToDoubleFunction with Show::{output, to_string}

///|
pub impl @debug.Debug for IntToDoubleFunction with fn to_repr(self) {
  @debug.Repr::opaque_(
    "IntToDoubleFunction",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend IntToDoubleFunction with @debug.Debug::{to_repr}

///|
pub(open) trait IsIntToDoubleFunction {
  fn as_int_to_double_function(Self) -> IntToDoubleFunction
}

///|
pub impl IsIntToDoubleFunction for IntToDoubleFunction with fn as_int_to_double_function(
  self,
) {
  self
}

///|
pub extend IntToDoubleFunction with IsIntToDoubleFunction::{
  as_int_to_double_function,
}
