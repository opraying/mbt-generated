///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature.WebViewStartupFeature>
/// java: androidx.webkit.WebViewFeature$WebViewStartupFeature
pub struct WebViewFeature_WebViewStartupFeature(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WebViewFeature_WebViewStartupFeature with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WebViewFeature_WebViewStartupFeature with fn from_jobject(
  obj,
) {
  WebViewFeature_WebViewStartupFeature(obj)
}

///|
pub impl @JniRuntime.JavaObject for WebViewFeature_WebViewStartupFeature with fn static_class_name() {
  Some(b"androidx/webkit/WebViewFeature$WebViewStartupFeature")
}

///|
pub impl Eq for WebViewFeature_WebViewStartupFeature with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WebViewFeature_WebViewStartupFeature with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WebViewFeature_WebViewStartupFeature with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WebViewFeature_WebViewStartupFeature with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WebViewFeature_WebViewStartupFeature with Eq::{equal, not_equal}

///|
pub extend WebViewFeature_WebViewStartupFeature with Hash::{hash_combine, hash}

///|
pub extend WebViewFeature_WebViewStartupFeature with Show::{output, to_string}

///|
pub impl @debug.Debug for WebViewFeature_WebViewStartupFeature with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "WebViewFeature_WebViewStartupFeature",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WebViewFeature_WebViewStartupFeature with @debug.Debug::{to_repr}

///|
pub(open) trait IsWebViewFeature_WebViewStartupFeature {
  fn as_web_view_feature_web_view_startup_feature(Self) -> WebViewFeature_WebViewStartupFeature
}

///|
pub impl IsWebViewFeature_WebViewStartupFeature for WebViewFeature_WebViewStartupFeature with fn as_web_view_feature_web_view_startup_feature(
  self,
) {
  self
}

///|
pub extend WebViewFeature_WebViewStartupFeature with IsWebViewFeature_WebViewStartupFeature::{
  as_web_view_feature_web_view_startup_feature,
}

///|
pub impl @JavaLang.IsObject for WebViewFeature_WebViewStartupFeature with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WebViewFeature_WebViewStartupFeature with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLangAnnotation.IsAnnotation for WebViewFeature_WebViewStartupFeature with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend WebViewFeature_WebViewStartupFeature with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] WebViewFeature_WebViewStartupFeature::cast(
  obj : T,
) -> WebViewFeature_WebViewStartupFeature? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.webkit.WebViewFeature$WebViewStartupFeature.annotationType`.
pub fn WebViewFeature_WebViewStartupFeature::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> WebViewFeature_WebViewStartupFeature raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/webkit/WebViewFeature$WebViewStartupFeature"],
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
  WebViewFeature_WebViewStartupFeature::from_jobject(__proxy)
}
