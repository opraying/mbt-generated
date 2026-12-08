///|
/// The Java representation of the HTML5 message ports.
/// Docs: <https://developer.android.com/reference/android/webkit/WebMessagePort>
/// java: android.webkit.WebMessagePort
pub struct WebMessagePort(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WebMessagePort with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WebMessagePort with fn from_jobject(obj) {
  WebMessagePort(obj)
}

///|
pub impl @JniRuntime.JavaObject for WebMessagePort with fn static_class_name() {
  Some(b"android/webkit/WebMessagePort")
}

///|
pub impl Eq for WebMessagePort with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WebMessagePort with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WebMessagePort with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WebMessagePort with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WebMessagePort with Eq::{equal, not_equal}

///|
pub extend WebMessagePort with Hash::{hash_combine, hash}

///|
pub extend WebMessagePort with Show::{output, to_string}

///|
pub impl @debug.Debug for WebMessagePort with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WebMessagePort",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WebMessagePort with @debug.Debug::{to_repr}

///|
pub(open) trait IsWebMessagePort {
  fn as_web_message_port(Self) -> WebMessagePort
}

///|
pub impl IsWebMessagePort for WebMessagePort with fn as_web_message_port(self) {
  self
}

///|
pub extend WebMessagePort with IsWebMessagePort::{as_web_message_port}

///|
pub impl @JavaLang.IsObject for WebMessagePort with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WebMessagePort with @JavaLang.IsObject::{as_object}

///|
let m_web_message_port__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebMessagePort", b"close", b"()V", false,
)

///|
/// Close the message port and free any resources associated with it.
/// Docs: <https://developer.android.com/reference/android/webkit/WebMessagePort#close()>
pub fn WebMessagePort::close(self : WebMessagePort) -> Unit {
  m_web_message_port__close.invoke_void_0(self.0)
}

///|
let m_web_message_port__post_message : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebMessagePort", b"postMessage", b"(Landroid/webkit/WebMessage;)V",
  false,
)

///|
/// Post a WebMessage to the entangled port.
/// Docs: <https://developer.android.com/reference/android/webkit/WebMessagePort#postMessage(android.webkit.WebMessage)>
pub fn[T : IsWebMessage] WebMessagePort::post_message(
  self : WebMessagePort,
  message : T,
) -> Unit {
  m_web_message_port__post_message.invoke_void_obj(
    self.0,
    message.as_web_message().as_jobject(),
  )
}

///|
let m_web_message_port__set_web_message_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebMessagePort", b"setWebMessageCallback", b"(Landroid/webkit/WebMessagePort$WebMessageCallback;)V",
  false,
)

///|
/// Sets a callback to receive message events on the main thread.
/// Docs: <https://developer.android.com/reference/android/webkit/WebMessagePort#setWebMessageCallback(android.webkit.WebMessagePort.WebMessageCallback)>
pub fn[T : IsWebMessagePort_WebMessageCallback] WebMessagePort::set_web_message_callback(
  self : WebMessagePort,
  callback : T,
) -> Unit {
  m_web_message_port__set_web_message_callback.invoke_void_obj(
    self.0,
    callback.as_web_message_port_web_message_callback().as_jobject(),
  )
}

///|
let m_web_message_port__set_web_message_callback_handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebMessagePort", b"setWebMessageCallback", b"(Landroid/webkit/WebMessagePort$WebMessageCallback;Landroid/os/Handler;)V",
  false,
)

///|
/// Sets a callback to receive message events on the handler that is provided by the application.
/// Docs: <https://developer.android.com/reference/android/webkit/WebMessagePort#setWebMessageCallback(android.webkit.WebMessagePort.WebMessageCallback,%20android.os.Handler)>
pub fn[T0 : IsWebMessagePort_WebMessageCallback, T1 : @AndroidOs.IsHandler] WebMessagePort::set_web_message_callback_handler(
  self : WebMessagePort,
  callback : T0,
  handler : T1,
) -> Unit {
  m_web_message_port__set_web_message_callback_handler.invoke_void_obj_obj(
    self.0,
    callback.as_web_message_port_web_message_callback().as_jobject(),
    handler.as_handler().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] WebMessagePort::cast(
  obj : T,
) -> WebMessagePort? {
  @JniRuntime.cast(obj.as_jobject())
}
