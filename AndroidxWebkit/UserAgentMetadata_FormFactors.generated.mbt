///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/UserAgentMetadata.FormFactors>
/// java: androidx.webkit.UserAgentMetadata$FormFactors
pub struct UserAgentMetadata_FormFactors(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for UserAgentMetadata_FormFactors with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UserAgentMetadata_FormFactors with fn from_jobject(
  obj,
) {
  UserAgentMetadata_FormFactors(obj)
}

///|
pub impl @JniRuntime.JavaObject for UserAgentMetadata_FormFactors with fn static_class_name() {
  Some(b"androidx/webkit/UserAgentMetadata$FormFactors")
}

///|
pub impl Eq for UserAgentMetadata_FormFactors with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for UserAgentMetadata_FormFactors with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UserAgentMetadata_FormFactors with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UserAgentMetadata_FormFactors with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UserAgentMetadata_FormFactors with Eq::{equal, not_equal}

///|
pub extend UserAgentMetadata_FormFactors with Hash::{hash_combine, hash}

///|
pub extend UserAgentMetadata_FormFactors with Show::{output, to_string}

///|
pub impl @debug.Debug for UserAgentMetadata_FormFactors with fn to_repr(self) {
  @debug.Repr::opaque_(
    "UserAgentMetadata_FormFactors",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend UserAgentMetadata_FormFactors with @debug.Debug::{to_repr}

///|
pub(open) trait IsUserAgentMetadata_FormFactors {
  fn as_user_agent_metadata_form_factors(Self) -> UserAgentMetadata_FormFactors
}

///|
pub impl IsUserAgentMetadata_FormFactors for UserAgentMetadata_FormFactors with fn as_user_agent_metadata_form_factors(
  self,
) {
  self
}

///|
pub extend UserAgentMetadata_FormFactors with IsUserAgentMetadata_FormFactors::{
  as_user_agent_metadata_form_factors,
}

///|
pub impl @JavaLang.IsObject for UserAgentMetadata_FormFactors with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend UserAgentMetadata_FormFactors with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLangAnnotation.IsAnnotation for UserAgentMetadata_FormFactors with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend UserAgentMetadata_FormFactors with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] UserAgentMetadata_FormFactors::cast(
  obj : T,
) -> UserAgentMetadata_FormFactors? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.webkit.UserAgentMetadata$FormFactors.annotationType`.
pub fn UserAgentMetadata_FormFactors::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> UserAgentMetadata_FormFactors raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/webkit/UserAgentMetadata$FormFactors"],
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
  UserAgentMetadata_FormFactors::from_jobject(__proxy)
}
