///|
/// This class represents the JavaScript object injected by WebViewCompat#addWebMessageListener(android.webkit.WebView, String, java.util.Set, WebViewCompat.WebMessageListener) WebViewCompat#addWebMessageListener}.
/// Docs: <https://developer.android.com/reference/androidx/webkit/JavaScriptReplyProxy>
/// java: androidx.webkit.JavaScriptReplyProxy
pub struct JavaScriptReplyProxy(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for JavaScriptReplyProxy with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for JavaScriptReplyProxy with fn from_jobject(
  obj,
) {
  JavaScriptReplyProxy(obj)
}

///|
pub impl @JniRuntime.JavaObject for JavaScriptReplyProxy with fn static_class_name() {
  Some(b"androidx/webkit/JavaScriptReplyProxy")
}

///|
pub impl Eq for JavaScriptReplyProxy with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for JavaScriptReplyProxy with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for JavaScriptReplyProxy with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend JavaScriptReplyProxy with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend JavaScriptReplyProxy with Eq::{equal, not_equal}

///|
pub extend JavaScriptReplyProxy with Hash::{hash_combine, hash}

///|
pub extend JavaScriptReplyProxy with Show::{output, to_string}

///|
pub impl @debug.Debug for JavaScriptReplyProxy with fn to_repr(self) {
  @debug.Repr::opaque_(
    "JavaScriptReplyProxy",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend JavaScriptReplyProxy with @debug.Debug::{to_repr}

///|
pub(open) trait IsJavaScriptReplyProxy {
  fn as_java_script_reply_proxy(Self) -> JavaScriptReplyProxy
}

///|
pub impl IsJavaScriptReplyProxy for JavaScriptReplyProxy with fn as_java_script_reply_proxy(
  self,
) {
  self
}

///|
pub extend JavaScriptReplyProxy with IsJavaScriptReplyProxy::{
  as_java_script_reply_proxy,
}

///|
pub impl @JavaLang.IsObject for JavaScriptReplyProxy with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend JavaScriptReplyProxy with @JavaLang.IsObject::{as_object}

///|
let m_java_script_reply_proxy__execute_java_script : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/JavaScriptReplyProxy", b"executeJavaScript", b"(Ljava/lang/String;Landroidx/webkit/WebViewOutcomeReceiver;)V",
  false,
)

///|
/// Executes JavaScript in the frame and world that sent this `JavaScriptReplyProxy`.
/// signature: (Ljava/lang/String;Landroidx/webkit/WebViewOutcomeReceiver<Ljava/lang/String;Landroidx/webkit/JavaScriptExecutionException;>;)V
/// Docs: <https://developer.android.com/reference/androidx/webkit/JavaScriptReplyProxy#executeJavaScript(java.lang.String,%20androidx.webkit.WebViewOutcomeReceiver)>
pub fn[T : IsWebViewOutcomeReceiver] JavaScriptReplyProxy::execute_java_script(
  self : JavaScriptReplyProxy,
  script : String,
  receiver : T?,
) -> Unit {
  let args = m_java_script_reply_proxy__execute_java_script.borrow_args(2)
  args.set_string(0, script)
  let held1 = match receiver {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_web_view_outcome_receiver().as_jobject()
  }
  args.set_obj(1, held1)
  m_java_script_reply_proxy__execute_java_script.invoke_void(self.0, args)
  args.drop_locals()
  m_java_script_reply_proxy__execute_java_script.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_java_script_reply_proxy__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/JavaScriptReplyProxy", b"<init>", b"()V", false,
)

///|
/// This class cannot be created by applications.
/// Docs: <https://developer.android.com/reference/androidx/webkit/JavaScriptReplyProxy#JavaScriptReplyProxy()>
pub fn JavaScriptReplyProxy::new() -> JavaScriptReplyProxy {
  let made = m_java_script_reply_proxy__new.invoke_new_0()
  match made {
    Some(obj) => JavaScriptReplyProxy::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      JavaScriptReplyProxy::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_java_script_reply_proxy__post_message : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/JavaScriptReplyProxy", b"postMessage", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Post a String message to the injected JavaScript object which sent this JavaScriptReplyProxy}.
/// Docs: <https://developer.android.com/reference/androidx/webkit/JavaScriptReplyProxy#postMessage(java.lang.String)>
pub fn JavaScriptReplyProxy::post_message(
  self : JavaScriptReplyProxy,
  message : String,
) -> Unit {
  let args = m_java_script_reply_proxy__post_message.borrow_args(1)
  args.set_string(0, message)
  m_java_script_reply_proxy__post_message.invoke_void(self.0, args)
  args.drop_locals()
  m_java_script_reply_proxy__post_message.release_args()
}

///|
let m_java_script_reply_proxy__post_message_array_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/JavaScriptReplyProxy", b"postMessage", b"([B)V", false,
)

///|
/// Post a ArrayBuffer message to the injected JavaScript object which sent this `JavaScriptReplyProxy`.
/// Docs: <https://developer.android.com/reference/androidx/webkit/JavaScriptReplyProxy#postMessage(byte[])>
pub fn JavaScriptReplyProxy::post_message_array_byte(
  self : JavaScriptReplyProxy,
  array_buffer : @JniRuntime.JByteArray,
) -> Unit {
  m_java_script_reply_proxy__post_message_array_byte.invoke_void_obj(
    self.0,
    array_buffer.as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] JavaScriptReplyProxy::cast(
  obj : T,
) -> JavaScriptReplyProxy? {
  @JniRuntime.cast(obj.as_jobject())
}
