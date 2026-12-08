///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/Profile.ExperimentalUrlPrefetch>
/// java: androidx.webkit.Profile$ExperimentalUrlPrefetch
pub struct Profile_ExperimentalUrlPrefetch(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Profile_ExperimentalUrlPrefetch with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Profile_ExperimentalUrlPrefetch with fn from_jobject(
  obj,
) {
  Profile_ExperimentalUrlPrefetch(obj)
}

///|
pub impl @JniRuntime.JavaObject for Profile_ExperimentalUrlPrefetch with fn static_class_name() {
  Some(b"androidx/webkit/Profile$ExperimentalUrlPrefetch")
}

///|
pub impl Eq for Profile_ExperimentalUrlPrefetch with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Profile_ExperimentalUrlPrefetch with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Profile_ExperimentalUrlPrefetch with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Profile_ExperimentalUrlPrefetch with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Profile_ExperimentalUrlPrefetch with Eq::{equal, not_equal}

///|
pub extend Profile_ExperimentalUrlPrefetch with Hash::{hash_combine, hash}

///|
pub extend Profile_ExperimentalUrlPrefetch with Show::{output, to_string}

///|
pub impl @debug.Debug for Profile_ExperimentalUrlPrefetch with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Profile_ExperimentalUrlPrefetch",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Profile_ExperimentalUrlPrefetch with @debug.Debug::{to_repr}

///|
pub(open) trait IsProfile_ExperimentalUrlPrefetch {
  fn as_profile_experimental_url_prefetch(Self) -> Profile_ExperimentalUrlPrefetch
}

///|
pub impl IsProfile_ExperimentalUrlPrefetch for Profile_ExperimentalUrlPrefetch with fn as_profile_experimental_url_prefetch(
  self,
) {
  self
}

///|
pub extend Profile_ExperimentalUrlPrefetch with IsProfile_ExperimentalUrlPrefetch::{
  as_profile_experimental_url_prefetch,
}

///|
pub impl @JavaLang.IsObject for Profile_ExperimentalUrlPrefetch with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Profile_ExperimentalUrlPrefetch with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLangAnnotation.IsAnnotation for Profile_ExperimentalUrlPrefetch with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend Profile_ExperimentalUrlPrefetch with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] Profile_ExperimentalUrlPrefetch::cast(
  obj : T,
) -> Profile_ExperimentalUrlPrefetch? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.webkit.Profile$ExperimentalUrlPrefetch.annotationType`.
pub fn Profile_ExperimentalUrlPrefetch::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> Profile_ExperimentalUrlPrefetch raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/webkit/Profile$ExperimentalUrlPrefetch"],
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
  Profile_ExperimentalUrlPrefetch::from_jobject(__proxy)
}
