///|
/// Callback interface supplied to `#postVisualStateCallback` for receiving notifications about the visual state.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView.VisualStateCallback>
/// java: android.webkit.WebView$VisualStateCallback
pub struct WebView_VisualStateCallback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WebView_VisualStateCallback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WebView_VisualStateCallback with fn from_jobject(
  obj,
) {
  WebView_VisualStateCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for WebView_VisualStateCallback with fn static_class_name() {
  Some(b"android/webkit/WebView$VisualStateCallback")
}

///|
pub impl Eq for WebView_VisualStateCallback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WebView_VisualStateCallback with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WebView_VisualStateCallback with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WebView_VisualStateCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WebView_VisualStateCallback with Eq::{equal, not_equal}

///|
pub extend WebView_VisualStateCallback with Hash::{hash_combine, hash}

///|
pub extend WebView_VisualStateCallback with Show::{output, to_string}

///|
pub impl @debug.Debug for WebView_VisualStateCallback with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WebView_VisualStateCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WebView_VisualStateCallback with @debug.Debug::{to_repr}

///|
pub(open) trait IsWebView_VisualStateCallback {
  fn as_web_view_visual_state_callback(Self) -> WebView_VisualStateCallback
}

///|
pub impl IsWebView_VisualStateCallback for WebView_VisualStateCallback with fn as_web_view_visual_state_callback(
  self,
) {
  self
}

///|
pub extend WebView_VisualStateCallback with IsWebView_VisualStateCallback::{
  as_web_view_visual_state_callback,
}

///|
pub impl @JavaLang.IsObject for WebView_VisualStateCallback with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WebView_VisualStateCallback with @JavaLang.IsObject::{as_object}

///|
let m_web_view_visual_state_callback__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView$VisualStateCallback", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebView.VisualStateCallback#VisualStateCallback()>
pub fn WebView_VisualStateCallback::new() -> WebView_VisualStateCallback {
  let made = m_web_view_visual_state_callback__new.invoke_new_0()
  match made {
    Some(obj) => WebView_VisualStateCallback::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WebView_VisualStateCallback::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_web_view_visual_state_callback__on_complete : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView$VisualStateCallback", b"onComplete", b"(J)V", false,
)

///|
/// Invoked when the visual state is ready to be drawn in the next `#onDraw`.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView.VisualStateCallback#onComplete(long)>
pub fn WebView_VisualStateCallback::on_complete(
  self : WebView_VisualStateCallback,
  request_id : Int64,
) -> Unit {
  m_web_view_visual_state_callback__on_complete.invoke_void_i64(
    self.0,
    request_id,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] WebView_VisualStateCallback::cast(
  obj : T,
) -> WebView_VisualStateCallback? {
  @JniRuntime.cast(obj.as_jobject())
}
