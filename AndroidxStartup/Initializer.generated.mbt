///|
/// java: androidx.startup.Initializer
/// shell: name only
pub struct Initializer[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for Initializer[T] with fn as_jobject(self) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for Initializer[T] with fn from_jobject(obj) {
  Initializer(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for Initializer[T] with fn static_class_name() {
  Some(b"androidx/startup/Initializer")
}

///|
pub impl[T] Eq for Initializer[T] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T] Hash for Initializer[T] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for Initializer[T] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Initializer with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Initializer with Eq::{equal, not_equal}

///|
pub extend Initializer with Hash::{hash_combine, hash}

///|
pub extend Initializer with Show::{output, to_string}

///|
pub impl[T] @debug.Debug for Initializer[T] with fn to_repr(self) {
  @debug.Repr::opaque_("Initializer", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Initializer with @debug.Debug::{to_repr}

///|
pub(open) trait IsInitializer {
  fn as_initializer(Self) -> Initializer[@JniRuntime.JObject]
}

///|
pub impl[T] IsInitializer for Initializer[T] with fn as_initializer(self) {
  Initializer::from_jobject(self.0)
}

///|
pub extend Initializer with IsInitializer::{as_initializer}
