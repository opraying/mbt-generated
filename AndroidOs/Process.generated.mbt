///|
/// Tools for managing OS processes.
/// Docs: <https://developer.android.com/reference/android/os/Process>
/// java: android.os.Process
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
  Some(b"android/os/Process")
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
pub impl @JavaLang.IsObject for Process with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Process with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/os/Process#BLUETOOTH_UID>
pub const Process_BLUETOOTH_UID : Int32 = 1002

///|
/// Docs: <https://developer.android.com/reference/android/os/Process#FIRST_APPLICATION_UID>
pub const Process_FIRST_APPLICATION_UID : Int32 = 10000

///|
/// Docs: <https://developer.android.com/reference/android/os/Process#INVALID_PID>
pub const Process_INVALID_PID : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/android/os/Process#INVALID_UID>
pub const Process_INVALID_UID : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/android/os/Process#LAST_APPLICATION_UID>
pub const Process_LAST_APPLICATION_UID : Int32 = 19999

///|
/// Docs: <https://developer.android.com/reference/android/os/Process#PHONE_UID>
pub const Process_PHONE_UID : Int32 = 1001

///|
/// Docs: <https://developer.android.com/reference/android/os/Process#ROOT_UID>
pub const Process_ROOT_UID : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/os/Process#SHELL_UID>
pub const Process_SHELL_UID : Int32 = 2000

///|
/// Docs: <https://developer.android.com/reference/android/os/Process#SIGNAL_KILL>
pub const Process_SIGNAL_KILL : Int32 = 9

///|
/// Docs: <https://developer.android.com/reference/android/os/Process#SIGNAL_QUIT>
pub const Process_SIGNAL_QUIT : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/os/Process#SIGNAL_USR1>
pub const Process_SIGNAL_USR1 : Int32 = 10

///|
/// Docs: <https://developer.android.com/reference/android/os/Process#SYSTEM_UID>
pub const Process_SYSTEM_UID : Int32 = 1000

///|
/// Docs: <https://developer.android.com/reference/android/os/Process#THREAD_PRIORITY_AUDIO>
pub const Process_THREAD_PRIORITY_AUDIO : Int32 = -16

///|
/// Docs: <https://developer.android.com/reference/android/os/Process#THREAD_PRIORITY_BACKGROUND>
pub const Process_THREAD_PRIORITY_BACKGROUND : Int32 = 10

///|
/// Docs: <https://developer.android.com/reference/android/os/Process#THREAD_PRIORITY_DEFAULT>
pub const Process_THREAD_PRIORITY_DEFAULT : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/os/Process#THREAD_PRIORITY_DISPLAY>
pub const Process_THREAD_PRIORITY_DISPLAY : Int32 = -4

///|
/// Docs: <https://developer.android.com/reference/android/os/Process#THREAD_PRIORITY_FOREGROUND>
pub const Process_THREAD_PRIORITY_FOREGROUND : Int32 = -2

///|
/// Docs: <https://developer.android.com/reference/android/os/Process#THREAD_PRIORITY_LESS_FAVORABLE>
pub const Process_THREAD_PRIORITY_LESS_FAVORABLE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/os/Process#THREAD_PRIORITY_LOWEST>
pub const Process_THREAD_PRIORITY_LOWEST : Int32 = 19

///|
/// Docs: <https://developer.android.com/reference/android/os/Process#THREAD_PRIORITY_MORE_FAVORABLE>
pub const Process_THREAD_PRIORITY_MORE_FAVORABLE : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/android/os/Process#THREAD_PRIORITY_URGENT_AUDIO>
pub const Process_THREAD_PRIORITY_URGENT_AUDIO : Int32 = -19

///|
/// Docs: <https://developer.android.com/reference/android/os/Process#THREAD_PRIORITY_URGENT_DISPLAY>
pub const Process_THREAD_PRIORITY_URGENT_DISPLAY : Int32 = -8

///|
/// Docs: <https://developer.android.com/reference/android/os/Process#THREAD_PRIORITY_VIDEO>
pub const Process_THREAD_PRIORITY_VIDEO : Int32 = -10

///|
/// Docs: <https://developer.android.com/reference/android/os/Process#WIFI_UID>
pub const Process_WIFI_UID : Int32 = 1010

///|
let m_process__elapsed_cpu_time : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Process", b"getElapsedCpuTime", b"()J", true,
)

