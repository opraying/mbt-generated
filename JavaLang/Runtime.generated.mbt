///|
/// Every Java application has a single instance of class `Runtime` that allows the application to interface with the environment in which the application is running.
/// Docs: <https://developer.android.com/reference/java/lang/Runtime>
/// java: java.lang.Runtime
pub struct Runtime(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Runtime with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Runtime with fn from_jobject(obj) {
  Runtime(obj)
}

///|
pub impl @JniRuntime.JavaObject for Runtime with fn static_class_name() {
  Some(b"java/lang/Runtime")
}

///|
pub impl Eq for Runtime with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Runtime with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Runtime with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Runtime with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Runtime with Eq::{equal, not_equal}

///|
pub extend Runtime with Hash::{hash_combine, hash}

///|
pub extend Runtime with Show::{output, to_string}

///|
pub impl @debug.Debug for Runtime with fn to_repr(self) {
  @debug.Repr::opaque_("Runtime", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Runtime with @debug.Debug::{to_repr}

///|
pub(open) trait IsRuntime {
  fn as_runtime(Self) -> Runtime
}

///|
pub impl IsRuntime for Runtime with fn as_runtime(self) {
  self
}

///|
pub extend Runtime with IsRuntime::{as_runtime}

///|
pub impl IsObject for Runtime with fn as_object(self) {
  Object::from_jobject(self.0)
}

///|
pub extend Runtime with IsObject::{as_object}

///|
let m_runtime__add_shutdown_hook : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Runtime", b"addShutdownHook", b"(Ljava/lang/Thread;)V", false,
)

///|
/// Registers a new virtual-machine shutdown hook.
/// Docs: <https://developer.android.com/reference/java/lang/Runtime#addShutdownHook(java.lang.Thread)>
pub fn[T : IsThread] Runtime::add_shutdown_hook(
  self : Runtime,
  hook : T,
) -> Unit {
  m_runtime__add_shutdown_hook.invoke_void_obj(
    self.0,
    hook.as_thread().as_jobject(),
  )
}

///|
let m_runtime__available_processors : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Runtime", b"availableProcessors", b"()I", false,
)

///|
/// Returns the number of processors available to the Java virtual machine.
/// Docs: <https://developer.android.com/reference/java/lang/Runtime#availableProcessors()>
pub fn Runtime::available_processors(self : Runtime) -> Int32 {
  let value = m_runtime__available_processors.invoke_i32_0(self.0)
  value
}

///|
let m_runtime__exec : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Runtime", b"exec", b"(Ljava/lang/String;)Ljava/lang/Process;", false,
)

///|
/// Executes the specified string command in a separate process.
/// Docs: <https://developer.android.com/reference/java/lang/Runtime#exec(java.lang.String)>
pub fn Runtime::exec(
  self : Runtime,
  command : String,
) -> Process? raise @JniRuntime.JniError {
  let args = m_runtime__exec.borrow_args(1)
  args.set_string(0, command)
  let value = m_runtime__exec.invoke_obj(self.0, args)
  args.drop_locals()
  m_runtime__exec.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(Process::from_jobject(obj))
  }
}

///|
let m_runtime__exec_array_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Runtime", b"exec", b"(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/Process;",
  false,
)

///|
/// Executes the specified string command in a separate process with the specified environment.
/// Docs: <https://developer.android.com/reference/java/lang/Runtime#exec(java.lang.String,%20java.lang.String[])>
pub fn Runtime::exec_array_string(
  self : Runtime,
  command : String,
  envp : @JniRuntime.JObjectArray[JString],
) -> Process? raise @JniRuntime.JniError {
  let args = m_runtime__exec_array_string.borrow_args(2)
  args.set_string(0, command)
  let held1 = envp.as_jobject()
  args.set_obj(1, held1)
  let value = m_runtime__exec_array_string.invoke_obj(self.0, args)
  args.drop_locals()
  m_runtime__exec_array_string.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(Process::from_jobject(obj))
  }
}

