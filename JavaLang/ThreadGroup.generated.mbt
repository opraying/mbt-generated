///|
/// A thread group represents a set of threads.
/// Docs: <https://developer.android.com/reference/java/lang/ThreadGroup>
/// java: java.lang.ThreadGroup
pub struct ThreadGroup(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ThreadGroup with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ThreadGroup with fn from_jobject(obj) {
  ThreadGroup(obj)
}

///|
pub impl @JniRuntime.JavaObject for ThreadGroup with fn static_class_name() {
  Some(b"java/lang/ThreadGroup")
}

///|
pub impl Eq for ThreadGroup with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ThreadGroup with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ThreadGroup with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ThreadGroup with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ThreadGroup with Eq::{equal, not_equal}

///|
pub extend ThreadGroup with Hash::{hash_combine, hash}

///|
pub extend ThreadGroup with Show::{output, to_string}

///|
pub impl @debug.Debug for ThreadGroup with fn to_repr(self) {
  @debug.Repr::opaque_("ThreadGroup", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend ThreadGroup with @debug.Debug::{to_repr}

///|
pub(open) trait IsThreadGroup {
  fn as_thread_group(Self) -> ThreadGroup
}

///|
pub impl IsThreadGroup for ThreadGroup with fn as_thread_group(self) {
  self
}

///|
pub extend ThreadGroup with IsThreadGroup::{as_thread_group}

///|
pub impl IsObject for ThreadGroup with fn as_object(self) {
  Object::from_jobject(self.0)
}

///|
pub extend ThreadGroup with IsObject::{as_object}

///|
pub impl IsThread_UncaughtExceptionHandler for ThreadGroup with fn as_thread_uncaught_exception_handler(
  self,
) {
  Thread_UncaughtExceptionHandler::from_jobject(self.0)
}

///|
pub extend ThreadGroup with IsThread_UncaughtExceptionHandler::{
  as_thread_uncaught_exception_handler,
}

///|
let m_thread_group__active_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ThreadGroup", b"activeCount", b"()I", false,
)

///|
/// Returns an estimate of the number of active threads in this thread group and its subgroups.
/// Docs: <https://developer.android.com/reference/java/lang/ThreadGroup#activeCount()>
pub fn ThreadGroup::active_count(self : ThreadGroup) -> Int32 {
  let value = m_thread_group__active_count.invoke_i32_0(self.0)
  value
}

///|
let m_thread_group__active_group_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ThreadGroup", b"activeGroupCount", b"()I", false,
)

///|
/// Returns an estimate of the number of active groups in this thread group and its subgroups.
/// Docs: <https://developer.android.com/reference/java/lang/ThreadGroup#activeGroupCount()>
pub fn ThreadGroup::active_group_count(self : ThreadGroup) -> Int32 {
  let value = m_thread_group__active_group_count.invoke_i32_0(self.0)
  value
}

///|
let m_thread_group__allow_thread_suspension : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ThreadGroup", b"allowThreadSuspension", b"(Z)Z", false,
)

///|
/// Used by VM to control lowmem implicit suspension.
/// Docs: <https://developer.android.com/reference/java/lang/ThreadGroup#allowThreadSuspension(boolean)>
pub fn ThreadGroup::allow_thread_suspension(
  self : ThreadGroup,
  b : Bool,
) -> Bool {
  let args = m_thread_group__allow_thread_suspension.borrow_args(1)
  args.set_bool(0, b)
  let value = m_thread_group__allow_thread_suspension.invoke_bool(self.0, args)
  m_thread_group__allow_thread_suspension.release_args()
  value
}

///|
let m_thread_group__check_access : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ThreadGroup", b"checkAccess", b"()V", false,
)

///|
/// Determines if the currently running thread has permission to modify this thread group.
/// Docs: <https://developer.android.com/reference/java/lang/ThreadGroup#checkAccess()>
pub fn ThreadGroup::check_access(self : ThreadGroup) -> Unit {
  m_thread_group__check_access.invoke_void_0(self.0)
}

