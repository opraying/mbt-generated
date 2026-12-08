///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewClientCompat.SafeBrowsingThreat>
/// java: androidx.webkit.WebViewClientCompat$SafeBrowsingThreat
pub struct WebViewClientCompat_SafeBrowsingThreat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WebViewClientCompat_SafeBrowsingThreat with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WebViewClientCompat_SafeBrowsingThreat with fn from_jobject(
  obj,
) {
  WebViewClientCompat_SafeBrowsingThreat(obj)
}

///|
pub impl @JniRuntime.JavaObject for WebViewClientCompat_SafeBrowsingThreat with fn static_class_name() {
  Some(b"androidx/webkit/WebViewClientCompat$SafeBrowsingThreat")
}

///|
pub impl Eq for WebViewClientCompat_SafeBrowsingThreat with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for WebViewClientCompat_SafeBrowsingThreat with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WebViewClientCompat_SafeBrowsingThreat with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WebViewClientCompat_SafeBrowsingThreat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WebViewClientCompat_SafeBrowsingThreat with Eq::{equal, not_equal}

///|
pub extend WebViewClientCompat_SafeBrowsingThreat with Hash::{
  hash_combine,
  hash,
}

///|
pub extend WebViewClientCompat_SafeBrowsingThreat with Show::{output, to_string}

///|
pub impl @debug.Debug for WebViewClientCompat_SafeBrowsingThreat with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "WebViewClientCompat_SafeBrowsingThreat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WebViewClientCompat_SafeBrowsingThreat with @debug.Debug::{to_repr}

///|
pub(open) trait IsWebViewClientCompat_SafeBrowsingThreat {
  fn as_web_view_client_compat_safe_browsing_threat(Self) -> WebViewClientCompat_SafeBrowsingThreat
}

///|
pub impl IsWebViewClientCompat_SafeBrowsingThreat for WebViewClientCompat_SafeBrowsingThreat with fn as_web_view_client_compat_safe_browsing_threat(
  self,
) {
  self
}

///|
pub extend WebViewClientCompat_SafeBrowsingThreat with IsWebViewClientCompat_SafeBrowsingThreat::{
  as_web_view_client_compat_safe_browsing_threat,
}

///|
pub impl @JavaLang.IsObject for WebViewClientCompat_SafeBrowsingThreat with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WebViewClientCompat_SafeBrowsingThreat with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLangAnnotation.IsAnnotation for WebViewClientCompat_SafeBrowsingThreat with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend WebViewClientCompat_SafeBrowsingThreat with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] WebViewClientCompat_SafeBrowsingThreat::cast(
  obj : T,
) -> WebViewClientCompat_SafeBrowsingThreat? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.webkit.WebViewClientCompat$SafeBrowsingThreat.annotationType`.
pub fn WebViewClientCompat_SafeBrowsingThreat::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> WebViewClientCompat_SafeBrowsingThreat raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/webkit/WebViewClientCompat$SafeBrowsingThreat"],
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
  WebViewClientCompat_SafeBrowsingThreat::from_jobject(__proxy)
}