///|
let m_runtime__exec_array_string_array_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Runtime", b"exec", b"([Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/Process;",
  false,
)

///|
/// Executes the specified command and arguments in a separate process with the specified environment.
/// Docs: <https://developer.android.com/reference/java/lang/Runtime#exec(java.lang.String[],%20java.lang.String[])>
pub fn Runtime::exec_array_string_array_string(
  self : Runtime,
  cmdarray : @JniRuntime.JObjectArray[JString],
  envp : @JniRuntime.JObjectArray[JString],
) -> Process? raise @JniRuntime.JniError {
  let value = m_runtime__exec_array_string_array_string.invoke_obj_obj_obj(
    self.0,
    cmdarray.as_jobject(),
    envp.as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(Process::from_jobject(obj))
  }
}

///|
let m_runtime__exec_array_string_array_string_file : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Runtime", b"exec", b"([Ljava/lang/String;[Ljava/lang/String;Ljava/io/File;)Ljava/lang/Process;",
  false,
)

///|
/// Executes the specified command and arguments in a separate process with the specified environment and working directory.
/// Docs: <https://developer.android.com/reference/java/lang/Runtime#exec(java.lang.String[],%20java.lang.String[],%20java.io.File)>
pub fn Runtime::exec_array_string_array_string_file(
  self : Runtime,
  cmdarray : @JniRuntime.JObjectArray[JString],
  envp : @JniRuntime.JObjectArray[JString],
  dir : @JniRuntime.JObject,
) -> Process? raise @JniRuntime.JniError {
  let args = m_runtime__exec_array_string_array_string_file.borrow_args(3)
  let held0 = cmdarray.as_jobject()
  args.set_obj(0, held0)
  let held1 = envp.as_jobject()
  args.set_obj(1, held1)
  let held2 = dir.as_jobject()
  args.set_obj(2, held2)
  let value = m_runtime__exec_array_string_array_string_file.invoke_obj(
    self.0,
    args,
  )
  m_runtime__exec_array_string_array_string_file.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(Process::from_jobject(obj))
  }
}

///|
let m_runtime__exec_array_string_file : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Runtime", b"exec", b"(Ljava/lang/String;[Ljava/lang/String;Ljava/io/File;)Ljava/lang/Process;",
  false,
)

///|
/// Executes the specified string command in a separate process with the specified environment and working directory.
/// Docs: <https://developer.android.com/reference/java/lang/Runtime#exec(java.lang.String,%20java.lang.String[],%20java.io.File)>
pub fn Runtime::exec_array_string_file(
  self : Runtime,
  command : String,
  envp : @JniRuntime.JObjectArray[JString],
  dir : @JniRuntime.JObject,
) -> Process? raise @JniRuntime.JniError {
  let args = m_runtime__exec_array_string_file.borrow_args(3)
  args.set_string(0, command)
  let held1 = envp.as_jobject()
  args.set_obj(1, held1)
  let held2 = dir.as_jobject()
  args.set_obj(2, held2)
  let value = m_runtime__exec_array_string_file.invoke_obj(self.0, args)
  args.drop_locals()
  m_runtime__exec_array_string_file.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(Process::from_jobject(obj))
  }
}

///|
let m_runtime__exec_array_string_process : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Runtime", b"exec", b"([Ljava/lang/String;)Ljava/lang/Process;", false,
)

///|
/// Executes the specified command and arguments in a separate process.
/// Docs: <https://developer.android.com/reference/java/lang/Runtime#exec(java.lang.String[])>
pub fn Runtime::exec_array_string_process(
  self : Runtime,
  cmdarray : @JniRuntime.JObjectArray[JString],
) -> Process? raise @JniRuntime.JniError {
  let value = m_runtime__exec_array_string_process.invoke_obj_obj(
    self.0,
    cmdarray.as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(Process::from_jobject(obj))
  }
}

///|
let m_runtime__exit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Runtime", b"exit", b"(I)V", false,
)

///|
/// Terminates the currently running Java virtual machine by initiating its shutdown sequence.
/// Docs: <https://developer.android.com/reference/java/lang/Runtime#exit(int)>
pub fn Runtime::exit(self : Runtime, status : Int32) -> Unit {
  m_runtime__exit.invoke_void_i32(self.0, status)
}

///|
let m_runtime__free_memory : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Runtime", b"freeMemory", b"()J", false,
)

///|
/// Returns the amount of free memory in the Java Virtual Machine.
/// Docs: <https://developer.android.com/reference/java/lang/Runtime#freeMemory()>
pub fn Runtime::free_memory(self : Runtime) -> Int64 {
  let value = m_runtime__free_memory.invoke_i64_0(self.0)
  value
}

///|
let m_runtime__gc : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Runtime", b"gc", b"()V", false,
)

///|
/// Runs the garbage collector.
/// Docs: <https://developer.android.com/reference/java/lang/Runtime#gc()>
pub fn Runtime::gc(self : Runtime) -> Unit {
  m_runtime__gc.invoke_void_0(self.0)
}

///|
let m_runtime__halt : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Runtime", b"halt", b"(I)V", false,
)

///|
/// Forcibly terminates the currently running Java virtual machine.
/// Docs: <https://developer.android.com/reference/java/lang/Runtime#halt(int)>
pub fn Runtime::halt(self : Runtime, status : Int32) -> Unit {
  m_runtime__halt.invoke_void_i32(self.0, status)
}

///|
let m_runtime__load : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Runtime", b"load", b"(Ljava/lang/String;)V", false,
)

///|
/// Loads the native library specified by the filename argument.
/// Docs: <https://developer.android.com/reference/java/lang/Runtime#load(java.lang.String)>
pub fn Runtime::load(self : Runtime, filename : String) -> Unit {
  let args = m_runtime__load.borrow_args(1)
  args.set_string(0, filename)
  m_runtime__load.invoke_void(self.0, args)
  args.drop_locals()
  m_runtime__load.release_args()
}

