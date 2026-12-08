///|
/// java: android.icu.util.Measure
/// shell: name only
pub struct Measure(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Measure with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Measure with fn from_jobject(obj) {
  Measure(obj)
}

///|
pub impl @JniRuntime.JavaObject for Measure with fn static_class_name() {
  Some(b"android/icu/util/Measure")
}

///|
pub impl Eq for Measure with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Measure with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Measure with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Measure with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Measure with Eq::{equal, not_equal}

///|
pub extend Measure with Hash::{hash_combine, hash}

///|
pub extend Measure with Show::{output, to_string}

///|
pub impl @debug.Debug for Measure with fn to_repr(self) {
  @debug.Repr::opaque_("Measure", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Measure with @debug.Debug::{to_repr}

///|
pub(open) trait IsMeasure {
  fn as_measure(Self) -> Measure
}

///|
pub impl IsMeasure for Measure with fn as_measure(self) {
  self
}

///|
pub extend Measure with IsMeasure::{as_measure}
