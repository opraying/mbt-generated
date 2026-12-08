///|
/// Public class representing a JavaScript console message from WebCore.
/// Docs: <https://developer.android.com/reference/android/webkit/ConsoleMessage>
/// java: android.webkit.ConsoleMessage
pub struct ConsoleMessage(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ConsoleMessage with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ConsoleMessage with fn from_jobject(obj) {
  ConsoleMessage(obj)
}

///|
pub impl @JniRuntime.JavaObject for ConsoleMessage with fn static_class_name() {
  Some(b"android/webkit/ConsoleMessage")
}

///|
pub impl Eq for ConsoleMessage with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ConsoleMessage with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ConsoleMessage with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ConsoleMessage with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ConsoleMessage with Eq::{equal, not_equal}

///|
pub extend ConsoleMessage with Hash::{hash_combine, hash}

///|
pub extend ConsoleMessage with Show::{output, to_string}

///|
pub impl @debug.Debug for ConsoleMessage with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ConsoleMessage",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ConsoleMessage with @debug.Debug::{to_repr}

///|
pub(open) trait IsConsoleMessage {
  fn as_console_message(Self) -> ConsoleMessage
}

///|
pub impl IsConsoleMessage for ConsoleMessage with fn as_console_message(self) {
  self
}

///|
pub extend ConsoleMessage with IsConsoleMessage::{as_console_message}

///|
pub impl @JavaLang.IsObject for ConsoleMessage with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ConsoleMessage with @JavaLang.IsObject::{as_object}

///|
let m_console_message__line_number : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/ConsoleMessage", b"lineNumber", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/ConsoleMessage#lineNumber()>
pub fn ConsoleMessage::line_number(self : ConsoleMessage) -> Int32 {
  let value = m_console_message__line_number.invoke_i32_0(self.0)
  value
}

///|
let m_console_message__message : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/ConsoleMessage", b"message", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/ConsoleMessage#message()>
pub fn ConsoleMessage::message(self : ConsoleMessage) -> String? {
  let value = m_console_message__message.invoke_string_0(self.0)
  value
}

///|
let m_console_message__message_level : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/ConsoleMessage", b"messageLevel", b"()Landroid/webkit/ConsoleMessage$MessageLevel;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/ConsoleMessage#messageLevel()>
pub fn ConsoleMessage::message_level(
  self : ConsoleMessage,
) -> ConsoleMessage_MessageLevel? {
  let value = m_console_message__message_level.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ConsoleMessage_MessageLevel::from_jobject(obj))
  }
}

///|
let m_console_message__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/ConsoleMessage", b"<init>", b"(Ljava/lang/String;Ljava/lang/String;ILandroid/webkit/ConsoleMessage$MessageLevel;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/ConsoleMessage#ConsoleMessage(java.lang.String,%20java.lang.String,%20int,%20android.webkit.ConsoleMessage.MessageLevel)>
pub fn[T : IsConsoleMessage_MessageLevel] ConsoleMessage::new(
  message : String,
  source_id : String,
  line_number : Int32,
  msg_level : T,
) -> ConsoleMessage {
  let args = m_console_message__new.borrow_args(4)
  args.set_string(0, message)
  args.set_string(1, source_id)
  args.set_i32(2, line_number)
  let held3 = msg_level.as_console_message_message_level().as_jobject()
  args.set_obj(3, held3)
  let made = m_console_message__new.invoke_new(args)
  args.drop_locals()
  m_console_message__new.release_args()
  @JniRuntime.keepalive(held3)
  match made {
    Some(obj) => ConsoleMessage::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ConsoleMessage::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_console_message__source_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/ConsoleMessage", b"sourceId", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/ConsoleMessage#sourceId()>
pub fn ConsoleMessage::source_id(self : ConsoleMessage) -> String? {
  let value = m_console_message__source_id.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] ConsoleMessage::cast(
  obj : T,
) -> ConsoleMessage? {
  @JniRuntime.cast(obj.as_jobject())
}
