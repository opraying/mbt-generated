///|
/// WebViewRenderProcess provides an opaque handle to a `WebView` renderer.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/webkit/WebViewRenderProcess>
/// java: android.webkit.WebViewRenderProcess
pub struct WebViewRenderProcess(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WebViewRenderProcess with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WebViewRenderProcess with fn from_jobject(
  obj,
) {
  WebViewRenderProcess(obj)
}

///|
pub impl @JniRuntime.JavaObject for WebViewRenderProcess with fn static_class_name() {
  Some(b"android/webkit/WebViewRenderProcess")
}

///|
pub impl Eq for WebViewRenderProcess with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WebViewRenderProcess with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WebViewRenderProcess with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WebViewRenderProcess with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WebViewRenderProcess with Eq::{equal, not_equal}

///|
pub extend WebViewRenderProcess with Hash::{hash_combine, hash}

///|
pub extend WebViewRenderProcess with Show::{output, to_string}

///|
pub impl @debug.Debug for WebViewRenderProcess with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WebViewRenderProcess",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WebViewRenderProcess with @debug.Debug::{to_repr}

///|
pub(open) trait IsWebViewRenderProcess {
  fn as_web_view_render_process(Self) -> WebViewRenderProcess
}

///|
pub impl IsWebViewRenderProcess for WebViewRenderProcess with fn as_web_view_render_process(
  self,
) {
  self
}

///|
pub extend WebViewRenderProcess with IsWebViewRenderProcess::{
  as_web_view_render_process,
}

///|
pub impl @JavaLang.IsObject for WebViewRenderProcess with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WebViewRenderProcess with @JavaLang.IsObject::{as_object}

///|
let m_web_view_render_process__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebViewRenderProcess", b"<init>", b"()V", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/webkit/WebViewRenderProcess#WebViewRenderProcess()>
pub fn WebViewRenderProcess::new() -> WebViewRenderProcess raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let made = m_web_view_render_process__new.invoke_new_0()
  match made {
    Some(obj) => WebViewRenderProcess::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WebViewRenderProcess::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn WebViewRenderProcess::new_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_web_view_render_process__terminate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebViewRenderProcess", b"terminate", b"()Z", false,
)

///|
/// Cause this renderer to terminate.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/webkit/WebViewRenderProcess#terminate()>
pub fn WebViewRenderProcess::terminate(
  self : WebViewRenderProcess,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_web_view_render_process__terminate.invoke_bool_0(self.0)
  value
}

///|
pub fn WebViewRenderProcess::terminate_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] WebViewRenderProcess::cast(
  obj : T,
) -> WebViewRenderProcess? {
  @JniRuntime.cast(obj.as_jobject())
}
