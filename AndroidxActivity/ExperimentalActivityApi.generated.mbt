///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ExperimentalActivityApi>
/// java: androidx.activity.ExperimentalActivityApi
pub struct ExperimentalActivityApi(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ExperimentalActivityApi with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ExperimentalActivityApi with fn from_jobject(
  obj,
) {
  ExperimentalActivityApi(obj)
}

///|
pub impl @JniRuntime.JavaObject for ExperimentalActivityApi with fn static_class_name() {
  Some(b"androidx/activity/ExperimentalActivityApi")
}

///|
pub impl Eq for ExperimentalActivityApi with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ExperimentalActivityApi with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ExperimentalActivityApi with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ExperimentalActivityApi with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ExperimentalActivityApi with Eq::{equal, not_equal}

///|
pub extend ExperimentalActivityApi with Hash::{hash_combine, hash}

///|
pub extend ExperimentalActivityApi with Show::{output, to_string}

///|
pub impl @debug.Debug for ExperimentalActivityApi with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ExperimentalActivityApi",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ExperimentalActivityApi with @debug.Debug::{to_repr}

///|
pub(open) trait IsExperimentalActivityApi {
  fn as_experimental_activity_api(Self) -> ExperimentalActivityApi
}

///|
pub impl IsExperimentalActivityApi for ExperimentalActivityApi with fn as_experimental_activity_api(
  self,
) {
  self
}

///|
pub extend ExperimentalActivityApi with IsExperimentalActivityApi::{
  as_experimental_activity_api,
}

///|
pub impl @JavaLang.IsObject for ExperimentalActivityApi with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ExperimentalActivityApi with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLangAnnotation.IsAnnotation for ExperimentalActivityApi with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend ExperimentalActivityApi with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] ExperimentalActivityApi::cast(
  obj : T,
) -> ExperimentalActivityApi? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.activity.ExperimentalActivityApi.annotationType`.
pub fn ExperimentalActivityApi::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> ExperimentalActivityApi raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/activity/ExperimentalActivityApi"],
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
  ExperimentalActivityApi::from_jobject(__proxy)
}
