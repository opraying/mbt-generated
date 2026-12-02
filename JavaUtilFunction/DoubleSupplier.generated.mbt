/// java: java.util.function.DoubleSupplier
/// shell: name only
pub struct DoubleSupplier(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for DoubleSupplier with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for DoubleSupplier with from_jobject(obj) {
  DoubleSupplier(obj)
}

pub impl @JniRuntime.JavaObject for DoubleSupplier with static_class_name() {
  Some(b"java/util/function/DoubleSupplier")
}

pub impl Eq for DoubleSupplier with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for DoubleSupplier with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for DoubleSupplier with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend DoubleSupplier with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend DoubleSupplier with Eq::{equal, not_equal}

pub extend DoubleSupplier with Hash::{hash_combine, hash}

pub extend DoubleSupplier with Show::{output, to_string}

pub impl @debug.Debug for DoubleSupplier with to_repr(self) {
  @debug.Repr::opaque_("DoubleSupplier", @debug.Repr::literal(self.0.to_string()))
}

pub extend DoubleSupplier with @debug.Debug::{to_repr}

pub(open) trait IsDoubleSupplier {
  as_double_supplier(Self) -> DoubleSupplier
}

pub impl IsDoubleSupplier for DoubleSupplier with as_double_supplier(self) {
  self
}

pub extend DoubleSupplier with IsDoubleSupplier::{as_double_supplier}