///|
/// Returns elapsed milliseconds of the time this process has run.
/// Docs: <https://developer.android.com/reference/android/os/Process#getElapsedCpuTime()>
pub fn Process::elapsed_cpu_time() -> Int64 {
  let value = m_process__elapsed_cpu_time.invoke_static_i64_0()
  value
}

///|
let m_process__exclusive_cores : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Process", b"getExclusiveCores", b"()[I", true,
)

///|
/// On some devices, the foreground process may have one or more CPU cores exclusively reserved for it.
/// Docs: <https://developer.android.com/reference/android/os/Process#getExclusiveCores()>
pub fn Process::exclusive_cores() -> @JniRuntime.JIntArray? {
  let value = m_process__exclusive_cores.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

///|
let m_process__get_app_uid_for_sdk_sandbox_uid : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Process", b"getAppUidForSdkSandboxUid", b"(I)I", true,
)

///|
/// Returns the app uid corresponding to an sdk sandbox uid.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Process#getAppUidForSdkSandboxUid(int)>
pub fn Process::get_app_uid_for_sdk_sandbox_uid(
  uid : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_process__get_app_uid_for_sdk_sandbox_uid.borrow_args(1)
  args.set_i32(0, uid)
  let value = m_process__get_app_uid_for_sdk_sandbox_uid.invoke_static_i32(args)
  m_process__get_app_uid_for_sdk_sandbox_uid.release_args()
  value
}

///|
pub fn Process::get_app_uid_for_sdk_sandbox_uid_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_process__get_gid_for_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Process", b"getGidForName", b"(Ljava/lang/String;)I", true,
)

///|
/// Returns the GID assigned to a particular user name, or -1 if there is none.
/// Docs: <https://developer.android.com/reference/android/os/Process#getGidForName(java.lang.String)>
pub fn Process::get_gid_for_name(name : String) -> Int32 {
  let args = m_process__get_gid_for_name.borrow_args(1)
  args.set_string(0, name)
  let value = m_process__get_gid_for_name.invoke_static_i32(args)
  args.drop_locals()
  m_process__get_gid_for_name.release_args()
  value
}

///|
let m_process__get_sdk_sandbox_uid_for_app_uid : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Process", b"getSdkSandboxUidForAppUid", b"(I)I", true,
)

///|
/// Returns the sdk sandbox uid corresponding to an app uid.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Process#getSdkSandboxUidForAppUid(int)>
pub fn Process::get_sdk_sandbox_uid_for_app_uid(
  uid : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_process__get_sdk_sandbox_uid_for_app_uid.borrow_args(1)
  args.set_i32(0, uid)
  let value = m_process__get_sdk_sandbox_uid_for_app_uid.invoke_static_i32(args)
  m_process__get_sdk_sandbox_uid_for_app_uid.release_args()
  value
}

///|
pub fn Process::get_sdk_sandbox_uid_for_app_uid_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_process__get_thread_priority : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Process", b"getThreadPriority", b"(I)I", true,
)

///|
/// Return the current priority of a thread, based on Linux priorities.
/// Docs: <https://developer.android.com/reference/android/os/Process#getThreadPriority(int)>
pub fn Process::get_thread_priority(tid : Int32) -> Int32 {
  let args = m_process__get_thread_priority.borrow_args(1)
  args.set_i32(0, tid)
  let value = m_process__get_thread_priority.invoke_static_i32(args)
  m_process__get_thread_priority.release_args()
  value
}

///|
let m_process__get_uid_for_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Process", b"getUidForName", b"(Ljava/lang/String;)I", true,
)

///|
/// Returns the UID assigned to a particular user name, or -1 if there is none.
/// Docs: <https://developer.android.com/reference/android/os/Process#getUidForName(java.lang.String)>
pub fn Process::get_uid_for_name(name : String) -> Int32 {
  let args = m_process__get_uid_for_name.borrow_args(1)
  args.set_string(0, name)
  let value = m_process__get_uid_for_name.invoke_static_i32(args)
  args.drop_locals()
  m_process__get_uid_for_name.release_args()
  value
}

///|
let m_process__is64bit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Process", b"is64Bit", b"()Z", true,
)

///|
/// Returns true if the current process is a 64-bit runtime.
/// Docs: <https://developer.android.com/reference/android/os/Process#is64Bit()>
pub fn Process::is64bit() -> Bool {
  let value = m_process__is64bit.invoke_static_bool_0()
  value
}

