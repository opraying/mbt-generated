///|
/// Provides various debugging methods for Android applications, including tracing and allocation counts.
/// Docs: <https://developer.android.com/reference/android/os/Debug>
/// java: android.os.Debug
pub struct Debug(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Debug with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Debug with fn from_jobject(obj) {
  Debug(obj)
}

///|
pub impl @JniRuntime.JavaObject for Debug with fn static_class_name() {
  Some(b"android/os/Debug")
}

///|
pub impl Eq for Debug with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Debug with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Debug with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Debug with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Debug with Eq::{equal, not_equal}

///|
pub extend Debug with Hash::{hash_combine, hash}

///|
pub extend Debug with Show::{output, to_string}

///|
pub impl @debug.Debug for Debug with fn to_repr(self) {
  @debug.Repr::opaque_("Debug", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Debug with @debug.Debug::{to_repr}

///|
pub(open) trait IsDebug {
  fn as_debug(Self) -> Debug
}

///|
pub impl IsDebug for Debug with fn as_debug(self) {
  self
}

///|
pub extend Debug with IsDebug::{as_debug}

///|
pub impl @JavaLang.IsObject for Debug with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Debug with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/os/Debug#SHOW_CLASSLOADER>
pub const Debug_SHOW_CLASSLOADER : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/os/Debug#SHOW_FULL_DETAIL>
pub const Debug_SHOW_FULL_DETAIL : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/os/Debug#SHOW_INITIALIZED>
pub const Debug_SHOW_INITIALIZED : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/os/Debug#TRACE_COUNT_ALLOCS>
pub const Debug_TRACE_COUNT_ALLOCS : Int32 = 1

///|
let m_debug__attach_jvmti_agent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Debug", b"attachJvmtiAgent", b"(Ljava/lang/String;Ljava/lang/String;Ljava/lang/ClassLoader;)V",
  true,
)

///|
/// Attach a library as a jvmti agent to the current runtime, with the given classloader determining the library search path.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Debug#attachJvmtiAgent(java.lang.String,%20java.lang.String,%20java.lang.ClassLoader)>
pub fn[T : @JavaLang.IsClassLoader] Debug::attach_jvmti_agent(
  library : String,
  options : String?,
  class_loader : T?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_debug__attach_jvmti_agent.borrow_args(3)
  args.set_string(0, library)
  args.set_string_opt(1, options)
  let held2 = match class_loader {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_class_loader().as_jobject()
  }
  args.set_obj(2, held2)
  m_debug__attach_jvmti_agent.invoke_static_void(args)
  args.drop_locals()
  m_debug__attach_jvmti_agent.release_args()
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
}

///|
pub fn Debug::attach_jvmti_agent_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_debug__binder_death_object_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Debug", b"getBinderDeathObjectCount", b"()I", true,
)

///|
/// Returns the number of death notification links to Binder objects that exist in the current process.
/// Docs: <https://developer.android.com/reference/android/os/Debug#getBinderDeathObjectCount()>
pub fn Debug::binder_death_object_count() -> Int32 {
  let value = m_debug__binder_death_object_count.invoke_static_i32_0()
  value
}

///|
let m_debug__binder_local_object_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Debug", b"getBinderLocalObjectCount", b"()I", true,
)

///|
/// Returns the number of active local Binder objects that exist in the current process.
/// Docs: <https://developer.android.com/reference/android/os/Debug#getBinderLocalObjectCount()>
pub fn Debug::binder_local_object_count() -> Int32 {
  let value = m_debug__binder_local_object_count.invoke_static_i32_0()
  value
}

///|
let m_debug__binder_proxy_object_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Debug", b"getBinderProxyObjectCount", b"()I", true,
)

///|
/// Returns the number of references to remote proxy Binder objects that exist in the current process.
/// Docs: <https://developer.android.com/reference/android/os/Debug#getBinderProxyObjectCount()>
pub fn Debug::binder_proxy_object_count() -> Int32 {
  let value = m_debug__binder_proxy_object_count.invoke_static_i32_0()
  value
}

///|
let m_debug__binder_received_transactions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Debug", b"getBinderReceivedTransactions", b"()I", true,
)

///|
/// Returns the number of received transactions from the binder driver.
/// Docs: <https://developer.android.com/reference/android/os/Debug#getBinderReceivedTransactions()>
pub fn Debug::binder_received_transactions() -> Int32 {
  let value = m_debug__binder_received_transactions.invoke_static_i32_0()
  value
}

