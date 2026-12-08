///|
/// java: kotlin.ranges.ClosedRange
/// shell: name only
pub struct ClosedRange[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for ClosedRange[T] with fn as_jobject(self) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for ClosedRange[T] with fn from_jobject(obj) {
  ClosedRange(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for ClosedRange[T] with fn static_class_name() {
  Some(b"kotlin/ranges/ClosedRange")
}

///|
pub impl[T] Eq for ClosedRange[T] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T] Hash for ClosedRange[T] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for ClosedRange[T] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ClosedRange with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ClosedRange with Eq::{equal, not_equal}

///|
pub extend ClosedRange with Hash::{hash_combine, hash}

///|
pub extend ClosedRange with Show::{output, to_string}

///|
pub impl[T] @debug.Debug for ClosedRange[T] with fn to_repr(self) {
  @debug.Repr::opaque_("ClosedRange", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend ClosedRange with @debug.Debug::{to_repr}

///|
pub(open) trait IsClosedRange {
  fn as_closed_range(Self) -> ClosedRange[@JniRuntime.JObject]
}

///|
pub impl[T] IsClosedRange for ClosedRange[T] with fn as_closed_range(self) {
  ClosedRange::from_jobject(self.0)
}

///|
pub extend ClosedRange with IsClosedRange::{as_closed_range}
