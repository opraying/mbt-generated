///|
/// Docs: <https://developer.android.com/reference/androidx/core/os/BuildCompat.PrereleaseSdkCheck>
/// java: androidx.core.os.BuildCompat$PrereleaseSdkCheck
pub struct BuildCompat_PrereleaseSdkCheck(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BuildCompat_PrereleaseSdkCheck with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BuildCompat_PrereleaseSdkCheck with fn from_jobject(
  obj,
) {
  BuildCompat_PrereleaseSdkCheck(obj)
}

///|
pub impl @JniRuntime.JavaObject for BuildCompat_PrereleaseSdkCheck with fn static_class_name() {
  Some(b"androidx/core/os/BuildCompat$PrereleaseSdkCheck")
}

///|
pub impl Eq for BuildCompat_PrereleaseSdkCheck with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BuildCompat_PrereleaseSdkCheck with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BuildCompat_PrereleaseSdkCheck with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BuildCompat_PrereleaseSdkCheck with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BuildCompat_PrereleaseSdkCheck with Eq::{equal, not_equal}

///|
pub extend BuildCompat_PrereleaseSdkCheck with Hash::{hash_combine, hash}

///|
pub extend BuildCompat_PrereleaseSdkCheck with Show::{output, to_string}

///|
pub impl @debug.Debug for BuildCompat_PrereleaseSdkCheck with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BuildCompat_PrereleaseSdkCheck",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BuildCompat_PrereleaseSdkCheck with @debug.Debug::{to_repr}

///|
pub(open) trait IsBuildCompat_PrereleaseSdkCheck {
  fn as_build_compat_prerelease_sdk_check(Self) -> BuildCompat_PrereleaseSdkCheck
}

///|
pub impl IsBuildCompat_PrereleaseSdkCheck for BuildCompat_PrereleaseSdkCheck with fn as_build_compat_prerelease_sdk_check(
  self,
) {
  self
}

///|
pub extend BuildCompat_PrereleaseSdkCheck with IsBuildCompat_PrereleaseSdkCheck::{
  as_build_compat_prerelease_sdk_check,
}

///|
pub impl @JavaLang.IsObject for BuildCompat_PrereleaseSdkCheck with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BuildCompat_PrereleaseSdkCheck with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLangAnnotation.IsAnnotation for BuildCompat_PrereleaseSdkCheck with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend BuildCompat_PrereleaseSdkCheck with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] BuildCompat_PrereleaseSdkCheck::cast(
  obj : T,
) -> BuildCompat_PrereleaseSdkCheck? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.core.os.BuildCompat$PrereleaseSdkCheck.annotationType`.
pub fn BuildCompat_PrereleaseSdkCheck::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> BuildCompat_PrereleaseSdkCheck raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/core/os/BuildCompat$PrereleaseSdkCheck"],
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
  BuildCompat_PrereleaseSdkCheck::from_jobject(__proxy)
}
