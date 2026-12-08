///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewBuilder.Experimental>
/// java: androidx.webkit.WebViewBuilder$Experimental
pub struct WebViewBuilder_Experimental(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WebViewBuilder_Experimental with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WebViewBuilder_Experimental with fn from_jobject(
  obj,
) {
  WebViewBuilder_Experimental(obj)
}

///|
pub impl @JniRuntime.JavaObject for WebViewBuilder_Experimental with fn static_class_name() {
  Some(b"androidx/webkit/WebViewBuilder$Experimental")
}

///|
pub impl Eq for WebViewBuilder_Experimental with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WebViewBuilder_Experimental with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WebViewBuilder_Experimental with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WebViewBuilder_Experimental with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WebViewBuilder_Experimental with Eq::{equal, not_equal}

///|
pub extend WebViewBuilder_Experimental with Hash::{hash_combine, hash}

///|
pub extend WebViewBuilder_Experimental with Show::{output, to_string}

///|
pub impl @debug.Debug for WebViewBuilder_Experimental with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WebViewBuilder_Experimental",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WebViewBuilder_Experimental with @debug.Debug::{to_repr}

///|
pub(open) trait IsWebViewBuilder_Experimental {
  fn as_web_view_builder_experimental(Self) -> WebViewBuilder_Experimental
}

///|
pub impl IsWebViewBuilder_Experimental for WebViewBuilder_Experimental with fn as_web_view_builder_experimental(
  self,
) {
  self
}

///|
pub extend WebViewBuilder_Experimental with IsWebViewBuilder_Experimental::{
  as_web_view_builder_experimental,
}

///|
pub impl @JavaLang.IsObject for WebViewBuilder_Experimental with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WebViewBuilder_Experimental with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLangAnnotation.IsAnnotation for WebViewBuilder_Experimental with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend WebViewBuilder_Experimental with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] WebViewBuilder_Experimental::cast(
  obj : T,
) -> WebViewBuilder_Experimental? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.webkit.WebViewBuilder$Experimental.annotationType`.
pub fn WebViewBuilder_Experimental::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> WebViewBuilder_Experimental raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/webkit/WebViewBuilder$Experimental"],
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
  WebViewBuilder_Experimental::from_jobject(__proxy)
}
