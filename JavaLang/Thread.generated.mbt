///|
/// A thread is a thread of execution in a program.
/// Docs: <https://developer.android.com/reference/java/lang/Thread>
/// java: java.lang.Thread
pub struct Thread(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Thread with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Thread with fn from_jobject(obj) {
  Thread(obj)
}

///|
pub impl @JniRuntime.JavaObject for Thread with fn static_class_name() {
  Some(b"java/lang/Thread")
}

///|
pub impl Eq for Thread with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Thread with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Thread with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Thread with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Thread with Eq::{equal, not_equal}

///|
pub extend Thread with Hash::{hash_combine, hash}

///|
pub extend Thread with Show::{output, to_string}

///|
pub impl @debug.Debug for Thread with fn to_repr(self) {
  @debug.Repr::opaque_("Thread", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Thread with @debug.Debug::{to_repr}

///|
pub(open) trait IsThread {
  fn as_thread(Self) -> Thread
}

///|
pub impl IsThread for Thread with fn as_thread(self) {
  self
}

///|
pub extend Thread with IsThread::{as_thread}

///|
pub impl IsObject for Thread with fn as_object(self) {
  Object::from_jobject(self.0)
}

///|
pub extend Thread with IsObject::{as_object}

///|
pub impl IsRunnable for Thread with fn as_runnable(self) {
  Runnable::from_jobject(self.0)
}

///|
pub extend Thread with IsRunnable::{as_runnable}

///|
/// Docs: <https://developer.android.com/reference/java/lang/Thread#MAX_PRIORITY>
pub const Thread_MAX_PRIORITY : Int32 = 10

///|
/// Docs: <https://developer.android.com/reference/java/lang/Thread#MIN_PRIORITY>
pub const Thread_MIN_PRIORITY : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/java/lang/Thread#NORM_PRIORITY>
pub const Thread_NORM_PRIORITY : Int32 = 5

///|
let m_thread__active_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Thread", b"activeCount", b"()I", true,
)

///|
/// Returns an estimate of the number of active threads in the current thread's `java.lang.ThreadGroup thread group` and its subgroups.
/// Docs: <https://developer.android.com/reference/java/lang/Thread#activeCount()>
pub fn Thread::active_count() -> Int32 {
  let value = m_thread__active_count.invoke_static_i32_0()
  value
}

///|
let m_thread__all_stack_traces : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Thread", b"getAllStackTraces", b"()Ljava/util/Map;", true,
)

///|
/// Returns a map of stack traces for all live threads.
/// signature: ()Ljava/util/Map<Ljava/lang/Thread;[Ljava/lang/StackTraceElement;>;
/// Docs: <https://developer.android.com/reference/java/lang/Thread#getAllStackTraces()>
pub fn Thread::all_stack_traces() -> @JniRuntime.JObject {
  let value = m_thread__all_stack_traces.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObject::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObject::from_jobject(obj)
  }
}

///|
let m_thread__check_access : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Thread", b"checkAccess", b"()V", false,
)

///|
/// Determines if the currently running thread has permission to modify this thread.
/// Docs: <https://developer.android.com/reference/java/lang/Thread#checkAccess()>
pub fn Thread::check_access(self : Thread) -> Unit {
  m_thread__check_access.invoke_void_0(self.0)
}

///|
let m_thread__clone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Thread", b"clone", b"()Ljava/lang/Object;", false,
)

///|
/// Throws CloneNotSupportedException as a Thread can not be meaningfully cloned.
/// Docs: <https://developer.android.com/reference/java/lang/Thread#clone()>
pub fn Thread::clone(self : Thread) -> Object raise @JniRuntime.JniError {
  let value = m_thread__clone.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      Object::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Object::from_jobject(obj)
  }
}

///|
let m_thread__context_class_loader : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Thread", b"getContextClassLoader", b"()Ljava/lang/ClassLoader;", false,
)

///|
/// Returns the context `ClassLoader` for this thread.
/// Docs: <https://developer.android.com/reference/java/lang/Thread#getContextClassLoader()>
pub fn Thread::context_class_loader(self : Thread) -> ClassLoader? {
  let value = m_thread__context_class_loader.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ClassLoader::from_jobject(obj))
  }
}

///|
let m_thread__count_stack_frames : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Thread", b"countStackFrames", b"()I", false,
)

