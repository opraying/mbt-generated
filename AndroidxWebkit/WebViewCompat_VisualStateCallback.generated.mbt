///|
/// Callback interface supplied to `#postVisualStateCallback` for receiving notifications about the visual state.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewCompat.VisualStateCallback>
/// java: androidx.webkit.WebViewCompat$VisualStateCallback
pub struct WebViewCompat_VisualStateCallback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WebViewCompat_VisualStateCallback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WebViewCompat_VisualStateCallback with fn from_jobject(
  obj,
) {
  WebViewCompat_VisualStateCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for WebViewCompat_VisualStateCallback with fn static_class_name() {
  Some(b"androidx/webkit/WebViewCompat$VisualStateCallback")
}

///|
pub impl Eq for WebViewCompat_VisualStateCallback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WebViewCompat_VisualStateCallback with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WebViewCompat_VisualStateCallback with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WebViewCompat_VisualStateCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WebViewCompat_VisualStateCallback with Eq::{equal, not_equal}

///|
pub extend WebViewCompat_VisualStateCallback with Hash::{hash_combine, hash}

///|
pub extend WebViewCompat_VisualStateCallback with Show::{output, to_string}

///|
pub impl @debug.Debug for WebViewCompat_VisualStateCallback with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "WebViewCompat_VisualStateCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WebViewCompat_VisualStateCallback with @debug.Debug::{to_repr}

///|
pub(open) trait IsWebViewCompat_VisualStateCallback {
  fn as_web_view_compat_visual_state_callback(Self) -> WebViewCompat_VisualStateCallback
}

///|
pub impl IsWebViewCompat_VisualStateCallback for WebViewCompat_VisualStateCallback with fn as_web_view_compat_visual_state_callback(
  self,
) {
  self
}

///|
pub extend WebViewCompat_VisualStateCallback with IsWebViewCompat_VisualStateCallback::{
  as_web_view_compat_visual_state_callback,
}

///|
pub impl @JavaLang.IsObject for WebViewCompat_VisualStateCallback with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WebViewCompat_VisualStateCallback with @JavaLang.IsObject::{
  as_object,
}

///|
let m_web_view_compat_visual_state_callback__on_complete : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewCompat$VisualStateCallback", b"onComplete", b"(J)V", false,
)

///|
/// Invoked when the visual state is ready to be drawn in the next `WebView#onDraw`.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewCompat.VisualStateCallback#onComplete(long)>
pub fn WebViewCompat_VisualStateCallback::on_complete(
  self : WebViewCompat_VisualStateCallback,
  request_id : Int64,
) -> Unit {
  m_web_view_compat_visual_state_callback__on_complete.invoke_void_i64(
    self.0,
    request_id,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] WebViewCompat_VisualStateCallback::cast(
  obj : T,
) -> WebViewCompat_VisualStateCallback? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.webkit.WebViewCompat$VisualStateCallback.onComplete`.
pub fn WebViewCompat_VisualStateCallback::implement(
  on_complete : (Int64) -> Unit raise?,
) -> WebViewCompat_VisualStateCallback raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/webkit/WebViewCompat$VisualStateCallback"],
    (__sig, __args) => {
      if __sig == "onComplete(J)V" && __args.length() >= 1 {
        let __a0 = @JniRuntime.unbox_long(__args[0])
        on_complete(__a0)
        None
      } else {
        None
      }
    },
  )
  WebViewCompat_VisualStateCallback::from_jobject(__proxy)
}
