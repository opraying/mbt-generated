///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsService.Result>
/// java: androidx.browser.customtabs.CustomTabsService$Result
pub struct CustomTabsService_Result(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CustomTabsService_Result with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CustomTabsService_Result with fn from_jobject(
  obj,
) {
  CustomTabsService_Result(obj)
}

///|
pub impl @JniRuntime.JavaObject for CustomTabsService_Result with fn static_class_name() {
  Some(b"androidx/browser/customtabs/CustomTabsService$Result")
}

///|
pub impl Eq for CustomTabsService_Result with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CustomTabsService_Result with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CustomTabsService_Result with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CustomTabsService_Result with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CustomTabsService_Result with Eq::{equal, not_equal}

///|
pub extend CustomTabsService_Result with Hash::{hash_combine, hash}

///|
pub extend CustomTabsService_Result with Show::{output, to_string}

///|
pub impl @debug.Debug for CustomTabsService_Result with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CustomTabsService_Result",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CustomTabsService_Result with @debug.Debug::{to_repr}

///|
pub(open) trait IsCustomTabsService_Result {
  fn as_custom_tabs_service_result(Self) -> CustomTabsService_Result
}

///|
pub impl IsCustomTabsService_Result for CustomTabsService_Result with fn as_custom_tabs_service_result(
  self,
) {
  self
}

///|
pub extend CustomTabsService_Result with IsCustomTabsService_Result::{
  as_custom_tabs_service_result,
}

///|
pub impl @JavaLang.IsObject for CustomTabsService_Result with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CustomTabsService_Result with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLangAnnotation.IsAnnotation for CustomTabsService_Result with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend CustomTabsService_Result with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] CustomTabsService_Result::cast(
  obj : T,
) -> CustomTabsService_Result? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.browser.customtabs.CustomTabsService$Result.annotationType`.
pub fn CustomTabsService_Result::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> CustomTabsService_Result raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/browser/customtabs/CustomTabsService$Result"],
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
  CustomTabsService_Result::from_jobject(__proxy)
}
