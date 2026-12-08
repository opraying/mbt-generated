///|
/// Low-level class holding the list of messages to be dispatched by a `Looper`.
/// Docs: <https://developer.android.com/reference/android/os/MessageQueue>
/// java: android.os.MessageQueue
pub struct MessageQueue(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MessageQueue with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MessageQueue with fn from_jobject(obj) {
  MessageQueue(obj)
}

///|
pub impl @JniRuntime.JavaObject for MessageQueue with fn static_class_name() {
  Some(b"android/os/MessageQueue")
}

///|
pub impl Eq for MessageQueue with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MessageQueue with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MessageQueue with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MessageQueue with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MessageQueue with Eq::{equal, not_equal}

///|
pub extend MessageQueue with Hash::{hash_combine, hash}

///|
pub extend MessageQueue with Show::{output, to_string}

///|
pub impl @debug.Debug for MessageQueue with fn to_repr(self) {
  @debug.Repr::opaque_("MessageQueue", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend MessageQueue with @debug.Debug::{to_repr}

///|
pub(open) trait IsMessageQueue {
  fn as_message_queue(Self) -> MessageQueue
}

///|
pub impl IsMessageQueue for MessageQueue with fn as_message_queue(self) {
  self
}

///|
pub extend MessageQueue with IsMessageQueue::{as_message_queue}

///|
pub impl @JavaLang.IsObject for MessageQueue with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MessageQueue with @JavaLang.IsObject::{as_object}

///|
let m_message_queue__add_idle_handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/MessageQueue", b"addIdleHandler", b"(Landroid/os/MessageQueue$IdleHandler;)V",
  false,
)

///|
/// Add a new `IdleHandler` to this message queue.
/// Docs: <https://developer.android.com/reference/android/os/MessageQueue#addIdleHandler(android.os.MessageQueue.IdleHandler)>
pub fn[T : IsMessageQueue_IdleHandler] MessageQueue::add_idle_handler(
  self : MessageQueue,
  handler : T,
) -> Unit {
  m_message_queue__add_idle_handler.invoke_void_obj(
    self.0,
    handler.as_message_queue_idle_handler().as_jobject(),
  )
}

///|
let m_message_queue__add_on_file_descriptor_event_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/MessageQueue", b"addOnFileDescriptorEventListener", b"(Ljava/io/FileDescriptor;ILandroid/os/MessageQueue$OnFileDescriptorEventListener;)V",
  false,
)

///|
/// Adds a file descriptor listener to receive notification when file descriptor related events occur.
/// Docs: <https://developer.android.com/reference/android/os/MessageQueue#addOnFileDescriptorEventListener(java.io.FileDescriptor,%20int,%20android.os.MessageQueue.OnFileDescriptorEventListener)>
pub fn[
  T0 : @JavaIo.IsFileDescriptor,
  T2 : IsMessageQueue_OnFileDescriptorEventListener,
] MessageQueue::add_on_file_descriptor_event_listener(
  self : MessageQueue,
  fd : T0,
  events : Int32,
  listener : T2,
) -> Unit {
  let args = m_message_queue__add_on_file_descriptor_event_listener.borrow_args(
    3,
  )
  let held0 = fd.as_file_descriptor().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, events)
  let held2 = listener
    .as_message_queue_on_file_descriptor_event_listener()
    .as_jobject()
  args.set_obj(2, held2)
  m_message_queue__add_on_file_descriptor_event_listener.invoke_void(
    self.0,
    args,
  )
  m_message_queue__add_on_file_descriptor_event_listener.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
}

///|
let m_message_queue__finalize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/MessageQueue", b"finalize", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/MessageQueue#finalize()>
pub fn MessageQueue::finalize(
  self : MessageQueue,
) -> Unit raise @JniRuntime.JniError {
  m_message_queue__finalize.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_message_queue__is_idle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/MessageQueue", b"isIdle", b"()Z", false,
)

///|
/// Returns true if the looper has no pending messages which are due to be processed.
/// Docs: <https://developer.android.com/reference/android/os/MessageQueue#isIdle()>
pub fn MessageQueue::is_idle(self : MessageQueue) -> Bool {
  let value = m_message_queue__is_idle.invoke_bool_0(self.0)
  value
}

///|
let m_message_queue__remove_idle_handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/MessageQueue", b"removeIdleHandler", b"(Landroid/os/MessageQueue$IdleHandler;)V",
  false,
)

///|
/// Remove an `IdleHandler` from the queue that was previously added with `#addIdleHandler`.
/// Docs: <https://developer.android.com/reference/android/os/MessageQueue#removeIdleHandler(android.os.MessageQueue.IdleHandler)>
pub fn[T : IsMessageQueue_IdleHandler] MessageQueue::remove_idle_handler(
  self : MessageQueue,
  handler : T,
) -> Unit {
  m_message_queue__remove_idle_handler.invoke_void_obj(
    self.0,
    handler.as_message_queue_idle_handler().as_jobject(),
  )
}

///|
let m_message_queue__remove_on_file_descriptor_event_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/MessageQueue", b"removeOnFileDescriptorEventListener", b"(Ljava/io/FileDescriptor;)V",
  false,
)

///|
/// Removes a file descriptor listener.
/// Docs: <https://developer.android.com/reference/android/os/MessageQueue#removeOnFileDescriptorEventListener(java.io.FileDescriptor)>
pub fn[T : @JavaIo.IsFileDescriptor] MessageQueue::remove_on_file_descriptor_event_listener(
  self : MessageQueue,
  fd : T,
) -> Unit {
  m_message_queue__remove_on_file_descriptor_event_listener.invoke_void_obj(
    self.0,
    fd.as_file_descriptor().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] MessageQueue::cast(obj : T) -> MessageQueue? {
  @JniRuntime.cast(obj.as_jobject())
}