///|
let m_process__is_application_uid : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Process", b"isApplicationUid", b"(I)Z", true,
)

///|
/// Returns whether the given uid belongs to an application.
/// Docs: <https://developer.android.com/reference/android/os/Process#isApplicationUid(int)>
pub fn Process::is_application_uid(uid : Int32) -> Bool {
  let args = m_process__is_application_uid.borrow_args(1)
  args.set_i32(0, uid)
  let value = m_process__is_application_uid.invoke_static_bool(args)
  m_process__is_application_uid.release_args()
  value
}

///|
let m_process__is_isolated : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Process", b"isIsolated", b"()Z", true,
)

///|
/// Returns whether the current process is in an isolated sandbox.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Process#isIsolated()>
pub fn Process::is_isolated() -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_process__is_isolated.invoke_static_bool_0()
  value
}

///|
pub fn Process::is_isolated_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_process__is_isolated_uid : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Process", b"isIsolatedUid", b"(I)Z", true,
)

///|
/// Returns whether the process with the given `uid` is an isolated sandbox.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Process#isIsolatedUid(int)>
pub fn Process::is_isolated_uid(uid : Int32) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_process__is_isolated_uid.borrow_args(1)
  args.set_i32(0, uid)
  let value = m_process__is_isolated_uid.invoke_static_bool(args)
  m_process__is_isolated_uid.release_args()
  value
}

///|
pub fn Process::is_isolated_uid_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_process__is_sdk_sandbox : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Process", b"isSdkSandbox", b"()Z", true,
)

///|
/// Returns whether the current process is a sdk sandbox process.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Process#isSdkSandbox()>
pub fn Process::is_sdk_sandbox() -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_process__is_sdk_sandbox.invoke_static_bool_0()
  value
}

///|
pub fn Process::is_sdk_sandbox_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_process__is_sdk_sandbox_uid : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Process", b"isSdkSandboxUid", b"(I)Z", true,
)

///|
/// Returns whether the provided UID belongs to an sdk sandbox process
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Process#isSdkSandboxUid(int)>
pub fn Process::is_sdk_sandbox_uid(
  uid : Int32,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_process__is_sdk_sandbox_uid.borrow_args(1)
  args.set_i32(0, uid)
  let value = m_process__is_sdk_sandbox_uid.invoke_static_bool(args)
  m_process__is_sdk_sandbox_uid.release_args()
  value
}

///|
pub fn Process::is_sdk_sandbox_uid_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_process__kill_process : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Process", b"killProcess", b"(I)V", true,
)

///|
/// Kill the process with the given PID.
/// Docs: <https://developer.android.com/reference/android/os/Process#killProcess(int)>
pub fn Process::kill_process(pid : Int32) -> Unit {
  m_process__kill_process.invoke_static_void_i32(pid)
}

///|
let m_process__my_pid : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Process", b"myPid", b"()I", true,
)

///|
/// Returns the identifier of this process, which can be used with `#killProcess` and `#sendSignal`.
/// Docs: <https://developer.android.com/reference/android/os/Process#myPid()>
pub fn Process::my_pid() -> Int32 {
  let value = m_process__my_pid.invoke_static_i32_0()
  value
}

///|
let m_process__my_process_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Process", b"myProcessName", b"()Ljava/lang/String;", true,
)

///|
/// Return the name of this process.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Process#myProcessName()>
pub fn Process::my_process_name() -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_process__my_process_name.invoke_static_string_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn Process::my_process_name_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_process__my_tid : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Process", b"myTid", b"()I", true,
)

///|
/// Returns the identifier of the calling thread, which be used with `#setThreadPriority(int, int)`.
/// Docs: <https://developer.android.com/reference/android/os/Process#myTid()>
pub fn Process::my_tid() -> Int32 {
  let value = m_process__my_tid.invoke_static_i32_0()
  value
}

///|
let m_process__my_uid : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Process", b"myUid", b"()I", true,
)

///|
/// Returns the identifier of this process's uid.
/// Docs: <https://developer.android.com/reference/android/os/Process#myUid()>
pub fn Process::my_uid() -> Int32 {
  let value = m_process__my_uid.invoke_static_i32_0()
  value
}

