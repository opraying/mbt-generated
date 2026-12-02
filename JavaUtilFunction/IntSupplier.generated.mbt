/// java: java.util.function.IntSupplier
/// shell: name only
pub struct IntSupplier(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for IntSupplier with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for IntSupplier with from_jobject(obj) {
  IntSupplier(obj)
}

pub impl @JniRuntime.JavaObject for IntSupplier with static_class_name() {
  Some(b"java/util/function/IntSupplier")
}

pub impl Eq for IntSupplier with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for IntSupplier with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for IntSupplier with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend IntSupplier with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend IntSupplier with Eq::{equal, not_equal}

pub extend IntSupplier with Hash::{hash_combine, hash}

pub extend IntSupplier with Show::{output, to_string}

pub impl @debug.Debug for IntSupplier with to_repr(self) {
  @debug.Repr::opaque_("IntSupplier", @debug.Repr::literal(self.0.to_string()))
}

pub extend IntSupplier with @debug.Debug::{to_repr}

pub(open) trait IsIntSupplier {
  as_int_supplier(Self) -> IntSupplier
}

pub impl IsIntSupplier for IntSupplier with as_int_supplier(self) {
  self
}

pub extend IntSupplier with IsIntSupplier::{as_int_supplier}

