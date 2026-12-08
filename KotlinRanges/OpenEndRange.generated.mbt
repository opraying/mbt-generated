///|
/// java: kotlin.ranges.OpenEndRange
/// shell: name only
pub struct OpenEndRange[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for OpenEndRange[T] with fn as_jobject(self) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for OpenEndRange[T] with fn from_jobject(obj) {
  OpenEndRange(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for OpenEndRange[T] with fn static_class_name() {
  Some(b"kotlin/ranges/OpenEndRange")
}

///|
pub impl[T] Eq for OpenEndRange[T] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T] Hash for OpenEndRange[T] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for OpenEndRange[T] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend OpenEndRange with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend OpenEndRange with Eq::{equal, not_equal}

///|
pub extend OpenEndRange with Hash::{hash_combine, hash}

///|
pub extend OpenEndRange with Show::{output, to_string}

///|
pub impl[T] @debug.Debug for OpenEndRange[T] with fn to_repr(self) {
  @debug.Repr::opaque_("OpenEndRange", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend OpenEndRange with @debug.Debug::{to_repr}

///|
pub(open) trait IsOpenEndRange {
  fn as_open_end_range(Self) -> OpenEndRange[@JniRuntime.JObject]
}

///|
pub impl[T] IsOpenEndRange for OpenEndRange[T] with fn as_open_end_range(self) {
  OpenEndRange::from_jobject(self.0)
}

///|
pub extend OpenEndRange with IsOpenEndRange::{as_open_end_range}