///|
let m_debug__binder_sent_transactions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Debug", b"getBinderSentTransactions", b"()I", true,
)

///|
/// Returns the number of sent transactions from this process.
/// Docs: <https://developer.android.com/reference/android/os/Debug#getBinderSentTransactions()>
pub fn Debug::binder_sent_transactions() -> Int32 {
  let value = m_debug__binder_sent_transactions.invoke_static_i32_0()
  value
}

///|
let m_debug__change_debug_port : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Debug", b"changeDebugPort", b"(I)V", true,
)

///|
/// Change the JDWP port.
/// Docs: <https://developer.android.com/reference/android/os/Debug#changeDebugPort(int)>
pub fn Debug::change_debug_port(port : Int32) -> Unit {
  m_debug__change_debug_port.invoke_static_void_i32(port)
}

///|
let m_debug__dump_hprof_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Debug", b"dumpHprofData", b"(Ljava/lang/String;)V", true,
)

///|
/// Dump "hprof" data to the specified file.
/// Docs: <https://developer.android.com/reference/android/os/Debug#dumpHprofData(java.lang.String)>
pub fn Debug::dump_hprof_data(
  file_name : String,
) -> Unit raise @JniRuntime.JniError {
  let args = m_debug__dump_hprof_data.borrow_args(1)
  args.set_string(0, file_name)
  m_debug__dump_hprof_data.invoke_static_void(args)
  args.drop_locals()
  m_debug__dump_hprof_data.release_args()
  @JniRuntime.check_jni()
}

///|
let m_debug__dump_service : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Debug", b"dumpService", b"(Ljava/lang/String;Ljava/io/FileDescriptor;[Ljava/lang/String;)Z",
  true,
)

///|
/// Get a debugging dump of a system service by name.
/// Docs: <https://developer.android.com/reference/android/os/Debug#dumpService(java.lang.String,%20java.io.FileDescriptor,%20java.lang.String[])>
pub fn[T : @JavaIo.IsFileDescriptor] Debug::dump_service(
  name : String,
  fd : T,
  args_ : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> Bool {
  let args = m_debug__dump_service.borrow_args(3)
  args.set_string(0, name)
  let held1 = fd.as_file_descriptor().as_jobject()
  args.set_obj(1, held1)
  let held2 = args_.as_jobject()
  args.set_obj(2, held2)
  let value = m_debug__dump_service.invoke_static_bool(args)
  args.drop_locals()
  m_debug__dump_service.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_debug__enable_emulator_trace_output : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Debug", b"enableEmulatorTraceOutput", b"()V", true,
)

///|
/// Enable "emulator traces", in which information about the current method is made available to the "emulator -trace" feature.
/// Docs: <https://developer.android.com/reference/android/os/Debug#enableEmulatorTraceOutput()>
pub fn Debug::enable_emulator_trace_output() -> Unit {
  m_debug__enable_emulator_trace_output.invoke_static_void_0()
}

///|
let m_debug__get_memory_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Debug", b"getMemoryInfo", b"(Landroid/os/Debug$MemoryInfo;)V", true,
)

///|
/// Retrieves information about this processes memory usages.
/// Docs: <https://developer.android.com/reference/android/os/Debug#getMemoryInfo(android.os.Debug.MemoryInfo)>
pub fn[T : IsDebug_MemoryInfo] Debug::get_memory_info(memory_info : T) -> Unit {
  m_debug__get_memory_info.invoke_static_void_obj(
    memory_info.as_debug_memory_info().as_jobject(),
  )
}

///|
let m_debug__get_runtime_stat : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Debug", b"getRuntimeStat", b"(Ljava/lang/String;)Ljava/lang/String;",
  true,
)

///|
/// Returns the value of a particular runtime statistic or `null` if no such runtime statistic exists.
/// Docs: <https://developer.android.com/reference/android/os/Debug#getRuntimeStat(java.lang.String)>
pub fn Debug::get_runtime_stat(stat_name : String) -> String? {
  let args = m_debug__get_runtime_stat.borrow_args(1)
  args.set_string(0, stat_name)
  let value = m_debug__get_runtime_stat.invoke_static_string(args)
  args.drop_locals()
  m_debug__get_runtime_stat.release_args()
  value
}

///|
let m_debug__global_alloc_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Debug", b"getGlobalAllocCount", b"()I", true,
)

