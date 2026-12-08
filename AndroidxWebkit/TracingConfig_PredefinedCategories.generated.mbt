///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/TracingConfig.PredefinedCategories>
/// java: androidx.webkit.TracingConfig$PredefinedCategories
pub struct TracingConfig_PredefinedCategories(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TracingConfig_PredefinedCategories with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TracingConfig_PredefinedCategories with fn from_jobject(
  obj,
) {
  TracingConfig_PredefinedCategories(obj)
}

///|
pub impl @JniRuntime.JavaObject for TracingConfig_PredefinedCategories with fn static_class_name() {
  Some(b"androidx/webkit/TracingConfig$PredefinedCategories")
}

///|
pub impl Eq for TracingConfig_PredefinedCategories with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TracingConfig_PredefinedCategories with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TracingConfig_PredefinedCategories with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TracingConfig_PredefinedCategories with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TracingConfig_PredefinedCategories with Eq::{equal, not_equal}

///|
pub extend TracingConfig_PredefinedCategories with Hash::{hash_combine, hash}

///|
pub extend TracingConfig_PredefinedCategories with Show::{output, to_string}

///|
pub impl @debug.Debug for TracingConfig_PredefinedCategories with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "TracingConfig_PredefinedCategories",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TracingConfig_PredefinedCategories with @debug.Debug::{to_repr}

///|
pub(open) trait IsTracingConfig_PredefinedCategories {
  fn as_tracing_config_predefined_categories(Self) -> TracingConfig_PredefinedCategories
}

///|
pub impl IsTracingConfig_PredefinedCategories for TracingConfig_PredefinedCategories with fn as_tracing_config_predefined_categories(
  self,
) {
  self
}

///|
pub extend TracingConfig_PredefinedCategories with IsTracingConfig_PredefinedCategories::{
  as_tracing_config_predefined_categories,
}

///|
pub impl @JavaLang.IsObject for TracingConfig_PredefinedCategories with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TracingConfig_PredefinedCategories with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLangAnnotation.IsAnnotation for TracingConfig_PredefinedCategories with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend TracingConfig_PredefinedCategories with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] TracingConfig_PredefinedCategories::cast(
  obj : T,
) -> TracingConfig_PredefinedCategories? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.webkit.TracingConfig$PredefinedCategories.annotationType`.
pub fn TracingConfig_PredefinedCategories::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> TracingConfig_PredefinedCategories raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/webkit/TracingConfig$PredefinedCategories"],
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
  TracingConfig_PredefinedCategories::from_jobject(__proxy)
}