///|
/// Counts the number of stack frames in this thread.
/// Docs: <https://developer.android.com/reference/java/lang/Thread#countStackFrames()>
pub fn Thread::count_stack_frames(self : Thread) -> Int32 {
  let value = m_thread__count_stack_frames.invoke_i32_0(self.0)
  value
}

///|
let m_thread__current_thread : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Thread", b"currentThread", b"()Ljava/lang/Thread;", true,
)

///|
/// Returns a reference to the currently executing thread object.
/// Docs: <https://developer.android.com/reference/java/lang/Thread#currentThread()>
pub fn Thread::current_thread() -> Thread {
  let value = m_thread__current_thread.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      Thread::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Thread::from_jobject(obj)
  }
}

///|
let m_thread__default_uncaught_exception_handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Thread", b"getDefaultUncaughtExceptionHandler", b"()Ljava/lang/Thread$UncaughtExceptionHandler;",
  true,
)

///|
/// Returns the default handler invoked when a thread abruptly terminates due to an uncaught exception.
/// Docs: <https://developer.android.com/reference/java/lang/Thread#getDefaultUncaughtExceptionHandler()>
pub fn Thread::default_uncaught_exception_handler() -> Thread_UncaughtExceptionHandler? {
  let value = m_thread__default_uncaught_exception_handler.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(Thread_UncaughtExceptionHandler::from_jobject(obj))
  }
}

///|
let m_thread__destroy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Thread", b"destroy", b"()V", false,
)

///|
/// Throws `UnsupportedOperationException`.
/// Docs: <https://developer.android.com/reference/java/lang/Thread#destroy()>
pub fn Thread::destroy(self : Thread) -> Unit {
  m_thread__destroy.invoke_void_0(self.0)
}

///|
let m_thread__dump_stack : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Thread", b"dumpStack", b"()V", true,
)

///|
/// Prints a stack trace of the current thread to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Thread#dumpStack()>
pub fn Thread::dump_stack() -> Unit {
  m_thread__dump_stack.invoke_static_void_0()
}

///|
let m_thread__enumerate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Thread", b"enumerate", b"([Ljava/lang/Thread;)I", true,
)

///|
/// Copies into the specified array every active thread in the current thread's thread group and its subgroups.
/// Docs: <https://developer.android.com/reference/java/lang/Thread#enumerate(java.lang.Thread[])>
pub fn Thread::enumerate(tarray : @JniRuntime.JObjectArray[Thread]) -> Int32 {
  let value = m_thread__enumerate.invoke_static_i32_obj(tarray.as_jobject())
  value
}

///|
let m_thread__holds_lock : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Thread", b"holdsLock", b"(Ljava/lang/Object;)Z", true,
)

///|
/// Returns `true` if and only if the current thread holds the monitor lock on the specified object.
/// Docs: <https://developer.android.com/reference/java/lang/Thread#holdsLock(java.lang.Object)>
pub fn[T : IsObject] Thread::holds_lock(obj : T) -> Bool {
  let value = m_thread__holds_lock.invoke_static_bool_obj(
    obj.as_object().as_jobject(),
  )
  value
}

///|
let m_thread__id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Thread", b"getId", b"()J", false,
)

///|
/// Returns the identifier of this Thread.
/// Docs: <https://developer.android.com/reference/java/lang/Thread#getId()>
pub fn Thread::id(self : Thread) -> Int64 {
  let value = m_thread__id.invoke_i64_0(self.0)
  value
}

///|
let m_thread__interrupt : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Thread", b"interrupt", b"()V", false,
)

///|
/// Interrupts this thread.
/// Docs: <https://developer.android.com/reference/java/lang/Thread#interrupt()>
pub fn Thread::interrupt(self : Thread) -> Unit {
  m_thread__interrupt.invoke_void_0(self.0)
}

///|
let m_thread__interrupted : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Thread", b"interrupted", b"()Z", true,
)

///|
/// Tests whether the current thread has been interrupted.
/// Docs: <https://developer.android.com/reference/java/lang/Thread#interrupted()>
pub fn Thread::interrupted() -> Bool {
  let value = m_thread__interrupted.invoke_static_bool_0()
  value
}

///|
let m_thread__is_alive : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Thread", b"isAlive", b"()Z", false,
)

