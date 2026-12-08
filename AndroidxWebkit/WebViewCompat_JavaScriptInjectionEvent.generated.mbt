///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewCompat.JavaScriptInjectionEvent>
/// java: androidx.webkit.WebViewCompat$JavaScriptInjectionEvent
pub struct WebViewCompat_JavaScriptInjectionEvent(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WebViewCompat_JavaScriptInjectionEvent with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WebViewCompat_JavaScriptInjectionEvent with fn from_jobject(
  obj,
) {
  WebViewCompat_JavaScriptInjectionEvent(obj)
}

///|
pub impl @JniRuntime.JavaObject for WebViewCompat_JavaScriptInjectionEvent with fn static_class_name() {
  Some(b"androidx/webkit/WebViewCompat$JavaScriptInjectionEvent")
}

///|
pub impl Eq for WebViewCompat_JavaScriptInjectionEvent with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for WebViewCompat_JavaScriptInjectionEvent with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WebViewCompat_JavaScriptInjectionEvent with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WebViewCompat_JavaScriptInjectionEvent with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WebViewCompat_JavaScriptInjectionEvent with Eq::{equal, not_equal}

///|
pub extend WebViewCompat_JavaScriptInjectionEvent with Hash::{
  hash_combine,
  hash,
}

///|
pub extend WebViewCompat_JavaScriptInjectionEvent with Show::{output, to_string}

///|
pub impl @debug.Debug for WebViewCompat_JavaScriptInjectionEvent with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "WebViewCompat_JavaScriptInjectionEvent",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WebViewCompat_JavaScriptInjectionEvent with @debug.Debug::{to_repr}

///|
pub(open) trait IsWebViewCompat_JavaScriptInjectionEvent {
  fn as_web_view_compat_java_script_injection_event(Self) -> WebViewCompat_JavaScriptInjectionEvent
}

///|
pub impl IsWebViewCompat_JavaScriptInjectionEvent for WebViewCompat_JavaScriptInjectionEvent with fn as_web_view_compat_java_script_injection_event(
  self,
) {
  self
}

///|
pub extend WebViewCompat_JavaScriptInjectionEvent with IsWebViewCompat_JavaScriptInjectionEvent::{
  as_web_view_compat_java_script_injection_event,
}

///|
pub impl @JavaLang.IsObject for WebViewCompat_JavaScriptInjectionEvent with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WebViewCompat_JavaScriptInjectionEvent with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLangAnnotation.IsAnnotation for WebViewCompat_JavaScriptInjectionEvent with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend WebViewCompat_JavaScriptInjectionEvent with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] WebViewCompat_JavaScriptInjectionEvent::cast(
  obj : T,
) -> WebViewCompat_JavaScriptInjectionEvent? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.webkit.WebViewCompat$JavaScriptInjectionEvent.annotationType`.
pub fn WebViewCompat_JavaScriptInjectionEvent::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> WebViewCompat_JavaScriptInjectionEvent raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/webkit/WebViewCompat$JavaScriptInjectionEvent"],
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
  WebViewCompat_JavaScriptInjectionEvent::from_jobject(__proxy)
}