///|
let m_thread_group__destroy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ThreadGroup", b"destroy", b"()V", false,
)

///|
/// Destroys this thread group and all of its subgroups.
/// Docs: <https://developer.android.com/reference/java/lang/ThreadGroup#destroy()>
pub fn ThreadGroup::destroy(self : ThreadGroup) -> Unit {
  m_thread_group__destroy.invoke_void_0(self.0)
}

///|
let m_thread_group__enumerate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ThreadGroup", b"enumerate", b"([Ljava/lang/Thread;)I", false,
)

///|
/// Copies into the specified array every active thread in this thread group and its subgroups.
/// Docs: <https://developer.android.com/reference/java/lang/ThreadGroup#enumerate(java.lang.Thread[])>
pub fn ThreadGroup::enumerate(
  self : ThreadGroup,
  list : @JniRuntime.JObjectArray[Thread],
) -> Int32 {
  let value = m_thread_group__enumerate.invoke_i32_obj(
    self.0,
    list.as_jobject(),
  )
  value
}

///|
let m_thread_group__enumerate_array_thread_group : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ThreadGroup", b"enumerate", b"([Ljava/lang/ThreadGroup;)I", false,
)

///|
/// Copies into the specified array references to every active subgroup in this thread group and its subgroups.
/// Docs: <https://developer.android.com/reference/java/lang/ThreadGroup#enumerate(java.lang.ThreadGroup[])>
pub fn ThreadGroup::enumerate_array_thread_group(
  self : ThreadGroup,
  list : @JniRuntime.JObjectArray[ThreadGroup],
) -> Int32 {
  let value = m_thread_group__enumerate_array_thread_group.invoke_i32_obj(
    self.0,
    list.as_jobject(),
  )
  value
}

///|
let m_thread_group__enumerate_array_thread_group_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ThreadGroup", b"enumerate", b"([Ljava/lang/ThreadGroup;Z)I", false,
)

///|
/// Copies into the specified array references to every active subgroup in this thread group.
/// Docs: <https://developer.android.com/reference/java/lang/ThreadGroup#enumerate(java.lang.ThreadGroup[],%20boolean)>
pub fn ThreadGroup::enumerate_array_thread_group_bool(
  self : ThreadGroup,
  list : @JniRuntime.JObjectArray[ThreadGroup],
  recurse : Bool,
) -> Int32 {
  let args = m_thread_group__enumerate_array_thread_group_bool.borrow_args(2)
  let held0 = list.as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, recurse)
  let value = m_thread_group__enumerate_array_thread_group_bool.invoke_i32(
    self.0,
    args,
  )
  m_thread_group__enumerate_array_thread_group_bool.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_thread_group__enumerate_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ThreadGroup", b"enumerate", b"([Ljava/lang/Thread;Z)I", false,
)

///|
/// Copies into the specified array every active thread in this thread group.
/// Docs: <https://developer.android.com/reference/java/lang/ThreadGroup#enumerate(java.lang.Thread[],%20boolean)>
pub fn ThreadGroup::enumerate_bool(
  self : ThreadGroup,
  list : @JniRuntime.JObjectArray[Thread],
  recurse : Bool,
) -> Int32 {
  let args = m_thread_group__enumerate_bool.borrow_args(2)
  let held0 = list.as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, recurse)
  let value = m_thread_group__enumerate_bool.invoke_i32(self.0, args)
  m_thread_group__enumerate_bool.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_thread_group__interrupt : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ThreadGroup", b"interrupt", b"()V", false,
)

///|
/// Interrupts all threads in this thread group.
/// Docs: <https://developer.android.com/reference/java/lang/ThreadGroup#interrupt()>
pub fn ThreadGroup::interrupt(self : ThreadGroup) -> Unit {
  m_thread_group__interrupt.invoke_void_0(self.0)
}

///|
let m_thread_group__is_daemon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ThreadGroup", b"isDaemon", b"()Z", false,
)

