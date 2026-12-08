///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/ExperimentalPrefetch>
/// java: androidx.browser.customtabs.ExperimentalPrefetch
pub struct ExperimentalPrefetch(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ExperimentalPrefetch with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ExperimentalPrefetch with fn from_jobject(
  obj,
) {
  ExperimentalPrefetch(obj)
}

///|
pub impl @JniRuntime.JavaObject for ExperimentalPrefetch with fn static_class_name() {
  Some(b"androidx/browser/customtabs/ExperimentalPrefetch")
}

///|
pub impl Eq for ExperimentalPrefetch with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ExperimentalPrefetch with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ExperimentalPrefetch with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ExperimentalPrefetch with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ExperimentalPrefetch with Eq::{equal, not_equal}

///|
pub extend ExperimentalPrefetch with Hash::{hash_combine, hash}

///|
pub extend ExperimentalPrefetch with Show::{output, to_string}

///|
pub impl @debug.Debug for ExperimentalPrefetch with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ExperimentalPrefetch",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ExperimentalPrefetch with @debug.Debug::{to_repr}

///|
pub(open) trait IsExperimentalPrefetch {
  fn as_experimental_prefetch(Self) -> ExperimentalPrefetch
}

///|
pub impl IsExperimentalPrefetch for ExperimentalPrefetch with fn as_experimental_prefetch(
  self,
) {
  self
}

///|
pub extend ExperimentalPrefetch with IsExperimentalPrefetch::{
  as_experimental_prefetch,
}

///|
pub impl @JavaLang.IsObject for ExperimentalPrefetch with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ExperimentalPrefetch with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLangAnnotation.IsAnnotation for ExperimentalPrefetch with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend ExperimentalPrefetch with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] ExperimentalPrefetch::cast(
  obj : T,
) -> ExperimentalPrefetch? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.browser.customtabs.ExperimentalPrefetch.annotationType`.
pub fn ExperimentalPrefetch::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> ExperimentalPrefetch raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/browser/customtabs/ExperimentalPrefetch"],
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
  ExperimentalPrefetch::from_jobject(__proxy)
}