///|
let m_runtime__load_library : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Runtime", b"loadLibrary", b"(Ljava/lang/String;)V", false,
)

///|
/// Loads the native library specified by the `libname` argument.
/// Docs: <https://developer.android.com/reference/java/lang/Runtime#loadLibrary(java.lang.String)>
pub fn Runtime::load_library(self : Runtime, libname : String) -> Unit {
  let args = m_runtime__load_library.borrow_args(1)
  args.set_string(0, libname)
  m_runtime__load_library.invoke_void(self.0, args)
  args.drop_locals()
  m_runtime__load_library.release_args()
}

///|
let m_runtime__max_memory : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Runtime", b"maxMemory", b"()J", false,
)

///|
/// Returns the maximum amount of memory that the Java virtual machine will attempt to use.
/// Docs: <https://developer.android.com/reference/java/lang/Runtime#maxMemory()>
pub fn Runtime::max_memory(self : Runtime) -> Int64 {
  let value = m_runtime__max_memory.invoke_i64_0(self.0)
  value
}

///|
let m_runtime__remove_shutdown_hook : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Runtime", b"removeShutdownHook", b"(Ljava/lang/Thread;)Z", false,
)

///|
/// De-registers a previously-registered virtual-machine shutdown hook.
/// Docs: <https://developer.android.com/reference/java/lang/Runtime#removeShutdownHook(java.lang.Thread)>
pub fn[T : IsThread] Runtime::remove_shutdown_hook(
  self : Runtime,
  hook : T,
) -> Bool {
  let value = m_runtime__remove_shutdown_hook.invoke_bool_obj(
    self.0,
    hook.as_thread().as_jobject(),
  )
  value
}

///|
let m_runtime__run_finalization : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Runtime", b"runFinalization", b"()V", false,
)

///|
/// Runs the finalization methods of any objects pending finalization.
/// Docs: <https://developer.android.com/reference/java/lang/Runtime#runFinalization()>
pub fn Runtime::run_finalization(self : Runtime) -> Unit {
  m_runtime__run_finalization.invoke_void_0(self.0)
}

///|
let m_runtime__run_finalizers_on_exit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Runtime", b"runFinalizersOnExit", b"(Z)V", true,
)

///|
/// Enable or disable finalization on exit; doing so specifies that the finalizers of all objects that have finalizers that have not yet been automatically invoked are to be run before
/// Docs: <https://developer.android.com/reference/java/lang/Runtime#runFinalizersOnExit(boolean)>
pub fn Runtime::run_finalizers_on_exit(value : Bool) -> Unit {
  let args = m_runtime__run_finalizers_on_exit.borrow_args(1)
  args.set_bool(0, value)
  m_runtime__run_finalizers_on_exit.invoke_static_void(args)
  m_runtime__run_finalizers_on_exit.release_args()
}

///|
let m_runtime__runtime : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Runtime", b"getRuntime", b"()Ljava/lang/Runtime;", true,
)

///|
/// Returns the runtime object associated with the current Java application.
/// Docs: <https://developer.android.com/reference/java/lang/Runtime#getRuntime()>
pub fn Runtime::runtime() -> Runtime? {
  let value = m_runtime__runtime.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(Runtime::from_jobject(obj))
  }
}

///|
let m_runtime__total_memory : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Runtime", b"totalMemory", b"()J", false,
)

///|
/// Returns the total amount of memory in the Java virtual machine.
/// Docs: <https://developer.android.com/reference/java/lang/Runtime#totalMemory()>
pub fn Runtime::total_memory(self : Runtime) -> Int64 {
  let value = m_runtime__total_memory.invoke_i64_0(self.0)
  value
}

///|
let m_runtime__trace_instructions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Runtime", b"traceInstructions", b"(Z)V", false,
)

///|
/// Not implemented, does nothing.
/// Docs: <https://developer.android.com/reference/java/lang/Runtime#traceInstructions(boolean)>
pub fn Runtime::trace_instructions(self : Runtime, on : Bool) -> Unit {
  m_runtime__trace_instructions.invoke_void_bool(self.0, on)
}

///|
let m_runtime__trace_method_calls : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Runtime", b"traceMethodCalls", b"(Z)V", false,
)

///|
/// Not implemented, does nothing.
/// Docs: <https://developer.android.com/reference/java/lang/Runtime#traceMethodCalls(boolean)>
pub fn Runtime::trace_method_calls(self : Runtime, on : Bool) -> Unit {
  m_runtime__trace_method_calls.invoke_void_bool(self.0, on)
}

///|
pub fn[T : @JniRuntime.JavaObject] Runtime::cast(obj : T) -> Runtime? {
  @JniRuntime.cast(obj.as_jobject())
}
