///|
/// java: android.support.wearable.complications.ComplicationData$Builder
/// shell: name only
pub struct ComplicationData_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ComplicationData_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ComplicationData_Builder with fn from_jobject(
  obj,
) {
  ComplicationData_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ComplicationData_Builder with fn static_class_name() {
  Some(b"android/support/wearable/complications/ComplicationData$Builder")
}

///|
pub impl Eq for ComplicationData_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ComplicationData_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ComplicationData_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ComplicationData_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ComplicationData_Builder with Eq::{equal, not_equal}

///|
pub extend ComplicationData_Builder with Hash::{hash_combine, hash}

///|
pub extend ComplicationData_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for ComplicationData_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ComplicationData_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ComplicationData_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsComplicationData_Builder {
  fn as_complication_data_builder(Self) -> ComplicationData_Builder
}

///|
pub impl IsComplicationData_Builder for ComplicationData_Builder with fn as_complication_data_builder(
  self,
) {
  self
}

///|
pub extend ComplicationData_Builder with IsComplicationData_Builder::{
  as_complication_data_builder,
}
