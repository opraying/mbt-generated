///|
/// Docs: <https://developer.android.com/reference/androidx/work/ExperimentalConfigurationApi>
/// java: androidx.work.ExperimentalConfigurationApi
pub struct ExperimentalConfigurationApi(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ExperimentalConfigurationApi with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ExperimentalConfigurationApi with fn from_jobject(
  obj,
) {
  ExperimentalConfigurationApi(obj)
}

///|
pub impl @JniRuntime.JavaObject for ExperimentalConfigurationApi with fn static_class_name() {
  Some(b"androidx/work/ExperimentalConfigurationApi")
}

///|
pub impl Eq for ExperimentalConfigurationApi with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ExperimentalConfigurationApi with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ExperimentalConfigurationApi with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ExperimentalConfigurationApi with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ExperimentalConfigurationApi with Eq::{equal, not_equal}

///|
pub extend ExperimentalConfigurationApi with Hash::{hash_combine, hash}

///|
pub extend ExperimentalConfigurationApi with Show::{output, to_string}

///|
pub impl @debug.Debug for ExperimentalConfigurationApi with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ExperimentalConfigurationApi",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ExperimentalConfigurationApi with @debug.Debug::{to_repr}

///|
pub(open) trait IsExperimentalConfigurationApi {
  fn as_experimental_configuration_api(Self) -> ExperimentalConfigurationApi
}

///|
pub impl IsExperimentalConfigurationApi for ExperimentalConfigurationApi with fn as_experimental_configuration_api(
  self,
) {
  self
}

///|
pub extend ExperimentalConfigurationApi with IsExperimentalConfigurationApi::{
  as_experimental_configuration_api,
}

///|
pub impl @JavaLang.IsObject for ExperimentalConfigurationApi with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ExperimentalConfigurationApi with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLangAnnotation.IsAnnotation for ExperimentalConfigurationApi with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend ExperimentalConfigurationApi with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] ExperimentalConfigurationApi::cast(
  obj : T,
) -> ExperimentalConfigurationApi? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.work.ExperimentalConfigurationApi.annotationType`.
pub fn ExperimentalConfigurationApi::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> ExperimentalConfigurationApi raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/work/ExperimentalConfigurationApi"],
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
  ExperimentalConfigurationApi::from_jobject(__proxy)
}
