///|
/// Callback interface for `WebViewCompat#startUpWebView(Context, WebViewStartUpConfig, WebViewStartUpCallback)`.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewCompat.WebViewStartUpCallback>
/// java: androidx.webkit.WebViewCompat$WebViewStartUpCallback
pub struct WebViewCompat_WebViewStartUpCallback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WebViewCompat_WebViewStartUpCallback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WebViewCompat_WebViewStartUpCallback with fn from_jobject(
  obj,
) {
  WebViewCompat_WebViewStartUpCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for WebViewCompat_WebViewStartUpCallback with fn static_class_name() {
  Some(b"androidx/webkit/WebViewCompat$WebViewStartUpCallback")
}

///|
pub impl Eq for WebViewCompat_WebViewStartUpCallback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WebViewCompat_WebViewStartUpCallback with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WebViewCompat_WebViewStartUpCallback with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WebViewCompat_WebViewStartUpCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WebViewCompat_WebViewStartUpCallback with Eq::{equal, not_equal}

///|
pub extend WebViewCompat_WebViewStartUpCallback with Hash::{hash_combine, hash}

///|
pub extend WebViewCompat_WebViewStartUpCallback with Show::{output, to_string}

///|
pub impl @debug.Debug for WebViewCompat_WebViewStartUpCallback with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "WebViewCompat_WebViewStartUpCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WebViewCompat_WebViewStartUpCallback with @debug.Debug::{to_repr}

///|
pub(open) trait IsWebViewCompat_WebViewStartUpCallback {
  fn as_web_view_compat_web_view_start_up_callback(Self) -> WebViewCompat_WebViewStartUpCallback
}

///|
pub impl IsWebViewCompat_WebViewStartUpCallback for WebViewCompat_WebViewStartUpCallback with fn as_web_view_compat_web_view_start_up_callback(
  self,
) {
  self
}

///|
pub extend WebViewCompat_WebViewStartUpCallback with IsWebViewCompat_WebViewStartUpCallback::{
  as_web_view_compat_web_view_start_up_callback,
}

///|
pub impl @JavaLang.IsObject for WebViewCompat_WebViewStartUpCallback with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WebViewCompat_WebViewStartUpCallback with @JavaLang.IsObject::{
  as_object,
}

///|
let m_web_view_compat_web_view_start_up_callback__on_success : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewCompat$WebViewStartUpCallback", b"onSuccess", b"(Landroidx/webkit/WebViewStartUpResult;)V",
  false,
)

///|
/// Called when WebView startup completes successfully.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewCompat.WebViewStartUpCallback#onSuccess(androidx.webkit.WebViewStartUpResult)>
pub fn[T : IsWebViewStartUpResult] WebViewCompat_WebViewStartUpCallback::on_success(
  self : WebViewCompat_WebViewStartUpCallback,
  result : T,
) -> Unit {
  m_web_view_compat_web_view_start_up_callback__on_success.invoke_void_obj(
    self.0,
    result.as_web_view_start_up_result().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] WebViewCompat_WebViewStartUpCallback::cast(
  obj : T,
) -> WebViewCompat_WebViewStartUpCallback? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.webkit.WebViewCompat$WebViewStartUpCallback.onSuccess`.
pub fn WebViewCompat_WebViewStartUpCallback::implement(
  on_success : (WebViewStartUpResult) -> Unit raise?,
) -> WebViewCompat_WebViewStartUpCallback raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/webkit/WebViewCompat$WebViewStartUpCallback"],
    (__sig, __args) => {
      if __sig == "onSuccess(Landroidx/webkit/WebViewStartUpResult;)V" &&
        __args.length() >= 1 {
        let __a0 : WebViewStartUpResult = match __args[0] {
          None => {
            @JniRuntime.abort_null()
            WebViewStartUpResult::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => WebViewStartUpResult::from_jobject(obj)
        }
        on_success(__a0)
        None
      } else {
        None
      }
    },
  )
  WebViewCompat_WebViewStartUpCallback::from_jobject(__proxy)
}
