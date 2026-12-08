///|
/// java: android.appwidget.AppWidgetProviderInfo
/// shell: name only
pub struct AppWidgetProviderInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AppWidgetProviderInfo with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AppWidgetProviderInfo with fn from_jobject(
  obj,
) {
  AppWidgetProviderInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for AppWidgetProviderInfo with fn static_class_name() {
  Some(b"android/appwidget/AppWidgetProviderInfo")
}

///|
pub impl Eq for AppWidgetProviderInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AppWidgetProviderInfo with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AppWidgetProviderInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AppWidgetProviderInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AppWidgetProviderInfo with Eq::{equal, not_equal}

///|
pub extend AppWidgetProviderInfo with Hash::{hash_combine, hash}

///|
pub extend AppWidgetProviderInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for AppWidgetProviderInfo with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AppWidgetProviderInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AppWidgetProviderInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsAppWidgetProviderInfo {
  fn as_app_widget_provider_info(Self) -> AppWidgetProviderInfo
}

///|
pub impl IsAppWidgetProviderInfo for AppWidgetProviderInfo with fn as_app_widget_provider_info(
  self,
) {
  self
}

///|
pub extend AppWidgetProviderInfo with IsAppWidgetProviderInfo::{
  as_app_widget_provider_info,
}