///|
/// Tests if this thread is alive.
/// Docs: <https://developer.android.com/reference/java/lang/Thread#isAlive()>
pub fn Thread::is_alive(self : Thread) -> Bool {
  let value = m_thread__is_alive.invoke_bool_0(self.0)
  value
}

///|
let m_thread__is_daemon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Thread", b"isDaemon", b"()Z", false,
)

///|
/// Tests if this thread is a daemon thread.
/// Docs: <https://developer.android.com/reference/java/lang/Thread#isDaemon()>
pub fn Thread::is_daemon(self : Thread) -> Bool {
  let value = m_thread__is_daemon.invoke_bool_0(self.0)
  value
}

///|
let m_thread__is_interrupted : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Thread", b"isInterrupted", b"()Z", false,
)

///|
/// Tests whether this thread has been interrupted.
/// Docs: <https://developer.android.com/reference/java/lang/Thread#isInterrupted()>
pub fn Thread::is_interrupted(self : Thread) -> Bool {
  let value = m_thread__is_interrupted.invoke_bool_0(self.0)
  value
}

///|
let m_thread__join : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Thread", b"join", b"()V", false,
)

///|
/// Waits for this thread to die.
/// Docs: <https://developer.android.com/reference/java/lang/Thread#join()>
pub fn Thread::join(self : Thread) -> Unit raise @JniRuntime.JniError {
  m_thread__join.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_thread__join_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Thread", b"join", b"(J)V", false,
)

///|
/// Waits at most `millis` milliseconds for this thread to die.
/// Docs: <https://developer.android.com/reference/java/lang/Thread#join(long)>
pub fn Thread::join_long(
  self : Thread,
  millis : Int64,
) -> Unit raise @JniRuntime.JniError {
  m_thread__join_long.invoke_void_i64(self.0, millis)
  @JniRuntime.check_jni()
}

///|
let m_thread__join_long_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Thread", b"join", b"(JI)V", false,
)

///|
/// Waits at most `millis` milliseconds plus `nanos` nanoseconds for this thread to die.
/// Docs: <https://developer.android.com/reference/java/lang/Thread#join(long,%20int)>
pub fn Thread::join_long_int(
  self : Thread,
  millis : Int64,
  nanos : Int32,
) -> Unit raise @JniRuntime.JniError {
  let args = m_thread__join_long_int.borrow_args(2)
  args.set_i64(0, millis)
  args.set_i32(1, nanos)
  m_thread__join_long_int.invoke_void(self.0, args)
  m_thread__join_long_int.release_args()
  @JniRuntime.check_jni()
}

///|
let m_thread__name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Thread", b"getName", b"()Ljava/lang/String;", false,
)

///|
/// Returns this thread's name.
/// Docs: <https://developer.android.com/reference/java/lang/Thread#getName()>
pub fn Thread::name(self : Thread) -> String {
  let value = m_thread__name.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_thread__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Thread", b"<init>", b"()V", false,
)

