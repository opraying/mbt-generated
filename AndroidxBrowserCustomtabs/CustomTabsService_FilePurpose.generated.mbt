///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsService.FilePurpose>
/// java: androidx.browser.customtabs.CustomTabsService$FilePurpose
pub struct CustomTabsService_FilePurpose(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CustomTabsService_FilePurpose with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CustomTabsService_FilePurpose with fn from_jobject(
  obj,
) {
  CustomTabsService_FilePurpose(obj)
}

///|
pub impl @JniRuntime.JavaObject for CustomTabsService_FilePurpose with fn static_class_name() {
  Some(b"androidx/browser/customtabs/CustomTabsService$FilePurpose")
}

///|
pub impl Eq for CustomTabsService_FilePurpose with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CustomTabsService_FilePurpose with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CustomTabsService_FilePurpose with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CustomTabsService_FilePurpose with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CustomTabsService_FilePurpose with Eq::{equal, not_equal}

///|
pub extend CustomTabsService_FilePurpose with Hash::{hash_combine, hash}

///|
pub extend CustomTabsService_FilePurpose with Show::{output, to_string}

///|
pub impl @debug.Debug for CustomTabsService_FilePurpose with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CustomTabsService_FilePurpose",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CustomTabsService_FilePurpose with @debug.Debug::{to_repr}

///|
pub(open) trait IsCustomTabsService_FilePurpose {
  fn as_custom_tabs_service_file_purpose(Self) -> CustomTabsService_FilePurpose
}

///|
pub impl IsCustomTabsService_FilePurpose for CustomTabsService_FilePurpose with fn as_custom_tabs_service_file_purpose(
  self,
) {
  self
}

///|
pub extend CustomTabsService_FilePurpose with IsCustomTabsService_FilePurpose::{
  as_custom_tabs_service_file_purpose,
}

///|
pub impl @JavaLang.IsObject for CustomTabsService_FilePurpose with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CustomTabsService_FilePurpose with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLangAnnotation.IsAnnotation for CustomTabsService_FilePurpose with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend CustomTabsService_FilePurpose with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] CustomTabsService_FilePurpose::cast(
  obj : T,
) -> CustomTabsService_FilePurpose? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.browser.customtabs.CustomTabsService$FilePurpose.annotationType`.
pub fn CustomTabsService_FilePurpose::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> CustomTabsService_FilePurpose raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/browser/customtabs/CustomTabsService$FilePurpose"],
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
  CustomTabsService_FilePurpose::from_jobject(__proxy)
}
