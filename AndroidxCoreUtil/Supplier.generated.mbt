///|
/// java: androidx.core.util.Supplier
/// shell: name only
pub struct Supplier[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for Supplier[T] with fn as_jobject(self) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for Supplier[T] with fn from_jobject(obj) {
  Supplier(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for Supplier[T] with fn static_class_name() {
  Some(b"androidx/core/util/Supplier")
}

///|
pub impl[T] Eq for Supplier[T] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T] Hash for Supplier[T] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for Supplier[T] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Supplier with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Supplier with Eq::{equal, not_equal}

///|
pub extend Supplier with Hash::{hash_combine, hash}

///|
pub extend Supplier with Show::{output, to_string}

///|
pub impl[T] @debug.Debug for Supplier[T] with fn to_repr(self) {
  @debug.Repr::opaque_("Supplier", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Supplier with @debug.Debug::{to_repr}

///|
pub(open) trait IsSupplier {
  fn as_supplier(Self) -> Supplier[@JniRuntime.JObject]
}

///|
pub impl[T] IsSupplier for Supplier[T] with fn as_supplier(self) {
  Supplier::from_jobject(self.0)
}

///|
pub extend Supplier with IsSupplier::{as_supplier}
