/// java: androidx.wear.watchface.complications.ComplicationDataSourceInfo
/// shell: name only
pub struct ComplicationDataSourceInfo(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for ComplicationDataSourceInfo with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for ComplicationDataSourceInfo with from_jobject(obj) {
  ComplicationDataSourceInfo(obj)
}

pub impl @JniRuntime.JavaObject for ComplicationDataSourceInfo with static_class_name() {
  Some(b"androidx/wear/watchface/complications/ComplicationDataSourceInfo")
}

pub impl Eq for ComplicationDataSourceInfo with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for ComplicationDataSourceInfo with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for ComplicationDataSourceInfo with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend ComplicationDataSourceInfo with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend ComplicationDataSourceInfo with Eq::{equal, not_equal}

pub extend ComplicationDataSourceInfo with Hash::{hash_combine, hash}

pub extend ComplicationDataSourceInfo with Show::{output, to_string}

pub impl @debug.Debug for ComplicationDataSourceInfo with to_repr(self) {
  @debug.Repr::opaque_("ComplicationDataSourceInfo", @debug.Repr::literal(self.0.to_string()))
}

pub extend ComplicationDataSourceInfo with @debug.Debug::{to_repr}

pub(open) trait IsComplicationDataSourceInfo {
  as_complication_data_source_info(Self) -> ComplicationDataSourceInfo
}

pub impl IsComplicationDataSourceInfo for ComplicationDataSourceInfo with as_complication_data_source_info(self) {
  self
}

pub extend ComplicationDataSourceInfo with IsComplicationDataSourceInfo::{as_complication_data_source_info}

