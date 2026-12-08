///|
/// API for apps to request and listen for app specific profiling.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/ProfilingManager>
/// java: android.os.ProfilingManager
pub struct ProfilingManager(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ProfilingManager with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ProfilingManager with fn from_jobject(obj) {
  ProfilingManager(obj)
}

///|
pub impl @JniRuntime.JavaObject for ProfilingManager with fn static_class_name() {
  Some(b"android/os/ProfilingManager")
}

///|
pub impl Eq for ProfilingManager with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ProfilingManager with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ProfilingManager with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ProfilingManager with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ProfilingManager with Eq::{equal, not_equal}

///|
pub extend ProfilingManager with Hash::{hash_combine, hash}

///|
pub extend ProfilingManager with Show::{output, to_string}

///|
pub impl @debug.Debug for ProfilingManager with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ProfilingManager",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ProfilingManager with @debug.Debug::{to_repr}

///|
pub(open) trait IsProfilingManager {
  fn as_profiling_manager(Self) -> ProfilingManager
}

///|
pub impl IsProfilingManager for ProfilingManager with fn as_profiling_manager(
  self,
) {
  self
}

///|
pub extend ProfilingManager with IsProfilingManager::{as_profiling_manager}

///|
pub impl @JavaLang.IsObject for ProfilingManager with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ProfilingManager with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/os/ProfilingManager#PROFILING_TYPE_HEAP_PROFILE>
pub const ProfilingManager_PROFILING_TYPE_HEAP_PROFILE : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/os/ProfilingManager#PROFILING_TYPE_JAVA_HEAP_DUMP>
pub const ProfilingManager_PROFILING_TYPE_JAVA_HEAP_DUMP : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/os/ProfilingManager#PROFILING_TYPE_STACK_SAMPLING>
pub const ProfilingManager_PROFILING_TYPE_STACK_SAMPLING : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/os/ProfilingManager#PROFILING_TYPE_SYSTEM_TRACE>
pub const ProfilingManager_PROFILING_TYPE_SYSTEM_TRACE : Int32 = 4

///|
let m_profiling_manager__register_for_all_profiling_results : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/ProfilingManager", b"registerForAllProfilingResults", b"(Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V",
  false,
)

///|
/// Register a listener to be called for all profiling results for this uid.
/// signature: (Ljava/util/concurrent/Executor;Ljava/util/function/Consumer<Landroid/os/ProfilingResult;>;)V
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/ProfilingManager#registerForAllProfilingResults(java.util.concurrent.Executor,%20java.util.function.Consumer)>
pub fn[T0 : @JavaUtilConcurrent.IsExecutor, T1 : @JavaUtilFunction.IsConsumer] ProfilingManager::register_for_all_profiling_results(
  self : ProfilingManager,
  executor : T0,
  listener : T1,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_profiling_manager__register_for_all_profiling_results.invoke_void_obj_obj(
    self.0,
    executor.as_executor().as_jobject(),
    listener.as_consumer().as_jobject(),
  )
}

///|
pub fn ProfilingManager::register_for_all_profiling_results_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_profiling_manager__request_profiling : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/ProfilingManager", b"requestProfiling", b"(ILandroid/os/Bundle;Ljava/lang/String;Landroid/os/CancellationSignal;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V",
  false,
)

///|
/// Request system profiling.
/// signature: (ILandroid/os/Bundle;Ljava/lang/String;Landroid/os/CancellationSignal;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer<Landroid/os/ProfilingResult;>;)V
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/ProfilingManager#requestProfiling(int,%20android.os.Bundle,%20java.lang.String,%20android.os.CancellationSignal,%20java.util.concurrent.Executor,%20java.util.function.Consumer)>
pub fn[
  T1 : IsBundle,
  T3 : IsCancellationSignal,
  T4 : @JavaUtilConcurrent.IsExecutor,
  T5 : @JavaUtilFunction.IsConsumer,
] ProfilingManager::request_profiling(
  self : ProfilingManager,
  profiling_type : Int32,
  parameters : T1?,
  tag : String?,
  cancellation_signal : T3?,
  executor : T4?,
  listener : T5?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_profiling_manager__request_profiling.borrow_args(6)
  args.set_i32(0, profiling_type)
  let held1 = match parameters {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(1, held1)
  args.set_string_opt(2, tag)
  let held3 = match cancellation_signal {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_cancellation_signal().as_jobject()
  }
  args.set_obj(3, held3)
  let held4 = match executor {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_executor().as_jobject()
  }
  args.set_obj(4, held4)
  let held5 = match listener {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_consumer().as_jobject()
  }
  args.set_obj(5, held5)
  m_profiling_manager__request_profiling.invoke_void(self.0, args)
  args.drop_locals()
  m_profiling_manager__request_profiling.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
}

///|
pub fn ProfilingManager::request_profiling_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_profiling_manager__unregister_for_all_profiling_results : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/ProfilingManager", b"unregisterForAllProfilingResults", b"(Ljava/util/function/Consumer;)V",
  false,
)

///|
/// Unregister a listener that was to be called for all profiling results.
/// signature: (Ljava/util/function/Consumer<Landroid/os/ProfilingResult;>;)V
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/ProfilingManager#unregisterForAllProfilingResults(java.util.function.Consumer)>
pub fn[T : @JavaUtilFunction.IsConsumer] ProfilingManager::unregister_for_all_profiling_results(
  self : ProfilingManager,
  listener : T?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let held0 = match listener {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_consumer().as_jobject()
  }
  m_profiling_manager__unregister_for_all_profiling_results.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
pub fn ProfilingManager::unregister_for_all_profiling_results_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
pub fn[T : @JniRuntime.JavaObject] ProfilingManager::cast(
  obj : T,
) -> ProfilingManager? {
  @JniRuntime.cast(obj.as_jobject())
}