///|
/// Tests if this thread group is a daemon thread group.
/// Docs: <https://developer.android.com/reference/java/lang/ThreadGroup#isDaemon()>
pub fn ThreadGroup::is_daemon(self : ThreadGroup) -> Bool {
  let value = m_thread_group__is_daemon.invoke_bool_0(self.0)
  value
}

///|
let m_thread_group__is_destroyed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ThreadGroup", b"isDestroyed", b"()Z", false,
)

///|
/// Tests if this thread group has been destroyed.
/// Docs: <https://developer.android.com/reference/java/lang/ThreadGroup#isDestroyed()>
pub fn ThreadGroup::is_destroyed(self : ThreadGroup) -> Bool {
  let value = m_thread_group__is_destroyed.invoke_bool_0(self.0)
  value
}

///|
let m_thread_group__list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ThreadGroup", b"list", b"()V", false,
)

///|
/// Prints information about this thread group to the standard output.
/// Docs: <https://developer.android.com/reference/java/lang/ThreadGroup#list()>
pub fn ThreadGroup::list(self : ThreadGroup) -> Unit {
  m_thread_group__list.invoke_void_0(self.0)
}

///|
let m_thread_group__max_priority : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ThreadGroup", b"getMaxPriority", b"()I", false,
)

///|
/// Returns the maximum priority of this thread group.
/// Docs: <https://developer.android.com/reference/java/lang/ThreadGroup#getMaxPriority()>
pub fn ThreadGroup::max_priority(self : ThreadGroup) -> Int32 {
  let value = m_thread_group__max_priority.invoke_i32_0(self.0)
  value
}

///|
let m_thread_group__name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ThreadGroup", b"getName", b"()Ljava/lang/String;", false,
)

///|
/// Returns the name of this thread group.
/// Docs: <https://developer.android.com/reference/java/lang/ThreadGroup#getName()>
pub fn ThreadGroup::name(self : ThreadGroup) -> String? {
  let value = m_thread_group__name.invoke_string_0(self.0)
  value
}

///|
let m_thread_group__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ThreadGroup", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Constructs a new thread group.
/// Docs: <https://developer.android.com/reference/java/lang/ThreadGroup#ThreadGroup(java.lang.String)>
pub fn ThreadGroup::new(name : String) -> ThreadGroup {
  let args = m_thread_group__new.borrow_args(1)
  args.set_string(0, name)
  let made = m_thread_group__new.invoke_new(args)
  args.drop_locals()
  m_thread_group__new.release_args()
  match made {
    Some(obj) => ThreadGroup::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ThreadGroup::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_thread_group__new_thread_group_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ThreadGroup", b"<init>", b"(Ljava/lang/ThreadGroup;Ljava/lang/String;)V",
  false,
)

///|
/// Creates a new thread group.
/// Docs: <https://developer.android.com/reference/java/lang/ThreadGroup#ThreadGroup(java.lang.ThreadGroup,%20java.lang.String)>
pub fn[T : IsThreadGroup] ThreadGroup::new_thread_group_string(
  parent : T,
  name : String,
) -> ThreadGroup {
  let args = m_thread_group__new_thread_group_string.borrow_args(2)
  let held0 = parent.as_thread_group().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, name)
  let made = m_thread_group__new_thread_group_string.invoke_new(args)
  args.drop_locals()
  m_thread_group__new_thread_group_string.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => ThreadGroup::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ThreadGroup::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_thread_group__parent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ThreadGroup", b"getParent", b"()Ljava/lang/ThreadGroup;", false,
)

///|
/// Returns the parent of this thread group.
/// Docs: <https://developer.android.com/reference/java/lang/ThreadGroup#getParent()>
pub fn ThreadGroup::parent(self : ThreadGroup) -> ThreadGroup? {
  let value = m_thread_group__parent.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ThreadGroup::from_jobject(obj))
  }
}

///|
let m_thread_group__parent_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ThreadGroup", b"parentOf", b"(Ljava/lang/ThreadGroup;)Z", false,
)

