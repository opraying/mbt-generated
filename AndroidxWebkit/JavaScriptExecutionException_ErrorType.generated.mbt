///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/JavaScriptExecutionException.ErrorType>
/// java: androidx.webkit.JavaScriptExecutionException$ErrorType
pub struct JavaScriptExecutionException_ErrorType(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for JavaScriptExecutionException_ErrorType with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for JavaScriptExecutionException_ErrorType with fn from_jobject(
  obj,
) {
  JavaScriptExecutionException_ErrorType(obj)
}

///|
pub impl @JniRuntime.JavaObject for JavaScriptExecutionException_ErrorType with fn static_class_name() {
  Some(b"androidx/webkit/JavaScriptExecutionException$ErrorType")
}

///|
pub impl Eq for JavaScriptExecutionException_ErrorType with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for JavaScriptExecutionException_ErrorType with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for JavaScriptExecutionException_ErrorType with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend JavaScriptExecutionException_ErrorType with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend JavaScriptExecutionException_ErrorType with Eq::{equal, not_equal}

///|
pub extend JavaScriptExecutionException_ErrorType with Hash::{
  hash_combine,
  hash,
}

///|
pub extend JavaScriptExecutionException_ErrorType with Show::{output, to_string}

///|
pub impl @debug.Debug for JavaScriptExecutionException_ErrorType with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "JavaScriptExecutionException_ErrorType",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend JavaScriptExecutionException_ErrorType with @debug.Debug::{to_repr}

///|
pub(open) trait IsJavaScriptExecutionException_ErrorType {
  fn as_java_script_execution_exception_error_type(Self) -> JavaScriptExecutionException_ErrorType
}

///|
pub impl IsJavaScriptExecutionException_ErrorType for JavaScriptExecutionException_ErrorType with fn as_java_script_execution_exception_error_type(
  self,
) {
  self
}

///|
pub extend JavaScriptExecutionException_ErrorType with IsJavaScriptExecutionException_ErrorType::{
  as_java_script_execution_exception_error_type,
}

///|
pub impl @JavaLang.IsObject for JavaScriptExecutionException_ErrorType with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend JavaScriptExecutionException_ErrorType with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLangAnnotation.IsAnnotation for JavaScriptExecutionException_ErrorType with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend JavaScriptExecutionException_ErrorType with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] JavaScriptExecutionException_ErrorType::cast(
  obj : T,
) -> JavaScriptExecutionException_ErrorType? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.webkit.JavaScriptExecutionException$ErrorType.annotationType`.
pub fn JavaScriptExecutionException_ErrorType::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> JavaScriptExecutionException_ErrorType raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/webkit/JavaScriptExecutionException$ErrorType"],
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
  JavaScriptExecutionException_ErrorType::from_jobject(__proxy)
}
