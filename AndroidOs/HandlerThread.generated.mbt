///|
/// A `Thread` that has a `Looper`.
/// Docs: <https://developer.android.com/reference/android/os/HandlerThread>
/// java: android.os.HandlerThread
pub struct HandlerThread(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for HandlerThread with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for HandlerThread with fn from_jobject(obj) {
  HandlerThread(obj)
}

///|
pub impl @JniRuntime.JavaObject for HandlerThread with fn static_class_name() {
  Some(b"android/os/HandlerThread")
}

///|
pub impl Eq for HandlerThread with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for HandlerThread with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for HandlerThread with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend HandlerThread with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend HandlerThread with Eq::{equal, not_equal}

///|
pub extend HandlerThread with Hash::{hash_combine, hash}

///|
pub extend HandlerThread with Show::{output, to_string}

///|
pub impl @debug.Debug for HandlerThread with fn to_repr(self) {
  @debug.Repr::opaque_(
    "HandlerThread",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend HandlerThread with @debug.Debug::{to_repr}

///|
pub(open) trait IsHandlerThread {
  fn as_handler_thread(Self) -> HandlerThread
}

///|
pub impl IsHandlerThread for HandlerThread with fn as_handler_thread(self) {
  self
}

///|
pub extend HandlerThread with IsHandlerThread::{as_handler_thread}

///|
pub impl @JavaLang.IsObject for HandlerThread with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend HandlerThread with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsRunnable for HandlerThread with fn as_runnable(self) {
  @JavaLang.Runnable::from_jobject(self.0)
}

///|
pub extend HandlerThread with @JavaLang.IsRunnable::{as_runnable}

///|
pub impl @JavaLang.IsThread for HandlerThread with fn as_thread(self) {
  @JavaLang.Thread::from_jobject(self.0)
}

///|
pub extend HandlerThread with @JavaLang.IsThread::{as_thread}

///|
let m_handler_thread__looper : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/HandlerThread", b"getLooper", b"()Landroid/os/Looper;", false,
)

///|
/// This method returns the Looper associated with this thread.
/// Docs: <https://developer.android.com/reference/android/os/HandlerThread#getLooper()>
pub fn HandlerThread::looper(self : HandlerThread) -> Looper? {
  let value = m_handler_thread__looper.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Looper::from_jobject(obj))
  }
}

///|
let m_handler_thread__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/HandlerThread", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/HandlerThread#HandlerThread(java.lang.String)>
pub fn HandlerThread::new(name : String) -> HandlerThread {
  let args = m_handler_thread__new.borrow_args(1)
  args.set_string(0, name)
  let made = m_handler_thread__new.invoke_new(args)
  args.drop_locals()
  m_handler_thread__new.release_args()
  match made {
    Some(obj) => HandlerThread::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      HandlerThread::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_handler_thread__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/HandlerThread", b"<init>", b"(Ljava/lang/String;I)V", false,
)

///|
/// Constructs a HandlerThread.
/// Docs: <https://developer.android.com/reference/android/os/HandlerThread#HandlerThread(java.lang.String,%20int)>
pub fn HandlerThread::new_int(name : String, priority : Int32) -> HandlerThread {
  let args = m_handler_thread__new_int.borrow_args(2)
  args.set_string(0, name)
  args.set_i32(1, priority)
  let made = m_handler_thread__new_int.invoke_new(args)
  args.drop_locals()
  m_handler_thread__new_int.release_args()
  match made {
    Some(obj) => HandlerThread::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      HandlerThread::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_handler_thread__on_looper_prepared : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/HandlerThread", b"onLooperPrepared", b"()V", false,
)

///|
/// Call back method that can be explicitly overridden if needed to execute some setup before Looper loops.
/// Docs: <https://developer.android.com/reference/android/os/HandlerThread#onLooperPrepared()>
pub fn HandlerThread::on_looper_prepared(self : HandlerThread) -> Unit {
  m_handler_thread__on_looper_prepared.invoke_void_0(self.0)
}

///|
let m_handler_thread__quit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/HandlerThread", b"quit", b"()Z", false,
)

///|
/// Quits the handler thread's looper.
/// Docs: <https://developer.android.com/reference/android/os/HandlerThread#quit()>
pub fn HandlerThread::quit(self : HandlerThread) -> Bool {
  let value = m_handler_thread__quit.invoke_bool_0(self.0)
  value
}

///|
let m_handler_thread__quit_safely : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/HandlerThread", b"quitSafely", b"()Z", false,
)

///|
/// Quits the handler thread's looper safely.
/// Docs: <https://developer.android.com/reference/android/os/HandlerThread#quitSafely()>
pub fn HandlerThread::quit_safely(self : HandlerThread) -> Bool {
  let value = m_handler_thread__quit_safely.invoke_bool_0(self.0)
  value
}

