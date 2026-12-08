///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewCompat.ExperimentalAsyncStartUp>
/// java: androidx.webkit.WebViewCompat$ExperimentalAsyncStartUp
pub struct WebViewCompat_ExperimentalAsyncStartUp(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WebViewCompat_ExperimentalAsyncStartUp with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WebViewCompat_ExperimentalAsyncStartUp with fn from_jobject(
  obj,
) {
  WebViewCompat_ExperimentalAsyncStartUp(obj)
}

///|
pub impl @JniRuntime.JavaObject for WebViewCompat_ExperimentalAsyncStartUp with fn static_class_name() {
  Some(b"androidx/webkit/WebViewCompat$ExperimentalAsyncStartUp")
}

///|
pub impl Eq for WebViewCompat_ExperimentalAsyncStartUp with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for WebViewCompat_ExperimentalAsyncStartUp with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WebViewCompat_ExperimentalAsyncStartUp with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WebViewCompat_ExperimentalAsyncStartUp with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WebViewCompat_ExperimentalAsyncStartUp with Eq::{equal, not_equal}

///|
pub extend WebViewCompat_ExperimentalAsyncStartUp with Hash::{
  hash_combine,
  hash,
}

///|
pub extend WebViewCompat_ExperimentalAsyncStartUp with Show::{output, to_string}

///|
pub impl @debug.Debug for WebViewCompat_ExperimentalAsyncStartUp with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "WebViewCompat_ExperimentalAsyncStartUp",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WebViewCompat_ExperimentalAsyncStartUp with @debug.Debug::{to_repr}

///|
pub(open) trait IsWebViewCompat_ExperimentalAsyncStartUp {
  fn as_web_view_compat_experimental_async_start_up(Self) -> WebViewCompat_ExperimentalAsyncStartUp
}

///|
pub impl IsWebViewCompat_ExperimentalAsyncStartUp for WebViewCompat_ExperimentalAsyncStartUp with fn as_web_view_compat_experimental_async_start_up(
  self,
) {
  self
}

///|
pub extend WebViewCompat_ExperimentalAsyncStartUp with IsWebViewCompat_ExperimentalAsyncStartUp::{
  as_web_view_compat_experimental_async_start_up,
}

///|
pub impl @JavaLang.IsObject for WebViewCompat_ExperimentalAsyncStartUp with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WebViewCompat_ExperimentalAsyncStartUp with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLangAnnotation.IsAnnotation for WebViewCompat_ExperimentalAsyncStartUp with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend WebViewCompat_ExperimentalAsyncStartUp with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] WebViewCompat_ExperimentalAsyncStartUp::cast(
  obj : T,
) -> WebViewCompat_ExperimentalAsyncStartUp? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.webkit.WebViewCompat$ExperimentalAsyncStartUp.annotationType`.
pub fn WebViewCompat_ExperimentalAsyncStartUp::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> WebViewCompat_ExperimentalAsyncStartUp raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/webkit/WebViewCompat$ExperimentalAsyncStartUp"],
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
  WebViewCompat_ExperimentalAsyncStartUp::from_jobject(__proxy)
}
