///|
/// The Java representation of the HTML5 message ports.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebMessagePortCompat>
/// java: androidx.webkit.WebMessagePortCompat
pub struct WebMessagePortCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WebMessagePortCompat with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WebMessagePortCompat with fn from_jobject(
  obj,
) {
  WebMessagePortCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for WebMessagePortCompat with fn static_class_name() {
  Some(b"androidx/webkit/WebMessagePortCompat")
}

///|
pub impl Eq for WebMessagePortCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WebMessagePortCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WebMessagePortCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WebMessagePortCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WebMessagePortCompat with Eq::{equal, not_equal}

///|
pub extend WebMessagePortCompat with Hash::{hash_combine, hash}

///|
pub extend WebMessagePortCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for WebMessagePortCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WebMessagePortCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WebMessagePortCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsWebMessagePortCompat {
  fn as_web_message_port_compat(Self) -> WebMessagePortCompat
}

///|
pub impl IsWebMessagePortCompat for WebMessagePortCompat with fn as_web_message_port_compat(
  self,
) {
  self
}

///|
pub extend WebMessagePortCompat with IsWebMessagePortCompat::{
  as_web_message_port_compat,
}

///|
pub impl @JavaLang.IsObject for WebMessagePortCompat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WebMessagePortCompat with @JavaLang.IsObject::{as_object}

///|
let m_web_message_port_compat__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebMessagePortCompat", b"close", b"()V", false,
)

///|
/// Close the message port and free any resources associated with it.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebMessagePortCompat#close()>
pub fn WebMessagePortCompat::close(self : WebMessagePortCompat) -> Unit {
  m_web_message_port_compat__close.invoke_void_0(self.0)
}

///|
let m_web_message_port_compat__framework_port : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebMessagePortCompat", b"getFrameworkPort", b"()Landroid/webkit/WebMessagePort;",
  false,
)

///|
/// Internal getter returning the private `WebMessagePort` implementing this class.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebMessagePortCompat#getFrameworkPort()>
pub fn WebMessagePortCompat::framework_port(
  self : WebMessagePortCompat,
) -> @AndroidWebkit.WebMessagePort {
  let value = m_web_message_port_compat__framework_port.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidWebkit.WebMessagePort::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidWebkit.WebMessagePort::from_jobject(obj)
  }
}

///|
let m_web_message_port_compat__invocation_handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebMessagePortCompat", b"getInvocationHandler", b"()Ljava/lang/reflect/InvocationHandler;",
  false,
)

///|
/// Internal getter returning the private `java.lang.reflect.InvocationHandler` implementing this class.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebMessagePortCompat#getInvocationHandler()>
pub fn WebMessagePortCompat::invocation_handler(
  self : WebMessagePortCompat,
) -> @JavaLangReflect.InvocationHandler {
  let value = m_web_message_port_compat__invocation_handler.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaLangReflect.InvocationHandler::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => @JavaLangReflect.InvocationHandler::from_jobject(obj)
  }
}

///|
let m_web_message_port_compat__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebMessagePortCompat", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebMessagePortCompat#WebMessagePortCompat()>
pub fn WebMessagePortCompat::new() -> WebMessagePortCompat {
  let made = m_web_message_port_compat__new.invoke_new_0()
  match made {
    Some(obj) => WebMessagePortCompat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WebMessagePortCompat::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_web_message_port_compat__post_message : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebMessagePortCompat", b"postMessage", b"(Landroidx/webkit/WebMessageCompat;)V",
  false,
)

///|
/// Post a WebMessage to the entangled port.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebMessagePortCompat#postMessage(androidx.webkit.WebMessageCompat)>
pub fn[T : IsWebMessageCompat] WebMessagePortCompat::post_message(
  self : WebMessagePortCompat,
  message : T,
) -> Unit {
  m_web_message_port_compat__post_message.invoke_void_obj(
    self.0,
    message.as_web_message_compat().as_jobject(),
  )
}

///|
let m_web_message_port_compat__set_web_message_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebMessagePortCompat", b"setWebMessageCallback", b"(Landroidx/webkit/WebMessagePortCompat$WebMessageCallbackCompat;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebMessagePortCompat#setWebMessageCallback(androidx.webkit.WebMessagePortCompat.WebMessageCallbackCompat)>
pub fn[T : IsWebMessagePortCompat_WebMessageCallbackCompat] WebMessagePortCompat::set_web_message_callback(
  self : WebMessagePortCompat,
  callback : T,
) -> Unit {
  m_web_message_port_compat__set_web_message_callback.invoke_void_obj(
    self.0,
    callback
    .as_web_message_port_compat_web_message_callback_compat()
    .as_jobject(),
  )
}

///|
let m_web_message_port_compat__set_web_message_callback_handler_web_message_callback_compat : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebMessagePortCompat", b"setWebMessageCallback", b"(Landroid/os/Handler;Landroidx/webkit/WebMessagePortCompat$WebMessageCallbackCompat;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebMessagePortCompat#setWebMessageCallback(android.os.Handler,%20androidx.webkit.WebMessagePortCompat.WebMessageCallbackCompat)>
pub fn[
  T0 : @AndroidOs.IsHandler,
  T1 : IsWebMessagePortCompat_WebMessageCallbackCompat,
] WebMessagePortCompat::set_web_message_callback_handler_web_message_callback_compat(
  self : WebMessagePortCompat,
  handler : T0,
  callback : T1,
) -> Unit {
  m_web_message_port_compat__set_web_message_callback_handler_web_message_callback_compat.invoke_void_obj_obj(
    self.0,
    handler.as_handler().as_jobject(),
    callback
    .as_web_message_port_compat_web_message_callback_compat()
    .as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] WebMessagePortCompat::cast(
  obj : T,
) -> WebMessagePortCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