///|
/// Allocates a new `Thread` object.
/// Docs: <https://developer.android.com/reference/java/lang/Thread#Thread()>
pub fn Thread::new() -> Thread {
  let made = m_thread__new.invoke_new_0()
  match made {
    Some(obj) => Thread::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Thread::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_thread__new_runnable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Thread", b"<init>", b"(Ljava/lang/Runnable;)V", false,
)

///|
/// Allocates a new `Thread` object.
/// Docs: <https://developer.android.com/reference/java/lang/Thread#Thread(java.lang.Runnable)>
pub fn[T : IsRunnable] Thread::new_runnable(target : T?) -> Thread {
  let held0 = match target {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_runnable().as_jobject()
  }
  let made = m_thread__new_runnable.invoke_new_obj(held0)
  match made {
    Some(obj) => Thread::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Thread::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_thread__new_runnable_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Thread", b"<init>", b"(Ljava/lang/Runnable;Ljava/lang/String;)V", false,
)

///|
/// Allocates a new `Thread` object.
/// Docs: <https://developer.android.com/reference/java/lang/Thread#Thread(java.lang.Runnable,%20java.lang.String)>
pub fn[T : IsRunnable] Thread::new_runnable_string(
  target : T?,
  name : String,
) -> Thread {
  let args = m_thread__new_runnable_string.borrow_args(2)
  let held0 = match target {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_runnable().as_jobject()
  }
  args.set_obj(0, held0)
  args.set_string(1, name)
  let made = m_thread__new_runnable_string.invoke_new(args)
  args.drop_locals()
  m_thread__new_runnable_string.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => Thread::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Thread::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_thread__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Thread", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Allocates a new `Thread` object.
/// Docs: <https://developer.android.com/reference/java/lang/Thread#Thread(java.lang.String)>
pub fn Thread::new_string(name : String) -> Thread {
  let args = m_thread__new_string.borrow_args(1)
  args.set_string(0, name)
  let made = m_thread__new_string.invoke_new(args)
  args.drop_locals()
  m_thread__new_string.release_args()
  match made {
    Some(obj) => Thread::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Thread::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_thread__new_thread_group_runnable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Thread", b"<init>", b"(Ljava/lang/ThreadGroup;Ljava/lang/Runnable;)V",
  false,
)

///|
/// Allocates a new `Thread` object.
/// Docs: <https://developer.android.com/reference/java/lang/Thread#Thread(java.lang.ThreadGroup,%20java.lang.Runnable)>
pub fn[T0 : IsThreadGroup, T1 : IsRunnable] Thread::new_thread_group_runnable(
  group : T0?,
  target : T1?,
) -> Thread {
  let args = m_thread__new_thread_group_runnable.borrow_args(2)
  let held0 = match group {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_thread_group().as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = match target {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_runnable().as_jobject()
  }
  args.set_obj(1, held1)
  let made = m_thread__new_thread_group_runnable.invoke_new(args)
  m_thread__new_thread_group_runnable.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => Thread::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Thread::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_thread__new_thread_group_runnable_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Thread", b"<init>", b"(Ljava/lang/ThreadGroup;Ljava/lang/Runnable;Ljava/lang/String;)V",
  false,
)

///|
/// Allocates a new `Thread` object so that it has `target` as its run object, has the specified `name` as its name, and belongs to the thread group referred to by `group`.
/// Docs: <https://developer.android.com/reference/java/lang/Thread#Thread(java.lang.ThreadGroup,%20java.lang.Runnable,%20java.lang.String)>
pub fn[T0 : IsThreadGroup, T1 : IsRunnable] Thread::new_thread_group_runnable_string(
  group : T0?,
  target : T1?,
  name : String,
) -> Thread {
  let args = m_thread__new_thread_group_runnable_string.borrow_args(3)
  let held0 = match group {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_thread_group().as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = match target {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_runnable().as_jobject()
  }
  args.set_obj(1, held1)
  args.set_string(2, name)
  let made = m_thread__new_thread_group_runnable_string.invoke_new(args)
  args.drop_locals()
  m_thread__new_thread_group_runnable_string.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => Thread::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Thread::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_thread__new_thread_group_runnable_string_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Thread", b"<init>", b"(Ljava/lang/ThreadGroup;Ljava/lang/Runnable;Ljava/lang/String;J)V",
  false,
)

///|
/// Allocates a new `Thread` object so that it has `target` as its run object, has the specified `name` as its name, and belongs to the thread group referred to by `group`, and has the
/// Docs: <https://developer.android.com/reference/java/lang/Thread#Thread(java.lang.ThreadGroup,%20java.lang.Runnable,%20java.lang.String,%20long)>
pub fn[T0 : IsThreadGroup, T1 : IsRunnable] Thread::new_thread_group_runnable_string_long(
  group : T0?,
  target : T1?,
  name : String,
  stack_size : Int64,
) -> Thread {
  let args = m_thread__new_thread_group_runnable_string_long.borrow_args(4)
  let held0 = match group {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_thread_group().as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = match target {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_runnable().as_jobject()
  }
  args.set_obj(1, held1)
  args.set_string(2, name)
  args.set_i64(3, stack_size)
  let made = m_thread__new_thread_group_runnable_string_long.invoke_new(args)
  args.drop_locals()
  m_thread__new_thread_group_runnable_string_long.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => Thread::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Thread::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_thread__new_thread_group_runnable_string_long_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Thread", b"<init>", b"(Ljava/lang/ThreadGroup;Ljava/lang/Runnable;Ljava/lang/String;JZ)V",
  false,
)

///|
/// Allocates a new `Thread` object so that it has `target` as its run object, has the specified `name` as its name, belongs to the thread group referred to by `group`, has the specified
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Thread#Thread(java.lang.ThreadGroup,%20java.lang.Runnable,%20java.lang.String,%20long,%20boolean)>
pub fn[T0 : IsThreadGroup, T1 : IsRunnable] Thread::new_thread_group_runnable_string_long_bool(
  group : T0?,
  target : T1?,
  name : String,
  stack_size : Int64,
  inherit_thread_locals : Bool,
) -> Thread raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_thread__new_thread_group_runnable_string_long_bool.borrow_args(5)
  let held0 = match group {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_thread_group().as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = match target {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_runnable().as_jobject()
  }
  args.set_obj(1, held1)
  args.set_string(2, name)
  args.set_i64(3, stack_size)
  args.set_bool(4, inherit_thread_locals)
  let made = m_thread__new_thread_group_runnable_string_long_bool.invoke_new(
    args,
  )
  args.drop_locals()
  m_thread__new_thread_group_runnable_string_long_bool.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => Thread::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Thread::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn Thread::new_thread_group_runnable_string_long_bool_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_thread__new_thread_group_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Thread", b"<init>", b"(Ljava/lang/ThreadGroup;Ljava/lang/String;)V",
  false,
)

///|
/// Allocates a new `Thread` object.
/// Docs: <https://developer.android.com/reference/java/lang/Thread#Thread(java.lang.ThreadGroup,%20java.lang.String)>
pub fn[T : IsThreadGroup] Thread::new_thread_group_string(
  group : T?,
  name : String,
) -> Thread {
  let args = m_thread__new_thread_group_string.borrow_args(2)
  let held0 = match group {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_thread_group().as_jobject()
  }
  args.set_obj(0, held0)
  args.set_string(1, name)
  let made = m_thread__new_thread_group_string.invoke_new(args)
  args.drop_locals()
  m_thread__new_thread_group_string.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => Thread::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Thread::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_thread__on_spin_wait : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Thread", b"onSpinWait", b"()V", true,
)

///|
/// Indicates that the caller is momentarily unable to progress, until the occurrence of one or more actions on the part of other activities.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Thread#onSpinWait()>
pub fn Thread::on_spin_wait() -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_thread__on_spin_wait.invoke_static_void_0()
}

///|
pub fn Thread::on_spin_wait_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_thread__priority : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Thread", b"getPriority", b"()I", false,
)

///|
/// Returns this thread's priority.
/// Docs: <https://developer.android.com/reference/java/lang/Thread#getPriority()>
pub fn Thread::priority(self : Thread) -> Int32 {
  let value = m_thread__priority.invoke_i32_0(self.0)
  value
}

///|
let m_thread__resume_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Thread", b"resume", b"()V", false,
)

///|
/// Throws `UnsupportedOperationException`.
/// Docs: <https://developer.android.com/reference/java/lang/Thread#resume()>
pub fn Thread::resume_(self : Thread) -> Unit {
  m_thread__resume_.invoke_void_0(self.0)
}

///|
let m_thread__run : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Thread", b"run", b"()V", false,
)

///|
/// If this thread was constructed using a separate `Runnable` run object, then that `Runnable` object's `run` method is called; otherwise, this method does nothing and returns.
/// Docs: <https://developer.android.com/reference/java/lang/Thread#run()>
pub fn Thread::run(self : Thread) -> Unit {
  m_thread__run.invoke_void_0(self.0)
}

///|
let m_thread__set_context_class_loader : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Thread", b"setContextClassLoader", b"(Ljava/lang/ClassLoader;)V", false,
)

///|
/// Sets the context ClassLoader for this Thread.
/// Docs: <https://developer.android.com/reference/java/lang/Thread#setContextClassLoader(java.lang.ClassLoader)>
pub fn[T : IsClassLoader] Thread::set_context_class_loader(
  self : Thread,
  cl : T?,
) -> Unit {
  let held0 = match cl {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_class_loader().as_jobject()
  }
  m_thread__set_context_class_loader.invoke_void_obj(self.0, held0)
}

///|
let m_thread__set_daemon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Thread", b"setDaemon", b"(Z)V", false,
)

///|
/// Marks this thread as either a `#isDaemon daemon` thread or a user thread.
/// Docs: <https://developer.android.com/reference/java/lang/Thread#setDaemon(boolean)>
pub fn Thread::set_daemon(self : Thread, on : Bool) -> Unit {
  m_thread__set_daemon.invoke_void_bool(self.0, on)
}

///|
let m_thread__set_default_uncaught_exception_handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Thread", b"setDefaultUncaughtExceptionHandler", b"(Ljava/lang/Thread$UncaughtExceptionHandler;)V",
  true,
)

