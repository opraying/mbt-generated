///|
/// Docs: <https://developer.android.com/reference/androidx/work/ExperimentalEventsApi>
/// java: androidx.work.ExperimentalEventsApi
pub struct ExperimentalEventsApi(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ExperimentalEventsApi with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ExperimentalEventsApi with fn from_jobject(
  obj,
) {
  ExperimentalEventsApi(obj)
}

///|
pub impl @JniRuntime.JavaObject for ExperimentalEventsApi with fn static_class_name() {
  Some(b"androidx/work/ExperimentalEventsApi")
}

///|
pub impl Eq for ExperimentalEventsApi with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ExperimentalEventsApi with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ExperimentalEventsApi with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ExperimentalEventsApi with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ExperimentalEventsApi with Eq::{equal, not_equal}

///|
pub extend ExperimentalEventsApi with Hash::{hash_combine, hash}

///|
pub extend ExperimentalEventsApi with Show::{output, to_string}

///|
pub impl @debug.Debug for ExperimentalEventsApi with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ExperimentalEventsApi",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ExperimentalEventsApi with @debug.Debug::{to_repr}

///|
pub(open) trait IsExperimentalEventsApi {
  fn as_experimental_events_api(Self) -> ExperimentalEventsApi
}

///|
pub impl IsExperimentalEventsApi for ExperimentalEventsApi with fn as_experimental_events_api(
  self,
) {
  self
}

///|
pub extend ExperimentalEventsApi with IsExperimentalEventsApi::{
  as_experimental_events_api,
}

///|
pub impl @JavaLang.IsObject for ExperimentalEventsApi with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ExperimentalEventsApi with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLangAnnotation.IsAnnotation for ExperimentalEventsApi with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend ExperimentalEventsApi with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] ExperimentalEventsApi::cast(
  obj : T,
) -> ExperimentalEventsApi? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.work.ExperimentalEventsApi.annotationType`.
pub fn ExperimentalEventsApi::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> ExperimentalEventsApi raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/work/ExperimentalEventsApi"],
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
  ExperimentalEventsApi::from_jobject(__proxy)
}
