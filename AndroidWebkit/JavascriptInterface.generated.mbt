///|
/// Docs: <https://developer.android.com/reference/android/webkit/JavascriptInterface>
/// java: android.webkit.JavascriptInterface
pub struct JavascriptInterface(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for JavascriptInterface with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for JavascriptInterface with fn from_jobject(
  obj,
) {
  JavascriptInterface(obj)
}

///|
pub impl @JniRuntime.JavaObject for JavascriptInterface with fn static_class_name() {
  Some(b"android/webkit/JavascriptInterface")
}

///|
pub impl Eq for JavascriptInterface with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for JavascriptInterface with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for JavascriptInterface with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend JavascriptInterface with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend JavascriptInterface with Eq::{equal, not_equal}

///|
pub extend JavascriptInterface with Hash::{hash_combine, hash}

///|
pub extend JavascriptInterface with Show::{output, to_string}

///|
pub impl @debug.Debug for JavascriptInterface with fn to_repr(self) {
  @debug.Repr::opaque_(
    "JavascriptInterface",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend JavascriptInterface with @debug.Debug::{to_repr}

///|
pub(open) trait IsJavascriptInterface {
  fn as_javascript_interface(Self) -> JavascriptInterface
}

///|
pub impl IsJavascriptInterface for JavascriptInterface with fn as_javascript_interface(
  self,
) {
  self
}

///|
pub extend JavascriptInterface with IsJavascriptInterface::{
  as_javascript_interface,
}

///|
pub impl @JavaLang.IsObject for JavascriptInterface with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend JavascriptInterface with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLangAnnotation.IsAnnotation for JavascriptInterface with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend JavascriptInterface with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] JavascriptInterface::cast(
  obj : T,
) -> JavascriptInterface? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.webkit.JavascriptInterface.annotationType`.
pub fn JavascriptInterface::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> JavascriptInterface raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/webkit/JavascriptInterface"],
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
  JavascriptInterface::from_jobject(__proxy)
}
