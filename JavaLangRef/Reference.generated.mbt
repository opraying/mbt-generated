///|
/// java: java.lang.ref.Reference
/// shell: name only
pub struct Reference[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for Reference[T] with fn as_jobject(self) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for Reference[T] with fn from_jobject(obj) {
  Reference(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for Reference[T] with fn static_class_name() {
  Some(b"java/lang/ref/Reference")
}

///|
pub impl[T] Eq for Reference[T] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T] Hash for Reference[T] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for Reference[T] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Reference with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Reference with Eq::{equal, not_equal}

///|
pub extend Reference with Hash::{hash_combine, hash}

///|
pub extend Reference with Show::{output, to_string}

///|
pub impl[T] @debug.Debug for Reference[T] with fn to_repr(self) {
  @debug.Repr::opaque_("Reference", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Reference with @debug.Debug::{to_repr}

///|
pub(open) trait IsReference {
  fn as_reference(Self) -> Reference[@JniRuntime.JObject]
}

///|
pub impl[T] IsReference for Reference[T] with fn as_reference(self) {
  Reference::from_jobject(self.0)
}

///|
pub extend Reference with IsReference::{as_reference}
