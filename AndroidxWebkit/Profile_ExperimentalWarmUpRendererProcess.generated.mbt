///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/Profile.ExperimentalWarmUpRendererProcess>
/// java: androidx.webkit.Profile$ExperimentalWarmUpRendererProcess
pub struct Profile_ExperimentalWarmUpRendererProcess(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Profile_ExperimentalWarmUpRendererProcess with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Profile_ExperimentalWarmUpRendererProcess with fn from_jobject(
  obj,
) {
  Profile_ExperimentalWarmUpRendererProcess(obj)
}

///|
pub impl @JniRuntime.JavaObject for Profile_ExperimentalWarmUpRendererProcess with fn static_class_name() {
  Some(b"androidx/webkit/Profile$ExperimentalWarmUpRendererProcess")
}

///|
pub impl Eq for Profile_ExperimentalWarmUpRendererProcess with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for Profile_ExperimentalWarmUpRendererProcess with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Profile_ExperimentalWarmUpRendererProcess with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Profile_ExperimentalWarmUpRendererProcess with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Profile_ExperimentalWarmUpRendererProcess with Eq::{equal, not_equal}

///|
pub extend Profile_ExperimentalWarmUpRendererProcess with Hash::{
  hash_combine,
  hash,
}

///|
pub extend Profile_ExperimentalWarmUpRendererProcess with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for Profile_ExperimentalWarmUpRendererProcess with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "Profile_ExperimentalWarmUpRendererProcess",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Profile_ExperimentalWarmUpRendererProcess with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsProfile_ExperimentalWarmUpRendererProcess {
  fn as_profile_experimental_warm_up_renderer_process(Self) -> Profile_ExperimentalWarmUpRendererProcess
}

///|
pub impl IsProfile_ExperimentalWarmUpRendererProcess for Profile_ExperimentalWarmUpRendererProcess with fn as_profile_experimental_warm_up_renderer_process(
  self,
) {
  self
}

///|
pub extend Profile_ExperimentalWarmUpRendererProcess with IsProfile_ExperimentalWarmUpRendererProcess::{
  as_profile_experimental_warm_up_renderer_process,
}

///|
pub impl @JavaLang.IsObject for Profile_ExperimentalWarmUpRendererProcess with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Profile_ExperimentalWarmUpRendererProcess with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLangAnnotation.IsAnnotation for Profile_ExperimentalWarmUpRendererProcess with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend Profile_ExperimentalWarmUpRendererProcess with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] Profile_ExperimentalWarmUpRendererProcess::cast(
  obj : T,
) -> Profile_ExperimentalWarmUpRendererProcess? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.webkit.Profile$ExperimentalWarmUpRendererProcess.annotationType`.
pub fn Profile_ExperimentalWarmUpRendererProcess::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> Profile_ExperimentalWarmUpRendererProcess raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/webkit/Profile$ExperimentalWarmUpRendererProcess"],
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
  Profile_ExperimentalWarmUpRendererProcess::from_jobject(__proxy)
}
