///|
/// Blocks a looper from executing any messages, and allows the holder of this object to control when and which messages get executed until it is released.
/// Docs: <https://developer.android.com/reference/android/os/TestLooperManager>
/// java: android.os.TestLooperManager
pub struct TestLooperManager(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TestLooperManager with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TestLooperManager with fn from_jobject(obj) {
  TestLooperManager(obj)
}

///|
pub impl @JniRuntime.JavaObject for TestLooperManager with fn static_class_name() {
  Some(b"android/os/TestLooperManager")
}

///|
pub impl Eq for TestLooperManager with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TestLooperManager with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TestLooperManager with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TestLooperManager with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TestLooperManager with Eq::{equal, not_equal}

///|
pub extend TestLooperManager with Hash::{hash_combine, hash}

///|
pub extend TestLooperManager with Show::{output, to_string}

///|
pub impl @debug.Debug for TestLooperManager with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TestLooperManager",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TestLooperManager with @debug.Debug::{to_repr}

///|
pub(open) trait IsTestLooperManager {
  fn as_test_looper_manager(Self) -> TestLooperManager
}

///|
pub impl IsTestLooperManager for TestLooperManager with fn as_test_looper_manager(
  self,
) {
  self
}

///|
pub extend TestLooperManager with IsTestLooperManager::{as_test_looper_manager}

///|
pub impl @JavaLang.IsObject for TestLooperManager with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TestLooperManager with @JavaLang.IsObject::{as_object}

///|
let m_test_looper_manager__execute : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/TestLooperManager", b"execute", b"(Landroid/os/Message;)V", false,
)

///|
/// Executes the given message on the Looper thread this wrapper is attached to.
/// Docs: <https://developer.android.com/reference/android/os/TestLooperManager#execute(android.os.Message)>
pub fn[T : IsMessage] TestLooperManager::execute(
  self : TestLooperManager,
  message : T,
) -> Unit {
  m_test_looper_manager__execute.invoke_void_obj(
    self.0,
    message.as_message().as_jobject(),
  )
}

///|
let m_test_looper_manager__has_messages : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/TestLooperManager", b"hasMessages", b"(Landroid/os/Handler;Ljava/lang/Object;Ljava/lang/Runnable;)Z",
  false,
)

///|
/// Returns true if there are any queued messages that match the parameters.
/// Docs: <https://developer.android.com/reference/android/os/TestLooperManager#hasMessages(android.os.Handler,%20java.lang.Object,%20java.lang.Runnable)>
pub fn[T0 : IsHandler, T1 : @JavaLang.IsObject, T2 : @JavaLang.IsRunnable] TestLooperManager::has_messages(
  self : TestLooperManager,
  h : T0,
  object : T1,
  r : T2,
) -> Bool {
  let args = m_test_looper_manager__has_messages.borrow_args(3)
  let held0 = h.as_handler().as_jobject()
  args.set_obj(0, held0)
  let held1 = object.as_object().as_jobject()
  args.set_obj(1, held1)
  let held2 = r.as_runnable().as_jobject()
  args.set_obj(2, held2)
  let value = m_test_looper_manager__has_messages.invoke_bool(self.0, args)
  m_test_looper_manager__has_messages.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_test_looper_manager__has_messages_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/TestLooperManager", b"hasMessages", b"(Landroid/os/Handler;Ljava/lang/Object;I)Z",
  false,
)

///|
/// Returns true if there are any queued messages that match the parameters.
/// Docs: <https://developer.android.com/reference/android/os/TestLooperManager#hasMessages(android.os.Handler,%20java.lang.Object,%20int)>
pub fn[T0 : IsHandler, T1 : @JavaLang.IsObject] TestLooperManager::has_messages_int(
  self : TestLooperManager,
  h : T0,
  object : T1,
  what : Int32,
) -> Bool {
  let args = m_test_looper_manager__has_messages_int.borrow_args(3)
  let held0 = h.as_handler().as_jobject()
  args.set_obj(0, held0)
  let held1 = object.as_object().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, what)
  let value = m_test_looper_manager__has_messages_int.invoke_bool(self.0, args)
  m_test_looper_manager__has_messages_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_test_looper_manager__message_queue : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/TestLooperManager", b"getMessageQueue", b"()Landroid/os/MessageQueue;",
  false,
)

///|
/// Returns the `MessageQueue` this object is wrapping.
/// Docs: <https://developer.android.com/reference/android/os/TestLooperManager#getMessageQueue()>
pub fn TestLooperManager::message_queue(
  self : TestLooperManager,
) -> MessageQueue? {
  let value = m_test_looper_manager__message_queue.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(MessageQueue::from_jobject(obj))
  }
}

///|
let m_test_looper_manager__next : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/TestLooperManager", b"next", b"()Landroid/os/Message;", false,
)

///|
/// Returns the next message that should be executed by this queue, may block if no messages are ready.
/// Docs: <https://developer.android.com/reference/android/os/TestLooperManager#next()>
pub fn TestLooperManager::next(self : TestLooperManager) -> Message? {
  let value = m_test_looper_manager__next.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Message::from_jobject(obj))
  }
}

///|
let m_test_looper_manager__recycle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/TestLooperManager", b"recycle", b"(Landroid/os/Message;)V", false,
)

///|
/// Called to indicate that a Message returned by `#next()` has been parsed and should be recycled.
/// Docs: <https://developer.android.com/reference/android/os/TestLooperManager#recycle(android.os.Message)>
pub fn[T : IsMessage] TestLooperManager::recycle(
  self : TestLooperManager,
  msg : T,
) -> Unit {
  m_test_looper_manager__recycle.invoke_void_obj(
    self.0,
    msg.as_message().as_jobject(),
  )
}

///|
let m_test_looper_manager__release : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/TestLooperManager", b"release", b"()V", false,
)

///|
/// Releases the looper to continue standard looping and processing of messages, no further interactions with TestLooperManager will be allowed after release() has been called.
/// Docs: <https://developer.android.com/reference/android/os/TestLooperManager#release()>
pub fn TestLooperManager::release(self : TestLooperManager) -> Unit {
  m_test_looper_manager__release.invoke_void_0(self.0)
}

///|
pub fn[T : @JniRuntime.JavaObject] TestLooperManager::cast(
  obj : T,
) -> TestLooperManager? {
  @JniRuntime.cast(obj.as_jobject())
}
