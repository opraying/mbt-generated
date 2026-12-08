///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature.WebViewSupportFeature>
/// java: androidx.webkit.WebViewFeature$WebViewSupportFeature
pub struct WebViewFeature_WebViewSupportFeature(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WebViewFeature_WebViewSupportFeature with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WebViewFeature_WebViewSupportFeature with fn from_jobject(
  obj,
) {
  WebViewFeature_WebViewSupportFeature(obj)
}

///|
pub impl @JniRuntime.JavaObject for WebViewFeature_WebViewSupportFeature with fn static_class_name() {
  Some(b"androidx/webkit/WebViewFeature$WebViewSupportFeature")
}

///|
pub impl Eq for WebViewFeature_WebViewSupportFeature with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WebViewFeature_WebViewSupportFeature with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WebViewFeature_WebViewSupportFeature with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WebViewFeature_WebViewSupportFeature with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WebViewFeature_WebViewSupportFeature with Eq::{equal, not_equal}

///|
pub extend WebViewFeature_WebViewSupportFeature with Hash::{hash_combine, hash}

///|
pub extend WebViewFeature_WebViewSupportFeature with Show::{output, to_string}

///|
pub impl @debug.Debug for WebViewFeature_WebViewSupportFeature with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "WebViewFeature_WebViewSupportFeature",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WebViewFeature_WebViewSupportFeature with @debug.Debug::{to_repr}

///|
pub(open) trait IsWebViewFeature_WebViewSupportFeature {
  fn as_web_view_feature_web_view_support_feature(Self) -> WebViewFeature_WebViewSupportFeature
}

///|
pub impl IsWebViewFeature_WebViewSupportFeature for WebViewFeature_WebViewSupportFeature with fn as_web_view_feature_web_view_support_feature(
  self,
) {
  self
}

///|
pub extend WebViewFeature_WebViewSupportFeature with IsWebViewFeature_WebViewSupportFeature::{
  as_web_view_feature_web_view_support_feature,
}

///|
pub impl @JavaLang.IsObject for WebViewFeature_WebViewSupportFeature with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WebViewFeature_WebViewSupportFeature with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLangAnnotation.IsAnnotation for WebViewFeature_WebViewSupportFeature with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend WebViewFeature_WebViewSupportFeature with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] WebViewFeature_WebViewSupportFeature::cast(
  obj : T,
) -> WebViewFeature_WebViewSupportFeature? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.webkit.WebViewFeature$WebViewSupportFeature.annotationType`.
pub fn WebViewFeature_WebViewSupportFeature::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> WebViewFeature_WebViewSupportFeature raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/webkit/WebViewFeature$WebViewSupportFeature"],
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
  WebViewFeature_WebViewSupportFeature::from_jobject(__proxy)
}
