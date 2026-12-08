///|
/// Utilities for Custom Tabs features.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsFeatures>
/// java: androidx.browser.customtabs.CustomTabsFeatures
pub struct CustomTabsFeatures(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CustomTabsFeatures with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CustomTabsFeatures with fn from_jobject(obj) {
  CustomTabsFeatures(obj)
}

///|
pub impl @JniRuntime.JavaObject for CustomTabsFeatures with fn static_class_name() {
  Some(b"androidx/browser/customtabs/CustomTabsFeatures")
}

///|
pub impl Eq for CustomTabsFeatures with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CustomTabsFeatures with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CustomTabsFeatures with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CustomTabsFeatures with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CustomTabsFeatures with Eq::{equal, not_equal}

///|
pub extend CustomTabsFeatures with Hash::{hash_combine, hash}

///|
pub extend CustomTabsFeatures with Show::{output, to_string}

///|
pub impl @debug.Debug for CustomTabsFeatures with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CustomTabsFeatures",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CustomTabsFeatures with @debug.Debug::{to_repr}

///|
pub(open) trait IsCustomTabsFeatures {
  fn as_custom_tabs_features(Self) -> CustomTabsFeatures
}

///|
pub impl IsCustomTabsFeatures for CustomTabsFeatures with fn as_custom_tabs_features(
  self,
) {
  self
}

///|
pub extend CustomTabsFeatures with IsCustomTabsFeatures::{
  as_custom_tabs_features,
}

///|
pub impl @JavaLang.IsObject for CustomTabsFeatures with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CustomTabsFeatures with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsFeatures#ENGAGEMENT_SIGNALS>
pub const CustomTabsFeatures_ENGAGEMENT_SIGNALS : String = "ENGAGEMENT_SIGNALS"

///|
pub fn[T : @JniRuntime.JavaObject] CustomTabsFeatures::cast(
  obj : T,
) -> CustomTabsFeatures? {
  @JniRuntime.cast(obj.as_jobject())
}