///|
/// Returns the global count of objects allocated by the runtime between a `#startAllocCounting() start` and `#stopAllocCounting() stop`.
/// Docs: <https://developer.android.com/reference/android/os/Debug#getGlobalAllocCount()>
pub fn Debug::global_alloc_count() -> Int32 {
  let value = m_debug__global_alloc_count.invoke_static_i32_0()
  value
}

///|
let m_debug__global_alloc_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Debug", b"getGlobalAllocSize", b"()I", true,
)

///|
/// Returns the global size, in bytes, of objects allocated by the runtime between a `#startAllocCounting() start` and `#stopAllocCounting() stop`.
/// Docs: <https://developer.android.com/reference/android/os/Debug#getGlobalAllocSize()>
pub fn Debug::global_alloc_size() -> Int32 {
  let value = m_debug__global_alloc_size.invoke_static_i32_0()
  value
}

///|
let m_debug__global_class_init_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Debug", b"getGlobalClassInitCount", b"()I", true,
)

///|
/// Returns the number of classes successfully initialized (ie those that executed without throwing an exception) between a `#startAllocCounting() start` and `#stopAllocCounting() stop`.
/// Docs: <https://developer.android.com/reference/android/os/Debug#getGlobalClassInitCount()>
pub fn Debug::global_class_init_count() -> Int32 {
  let value = m_debug__global_class_init_count.invoke_static_i32_0()
  value
}

///|
let m_debug__global_class_init_time : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Debug", b"getGlobalClassInitTime", b"()I", true,
)

///|
/// Returns the time spent successfully initializing classes between a `#startAllocCounting() start` and `#stopAllocCounting() stop`.
/// Docs: <https://developer.android.com/reference/android/os/Debug#getGlobalClassInitTime()>
pub fn Debug::global_class_init_time() -> Int32 {
  let value = m_debug__global_class_init_time.invoke_static_i32_0()
  value
}

///|
let m_debug__global_external_alloc_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Debug", b"getGlobalExternalAllocCount", b"()I", true,
)

///|
/// This method exists for compatibility and always returns 0.
/// Docs: <https://developer.android.com/reference/android/os/Debug#getGlobalExternalAllocCount()>
pub fn Debug::global_external_alloc_count() -> Int32 {
  let value = m_debug__global_external_alloc_count.invoke_static_i32_0()
  value
}

///|
let m_debug__global_external_alloc_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Debug", b"getGlobalExternalAllocSize", b"()I", true,
)

///|
/// This method exists for compatibility and always returns 0.
/// Docs: <https://developer.android.com/reference/android/os/Debug#getGlobalExternalAllocSize()>
pub fn Debug::global_external_alloc_size() -> Int32 {
  let value = m_debug__global_external_alloc_size.invoke_static_i32_0()
  value
}

///|
let m_debug__global_external_freed_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Debug", b"getGlobalExternalFreedCount", b"()I", true,
)

///|
/// This method exists for compatibility and always returns 0.
/// Docs: <https://developer.android.com/reference/android/os/Debug#getGlobalExternalFreedCount()>
pub fn Debug::global_external_freed_count() -> Int32 {
  let value = m_debug__global_external_freed_count.invoke_static_i32_0()
  value
}

///|
let m_debug__global_external_freed_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Debug", b"getGlobalExternalFreedSize", b"()I", true,
)

///|
/// This method exists for compatibility and has no effect.
/// Docs: <https://developer.android.com/reference/android/os/Debug#getGlobalExternalFreedSize()>
pub fn Debug::global_external_freed_size() -> Int32 {
  let value = m_debug__global_external_freed_size.invoke_static_i32_0()
  value
}

///|
let m_debug__global_freed_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Debug", b"getGlobalFreedCount", b"()I", true,
)

///|
/// Returns the global count of objects freed by the runtime between a `#startAllocCounting() start` and `#stopAllocCounting() stop`.
/// Docs: <https://developer.android.com/reference/android/os/Debug#getGlobalFreedCount()>
pub fn Debug::global_freed_count() -> Int32 {
  let value = m_debug__global_freed_count.invoke_static_i32_0()
  value
}

///|
let m_debug__global_freed_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Debug", b"getGlobalFreedSize", b"()I", true,
)

///|
/// Returns the global size, in bytes, of objects freed by the runtime between a `#startAllocCounting() start` and `#stopAllocCounting() stop`.
/// Docs: <https://developer.android.com/reference/android/os/Debug#getGlobalFreedSize()>
pub fn Debug::global_freed_size() -> Int32 {
  let value = m_debug__global_freed_size.invoke_static_i32_0()
  value
}

