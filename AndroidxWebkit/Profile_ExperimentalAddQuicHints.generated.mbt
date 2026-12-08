///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/Profile.ExperimentalAddQuicHints>
/// java: androidx.webkit.Profile$ExperimentalAddQuicHints
pub struct Profile_ExperimentalAddQuicHints(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Profile_ExperimentalAddQuicHints with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Profile_ExperimentalAddQuicHints with fn from_jobject(
  obj,
) {
  Profile_ExperimentalAddQuicHints(obj)
}

///|
pub impl @JniRuntime.JavaObject for Profile_ExperimentalAddQuicHints with fn static_class_name() {
  Some(b"androidx/webkit/Profile$ExperimentalAddQuicHints")
}

///|
pub impl Eq for Profile_ExperimentalAddQuicHints with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Profile_ExperimentalAddQuicHints with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Profile_ExperimentalAddQuicHints with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Profile_ExperimentalAddQuicHints with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Profile_ExperimentalAddQuicHints with Eq::{equal, not_equal}

///|
pub extend Profile_ExperimentalAddQuicHints with Hash::{hash_combine, hash}

///|
pub extend Profile_ExperimentalAddQuicHints with Show::{output, to_string}

///|
pub impl @debug.Debug for Profile_ExperimentalAddQuicHints with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Profile_ExperimentalAddQuicHints",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Profile_ExperimentalAddQuicHints with @debug.Debug::{to_repr}

///|
pub(open) trait IsProfile_ExperimentalAddQuicHints {
  fn as_profile_experimental_add_quic_hints(Self) -> Profile_ExperimentalAddQuicHints
}

///|
pub impl IsProfile_ExperimentalAddQuicHints for Profile_ExperimentalAddQuicHints with fn as_profile_experimental_add_quic_hints(
  self,
) {
  self
}

///|
pub extend Profile_ExperimentalAddQuicHints with IsProfile_ExperimentalAddQuicHints::{
  as_profile_experimental_add_quic_hints,
}

///|
pub impl @JavaLang.IsObject for Profile_ExperimentalAddQuicHints with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Profile_ExperimentalAddQuicHints with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLangAnnotation.IsAnnotation for Profile_ExperimentalAddQuicHints with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend Profile_ExperimentalAddQuicHints with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] Profile_ExperimentalAddQuicHints::cast(
  obj : T,
) -> Profile_ExperimentalAddQuicHints? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.webkit.Profile$ExperimentalAddQuicHints.annotationType`.
pub fn Profile_ExperimentalAddQuicHints::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> Profile_ExperimentalAddQuicHints raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/webkit/Profile$ExperimentalAddQuicHints"],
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
  Profile_ExperimentalAddQuicHints::from_jobject(__proxy)
}