///|
/// Set the default handler invoked when a thread abruptly terminates due to an uncaught exception, and no other handler has been defined for that thread.
/// Docs: <https://developer.android.com/reference/java/lang/Thread#setDefaultUncaughtExceptionHandler(java.lang.Thread.UncaughtExceptionHandler)>
pub fn[T : IsThread_UncaughtExceptionHandler] Thread::set_default_uncaught_exception_handler(
  eh : T?,
) -> Unit {
  let held0 = match eh {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_thread_uncaught_exception_handler().as_jobject()
  }
  m_thread__set_default_uncaught_exception_handler.invoke_static_void_obj(held0)
}

///|
let m_thread__set_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Thread", b"setName", b"(Ljava/lang/String;)V", false,
)

///|
/// Changes the name of this thread to be equal to the argument `name`.
/// Docs: <https://developer.android.com/reference/java/lang/Thread#setName(java.lang.String)>
pub fn Thread::set_name(self : Thread, name : String) -> Unit {
  let args = m_thread__set_name.borrow_args(1)
  args.set_string(0, name)
  m_thread__set_name.invoke_void(self.0, args)
  args.drop_locals()
  m_thread__set_name.release_args()
}

///|
let m_thread__set_priority : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Thread", b"setPriority", b"(I)V", false,
)

