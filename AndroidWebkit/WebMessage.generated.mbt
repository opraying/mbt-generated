///|
/// The Java representation of the HTML5 PostMessage event.
/// Docs: <https://developer.android.com/reference/android/webkit/WebMessage>
/// java: android.webkit.WebMessage
pub struct WebMessage(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WebMessage with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WebMessage with fn from_jobject(obj) {
  WebMessage(obj)
}

///|
pub impl @JniRuntime.JavaObject for WebMessage with fn static_class_name() {
  Some(b"android/webkit/WebMessage")
}

///|
pub impl Eq for WebMessage with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WebMessage with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WebMessage with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WebMessage with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WebMessage with Eq::{equal, not_equal}

///|
pub extend WebMessage with Hash::{hash_combine, hash}

///|
pub extend WebMessage with Show::{output, to_string}

///|
pub impl @debug.Debug for WebMessage with fn to_repr(self) {
  @debug.Repr::opaque_("WebMessage", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend WebMessage with @debug.Debug::{to_repr}

///|
pub(open) trait IsWebMessage {
  fn as_web_message(Self) -> WebMessage
}

///|
pub impl IsWebMessage for WebMessage with fn as_web_message(self) {
  self
}

///|
pub extend WebMessage with IsWebMessage::{as_web_message}

///|
pub impl @JavaLang.IsObject for WebMessage with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WebMessage with @JavaLang.IsObject::{as_object}

///|
let m_web_message__data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebMessage", b"getData", b"()Ljava/lang/String;", false,
)

///|
/// Returns the data of the message.
/// Docs: <https://developer.android.com/reference/android/webkit/WebMessage#getData()>
pub fn WebMessage::data(self : WebMessage) -> String? {
  let value = m_web_message__data.invoke_string_0(self.0)
  value
}

///|
let m_web_message__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebMessage", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Creates a WebMessage.
/// Docs: <https://developer.android.com/reference/android/webkit/WebMessage#WebMessage(java.lang.String)>
pub fn WebMessage::new(data : String) -> WebMessage {
  let args = m_web_message__new.borrow_args(1)
  args.set_string(0, data)
  let made = m_web_message__new.invoke_new(args)
  args.drop_locals()
  m_web_message__new.release_args()
  match made {
    Some(obj) => WebMessage::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WebMessage::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_web_message__new_array_web_message_port : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebMessage", b"<init>", b"(Ljava/lang/String;[Landroid/webkit/WebMessagePort;)V",
  false,
)

///|
/// Creates a WebMessage.
/// Docs: <https://developer.android.com/reference/android/webkit/WebMessage#WebMessage(java.lang.String,%20android.webkit.WebMessagePort[])>
pub fn WebMessage::new_array_web_message_port(
  data : String,
  ports : @JniRuntime.JObjectArray[WebMessagePort],
) -> WebMessage {
  let args = m_web_message__new_array_web_message_port.borrow_args(2)
  args.set_string(0, data)
  let held1 = ports.as_jobject()
  args.set_obj(1, held1)
  let made = m_web_message__new_array_web_message_port.invoke_new(args)
  args.drop_locals()
  m_web_message__new_array_web_message_port.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => WebMessage::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WebMessage::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_web_message__ports : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebMessage", b"getPorts", b"()[Landroid/webkit/WebMessagePort;",
  false,
)

///|
/// Returns the ports that are sent with the message, or `null` if no port is sent.
/// Docs: <https://developer.android.com/reference/android/webkit/WebMessage#getPorts()>
pub fn WebMessage::ports(
  self : WebMessage,
) -> @JniRuntime.JObjectArray[WebMessagePort]? {
  let value = m_web_message__ports.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] WebMessage::cast(obj : T) -> WebMessage? {
  @JniRuntime.cast(obj.as_jobject())
}
