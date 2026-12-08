///|
/// Docs: <https://developer.android.com/reference/androidx/work/ExperimentalWorkRequestBuilderApi>
/// java: androidx.work.ExperimentalWorkRequestBuilderApi
pub struct ExperimentalWorkRequestBuilderApi(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ExperimentalWorkRequestBuilderApi with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ExperimentalWorkRequestBuilderApi with fn from_jobject(
  obj,
) {
  ExperimentalWorkRequestBuilderApi(obj)
}

///|
pub impl @JniRuntime.JavaObject for ExperimentalWorkRequestBuilderApi with fn static_class_name() {
  Some(b"androidx/work/ExperimentalWorkRequestBuilderApi")
}

///|
pub impl Eq for ExperimentalWorkRequestBuilderApi with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ExperimentalWorkRequestBuilderApi with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ExperimentalWorkRequestBuilderApi with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ExperimentalWorkRequestBuilderApi with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ExperimentalWorkRequestBuilderApi with Eq::{equal, not_equal}

///|
pub extend ExperimentalWorkRequestBuilderApi with Hash::{hash_combine, hash}

///|
pub extend ExperimentalWorkRequestBuilderApi with Show::{output, to_string}

///|
pub impl @debug.Debug for ExperimentalWorkRequestBuilderApi with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ExperimentalWorkRequestBuilderApi",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ExperimentalWorkRequestBuilderApi with @debug.Debug::{to_repr}

///|
pub(open) trait IsExperimentalWorkRequestBuilderApi {
  fn as_experimental_work_request_builder_api(Self) -> ExperimentalWorkRequestBuilderApi
}

///|
pub impl IsExperimentalWorkRequestBuilderApi for ExperimentalWorkRequestBuilderApi with fn as_experimental_work_request_builder_api(
  self,
) {
  self
}

///|
pub extend ExperimentalWorkRequestBuilderApi with IsExperimentalWorkRequestBuilderApi::{
  as_experimental_work_request_builder_api,
}

///|
pub impl @JavaLang.IsObject for ExperimentalWorkRequestBuilderApi with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ExperimentalWorkRequestBuilderApi with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLangAnnotation.IsAnnotation for ExperimentalWorkRequestBuilderApi with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend ExperimentalWorkRequestBuilderApi with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] ExperimentalWorkRequestBuilderApi::cast(
  obj : T,
) -> ExperimentalWorkRequestBuilderApi? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.work.ExperimentalWorkRequestBuilderApi.annotationType`.
pub fn ExperimentalWorkRequestBuilderApi::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> ExperimentalWorkRequestBuilderApi raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/work/ExperimentalWorkRequestBuilderApi"],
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
  ExperimentalWorkRequestBuilderApi::from_jobject(__proxy)
}