///|
let m_process__my_user_handle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Process", b"myUserHandle", b"()Landroid/os/UserHandle;", true,
)

///|
/// Returns this process's user handle.
/// Docs: <https://developer.android.com/reference/android/os/Process#myUserHandle()>
pub fn Process::my_user_handle() -> UserHandle? {
  let value = m_process__my_user_handle.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(UserHandle::from_jobject(obj))
  }
}

///|
let m_process__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Process", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/Process#Process()>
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
let m_process__send_signal : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Process", b"sendSignal", b"(II)V", true,
)

///|
/// Send a signal to the given process.
/// Docs: <https://developer.android.com/reference/android/os/Process#sendSignal(int,%20int)>
pub fn Process::send_signal(pid : Int32, signal : Int32) -> Unit {
  let args = m_process__send_signal.borrow_args(2)
  args.set_i32(0, pid)
  args.set_i32(1, signal)
  m_process__send_signal.invoke_static_void(args)
  m_process__send_signal.release_args()
}

///|
let m_process__set_thread_priority : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Process", b"setThreadPriority", b"(I)V", true,
)

///|
/// Set the priority of the calling thread, based on Linux priorities.
/// Docs: <https://developer.android.com/reference/android/os/Process#setThreadPriority(int)>
pub fn Process::set_thread_priority(priority : Int32) -> Unit {
  m_process__set_thread_priority.invoke_static_void_i32(priority)
}

///|
let m_process__set_thread_priority_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Process", b"setThreadPriority", b"(II)V", true,
)

///|
/// Set the priority of a thread, based on Linux priorities.
/// Docs: <https://developer.android.com/reference/android/os/Process#setThreadPriority(int,%20int)>
pub fn Process::set_thread_priority_int(tid : Int32, priority : Int32) -> Unit {
  let args = m_process__set_thread_priority_int.borrow_args(2)
  args.set_i32(0, tid)
  args.set_i32(1, priority)
  m_process__set_thread_priority_int.invoke_static_void(args)
  m_process__set_thread_priority_int.release_args()
}

///|
let m_process__start_elapsed_realtime : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Process", b"getStartElapsedRealtime", b"()J", true,
)

///|
/// Return the `SystemClock#elapsedRealtime()` at which this process was started, but before any of the application code was executed.
/// Docs: <https://developer.android.com/reference/android/os/Process#getStartElapsedRealtime()>
pub fn Process::start_elapsed_realtime() -> Int64 {
  let value = m_process__start_elapsed_realtime.invoke_static_i64_0()
  value
}

///|
let m_process__start_requested_elapsed_realtime : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Process", b"getStartRequestedElapsedRealtime", b"()J", true,
)

///|
/// Return the `SystemClock#elapsedRealtime()` at which the system was about to start this process.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Process#getStartRequestedElapsedRealtime()>
pub fn Process::start_requested_elapsed_realtime() -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_process__start_requested_elapsed_realtime.invoke_static_i64_0()
  value
}

///|
pub fn Process::start_requested_elapsed_realtime_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_process__start_requested_uptime_millis : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Process", b"getStartRequestedUptimeMillis", b"()J", true,
)

///|
/// Return the `SystemClock#uptimeMillis()` at which the system was about to start this process.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Process#getStartRequestedUptimeMillis()>
pub fn Process::start_requested_uptime_millis() -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_process__start_requested_uptime_millis.invoke_static_i64_0()
  value
}

///|
pub fn Process::start_requested_uptime_millis_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_process__start_uptime_millis : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Process", b"getStartUptimeMillis", b"()J", true,
)

///|
/// Return the `SystemClock#uptimeMillis()` at which this process was started, but before any of the application code was executed.
/// Docs: <https://developer.android.com/reference/android/os/Process#getStartUptimeMillis()>
pub fn Process::start_uptime_millis() -> Int64 {
  let value = m_process__start_uptime_millis.invoke_static_i64_0()
  value
}

///|
let m_process__supports_processes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Process", b"supportsProcesses", b"()Z", true,
)

///|
/// Determine whether the current environment supports multiple processes.
/// Docs: <https://developer.android.com/reference/android/os/Process#supportsProcesses()>
pub fn Process::supports_processes() -> Bool {
  let value = m_process__supports_processes.invoke_static_bool_0()
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] Process::cast(obj : T) -> Process? {
  @JniRuntime.cast(obj.as_jobject())
}
