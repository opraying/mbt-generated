///|
/// java: android.support.wearable.complications.ComplicationData
/// shell: name only
pub struct ComplicationData(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ComplicationData with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ComplicationData with fn from_jobject(obj) {
  ComplicationData(obj)
}

///|
pub impl @JniRuntime.JavaObject for ComplicationData with fn static_class_name() {
  Some(b"android/support/wearable/complications/ComplicationData")
}

///|
pub impl Eq for ComplicationData with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ComplicationData with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ComplicationData with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ComplicationData with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ComplicationData with Eq::{equal, not_equal}

///|
pub extend ComplicationData with Hash::{hash_combine, hash}

///|
pub extend ComplicationData with Show::{output, to_string}

///|
pub impl @debug.Debug for ComplicationData with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ComplicationData",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ComplicationData with @debug.Debug::{to_repr}

///|
pub(open) trait IsComplicationData {
  fn as_complication_data(Self) -> ComplicationData
}

///|
pub impl IsComplicationData for ComplicationData with fn as_complication_data(
  self,
) {
  self
}

///|
pub extend ComplicationData with IsComplicationData::{as_complication_data}
