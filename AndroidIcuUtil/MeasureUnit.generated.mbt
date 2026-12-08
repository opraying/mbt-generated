///|
/// java: android.icu.util.MeasureUnit
/// shell: name only
pub struct MeasureUnit(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MeasureUnit with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MeasureUnit with fn from_jobject(obj) {
  MeasureUnit(obj)
}

///|
pub impl @JniRuntime.JavaObject for MeasureUnit with fn static_class_name() {
  Some(b"android/icu/util/MeasureUnit")
}

///|
pub impl Eq for MeasureUnit with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MeasureUnit with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MeasureUnit with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MeasureUnit with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MeasureUnit with Eq::{equal, not_equal}

///|
pub extend MeasureUnit with Hash::{hash_combine, hash}

///|
pub extend MeasureUnit with Show::{output, to_string}

///|
pub impl @debug.Debug for MeasureUnit with fn to_repr(self) {
  @debug.Repr::opaque_("MeasureUnit", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend MeasureUnit with @debug.Debug::{to_repr}

///|
pub(open) trait IsMeasureUnit {
  fn as_measure_unit(Self) -> MeasureUnit
}

///|
pub impl IsMeasureUnit for MeasureUnit with fn as_measure_unit(self) {
  self
}

///|
pub extend MeasureUnit with IsMeasureUnit::{as_measure_unit}