///|
let m_debug__global_gc_invocation_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Debug", b"getGlobalGcInvocationCount", b"()I", true,
)

///|
/// Returns the number of non-concurrent GC invocations between a `#startAllocCounting() start` and `#stopAllocCounting() stop`.
/// Docs: <https://developer.android.com/reference/android/os/Debug#getGlobalGcInvocationCount()>
pub fn Debug::global_gc_invocation_count() -> Int32 {
  let value = m_debug__global_gc_invocation_count.invoke_static_i32_0()
  value
}

///|
let m_debug__is_debugger_connected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Debug", b"isDebuggerConnected", b"()Z", true,
)

///|
/// Determine if a debugger is currently attached.
/// Docs: <https://developer.android.com/reference/android/os/Debug#isDebuggerConnected()>
pub fn Debug::is_debugger_connected() -> Bool {
  let value = m_debug__is_debugger_connected.invoke_static_bool_0()
  value
}

///|
let m_debug__loaded_class_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Debug", b"getLoadedClassCount", b"()I", true,
)

///|
/// Get the number of loaded classes.
/// Docs: <https://developer.android.com/reference/android/os/Debug#getLoadedClassCount()>
pub fn Debug::loaded_class_count() -> Int32 {
  let value = m_debug__loaded_class_count.invoke_static_i32_0()
  value
}

///|
let m_debug__native_heap_allocated_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Debug", b"getNativeHeapAllocatedSize", b"()J", true,
)

///|
/// Returns the amount of allocated memory in the native heap.
/// Docs: <https://developer.android.com/reference/android/os/Debug#getNativeHeapAllocatedSize()>
pub fn Debug::native_heap_allocated_size() -> Int64 {
  let value = m_debug__native_heap_allocated_size.invoke_static_i64_0()
  value
}

///|
let m_debug__native_heap_free_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Debug", b"getNativeHeapFreeSize", b"()J", true,
)

///|
/// Returns the amount of free memory in the native heap.
/// Docs: <https://developer.android.com/reference/android/os/Debug#getNativeHeapFreeSize()>
pub fn Debug::native_heap_free_size() -> Int64 {
  let value = m_debug__native_heap_free_size.invoke_static_i64_0()
  value
}

///|
let m_debug__native_heap_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Debug", b"getNativeHeapSize", b"()J", true,
)

///|
/// Returns the size of the native heap.
/// Docs: <https://developer.android.com/reference/android/os/Debug#getNativeHeapSize()>
pub fn Debug::native_heap_size() -> Int64 {
  let value = m_debug__native_heap_size.invoke_static_i64_0()
  value
}

///|
let m_debug__print_loaded_classes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Debug", b"printLoadedClasses", b"(I)V", true,
)

///|
/// Dump a list of all currently loaded class to the log file.
/// Docs: <https://developer.android.com/reference/android/os/Debug#printLoadedClasses(int)>
pub fn Debug::print_loaded_classes(flags : Int32) -> Unit {
  m_debug__print_loaded_classes.invoke_static_void_i32(flags)
}

///|
let m_debug__pss : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Debug", b"getPss", b"()J", true,
)

///|
/// Retrieves the PSS memory used by the process as given by the smaps.
/// Docs: <https://developer.android.com/reference/android/os/Debug#getPss()>
pub fn Debug::pss() -> Int64 {
  let value = m_debug__pss.invoke_static_i64_0()
  value
}

///|
let m_debug__reset_all_counts : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Debug", b"resetAllCounts", b"()V", true,
)

///|
/// Clears all the global and thread-local memory allocation counters.
/// Docs: <https://developer.android.com/reference/android/os/Debug#resetAllCounts()>
pub fn Debug::reset_all_counts() -> Unit {
  m_debug__reset_all_counts.invoke_static_void_0()
}

///|
let m_debug__reset_global_alloc_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Debug", b"resetGlobalAllocCount", b"()V", true,
)

///|
/// Clears the global count of objects allocated.
/// Docs: <https://developer.android.com/reference/android/os/Debug#resetGlobalAllocCount()>
pub fn Debug::reset_global_alloc_count() -> Unit {
  m_debug__reset_global_alloc_count.invoke_static_void_0()
}

///|
let m_debug__reset_global_alloc_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Debug", b"resetGlobalAllocSize", b"()V", true,
)

