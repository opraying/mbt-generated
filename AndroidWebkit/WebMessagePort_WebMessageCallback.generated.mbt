/// The listener for handling MessagePort events.
/// Docs: <https://developer.android.com/reference/android/webkit/WebMessagePort.WebMessageCallback>
/// java: android.webkit.WebMessagePort$WebMessageCallback
pub struct WebMessagePort_WebMessageCallback(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for WebMessagePort_WebMessageCallback with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for WebMessagePort_WebMessageCallback with from_jobject(obj) {
  WebMessagePort_WebMessageCallback(obj)
}

pub impl @JniRuntime.JavaObject for WebMessagePort_WebMessageCallback with static_class_name() {
  Some(b"android/webkit/WebMessagePort$WebMessageCallback")
}

pub impl Eq for WebMessagePort_WebMessageCallback with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for WebMessagePort_WebMessageCallback with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for WebMessagePort_WebMessageCallback with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend WebMessagePort_WebMessageCallback with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend WebMessagePort_WebMessageCallback with Eq::{equal, not_equal}

pub extend WebMessagePort_WebMessageCallback with Hash::{hash_combine, hash}

pub extend WebMessagePort_WebMessageCallback with Show::{output, to_string}

pub impl @debug.Debug for WebMessagePort_WebMessageCallback with to_repr(self) {
  @debug.Repr::opaque_("WebMessagePort_WebMessageCallback", @debug.Repr::literal(self.0.to_string()))
}

pub extend WebMessagePort_WebMessageCallback with @debug.Debug::{to_repr}

pub(open) trait IsWebMessagePort_WebMessageCallback {
  as_web_message_port_web_message_callback(Self) -> WebMessagePort_WebMessageCallback
}

pub impl IsWebMessagePort_WebMessageCallback for WebMessagePort_WebMessageCallback with as_web_message_port_web_message_callback(self) {
  self
}

pub extend WebMessagePort_WebMessageCallback with IsWebMessagePort_WebMessageCallback::{as_web_message_port_web_message_callback}

pub impl @JavaLang.IsObject for WebMessagePort_WebMessageCallback with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend WebMessagePort_WebMessageCallback with @JavaLang.IsObject::{as_object}

let m_web_message_port_web_message_callback__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/webkit/WebMessagePort$WebMessageCallback", b"<init>", b"()V", false)
/// Docs: <https://developer.android.com/reference/android/webkit/WebMessagePort.WebMessageCallback#WebMessageCallback()>
pub fn WebMessagePort_WebMessageCallback::new() -> WebMessagePort_WebMessageCallback {
  let made = m_web_message_port_web_message_callback__new.invoke_new_0()
  match made {
    Some(obj) => WebMessagePort_WebMessageCallback::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WebMessagePort_WebMessageCallback::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_web_message_port_web_message_callback__on_message : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/webkit/WebMessagePort$WebMessageCallback", b"onMessage", b"(Landroid/webkit/WebMessagePort;Landroid/webkit/WebMessage;)V", false)
/// Message callback for receiving onMessage events.
/// Docs: <https://developer.android.com/reference/android/webkit/WebMessagePort.WebMessageCallback#onMessage(android.webkit.WebMessagePort,%20android.webkit.WebMessage)>
pub fn[T0 : IsWebMessagePort, T1 : IsWebMessage] WebMessagePort_WebMessageCallback::on_message(self : WebMessagePort_WebMessageCallback, port : T0, message : T1) -> Unit {
  let args = m_web_message_port_web_message_callback__on_message.borrow_args(2)
  let held0 = port.as_web_message_port().as_jobject()
  args.set_obj(0, held0)
  let held1 = message.as_web_message().as_jobject()
  args.set_obj(1, held1)
  m_web_message_port_web_message_callback__on_message.invoke_void(self.0, args)
  m_web_message_port_web_message_callback__on_message.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

pub fn[T : @JniRuntime.JavaObject] WebMessagePort_WebMessageCallback::cast(obj : T) -> WebMessagePort_WebMessageCallback? {
  @JniRuntime.cast(obj.as_jobject())
}

