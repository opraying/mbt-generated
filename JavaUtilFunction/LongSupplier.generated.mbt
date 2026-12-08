///|
/// java: java.util.function.LongSupplier
/// shell: name only
pub struct LongSupplier(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LongSupplier with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LongSupplier with fn from_jobject(obj) {
  LongSupplier(obj)
}

///|
pub impl @JniRuntime.JavaObject for LongSupplier with fn static_class_name() {
  Some(b"java/util/function/LongSupplier")
}

///|
pub impl Eq for LongSupplier with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LongSupplier with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LongSupplier with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LongSupplier with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LongSupplier with Eq::{equal, not_equal}

///|
pub extend LongSupplier with Hash::{hash_combine, hash}

///|
pub extend LongSupplier with Show::{output, to_string}

///|
pub impl @debug.Debug for LongSupplier with fn to_repr(self) {
  @debug.Repr::opaque_("LongSupplier", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend LongSupplier with @debug.Debug::{to_repr}

///|
pub(open) trait IsLongSupplier {
  fn as_long_supplier(Self) -> LongSupplier
}

///|
pub impl IsLongSupplier for LongSupplier with fn as_long_supplier(self) {
  self
}

///|
pub extend LongSupplier with IsLongSupplier::{as_long_supplier}
