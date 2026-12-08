///|
/// The `ProcessBuilder#start()` and `Runtime#exec(String[],String[],File) Runtime.exec` methods create a native process and return an instance of a subclass of `Process` that can be used
/// Docs: <https://developer.android.com/reference/java/lang/Process>
/// java: java.lang.Process
pub struct Process(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Process with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Process with fn from_jobject(obj) {
  Process(obj)
}

///|
pub impl @JniRuntime.JavaObject for Process with fn static_class_name() {
  Some(b"java/lang/Process")
}

///|
pub impl Eq for Process with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Process with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Process with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Process with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Process with Eq::{equal, not_equal}

///|
pub extend Process with Hash::{hash_combine, hash}

///|
pub extend Process with Show::{output, to_string}

///|
pub impl @debug.Debug for Process with fn to_repr(self) {
  @debug.Repr::opaque_("Process", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Process with @debug.Debug::{to_repr}

///|
pub(open) trait IsProcess {
  fn as_process(Self) -> Process
}

///|
pub impl IsProcess for Process with fn as_process(self) {
  self
}

///|
pub extend Process with IsProcess::{as_process}

///|
pub impl IsObject for Process with fn as_object(self) {
  Object::from_jobject(self.0)
}

///|
pub extend Process with IsObject::{as_object}

///|
let m_process__destroy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Process", b"destroy", b"()V", false,
)

///|
/// Kills the subprocess.
/// Docs: <https://developer.android.com/reference/java/lang/Process#destroy()>
pub fn Process::destroy(self : Process) -> Unit {
  m_process__destroy.invoke_void_0(self.0)
}

///|
let m_process__destroy_forcibly : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Process", b"destroyForcibly", b"()Ljava/lang/Process;", false,
)

///|
/// Kills the subprocess.
/// Docs: <https://developer.android.com/reference/java/lang/Process#destroyForcibly()>
pub fn Process::destroy_forcibly(self : Process) -> Process? {
  let value = m_process__destroy_forcibly.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Process::from_jobject(obj))
  }
}

///|
let m_process__error_stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Process", b"getErrorStream", b"()Ljava/io/InputStream;", false,
)

///|
/// Returns the input stream connected to the error output of the subprocess.
/// Docs: <https://developer.android.com/reference/java/lang/Process#getErrorStream()>
pub fn Process::error_stream(self : Process) -> @JniRuntime.JObject? {
  let value = m_process__error_stream.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
let m_process__exit_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Process", b"exitValue", b"()I", false,
)

///|
/// Returns the exit value for the subprocess.
/// Docs: <https://developer.android.com/reference/java/lang/Process#exitValue()>
pub fn Process::exit_value(self : Process) -> Int32 {
  let value = m_process__exit_value.invoke_i32_0(self.0)
  value
}

///|
let m_process__input_stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Process", b"getInputStream", b"()Ljava/io/InputStream;", false,
)

///|
/// Returns the input stream connected to the normal output of the subprocess.
/// Docs: <https://developer.android.com/reference/java/lang/Process#getInputStream()>
pub fn Process::input_stream(self : Process) -> @JniRuntime.JObject? {
  let value = m_process__input_stream.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
let m_process__is_alive : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Process", b"isAlive", b"()Z", false,
)

///|
/// Tests whether the subprocess represented by this `Process` is alive.
/// Docs: <https://developer.android.com/reference/java/lang/Process#isAlive()>
pub fn Process::is_alive(self : Process) -> Bool {
  let value = m_process__is_alive.invoke_bool_0(self.0)
  value
}

///|
let m_process__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Process", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Process#Process()>
pub fn Process::new() -> Process {
  let made = m_process__new.invoke_new_0()
  match made {
    Some(obj) => Process::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Process::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_process__output_stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Process", b"getOutputStream", b"()Ljava/io/OutputStream;", false,
)

///|
/// Returns the output stream connected to the normal input of the subprocess.
/// Docs: <https://developer.android.com/reference/java/lang/Process#getOutputStream()>
pub fn Process::output_stream(self : Process) -> @JniRuntime.JObject? {
  let value = m_process__output_stream.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
let m_process__wait_for : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Process", b"waitFor", b"()I", false,
)

///|
/// Causes the current thread to wait, if necessary, until the process represented by this `Process` object has terminated.
/// Docs: <https://developer.android.com/reference/java/lang/Process#waitFor()>
pub fn Process::wait_for(self : Process) -> Int32 raise @JniRuntime.JniError {
  let value = m_process__wait_for.invoke_i32_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_process__wait_for_long_time_unit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Process", b"waitFor", b"(JLjava/util/concurrent/TimeUnit;)Z", false,
)

///|
/// Causes the current thread to wait, if necessary, until the subprocess represented by this `Process` object has terminated, or the specified waiting time elapses.
/// Docs: <https://developer.android.com/reference/java/lang/Process#waitFor(long,%20java.util.concurrent.TimeUnit)>
pub fn[T : @JavaUtilConcurrent.IsTimeUnit] Process::wait_for_long_time_unit(
  self : Process,
  timeout : Int64,
  unit : T,
) -> Bool raise @JniRuntime.JniError {
  let args = m_process__wait_for_long_time_unit.borrow_args(2)
  args.set_i64(0, timeout)
  let held1 = unit.as_time_unit().as_jobject()
  args.set_obj(1, held1)
  let value = m_process__wait_for_long_time_unit.invoke_bool(self.0, args)
  m_process__wait_for_long_time_unit.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] Process::cast(obj : T) -> Process? {
  @JniRuntime.cast(obj.as_jobject())
}