///|
let m_handler_thread__run : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/HandlerThread", b"run", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/HandlerThread#run()>
pub fn HandlerThread::run(self : HandlerThread) -> Unit {
  m_handler_thread__run.invoke_void_0(self.0)
}

///|
let m_handler_thread__thread_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/HandlerThread", b"getThreadId", b"()I", false,
)

///|
/// Returns the identifier of this thread.
/// Docs: <https://developer.android.com/reference/android/os/HandlerThread#getThreadId()>
pub fn HandlerThread::thread_id(self : HandlerThread) -> Int32 {
  let value = m_handler_thread__thread_id.invoke_i32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] HandlerThread::cast(
  obj : T,
) -> HandlerThread? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Throws CloneNotSupportedException as a Thread can not be meaningfully cloned.
/// Docs: <https://developer.android.com/reference/java/lang/Thread#clone()>
pub fn HandlerThread::clone(
  self : HandlerThread,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  self.as_thread().clone()
}

///|
/// Causes this thread to begin execution; the Java Virtual Machine calls the `run` method of this thread.
/// Docs: <https://developer.android.com/reference/java/lang/Thread#start()>
pub fn HandlerThread::start(self : HandlerThread) -> Unit {
  self.as_thread().start()
}

///|
/// Throws `UnsupportedOperationException`.
/// Docs: <https://developer.android.com/reference/java/lang/Thread#stop()>
pub fn HandlerThread::stop(self : HandlerThread) -> Unit {
  self.as_thread().stop()
}

///|
/// Throws `UnsupportedOperationException`.
/// Docs: <https://developer.android.com/reference/java/lang/Thread#stop(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] HandlerThread::stop_throwable(
  self : HandlerThread,
  obj : T?,
) -> Unit {
  self.as_thread().stop_throwable(obj)
}

///|
/// Interrupts this thread.
/// Docs: <https://developer.android.com/reference/java/lang/Thread#interrupt()>
pub fn HandlerThread::interrupt(self : HandlerThread) -> Unit {
  self.as_thread().interrupt()
}

///|
/// Tests whether this thread has been interrupted.
/// Docs: <https://developer.android.com/reference/java/lang/Thread#isInterrupted()>
pub fn HandlerThread::is_interrupted(self : HandlerThread) -> Bool {
  self.as_thread().is_interrupted()
}

///|
/// Throws `UnsupportedOperationException`.
/// Docs: <https://developer.android.com/reference/java/lang/Thread#destroy()>
pub fn HandlerThread::destroy(self : HandlerThread) -> Unit {
  self.as_thread().destroy()
}

///|
/// Tests if this thread is alive.
/// Docs: <https://developer.android.com/reference/java/lang/Thread#isAlive()>
pub fn HandlerThread::is_alive(self : HandlerThread) -> Bool {
  self.as_thread().is_alive()
}

///|
/// Throws `UnsupportedOperationException`.
/// Docs: <https://developer.android.com/reference/java/lang/Thread#suspend()>
pub fn HandlerThread::suspend(self : HandlerThread) -> Unit {
  self.as_thread().suspend()
}

///|
/// Throws `UnsupportedOperationException`.
/// Docs: <https://developer.android.com/reference/java/lang/Thread#resume()>
pub fn HandlerThread::resume_(self : HandlerThread) -> Unit {
  self.as_thread().resume_()
}

///|
/// Changes the priority of this thread.
/// Docs: <https://developer.android.com/reference/java/lang/Thread#setPriority(int)>
pub fn HandlerThread::set_priority(
  self : HandlerThread,
  new_priority : Int32,
) -> Unit {
  self.as_thread().set_priority(new_priority)
}

///|
/// Returns this thread's priority.
/// Docs: <https://developer.android.com/reference/java/lang/Thread#getPriority()>
pub fn HandlerThread::priority(self : HandlerThread) -> Int32 {
  self.as_thread().priority()
}

///|
/// Changes the name of this thread to be equal to the argument `name`.
/// Docs: <https://developer.android.com/reference/java/lang/Thread#setName(java.lang.String)>
pub fn HandlerThread::set_name(self : HandlerThread, name : String) -> Unit {
  self.as_thread().set_name(name)
}

///|
/// Returns this thread's name.
/// Docs: <https://developer.android.com/reference/java/lang/Thread#getName()>
pub fn HandlerThread::name(self : HandlerThread) -> String {
  self.as_thread().name()
}

///|
/// Returns the thread group to which this thread belongs.
/// Docs: <https://developer.android.com/reference/java/lang/Thread#getThreadGroup()>
pub fn HandlerThread::thread_group(
  self : HandlerThread,
) -> @JavaLang.ThreadGroup? {
  self.as_thread().thread_group()
}