///|
/// Clears the global size of objects allocated.
/// Docs: <https://developer.android.com/reference/android/os/Debug#resetGlobalAllocSize()>
pub fn Debug::reset_global_alloc_size() -> Unit {
  m_debug__reset_global_alloc_size.invoke_static_void_0()
}

///|
let m_debug__reset_global_class_init_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Debug", b"resetGlobalClassInitCount", b"()V", true,
)

///|
/// Clears the count of classes initialized.
/// Docs: <https://developer.android.com/reference/android/os/Debug#resetGlobalClassInitCount()>
pub fn Debug::reset_global_class_init_count() -> Unit {
  m_debug__reset_global_class_init_count.invoke_static_void_0()
}

///|
let m_debug__reset_global_class_init_time : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Debug", b"resetGlobalClassInitTime", b"()V", true,
)

///|
/// Clears the count of time spent initializing classes.
/// Docs: <https://developer.android.com/reference/android/os/Debug#resetGlobalClassInitTime()>
pub fn Debug::reset_global_class_init_time() -> Unit {
  m_debug__reset_global_class_init_time.invoke_static_void_0()
}

///|
let m_debug__reset_global_external_alloc_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Debug", b"resetGlobalExternalAllocCount", b"()V", true,
)

///|
/// This method exists for compatibility and has no effect.
/// Docs: <https://developer.android.com/reference/android/os/Debug#resetGlobalExternalAllocCount()>
pub fn Debug::reset_global_external_alloc_count() -> Unit {
  m_debug__reset_global_external_alloc_count.invoke_static_void_0()
}

///|
let m_debug__reset_global_external_alloc_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Debug", b"resetGlobalExternalAllocSize", b"()V", true,
)

///|
/// This method exists for compatibility and has no effect.
/// Docs: <https://developer.android.com/reference/android/os/Debug#resetGlobalExternalAllocSize()>
pub fn Debug::reset_global_external_alloc_size() -> Unit {
  m_debug__reset_global_external_alloc_size.invoke_static_void_0()
}

///|
let m_debug__reset_global_external_freed_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Debug", b"resetGlobalExternalFreedCount", b"()V", true,
)

///|
/// This method exists for compatibility and has no effect.
/// Docs: <https://developer.android.com/reference/android/os/Debug#resetGlobalExternalFreedCount()>
pub fn Debug::reset_global_external_freed_count() -> Unit {
  m_debug__reset_global_external_freed_count.invoke_static_void_0()
}

///|
let m_debug__reset_global_external_freed_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Debug", b"resetGlobalExternalFreedSize", b"()V", true,
)

///|
/// This method exists for compatibility and has no effect.
/// Docs: <https://developer.android.com/reference/android/os/Debug#resetGlobalExternalFreedSize()>
pub fn Debug::reset_global_external_freed_size() -> Unit {
  m_debug__reset_global_external_freed_size.invoke_static_void_0()
}

///|
let m_debug__reset_global_freed_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Debug", b"resetGlobalFreedCount", b"()V", true,
)

///|
/// Clears the global count of objects freed.
/// Docs: <https://developer.android.com/reference/android/os/Debug#resetGlobalFreedCount()>
pub fn Debug::reset_global_freed_count() -> Unit {
  m_debug__reset_global_freed_count.invoke_static_void_0()
}

///|
let m_debug__reset_global_freed_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Debug", b"resetGlobalFreedSize", b"()V", true,
)

///|
/// Clears the global size of objects freed.
/// Docs: <https://developer.android.com/reference/android/os/Debug#resetGlobalFreedSize()>
pub fn Debug::reset_global_freed_size() -> Unit {
  m_debug__reset_global_freed_size.invoke_static_void_0()
}

///|
let m_debug__reset_global_gc_invocation_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Debug", b"resetGlobalGcInvocationCount", b"()V", true,
)

///|
/// Clears the count of non-concurrent GC invocations.
/// Docs: <https://developer.android.com/reference/android/os/Debug#resetGlobalGcInvocationCount()>
pub fn Debug::reset_global_gc_invocation_count() -> Unit {
  m_debug__reset_global_gc_invocation_count.invoke_static_void_0()
}

///|
let m_debug__reset_thread_alloc_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Debug", b"resetThreadAllocCount", b"()V", true,
)

///|
/// Clears the thread-local count of objects allocated.
/// Docs: <https://developer.android.com/reference/android/os/Debug#resetThreadAllocCount()>
pub fn Debug::reset_thread_alloc_count() -> Unit {
  m_debug__reset_thread_alloc_count.invoke_static_void_0()
}

