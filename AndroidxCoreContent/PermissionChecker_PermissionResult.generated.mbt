///|
/// Docs: <https://developer.android.com/reference/androidx/core/content/PermissionChecker.PermissionResult>
/// java: androidx.core.content.PermissionChecker$PermissionResult
pub struct PermissionChecker_PermissionResult(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PermissionChecker_PermissionResult with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PermissionChecker_PermissionResult with fn from_jobject(
  obj,
) {
  PermissionChecker_PermissionResult(obj)
}

///|
pub impl @JniRuntime.JavaObject for PermissionChecker_PermissionResult with fn static_class_name() {
  Some(b"androidx/core/content/PermissionChecker$PermissionResult")
}

///|
pub impl Eq for PermissionChecker_PermissionResult with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PermissionChecker_PermissionResult with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PermissionChecker_PermissionResult with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PermissionChecker_PermissionResult with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PermissionChecker_PermissionResult with Eq::{equal, not_equal}

///|
pub extend PermissionChecker_PermissionResult with Hash::{hash_combine, hash}

///|
pub extend PermissionChecker_PermissionResult with Show::{output, to_string}

///|
pub impl @debug.Debug for PermissionChecker_PermissionResult with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "PermissionChecker_PermissionResult",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PermissionChecker_PermissionResult with @debug.Debug::{to_repr}

///|
pub(open) trait IsPermissionChecker_PermissionResult {
  fn as_permission_checker_permission_result(Self) -> PermissionChecker_PermissionResult
}

///|
pub impl IsPermissionChecker_PermissionResult for PermissionChecker_PermissionResult with fn as_permission_checker_permission_result(
  self,
) {
  self
}

///|
pub extend PermissionChecker_PermissionResult with IsPermissionChecker_PermissionResult::{
  as_permission_checker_permission_result,
}

///|
pub impl @JavaLang.IsObject for PermissionChecker_PermissionResult with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PermissionChecker_PermissionResult with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLangAnnotation.IsAnnotation for PermissionChecker_PermissionResult with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend PermissionChecker_PermissionResult with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] PermissionChecker_PermissionResult::cast(
  obj : T,
) -> PermissionChecker_PermissionResult? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.core.content.PermissionChecker$PermissionResult.annotationType`.
pub fn PermissionChecker_PermissionResult::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> PermissionChecker_PermissionResult raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/core/content/PermissionChecker$PermissionResult"],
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
  PermissionChecker_PermissionResult::from_jobject(__proxy)
}
