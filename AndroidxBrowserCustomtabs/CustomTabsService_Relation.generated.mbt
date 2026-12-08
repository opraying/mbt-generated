///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsService.Relation>
/// java: androidx.browser.customtabs.CustomTabsService$Relation
pub struct CustomTabsService_Relation(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CustomTabsService_Relation with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CustomTabsService_Relation with fn from_jobject(
  obj,
) {
  CustomTabsService_Relation(obj)
}

///|
pub impl @JniRuntime.JavaObject for CustomTabsService_Relation with fn static_class_name() {
  Some(b"androidx/browser/customtabs/CustomTabsService$Relation")
}

///|
pub impl Eq for CustomTabsService_Relation with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CustomTabsService_Relation with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CustomTabsService_Relation with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CustomTabsService_Relation with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CustomTabsService_Relation with Eq::{equal, not_equal}

///|
pub extend CustomTabsService_Relation with Hash::{hash_combine, hash}

///|
pub extend CustomTabsService_Relation with Show::{output, to_string}

///|
pub impl @debug.Debug for CustomTabsService_Relation with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CustomTabsService_Relation",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CustomTabsService_Relation with @debug.Debug::{to_repr}

///|
pub(open) trait IsCustomTabsService_Relation {
  fn as_custom_tabs_service_relation(Self) -> CustomTabsService_Relation
}

///|
pub impl IsCustomTabsService_Relation for CustomTabsService_Relation with fn as_custom_tabs_service_relation(
  self,
) {
  self
}

///|
pub extend CustomTabsService_Relation with IsCustomTabsService_Relation::{
  as_custom_tabs_service_relation,
}

///|
pub impl @JavaLang.IsObject for CustomTabsService_Relation with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CustomTabsService_Relation with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLangAnnotation.IsAnnotation for CustomTabsService_Relation with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend CustomTabsService_Relation with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] CustomTabsService_Relation::cast(
  obj : T,
) -> CustomTabsService_Relation? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.browser.customtabs.CustomTabsService$Relation.annotationType`.
pub fn CustomTabsService_Relation::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> CustomTabsService_Relation raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/browser/customtabs/CustomTabsService$Relation"],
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
  CustomTabsService_Relation::from_jobject(__proxy)
}
