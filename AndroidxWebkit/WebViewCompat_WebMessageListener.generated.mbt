///|
/// This listener receives messages sent on the JavaScript object which was injected by #addWebMessageListener(WebView, String, Set, WebMessageListener)}.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewCompat.WebMessageListener>
/// java: androidx.webkit.WebViewCompat$WebMessageListener
pub struct WebViewCompat_WebMessageListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WebViewCompat_WebMessageListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WebViewCompat_WebMessageListener with fn from_jobject(
  obj,
) {
  WebViewCompat_WebMessageListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for WebViewCompat_WebMessageListener with fn static_class_name() {
  Some(b"androidx/webkit/WebViewCompat$WebMessageListener")
}

///|
pub impl Eq for WebViewCompat_WebMessageListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WebViewCompat_WebMessageListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WebViewCompat_WebMessageListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WebViewCompat_WebMessageListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WebViewCompat_WebMessageListener with Eq::{equal, not_equal}

///|
pub extend WebViewCompat_WebMessageListener with Hash::{hash_combine, hash}

///|
pub extend WebViewCompat_WebMessageListener with Show::{output, to_string}

///|
pub impl @debug.Debug for WebViewCompat_WebMessageListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WebViewCompat_WebMessageListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WebViewCompat_WebMessageListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsWebViewCompat_WebMessageListener {
  fn as_web_view_compat_web_message_listener(Self) -> WebViewCompat_WebMessageListener
}

///|
pub impl IsWebViewCompat_WebMessageListener for WebViewCompat_WebMessageListener with fn as_web_view_compat_web_message_listener(
  self,
) {
  self
}

///|
pub extend WebViewCompat_WebMessageListener with IsWebViewCompat_WebMessageListener::{
  as_web_view_compat_web_message_listener,
}

///|
pub impl @JavaLang.IsObject for WebViewCompat_WebMessageListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WebViewCompat_WebMessageListener with @JavaLang.IsObject::{as_object}

///|
let m_web_view_compat_web_message_listener__on_post_message : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewCompat$WebMessageListener", b"onPostMessage", b"(Landroid/webkit/WebView;Landroidx/webkit/WebMessageCompat;Landroid/net/Uri;ZLandroidx/webkit/JavaScriptReplyProxy;)V",
  false,
)

///|
/// Receives a message sent by a `postMessage()` on the injected JavaScript object.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewCompat.WebMessageListener#onPostMessage(android.webkit.WebView,%20androidx.webkit.WebMessageCompat,%20android.net.Uri,%20boolean,%20androidx.webkit.JavaScriptReplyProxy)>
pub fn[
  T0 : @AndroidWebkit.IsWebView,
  T1 : IsWebMessageCompat,
  T2 : @AndroidNet.IsUri,
  T4 : IsJavaScriptReplyProxy,
] WebViewCompat_WebMessageListener::on_post_message(
  self : WebViewCompat_WebMessageListener,
  view : T0,
  message : T1,
  source_origin : T2,
  is_main_frame : Bool,
  reply_proxy : T4,
) -> Unit {
  let args = m_web_view_compat_web_message_listener__on_post_message.borrow_args(
    5,
  )
  let held0 = view.as_web_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = message.as_web_message_compat().as_jobject()
  args.set_obj(1, held1)
  let held2 = source_origin.as_uri().as_jobject()
  args.set_obj(2, held2)
  args.set_bool(3, is_main_frame)
  let held4 = reply_proxy.as_java_script_reply_proxy().as_jobject()
  args.set_obj(4, held4)
  m_web_view_compat_web_message_listener__on_post_message.invoke_void(
    self.0,
    args,
  )
  m_web_view_compat_web_message_listener__on_post_message.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held4)
}

///|
pub fn[T : @JniRuntime.JavaObject] WebViewCompat_WebMessageListener::cast(
  obj : T,
) -> WebViewCompat_WebMessageListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.webkit.WebViewCompat$WebMessageListener.onPostMessage`.
pub fn WebViewCompat_WebMessageListener::implement(
  on_post_message : (
    @AndroidWebkit.WebView,
    WebMessageCompat,
    @AndroidNet.Uri,
    Bool,
    JavaScriptReplyProxy,
  ) -> Unit raise?,
) -> WebViewCompat_WebMessageListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/webkit/WebViewCompat$WebMessageListener"],
    (__sig, __args) => {
      if __sig ==
        "onPostMessage(Landroid/webkit/WebView;Landroidx/webkit/WebMessageCompat;Landroid/net/Uri;ZLandroidx/webkit/JavaScriptReplyProxy;)V" &&
        __args.length() >= 5 {
        let __a0 : @AndroidWebkit.WebView = match __args[0] {
          None => {
            @JniRuntime.abort_null()
            @AndroidWebkit.WebView::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => @AndroidWebkit.WebView::from_jobject(obj)
        }
        let __a1 : WebMessageCompat = match __args[1] {
          None => {
            @JniRuntime.abort_null()
            WebMessageCompat::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => WebMessageCompat::from_jobject(obj)
        }
        let __a2 : @AndroidNet.Uri = match __args[2] {
          None => {
            @JniRuntime.abort_null()
            @AndroidNet.Uri::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => @AndroidNet.Uri::from_jobject(obj)
        }
        let __a3 = @JniRuntime.unbox_bool(__args[3])
        let __a4 : JavaScriptReplyProxy = match __args[4] {
          None => {
            @JniRuntime.abort_null()
            JavaScriptReplyProxy::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => JavaScriptReplyProxy::from_jobject(obj)
        }
        on_post_message(__a0, __a1, __a2, __a3, __a4)
        None
      } else {
        None
      }
    },
  )
  WebViewCompat_WebMessageListener::from_jobject(__proxy)
}