///|
/// Counts the number of stack frames in this thread.
/// Docs: <https://developer.android.com/reference/java/lang/Thread#countStackFrames()>
pub fn HandlerThread::count_stack_frames(self : HandlerThread) -> Int32 {
  self.as_thread().count_stack_frames()
}

///|
/// Waits at most `millis` milliseconds for this thread to die.
/// Docs: <https://developer.android.com/reference/java/lang/Thread#join(long)>
pub fn HandlerThread::join_long(
  self : HandlerThread,
  millis : Int64,
) -> Unit raise @JniRuntime.JniError {
  self.as_thread().join_long(millis)
}

///|
/// Waits at most `millis` milliseconds plus `nanos` nanoseconds for this thread to die.
/// Docs: <https://developer.android.com/reference/java/lang/Thread#join(long,%20int)>
pub fn HandlerThread::join_long_int(
  self : HandlerThread,
  millis : Int64,
  nanos : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_thread().join_long_int(millis, nanos)
}

///|
/// Waits for this thread to die.
/// Docs: <https://developer.android.com/reference/java/lang/Thread#join()>
pub fn HandlerThread::join(
  self : HandlerThread,
) -> Unit raise @JniRuntime.JniError {
  self.as_thread().join()
}

///|
/// Marks this thread as either a `#isDaemon daemon` thread or a user thread.
/// Docs: <https://developer.android.com/reference/java/lang/Thread#setDaemon(boolean)>
pub fn HandlerThread::set_daemon(self : HandlerThread, on : Bool) -> Unit {
  self.as_thread().set_daemon(on)
}

///|
/// Tests if this thread is a daemon thread.
/// Docs: <https://developer.android.com/reference/java/lang/Thread#isDaemon()>
pub fn HandlerThread::is_daemon(self : HandlerThread) -> Bool {
  self.as_thread().is_daemon()
}

///|
/// Determines if the currently running thread has permission to modify this thread.
/// Docs: <https://developer.android.com/reference/java/lang/Thread#checkAccess()>
pub fn HandlerThread::check_access(self : HandlerThread) -> Unit {
  self.as_thread().check_access()
}

///|
/// Returns a string representation of this thread, including the thread's name, priority, and thread group.
/// Docs: <https://developer.android.com/reference/java/lang/Thread#toString()>
pub fn HandlerThread::to_string_(self : HandlerThread) -> String {
  self.as_thread().to_string_()
}

///|
/// Returns the context `ClassLoader` for this thread.
/// Docs: <https://developer.android.com/reference/java/lang/Thread#getContextClassLoader()>
pub fn HandlerThread::context_class_loader(
  self : HandlerThread,
) -> @JavaLang.ClassLoader? {
  self.as_thread().context_class_loader()
}

///|
/// Sets the context ClassLoader for this Thread.
/// Docs: <https://developer.android.com/reference/java/lang/Thread#setContextClassLoader(java.lang.ClassLoader)>
pub fn[T : @JavaLang.IsClassLoader] HandlerThread::set_context_class_loader(
  self : HandlerThread,
  cl : T?,
) -> Unit {
  self.as_thread().set_context_class_loader(cl)
}

///|
/// Returns an array of stack trace elements representing the stack dump of this thread.
/// Docs: <https://developer.android.com/reference/java/lang/Thread#getStackTrace()>
pub fn HandlerThread::stack_trace(
  self : HandlerThread,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_thread().stack_trace()
}

///|
/// Returns the identifier of this Thread.
/// Docs: <https://developer.android.com/reference/java/lang/Thread#getId()>
pub fn HandlerThread::id(self : HandlerThread) -> Int64 {
  self.as_thread().id()
}

///|
/// Returns the state of this thread.
/// Docs: <https://developer.android.com/reference/java/lang/Thread#getState()>
pub fn HandlerThread::state(self : HandlerThread) -> @JavaLang.Thread_State {
  self.as_thread().state()
}

///|
/// Returns the handler invoked when this thread abruptly terminates due to an uncaught exception.
/// Docs: <https://developer.android.com/reference/java/lang/Thread#getUncaughtExceptionHandler()>
pub fn HandlerThread::uncaught_exception_handler(
  self : HandlerThread,
) -> @JavaLang.Thread_UncaughtExceptionHandler? {
  self.as_thread().uncaught_exception_handler()
}

///|
/// Set the handler invoked when this thread abruptly terminates due to an uncaught exception.
/// Docs: <https://developer.android.com/reference/java/lang/Thread#setUncaughtExceptionHandler(java.lang.Thread.UncaughtExceptionHandler)>
pub fn[T : @JavaLang.IsThread_UncaughtExceptionHandler] HandlerThread::set_uncaught_exception_handler(
  self : HandlerThread,
  eh : T?,
) -> Unit {
  self.as_thread().set_uncaught_exception_handler(eh)
}
