///|
/// Callback interface for discovering when a thread is going to block waiting for more messages.
/// Docs: <https://developer.android.com/reference/android/os/MessageQueue.IdleHandler>
/// java: android.os.MessageQueue$IdleHandler
pub struct MessageQueue_IdleHandler(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MessageQueue_IdleHandler with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MessageQueue_IdleHandler with fn from_jobject(
  obj,
) {
  MessageQueue_IdleHandler(obj)
}

///|
pub impl @JniRuntime.JavaObject for MessageQueue_IdleHandler with fn static_class_name() {
  Some(b"android/os/MessageQueue$IdleHandler")
}

///|
pub impl Eq for MessageQueue_IdleHandler with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MessageQueue_IdleHandler with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MessageQueue_IdleHandler with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MessageQueue_IdleHandler with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MessageQueue_IdleHandler with Eq::{equal, not_equal}

///|
pub extend MessageQueue_IdleHandler with Hash::{hash_combine, hash}

///|
pub extend MessageQueue_IdleHandler with Show::{output, to_string}

///|
pub impl @debug.Debug for MessageQueue_IdleHandler with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MessageQueue_IdleHandler",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MessageQueue_IdleHandler with @debug.Debug::{to_repr}

///|
pub(open) trait IsMessageQueue_IdleHandler {
  fn as_message_queue_idle_handler(Self) -> MessageQueue_IdleHandler
}

///|
pub impl IsMessageQueue_IdleHandler for MessageQueue_IdleHandler with fn as_message_queue_idle_handler(
  self,
) {
  self
}

///|
pub extend MessageQueue_IdleHandler with IsMessageQueue_IdleHandler::{
  as_message_queue_idle_handler,
}

///|
pub impl @JavaLang.IsObject for MessageQueue_IdleHandler with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MessageQueue_IdleHandler with @JavaLang.IsObject::{as_object}

///|
let m_message_queue_idle_handler__queue_idle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/MessageQueue$IdleHandler", b"queueIdle", b"()Z", false,
)

///|
/// Called when the message queue has run out of messages and will now wait for more.
/// Docs: <https://developer.android.com/reference/android/os/MessageQueue.IdleHandler#queueIdle()>
pub fn MessageQueue_IdleHandler::queue_idle(
  self : MessageQueue_IdleHandler,
) -> Bool {
  let value = m_message_queue_idle_handler__queue_idle.invoke_bool_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] MessageQueue_IdleHandler::cast(
  obj : T,
) -> MessageQueue_IdleHandler? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.os.MessageQueue$IdleHandler.queueIdle`.
pub fn MessageQueue_IdleHandler::implement(
  queue_idle : () -> Bool raise?,
) -> MessageQueue_IdleHandler raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/os/MessageQueue$IdleHandler"],
    (__sig, _args) => {
      if __sig == "queueIdle()Z" {
        Some(@JniRuntime.box_bool(queue_idle()))
      } else {
        None
      }
    },
  )
  MessageQueue_IdleHandler::from_jobject(__proxy)
}
