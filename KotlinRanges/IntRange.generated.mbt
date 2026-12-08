///|
/// java: kotlin.ranges.IntRange
/// shell: name only
pub struct IntRange(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for IntRange with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for IntRange with fn from_jobject(obj) {
  IntRange(obj)
}

///|
pub impl @JniRuntime.JavaObject for IntRange with fn static_class_name() {
  Some(b"kotlin/ranges/IntRange")
}

///|
pub impl Eq for IntRange with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for IntRange with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for IntRange with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend IntRange with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend IntRange with Eq::{equal, not_equal}

///|
pub extend IntRange with Hash::{hash_combine, hash}

///|
pub extend IntRange with Show::{output, to_string}

///|
pub impl @debug.Debug for IntRange with fn to_repr(self) {
  @debug.Repr::opaque_("IntRange", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend IntRange with @debug.Debug::{to_repr}

///|
pub(open) trait IsIntRange {
  fn as_int_range(Self) -> IntRange
}

///|
pub impl IsIntRange for IntRange with fn as_int_range(self) {
  self
}

///|
pub extend IntRange with IsIntRange::{as_int_range}

///|
pub impl IsClosedRange for IntRange with fn as_closed_range(self) {
  ClosedRange::from_jobject(self.0)
}

///|
pub extend IntRange with IsClosedRange::{as_closed_range}

///|
pub impl IsIntProgression for IntRange with fn as_int_progression(self) {
  IntProgression::from_jobject(self.0)
}

///|
pub extend IntRange with IsIntProgression::{as_int_progression}

///|
pub impl IsOpenEndRange for IntRange with fn as_open_end_range(self) {
  OpenEndRange::from_jobject(self.0)
}

///|
pub extend IntRange with IsOpenEndRange::{as_open_end_range}
