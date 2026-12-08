///|
/// A callback interface used by the host application to notify the current page that its custom view has been dismissed.
/// Docs: <https://developer.android.com/reference/android/webkit/WebChromeClient.CustomViewCallback>
/// java: android.webkit.WebChromeClient$CustomViewCallback
pub struct WebChromeClient_CustomViewCallback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WebChromeClient_CustomViewCallback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WebChromeClient_CustomViewCallback with fn from_jobject(
  obj,
) {
  WebChromeClient_CustomViewCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for WebChromeClient_CustomViewCallback with fn static_class_name() {
  Some(b"android/webkit/WebChromeClient$CustomViewCallback")
}

///|
pub impl Eq for WebChromeClient_CustomViewCallback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WebChromeClient_CustomViewCallback with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WebChromeClient_CustomViewCallback with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WebChromeClient_CustomViewCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WebChromeClient_CustomViewCallback with Eq::{equal, not_equal}

///|
pub extend WebChromeClient_CustomViewCallback with Hash::{hash_combine, hash}

///|
pub extend WebChromeClient_CustomViewCallback with Show::{output, to_string}

///|
pub impl @debug.Debug for WebChromeClient_CustomViewCallback with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "WebChromeClient_CustomViewCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WebChromeClient_CustomViewCallback with @debug.Debug::{to_repr}

///|
pub(open) trait IsWebChromeClient_CustomViewCallback {
  fn as_web_chrome_client_custom_view_callback(Self) -> WebChromeClient_CustomViewCallback
}

///|
pub impl IsWebChromeClient_CustomViewCallback for WebChromeClient_CustomViewCallback with fn as_web_chrome_client_custom_view_callback(
  self,
) {
  self
}

///|
pub extend WebChromeClient_CustomViewCallback with IsWebChromeClient_CustomViewCallback::{
  as_web_chrome_client_custom_view_callback,
}

///|
pub impl @JavaLang.IsObject for WebChromeClient_CustomViewCallback with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WebChromeClient_CustomViewCallback with @JavaLang.IsObject::{
  as_object,
}

///|
let m_web_chrome_client_custom_view_callback__on_custom_view_hidden : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebChromeClient$CustomViewCallback", b"onCustomViewHidden", b"()V",
  false,
)

///|
/// Invoked when the host application dismisses the custom view.
/// Docs: <https://developer.android.com/reference/android/webkit/WebChromeClient.CustomViewCallback#onCustomViewHidden()>
pub fn WebChromeClient_CustomViewCallback::on_custom_view_hidden(
  self : WebChromeClient_CustomViewCallback,
) -> Unit {
  m_web_chrome_client_custom_view_callback__on_custom_view_hidden.invoke_void_0(
    self.0,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] WebChromeClient_CustomViewCallback::cast(
  obj : T,
) -> WebChromeClient_CustomViewCallback? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.webkit.WebChromeClient$CustomViewCallback.onCustomViewHidden`.
pub fn WebChromeClient_CustomViewCallback::implement(
  on_custom_view_hidden : () -> Unit raise?,
) -> WebChromeClient_CustomViewCallback raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/webkit/WebChromeClient$CustomViewCallback"],
    (__sig, _args) => {
      if __sig == "onCustomViewHidden()V" {
        on_custom_view_hidden()
        None
      } else {
        None
      }
    },
  )
  WebChromeClient_CustomViewCallback::from_jobject(__proxy)
}