///|
/// Tests if this thread group is either the thread group argument or one of its ancestor thread groups.
/// Docs: <https://developer.android.com/reference/java/lang/ThreadGroup#parentOf(java.lang.ThreadGroup)>
pub fn[T : IsThreadGroup] ThreadGroup::parent_of(
  self : ThreadGroup,
  g : T,
) -> Bool {
  let value = m_thread_group__parent_of.invoke_bool_obj(
    self.0,
    g.as_thread_group().as_jobject(),
  )
  value
}

///|
let m_thread_group__resume_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ThreadGroup", b"resume", b"()V", false,
)

///|
/// Resumes all threads in this thread group.
/// Docs: <https://developer.android.com/reference/java/lang/ThreadGroup#resume()>
pub fn ThreadGroup::resume_(self : ThreadGroup) -> Unit {
  m_thread_group__resume_.invoke_void_0(self.0)
}

///|
let m_thread_group__set_daemon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ThreadGroup", b"setDaemon", b"(Z)V", false,
)

///|
/// Changes the daemon status of this thread group.
/// Docs: <https://developer.android.com/reference/java/lang/ThreadGroup#setDaemon(boolean)>
pub fn ThreadGroup::set_daemon(self : ThreadGroup, daemon : Bool) -> Unit {
  m_thread_group__set_daemon.invoke_void_bool(self.0, daemon)
}

///|
let m_thread_group__set_max_priority : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ThreadGroup", b"setMaxPriority", b"(I)V", false,
)

///|
/// Sets the maximum priority of the group.
/// Docs: <https://developer.android.com/reference/java/lang/ThreadGroup#setMaxPriority(int)>
pub fn ThreadGroup::set_max_priority(self : ThreadGroup, pri : Int32) -> Unit {
  m_thread_group__set_max_priority.invoke_void_i32(self.0, pri)
}

///|
let m_thread_group__stop : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ThreadGroup", b"stop", b"()V", false,
)

///|
/// Stops all threads in this thread group.
/// Docs: <https://developer.android.com/reference/java/lang/ThreadGroup#stop()>
pub fn ThreadGroup::stop(self : ThreadGroup) -> Unit {
  m_thread_group__stop.invoke_void_0(self.0)
}

///|
let m_thread_group__suspend : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ThreadGroup", b"suspend", b"()V", false,
)

///|
/// Suspends all threads in this thread group.
/// Docs: <https://developer.android.com/reference/java/lang/ThreadGroup#suspend()>
pub fn ThreadGroup::suspend(self : ThreadGroup) -> Unit {
  m_thread_group__suspend.invoke_void_0(self.0)
}

///|
let m_thread_group__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ThreadGroup", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Returns a string representation of this Thread group.
/// Docs: <https://developer.android.com/reference/java/lang/ThreadGroup#toString()>
pub fn ThreadGroup::to_string_(self : ThreadGroup) -> String? {
  let value = m_thread_group__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_thread_group__uncaught_exception : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ThreadGroup", b"uncaughtException", b"(Ljava/lang/Thread;Ljava/lang/Throwable;)V",
  false,
)

///|
/// Called by the Java Virtual Machine when a thread in this thread group stops because of an uncaught exception, and the thread does not have a specific `Thread.UncaughtExceptionHandler` installed.
/// Docs: <https://developer.android.com/reference/java/lang/ThreadGroup#uncaughtException(java.lang.Thread,%20java.lang.Throwable)>
pub fn[T0 : IsThread, T1 : IsThrowable] ThreadGroup::uncaught_exception(
  self : ThreadGroup,
  t : T0,
  e : T1,
) -> Unit {
  m_thread_group__uncaught_exception.invoke_void_obj_obj(
    self.0,
    t.as_thread().as_jobject(),
    e.as_throwable().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ThreadGroup::cast(obj : T) -> ThreadGroup? {
  @JniRuntime.cast(obj.as_jobject())
}