///|
/// Changes the priority of this thread.
/// Docs: <https://developer.android.com/reference/java/lang/Thread#setPriority(int)>
pub fn Thread::set_priority(self : Thread, new_priority : Int32) -> Unit {
  m_thread__set_priority.invoke_void_i32(self.0, new_priority)
}

///|
let m_thread__set_uncaught_exception_handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Thread", b"setUncaughtExceptionHandler", b"(Ljava/lang/Thread$UncaughtExceptionHandler;)V",
  false,
)

///|
/// Set the handler invoked when this thread abruptly terminates due to an uncaught exception.
/// Docs: <https://developer.android.com/reference/java/lang/Thread#setUncaughtExceptionHandler(java.lang.Thread.UncaughtExceptionHandler)>
pub fn[T : IsThread_UncaughtExceptionHandler] Thread::set_uncaught_exception_handler(
  self : Thread,
  eh : T?,
) -> Unit {
  let held0 = match eh {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_thread_uncaught_exception_handler().as_jobject()
  }
  m_thread__set_uncaught_exception_handler.invoke_void_obj(self.0, held0)
}

///|
let m_thread__sleep : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Thread", b"sleep", b"(J)V", true,
)

///|
/// Causes the currently executing thread to sleep (temporarily cease execution) for the specified number of milliseconds, subject to the precision and accuracy of system timers and schedulers.
/// Docs: <https://developer.android.com/reference/java/lang/Thread#sleep(long)>
pub fn Thread::sleep(millis : Int64) -> Unit raise @JniRuntime.JniError {
  let args = m_thread__sleep.borrow_args(1)
  args.set_i64(0, millis)
  m_thread__sleep.invoke_static_void(args)
  m_thread__sleep.release_args()
  @JniRuntime.check_jni()
}

///|
let m_thread__sleep_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Thread", b"sleep", b"(JI)V", true,
)

///|
/// Causes the currently executing thread to sleep (temporarily cease execution) for the specified number of milliseconds plus the specified number of nanoseconds, subject to the precision
/// Docs: <https://developer.android.com/reference/java/lang/Thread#sleep(long,%20int)>
pub fn Thread::sleep_int(
  millis : Int64,
  nanos : Int32,
) -> Unit raise @JniRuntime.JniError {
  let args = m_thread__sleep_int.borrow_args(2)
  args.set_i64(0, millis)
  args.set_i32(1, nanos)
  m_thread__sleep_int.invoke_static_void(args)
  m_thread__sleep_int.release_args()
  @JniRuntime.check_jni()
}

///|
let m_thread__stack_trace : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Thread", b"getStackTrace", b"()[Ljava/lang/StackTraceElement;", false,
)

