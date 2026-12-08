///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsFeatures.CustomTabsFeature>
/// java: androidx.browser.customtabs.CustomTabsFeatures$CustomTabsFeature
pub struct CustomTabsFeatures_CustomTabsFeature(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CustomTabsFeatures_CustomTabsFeature with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CustomTabsFeatures_CustomTabsFeature with fn from_jobject(
  obj,
) {
  CustomTabsFeatures_CustomTabsFeature(obj)
}

///|
pub impl @JniRuntime.JavaObject for CustomTabsFeatures_CustomTabsFeature with fn static_class_name() {
  Some(b"androidx/browser/customtabs/CustomTabsFeatures$CustomTabsFeature")
}

///|
pub impl Eq for CustomTabsFeatures_CustomTabsFeature with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CustomTabsFeatures_CustomTabsFeature with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CustomTabsFeatures_CustomTabsFeature with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CustomTabsFeatures_CustomTabsFeature with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CustomTabsFeatures_CustomTabsFeature with Eq::{equal, not_equal}

///|
pub extend CustomTabsFeatures_CustomTabsFeature with Hash::{hash_combine, hash}

///|
pub extend CustomTabsFeatures_CustomTabsFeature with Show::{output, to_string}

///|
pub impl @debug.Debug for CustomTabsFeatures_CustomTabsFeature with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "CustomTabsFeatures_CustomTabsFeature",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CustomTabsFeatures_CustomTabsFeature with @debug.Debug::{to_repr}

///|
pub(open) trait IsCustomTabsFeatures_CustomTabsFeature {
  fn as_custom_tabs_features_custom_tabs_feature(Self) -> CustomTabsFeatures_CustomTabsFeature
}

///|
pub impl IsCustomTabsFeatures_CustomTabsFeature for CustomTabsFeatures_CustomTabsFeature with fn as_custom_tabs_features_custom_tabs_feature(
  self,
) {
  self
}

///|
pub extend CustomTabsFeatures_CustomTabsFeature with IsCustomTabsFeatures_CustomTabsFeature::{
  as_custom_tabs_features_custom_tabs_feature,
}

///|
pub impl @JavaLang.IsObject for CustomTabsFeatures_CustomTabsFeature with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CustomTabsFeatures_CustomTabsFeature with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLangAnnotation.IsAnnotation for CustomTabsFeatures_CustomTabsFeature with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend CustomTabsFeatures_CustomTabsFeature with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] CustomTabsFeatures_CustomTabsFeature::cast(
  obj : T,
) -> CustomTabsFeatures_CustomTabsFeature? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.browser.customtabs.CustomTabsFeatures$CustomTabsFeature.annotationType`.
pub fn CustomTabsFeatures_CustomTabsFeature::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> CustomTabsFeatures_CustomTabsFeature raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/browser/customtabs/CustomTabsFeatures$CustomTabsFeature"],
    (__sig, _args) => {
      if __sig == "annotationType()Ljava/lang/Class;" {
        match annotation_type() {
          None => None
          Some(__v) => Some(__v.as_jobject())
        }
      } else {
        None
      }
    },
  )
  CustomTabsFeatures_CustomTabsFeature::from_jobject(__proxy)
}
