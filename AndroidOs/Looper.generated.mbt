///|
/// Class used to run a message loop for a thread.
/// Docs: <https://developer.android.com/reference/android/os/Looper>
/// java: android.os.Looper
pub struct Looper(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Looper with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Looper with fn from_jobject(obj) {
  Looper(obj)
}

///|
pub impl @JniRuntime.JavaObject for Looper with fn static_class_name() {
  Some(b"android/os/Looper")
}

///|
pub impl Eq for Looper with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Looper with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Looper with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Looper with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Looper with Eq::{equal, not_equal}

///|
pub extend Looper with Hash::{hash_combine, hash}

///|
pub extend Looper with Show::{output, to_string}

///|
pub impl @debug.Debug for Looper with fn to_repr(self) {
  @debug.Repr::opaque_("Looper", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Looper with @debug.Debug::{to_repr}

///|
pub(open) trait IsLooper {
  fn as_looper(Self) -> Looper
}

///|
pub impl IsLooper for Looper with fn as_looper(self) {
  self
}

///|
pub extend Looper with IsLooper::{as_looper}

///|
pub impl @JavaLang.IsObject for Looper with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Looper with @JavaLang.IsObject::{as_object}

///|
let m_looper__dump : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Looper", b"dump", b"(Landroid/util/Printer;Ljava/lang/String;)V",
  false,
)

///|
/// Dumps the state of the looper for debugging purposes.
/// Docs: <https://developer.android.com/reference/android/os/Looper#dump(android.util.Printer,%20java.lang.String)>
pub fn[T : @AndroidUtil.IsPrinter] Looper::dump(
  self : Looper,
  pw : T,
  prefix : String,
) -> Unit {
  let args = m_looper__dump.borrow_args(2)
  let held0 = pw.as_printer().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, prefix)
  m_looper__dump.invoke_void(self.0, args)
  args.drop_locals()
  m_looper__dump.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_looper__is_current_thread : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Looper", b"isCurrentThread", b"()Z", false,
)

///|
/// Returns true if the current thread is this looper's thread.
/// Docs: <https://developer.android.com/reference/android/os/Looper#isCurrentThread()>
pub fn Looper::is_current_thread(self : Looper) -> Bool {
  let value = m_looper__is_current_thread.invoke_bool_0(self.0)
  value
}

///|
let m_looper__loop_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Looper", b"loop", b"()V", true,
)

///|
/// Run the message queue in this thread.
/// Docs: <https://developer.android.com/reference/android/os/Looper#loop()>
pub fn Looper::loop_() -> Unit {
  m_looper__loop_.invoke_static_void_0()
}

///|
let m_looper__main_looper : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Looper", b"getMainLooper", b"()Landroid/os/Looper;", true,
)

///|
/// Returns the application's main looper, which lives in the main thread of the application.
/// Docs: <https://developer.android.com/reference/android/os/Looper#getMainLooper()>
pub fn Looper::main_looper() -> Looper? {
  let value = m_looper__main_looper.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(Looper::from_jobject(obj))
  }
}

///|
let m_looper__my_looper : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Looper", b"myLooper", b"()Landroid/os/Looper;", true,
)

///|
/// Return the Looper object associated with the current thread.
/// Docs: <https://developer.android.com/reference/android/os/Looper#myLooper()>
pub fn Looper::my_looper() -> Looper? {
  let value = m_looper__my_looper.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(Looper::from_jobject(obj))
  }
}

///|
let m_looper__my_queue : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Looper", b"myQueue", b"()Landroid/os/MessageQueue;", true,
)

///|
/// Return the `MessageQueue` object associated with the current thread.
/// Docs: <https://developer.android.com/reference/android/os/Looper#myQueue()>
pub fn Looper::my_queue() -> MessageQueue {
  let value = m_looper__my_queue.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      MessageQueue::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MessageQueue::from_jobject(obj)
  }
}

///|
let m_looper__prepare : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Looper", b"prepare", b"()V", true,
)

///|
/// Initialize the current thread as a looper.
/// Docs: <https://developer.android.com/reference/android/os/Looper#prepare()>
pub fn Looper::prepare() -> Unit {
  m_looper__prepare.invoke_static_void_0()
}

///|
let m_looper__prepare_main_looper : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Looper", b"prepareMainLooper", b"()V", true,
)

///|
/// Initialize the current thread as a looper, marking it as an application's main looper.
/// Docs: <https://developer.android.com/reference/android/os/Looper#prepareMainLooper()>
pub fn Looper::prepare_main_looper() -> Unit {
  m_looper__prepare_main_looper.invoke_static_void_0()
}

///|
let m_looper__queue : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Looper", b"getQueue", b"()Landroid/os/MessageQueue;", false,
)

///|
/// Gets this looper's message queue.
/// Docs: <https://developer.android.com/reference/android/os/Looper#getQueue()>
pub fn Looper::queue(self : Looper) -> MessageQueue {
  let value = m_looper__queue.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      MessageQueue::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MessageQueue::from_jobject(obj)
  }
}

///|
let m_looper__quit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Looper", b"quit", b"()V", false,
)

///|
/// Quits the looper.
/// Docs: <https://developer.android.com/reference/android/os/Looper#quit()>
pub fn Looper::quit(self : Looper) -> Unit {
  m_looper__quit.invoke_void_0(self.0)
}

///|
let m_looper__quit_safely : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Looper", b"quitSafely", b"()V", false,
)

///|
/// Quits the looper safely.
/// Docs: <https://developer.android.com/reference/android/os/Looper#quitSafely()>
pub fn Looper::quit_safely(self : Looper) -> Unit {
  m_looper__quit_safely.invoke_void_0(self.0)
}

///|
let m_looper__set_message_logging : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Looper", b"setMessageLogging", b"(Landroid/util/Printer;)V", false,
)

///|
/// Control logging of messages as they are processed by this Looper.
/// Docs: <https://developer.android.com/reference/android/os/Looper#setMessageLogging(android.util.Printer)>
pub fn[T : @AndroidUtil.IsPrinter] Looper::set_message_logging(
  self : Looper,
  printer : T?,
) -> Unit {
  let held0 = match printer {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_printer().as_jobject()
  }
  m_looper__set_message_logging.invoke_void_obj(self.0, held0)
}

///|
let m_looper__thread : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Looper", b"getThread", b"()Ljava/lang/Thread;", false,
)

///|
/// Gets the Thread associated with this Looper.
/// Docs: <https://developer.android.com/reference/android/os/Looper#getThread()>
pub fn Looper::thread(self : Looper) -> @JavaLang.Thread {
  let value = m_looper__thread.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaLang.Thread::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaLang.Thread::from_jobject(obj)
  }
}

///|
let m_looper__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Looper", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/Looper#toString()>
pub fn Looper::to_string_(self : Looper) -> String? {
  let value = m_looper__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] Looper::cast(obj : T) -> Looper? {
  @JniRuntime.cast(obj.as_jobject())
}
