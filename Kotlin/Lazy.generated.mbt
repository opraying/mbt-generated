///|
/// java: kotlin.Lazy
/// shell: name only
pub struct Lazy[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for Lazy[T] with fn as_jobject(self) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for Lazy[T] with fn from_jobject(obj) {
  Lazy(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for Lazy[T] with fn static_class_name() {
  Some(b"kotlin/Lazy")
}

///|
pub impl[T] Eq for Lazy[T] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T] Hash for Lazy[T] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for Lazy[T] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Lazy with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Lazy with Eq::{equal, not_equal}

///|
pub extend Lazy with Hash::{hash_combine, hash}

///|
pub extend Lazy with Show::{output, to_string}

///|
pub impl[T] @debug.Debug for Lazy[T] with fn to_repr(self) {
  @debug.Repr::opaque_("Lazy", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Lazy with @debug.Debug::{to_repr}

///|
pub(open) trait IsLazy {
  fn as_lazy(Self) -> Lazy[@JniRuntime.JObject]
}

///|
pub impl[T] IsLazy for Lazy[T] with fn as_lazy(self) {
  Lazy::from_jobject(self.0)
}

///|
pub extend Lazy with IsLazy::{as_lazy}
