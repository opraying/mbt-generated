///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent.ContentTargetType>
/// java: androidx.browser.customtabs.CustomTabsIntent$ContentTargetType
pub struct CustomTabsIntent_ContentTargetType(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CustomTabsIntent_ContentTargetType with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CustomTabsIntent_ContentTargetType with fn from_jobject(
  obj,
) {
  CustomTabsIntent_ContentTargetType(obj)
}

///|
pub impl @JniRuntime.JavaObject for CustomTabsIntent_ContentTargetType with fn static_class_name() {
  Some(b"androidx/browser/customtabs/CustomTabsIntent$ContentTargetType")
}

///|
pub impl Eq for CustomTabsIntent_ContentTargetType with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CustomTabsIntent_ContentTargetType with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CustomTabsIntent_ContentTargetType with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CustomTabsIntent_ContentTargetType with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CustomTabsIntent_ContentTargetType with Eq::{equal, not_equal}

///|
pub extend CustomTabsIntent_ContentTargetType with Hash::{hash_combine, hash}

///|
pub extend CustomTabsIntent_ContentTargetType with Show::{output, to_string}

///|
pub impl @debug.Debug for CustomTabsIntent_ContentTargetType with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "CustomTabsIntent_ContentTargetType",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CustomTabsIntent_ContentTargetType with @debug.Debug::{to_repr}

///|
pub(open) trait IsCustomTabsIntent_ContentTargetType {
  fn as_custom_tabs_intent_content_target_type(Self) -> CustomTabsIntent_ContentTargetType
}

///|
pub impl IsCustomTabsIntent_ContentTargetType for CustomTabsIntent_ContentTargetType with fn as_custom_tabs_intent_content_target_type(
  self,
) {
  self
}

///|
pub extend CustomTabsIntent_ContentTargetType with IsCustomTabsIntent_ContentTargetType::{
  as_custom_tabs_intent_content_target_type,
}

///|
pub impl @JavaLang.IsObject for CustomTabsIntent_ContentTargetType with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CustomTabsIntent_ContentTargetType with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLangAnnotation.IsAnnotation for CustomTabsIntent_ContentTargetType with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend CustomTabsIntent_ContentTargetType with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] CustomTabsIntent_ContentTargetType::cast(
  obj : T,
) -> CustomTabsIntent_ContentTargetType? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.browser.customtabs.CustomTabsIntent$ContentTargetType.annotationType`.
pub fn CustomTabsIntent_ContentTargetType::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> CustomTabsIntent_ContentTargetType raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/browser/customtabs/CustomTabsIntent$ContentTargetType"],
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
  CustomTabsIntent_ContentTargetType::from_jobject(__proxy)
}