///|
let m_debug__reset_thread_alloc_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Debug", b"resetThreadAllocSize", b"()V", true,
)

///|
/// Clears the thread-local count of objects allocated.
/// Docs: <https://developer.android.com/reference/android/os/Debug#resetThreadAllocSize()>
pub fn Debug::reset_thread_alloc_size() -> Unit {
  m_debug__reset_thread_alloc_size.invoke_static_void_0()
}

///|
let m_debug__reset_thread_external_alloc_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Debug", b"resetThreadExternalAllocCount", b"()V", true,
)

///|
/// This method exists for compatibility and has no effect.
/// Docs: <https://developer.android.com/reference/android/os/Debug#resetThreadExternalAllocCount()>
pub fn Debug::reset_thread_external_alloc_count() -> Unit {
  m_debug__reset_thread_external_alloc_count.invoke_static_void_0()
}

///|
let m_debug__reset_thread_external_alloc_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Debug", b"resetThreadExternalAllocSize", b"()V", true,
)

///|
/// This method exists for compatibility and has no effect.
/// Docs: <https://developer.android.com/reference/android/os/Debug#resetThreadExternalAllocSize()>
pub fn Debug::reset_thread_external_alloc_size() -> Unit {
  m_debug__reset_thread_external_alloc_size.invoke_static_void_0()
}

///|
let m_debug__reset_thread_gc_invocation_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Debug", b"resetThreadGcInvocationCount", b"()V", true,
)

///|
/// Clears the thread-local count of non-concurrent GC invocations.
/// Docs: <https://developer.android.com/reference/android/os/Debug#resetThreadGcInvocationCount()>
pub fn Debug::reset_thread_gc_invocation_count() -> Unit {
  m_debug__reset_thread_gc_invocation_count.invoke_static_void_0()
}

///|
let m_debug__rss : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Debug", b"getRss", b"()J", true,
)

///|
/// Retrieves the RSS memory used by the process as given by the status file.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Debug#getRss()>
pub fn Debug::rss() -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_debug__rss.invoke_static_i64_0()
  value
}

///|
pub fn Debug::rss_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_debug__runtime_stats : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Debug", b"getRuntimeStats", b"()Ljava/util/Map;", true,
)

///|
/// Returns a map of the names/values of the runtime statistics that `#getRuntimeStat(String)` supports.
/// signature: ()Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/android/os/Debug#getRuntimeStats()>
pub fn Debug::runtime_stats() -> @JavaUtil.Map[
  @JavaLang.JString,
  @JavaLang.JString,
]? {
  let value = m_debug__runtime_stats.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Map::from_jobject(obj))
  }
}

///|
let m_debug__set_allocation_limit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Debug", b"setAllocationLimit", b"(I)I", true,
)

///|
/// Establish an object allocation limit in the current thread.
/// Docs: <https://developer.android.com/reference/android/os/Debug#setAllocationLimit(int)>
pub fn Debug::set_allocation_limit(limit : Int32) -> Int32 {
  let args = m_debug__set_allocation_limit.borrow_args(1)
  args.set_i32(0, limit)
  let value = m_debug__set_allocation_limit.invoke_static_i32(args)
  m_debug__set_allocation_limit.release_args()
  value
}

///|
let m_debug__set_global_allocation_limit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Debug", b"setGlobalAllocationLimit", b"(I)I", true,
)

///|
/// Establish a global object allocation limit.
/// Docs: <https://developer.android.com/reference/android/os/Debug#setGlobalAllocationLimit(int)>
pub fn Debug::set_global_allocation_limit(limit : Int32) -> Int32 {
  let args = m_debug__set_global_allocation_limit.borrow_args(1)
  args.set_i32(0, limit)
  let value = m_debug__set_global_allocation_limit.invoke_static_i32(args)
  m_debug__set_global_allocation_limit.release_args()
  value
}

///|
let m_debug__start_alloc_counting : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Debug", b"startAllocCounting", b"()V", true,
)

///|
/// Start counting the number and aggregate size of memory allocations.
/// Docs: <https://developer.android.com/reference/android/os/Debug#startAllocCounting()>
pub fn Debug::start_alloc_counting() -> Unit {
  m_debug__start_alloc_counting.invoke_static_void_0()
}

///|
let m_debug__start_method_tracing : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Debug", b"startMethodTracing", b"()V", true,
)

