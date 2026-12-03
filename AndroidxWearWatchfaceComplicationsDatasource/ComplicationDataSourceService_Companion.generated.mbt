/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/datasource/ComplicationDataSourceService.Companion>
/// java: androidx.wear.watchface.complications.datasource.ComplicationDataSourceService$Companion
pub struct ComplicationDataSourceService_Companion(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for ComplicationDataSourceService_Companion with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for ComplicationDataSourceService_Companion with from_jobject(obj) {
  ComplicationDataSourceService_Companion(obj)
}

pub impl @JniRuntime.JavaObject for ComplicationDataSourceService_Companion with static_class_name() {
  Some(b"androidx/wear/watchface/complications/datasource/ComplicationDataSourceService$Companion")
}

pub impl Eq for ComplicationDataSourceService_Companion with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for ComplicationDataSourceService_Companion with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for ComplicationDataSourceService_Companion with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend ComplicationDataSourceService_Companion with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend ComplicationDataSourceService_Companion with Eq::{equal, not_equal}

pub extend ComplicationDataSourceService_Companion with Hash::{hash_combine, hash}

pub extend ComplicationDataSourceService_Companion with Show::{output, to_string}

pub impl @debug.Debug for ComplicationDataSourceService_Companion with to_repr(self) {
  @debug.Repr::opaque_("ComplicationDataSourceService_Companion", @debug.Repr::literal(self.0.to_string()))
}

pub extend ComplicationDataSourceService_Companion with @debug.Debug::{to_repr}

pub(open) trait IsComplicationDataSourceService_Companion {
  as_complication_data_source_service_companion(Self) -> ComplicationDataSourceService_Companion
}

pub impl IsComplicationDataSourceService_Companion for ComplicationDataSourceService_Companion with as_complication_data_source_service_companion(self) {
  self
}

pub extend ComplicationDataSourceService_Companion with IsComplicationDataSourceService_Companion::{as_complication_data_source_service_companion}

pub impl @JavaLang.IsObject for ComplicationDataSourceService_Companion with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend ComplicationDataSourceService_Companion with @JavaLang.IsObject::{as_object}

pub fn[T : @JniRuntime.JavaObject] ComplicationDataSourceService_Companion::cast(obj : T) -> ComplicationDataSourceService_Companion? {
  @JniRuntime.cast(obj.as_jobject())
}

