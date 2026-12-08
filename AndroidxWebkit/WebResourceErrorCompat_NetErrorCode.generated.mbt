///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebResourceErrorCompat.NetErrorCode>
/// java: androidx.webkit.WebResourceErrorCompat$NetErrorCode
pub struct WebResourceErrorCompat_NetErrorCode(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WebResourceErrorCompat_NetErrorCode with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WebResourceErrorCompat_NetErrorCode with fn from_jobject(
  obj,
) {
  WebResourceErrorCompat_NetErrorCode(obj)
}

///|
pub impl @JniRuntime.JavaObject for WebResourceErrorCompat_NetErrorCode with fn static_class_name() {
  Some(b"androidx/webkit/WebResourceErrorCompat$NetErrorCode")
}

///|
pub impl Eq for WebResourceErrorCompat_NetErrorCode with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WebResourceErrorCompat_NetErrorCode with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WebResourceErrorCompat_NetErrorCode with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WebResourceErrorCompat_NetErrorCode with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WebResourceErrorCompat_NetErrorCode with Eq::{equal, not_equal}

///|
pub extend WebResourceErrorCompat_NetErrorCode with Hash::{hash_combine, hash}

///|
pub extend WebResourceErrorCompat_NetErrorCode with Show::{output, to_string}

///|
pub impl @debug.Debug for WebResourceErrorCompat_NetErrorCode with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "WebResourceErrorCompat_NetErrorCode",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WebResourceErrorCompat_NetErrorCode with @debug.Debug::{to_repr}

///|
pub(open) trait IsWebResourceErrorCompat_NetErrorCode {
  fn as_web_resource_error_compat_net_error_code(Self) -> WebResourceErrorCompat_NetErrorCode
}

///|
pub impl IsWebResourceErrorCompat_NetErrorCode for WebResourceErrorCompat_NetErrorCode with fn as_web_resource_error_compat_net_error_code(
  self,
) {
  self
}

///|
pub extend WebResourceErrorCompat_NetErrorCode with IsWebResourceErrorCompat_NetErrorCode::{
  as_web_resource_error_compat_net_error_code,
}

///|
pub impl @JavaLang.IsObject for WebResourceErrorCompat_NetErrorCode with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WebResourceErrorCompat_NetErrorCode with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLangAnnotation.IsAnnotation for WebResourceErrorCompat_NetErrorCode with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend WebResourceErrorCompat_NetErrorCode with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] WebResourceErrorCompat_NetErrorCode::cast(
  obj : T,
) -> WebResourceErrorCompat_NetErrorCode? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.webkit.WebResourceErrorCompat$NetErrorCode.annotationType`.
pub fn WebResourceErrorCompat_NetErrorCode::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> WebResourceErrorCompat_NetErrorCode raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/webkit/WebResourceErrorCompat$NetErrorCode"],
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
  WebResourceErrorCompat_NetErrorCode::from_jobject(__proxy)
}