///|
/// Start method tracing with default log name and buffer size.
/// Docs: <https://developer.android.com/reference/android/os/Debug#startMethodTracing()>
pub fn Debug::start_method_tracing() -> Unit {
  m_debug__start_method_tracing.invoke_static_void_0()
}

///|
let m_debug__start_method_tracing_sampling : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Debug", b"startMethodTracingSampling", b"(Ljava/lang/String;II)V",
  true,
)

///|
/// Start sampling-based method tracing, specifying the trace log file name, the buffer size, and the sampling interval.
/// Docs: <https://developer.android.com/reference/android/os/Debug#startMethodTracingSampling(java.lang.String,%20int,%20int)>
pub fn Debug::start_method_tracing_sampling(
  trace_path : String,
  buffer_size : Int32,
  interval_us : Int32,
) -> Unit {
  let args = m_debug__start_method_tracing_sampling.borrow_args(3)
  args.set_string(0, trace_path)
  args.set_i32(1, buffer_size)
  args.set_i32(2, interval_us)
  m_debug__start_method_tracing_sampling.invoke_static_void(args)
  args.drop_locals()
  m_debug__start_method_tracing_sampling.release_args()
}

///|
let m_debug__start_method_tracing_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Debug", b"startMethodTracing", b"(Ljava/lang/String;)V", true,
)

///|
/// Start method tracing, specifying the trace log file path.
/// Docs: <https://developer.android.com/reference/android/os/Debug#startMethodTracing(java.lang.String)>
pub fn Debug::start_method_tracing_string(trace_path : String) -> Unit {
  let args = m_debug__start_method_tracing_string.borrow_args(1)
  args.set_string(0, trace_path)
  m_debug__start_method_tracing_string.invoke_static_void(args)
  args.drop_locals()
  m_debug__start_method_tracing_string.release_args()
}

///|
let m_debug__start_method_tracing_string_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Debug", b"startMethodTracing", b"(Ljava/lang/String;I)V", true,
)

///|
/// Start method tracing, specifying the trace log file name and the buffer size.
/// Docs: <https://developer.android.com/reference/android/os/Debug#startMethodTracing(java.lang.String,%20int)>
pub fn Debug::start_method_tracing_string_int(
  trace_path : String,
  buffer_size : Int32,
) -> Unit {
  let args = m_debug__start_method_tracing_string_int.borrow_args(2)
  args.set_string(0, trace_path)
  args.set_i32(1, buffer_size)
  m_debug__start_method_tracing_string_int.invoke_static_void(args)
  args.drop_locals()
  m_debug__start_method_tracing_string_int.release_args()
}

///|
let m_debug__start_method_tracing_string_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Debug", b"startMethodTracing", b"(Ljava/lang/String;II)V", true,
)

///|
/// Start method tracing, specifying the trace log file name, the buffer size, and flags.
/// Docs: <https://developer.android.com/reference/android/os/Debug#startMethodTracing(java.lang.String,%20int,%20int)>
pub fn Debug::start_method_tracing_string_int_int(
  trace_path : String,
  buffer_size : Int32,
  flags : Int32,
) -> Unit {
  let args = m_debug__start_method_tracing_string_int_int.borrow_args(3)
  args.set_string(0, trace_path)
  args.set_i32(1, buffer_size)
  args.set_i32(2, flags)
  m_debug__start_method_tracing_string_int_int.invoke_static_void(args)
  args.drop_locals()
  m_debug__start_method_tracing_string_int_int.release_args()
}

///|
let m_debug__start_native_tracing : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Debug", b"startNativeTracing", b"()V", true,
)

///|
/// Enable qemu tracing.
/// Docs: <https://developer.android.com/reference/android/os/Debug#startNativeTracing()>
pub fn Debug::start_native_tracing() -> Unit {
  m_debug__start_native_tracing.invoke_static_void_0()
}

///|
let m_debug__stop_alloc_counting : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Debug", b"stopAllocCounting", b"()V", true,
)

///|
/// Stop counting the number and aggregate size of memory allocations.
/// Docs: <https://developer.android.com/reference/android/os/Debug#stopAllocCounting()>
pub fn Debug::stop_alloc_counting() -> Unit {
  m_debug__stop_alloc_counting.invoke_static_void_0()
}

///|
let m_debug__stop_method_tracing : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Debug", b"stopMethodTracing", b"()V", true,
)

