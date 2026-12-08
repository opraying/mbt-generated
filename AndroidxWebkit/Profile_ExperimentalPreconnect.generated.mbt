///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/Profile.ExperimentalPreconnect>
/// java: androidx.webkit.Profile$ExperimentalPreconnect
pub struct Profile_ExperimentalPreconnect(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Profile_ExperimentalPreconnect with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Profile_ExperimentalPreconnect with fn from_jobject(
  obj,
) {
  Profile_ExperimentalPreconnect(obj)
}

///|
pub impl @JniRuntime.JavaObject for Profile_ExperimentalPreconnect with fn static_class_name() {
  Some(b"androidx/webkit/Profile$ExperimentalPreconnect")
}

///|
pub impl Eq for Profile_ExperimentalPreconnect with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Profile_ExperimentalPreconnect with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Profile_ExperimentalPreconnect with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Profile_ExperimentalPreconnect with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Profile_ExperimentalPreconnect with Eq::{equal, not_equal}

///|
pub extend Profile_ExperimentalPreconnect with Hash::{hash_combine, hash}

///|
pub extend Profile_ExperimentalPreconnect with Show::{output, to_string}

///|
pub impl @debug.Debug for Profile_ExperimentalPreconnect with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Profile_ExperimentalPreconnect",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Profile_ExperimentalPreconnect with @debug.Debug::{to_repr}

///|
pub(open) trait IsProfile_ExperimentalPreconnect {
  fn as_profile_experimental_preconnect(Self) -> Profile_ExperimentalPreconnect
}

///|
pub impl IsProfile_ExperimentalPreconnect for Profile_ExperimentalPreconnect with fn as_profile_experimental_preconnect(
  self,
) {
  self
}

///|
pub extend Profile_ExperimentalPreconnect with IsProfile_ExperimentalPreconnect::{
  as_profile_experimental_preconnect,
}

///|
pub impl @JavaLang.IsObject for Profile_ExperimentalPreconnect with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Profile_ExperimentalPreconnect with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLangAnnotation.IsAnnotation for Profile_ExperimentalPreconnect with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend Profile_ExperimentalPreconnect with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] Profile_ExperimentalPreconnect::cast(
  obj : T,
) -> Profile_ExperimentalPreconnect? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.webkit.Profile$ExperimentalPreconnect.annotationType`.
pub fn Profile_ExperimentalPreconnect::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> Profile_ExperimentalPreconnect raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/webkit/Profile$ExperimentalPreconnect"],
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
  Profile_ExperimentalPreconnect::from_jobject(__proxy)
}