///|
/// Returns an array of stack trace elements representing the stack dump of this thread.
/// Docs: <https://developer.android.com/reference/java/lang/Thread#getStackTrace()>
pub fn Thread::stack_trace(
  self : Thread,
) -> @JniRuntime.JObjectArray[StackTraceElement] {
  let value = m_thread__stack_trace.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObjectArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObjectArray::from_jobject(obj)
  }
}

///|
let m_thread__start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Thread", b"start", b"()V", false,
)

///|
/// Causes this thread to begin execution; the Java Virtual Machine calls the `run` method of this thread.
/// Docs: <https://developer.android.com/reference/java/lang/Thread#start()>
pub fn Thread::start(self : Thread) -> Unit {
  m_thread__start.invoke_void_0(self.0)
}

///|
let m_thread__state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Thread", b"getState", b"()Ljava/lang/Thread$State;", false,
)

///|
/// Returns the state of this thread.
/// Docs: <https://developer.android.com/reference/java/lang/Thread#getState()>
pub fn Thread::state(self : Thread) -> Thread_State {
  let value = m_thread__state.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Thread_State::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Thread_State::from_jobject(obj)
  }
}

///|
let m_thread__stop : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Thread", b"stop", b"()V", false,
)

///|
/// Throws `UnsupportedOperationException`.
/// Docs: <https://developer.android.com/reference/java/lang/Thread#stop()>
pub fn Thread::stop(self : Thread) -> Unit {
  m_thread__stop.invoke_void_0(self.0)
}

///|
let m_thread__stop_throwable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Thread", b"stop", b"(Ljava/lang/Throwable;)V", false,
)

///|
/// Throws `UnsupportedOperationException`.
/// Docs: <https://developer.android.com/reference/java/lang/Thread#stop(java.lang.Throwable)>
pub fn[T : IsThrowable] Thread::stop_throwable(self : Thread, obj : T?) -> Unit {
  let held0 = match obj {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_throwable().as_jobject()
  }
  m_thread__stop_throwable.invoke_void_obj(self.0, held0)
}

///|
let m_thread__suspend : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Thread", b"suspend", b"()V", false,
)

///|
/// Throws `UnsupportedOperationException`.
/// Docs: <https://developer.android.com/reference/java/lang/Thread#suspend()>
pub fn Thread::suspend(self : Thread) -> Unit {
  m_thread__suspend.invoke_void_0(self.0)
}

///|
let m_thread__thread_group : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Thread", b"getThreadGroup", b"()Ljava/lang/ThreadGroup;", false,
)

///|
/// Returns the thread group to which this thread belongs.
/// Docs: <https://developer.android.com/reference/java/lang/Thread#getThreadGroup()>
pub fn Thread::thread_group(self : Thread) -> ThreadGroup? {
  let value = m_thread__thread_group.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ThreadGroup::from_jobject(obj))
  }
}

///|
let m_thread__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Thread", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Returns a string representation of this thread, including the thread's name, priority, and thread group.
/// Docs: <https://developer.android.com/reference/java/lang/Thread#toString()>
pub fn Thread::to_string_(self : Thread) -> String {
  let value = m_thread__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_thread__uncaught_exception_handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Thread", b"getUncaughtExceptionHandler", b"()Ljava/lang/Thread$UncaughtExceptionHandler;",
  false,
)

///|
/// Returns the handler invoked when this thread abruptly terminates due to an uncaught exception.
/// Docs: <https://developer.android.com/reference/java/lang/Thread#getUncaughtExceptionHandler()>
pub fn Thread::uncaught_exception_handler(
  self : Thread,
) -> Thread_UncaughtExceptionHandler? {
  let value = m_thread__uncaught_exception_handler.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Thread_UncaughtExceptionHandler::from_jobject(obj))
  }
}

///|
let m_thread__yield_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Thread", b"yield", b"()V", true,
)

///|
/// A hint to the scheduler that the current thread is willing to yield its current use of a processor.
/// Docs: <https://developer.android.com/reference/java/lang/Thread#yield()>
pub fn Thread::yield_() -> Unit {
  m_thread__yield_.invoke_static_void_0()
}

///|
pub fn[T : @JniRuntime.JavaObject] Thread::cast(obj : T) -> Thread? {
  @JniRuntime.cast(obj.as_jobject())
}