///|
/// Stop method tracing.
/// Docs: <https://developer.android.com/reference/android/os/Debug#stopMethodTracing()>
pub fn Debug::stop_method_tracing() -> Unit {
  m_debug__stop_method_tracing.invoke_static_void_0()
}

///|
let m_debug__stop_native_tracing : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Debug", b"stopNativeTracing", b"()V", true,
)

///|
/// Stop qemu tracing. See `#startNativeTracing()` to start tracing.
/// Docs: <https://developer.android.com/reference/android/os/Debug#stopNativeTracing()>
pub fn Debug::stop_native_tracing() -> Unit {
  m_debug__stop_native_tracing.invoke_static_void_0()
}

///|
let m_debug__thread_alloc_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Debug", b"getThreadAllocCount", b"()I", true,
)

///|
/// Returns the thread-local count of objects allocated by the runtime between a `#startAllocCounting() start` and `#stopAllocCounting() stop`.
/// Docs: <https://developer.android.com/reference/android/os/Debug#getThreadAllocCount()>
pub fn Debug::thread_alloc_count() -> Int32 {
  let value = m_debug__thread_alloc_count.invoke_static_i32_0()
  value
}

///|
let m_debug__thread_alloc_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Debug", b"getThreadAllocSize", b"()I", true,
)

///|
/// Returns the thread-local size of objects allocated by the runtime between a `#startAllocCounting() start` and `#stopAllocCounting() stop`.
/// Docs: <https://developer.android.com/reference/android/os/Debug#getThreadAllocSize()>
pub fn Debug::thread_alloc_size() -> Int32 {
  let value = m_debug__thread_alloc_size.invoke_static_i32_0()
  value
}

///|
let m_debug__thread_cpu_time_nanos : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Debug", b"threadCpuTimeNanos", b"()J", true,
)

///|
/// Get an indication of thread CPU usage.
/// Docs: <https://developer.android.com/reference/android/os/Debug#threadCpuTimeNanos()>
pub fn Debug::thread_cpu_time_nanos() -> Int64 {
  let value = m_debug__thread_cpu_time_nanos.invoke_static_i64_0()
  value
}

///|
let m_debug__thread_external_alloc_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Debug", b"getThreadExternalAllocCount", b"()I", true,
)

///|
/// This method exists for compatibility and has no effect.
/// Docs: <https://developer.android.com/reference/android/os/Debug#getThreadExternalAllocCount()>
pub fn Debug::thread_external_alloc_count() -> Int32 {
  let value = m_debug__thread_external_alloc_count.invoke_static_i32_0()
  value
}

///|
let m_debug__thread_external_alloc_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Debug", b"getThreadExternalAllocSize", b"()I", true,
)

///|
/// This method exists for compatibility and has no effect.
/// Docs: <https://developer.android.com/reference/android/os/Debug#getThreadExternalAllocSize()>
pub fn Debug::thread_external_alloc_size() -> Int32 {
  let value = m_debug__thread_external_alloc_size.invoke_static_i32_0()
  value
}

///|
let m_debug__thread_gc_invocation_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Debug", b"getThreadGcInvocationCount", b"()I", true,
)

///|
/// Returns the number of thread-local non-concurrent GC invocations between a `#startAllocCounting() start` and `#stopAllocCounting() stop`.
/// Docs: <https://developer.android.com/reference/android/os/Debug#getThreadGcInvocationCount()>
pub fn Debug::thread_gc_invocation_count() -> Int32 {
  let value = m_debug__thread_gc_invocation_count.invoke_static_i32_0()
  value
}

///|
let m_debug__wait_for_debugger : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Debug", b"waitForDebugger", b"()V", true,
)

///|
/// Wait until a debugger attaches.
/// Docs: <https://developer.android.com/reference/android/os/Debug#waitForDebugger()>
pub fn Debug::wait_for_debugger() -> Unit {
  m_debug__wait_for_debugger.invoke_static_void_0()
}

///|
let m_debug__waiting_for_debugger : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Debug", b"waitingForDebugger", b"()Z", true,
)

///|
/// Returns "true" if one or more threads is waiting for a debugger to attach.
/// Docs: <https://developer.android.com/reference/android/os/Debug#waitingForDebugger()>
pub fn Debug::waiting_for_debugger() -> Bool {
  let value = m_debug__waiting_for_debugger.invoke_static_bool_0()
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] Debug::cast(obj : T) -> Debug? {
  @JniRuntime.cast(obj.as_jobject())
}
