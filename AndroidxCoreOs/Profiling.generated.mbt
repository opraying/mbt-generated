///|
/// Docs: <https://developer.android.com/reference/androidx/core/os/Profiling>
/// java: androidx.core.os.Profiling
pub struct Profiling(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Profiling with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Profiling with fn from_jobject(obj) {
  Profiling(obj)
}

///|
pub impl @JniRuntime.JavaObject for Profiling with fn static_class_name() {
  Some(b"androidx/core/os/Profiling")
}

///|
pub impl Eq for Profiling with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Profiling with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Profiling with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Profiling with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Profiling with Eq::{equal, not_equal}

///|
pub extend Profiling with Hash::{hash_combine, hash}

///|
pub extend Profiling with Show::{output, to_string}

///|
pub impl @debug.Debug for Profiling with fn to_repr(self) {
  @debug.Repr::opaque_("Profiling", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Profiling with @debug.Debug::{to_repr}

///|
pub(open) trait IsProfiling {
  fn as_profiling(Self) -> Profiling
}

///|
pub impl IsProfiling for Profiling with fn as_profiling(self) {
  self
}

///|
pub extend Profiling with IsProfiling::{as_profiling}

///|
pub impl @JavaLang.IsObject for Profiling with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Profiling with @JavaLang.IsObject::{as_object}

///|
let m_profiling__register_for_all_profiling_results : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/Profiling", b"registerForAllProfilingResults", b"(Landroid/content/Context;)Lkotlinx/coroutines/flow/Flow;",
  true,
)

///|
/// signature: (Landroid/content/Context;)Lkotlinx/coroutines/flow/Flow<Landroid/os/ProfilingResult;>;
/// Docs: <https://developer.android.com/reference/androidx/core/os/Profiling#registerForAllProfilingResults(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] Profiling::register_for_all_profiling_results(
  context : T,
) -> @KotlinxCoroutinesFlow.Flow[@AndroidOs.ProfilingResult] {
  let value = m_profiling__register_for_all_profiling_results.invoke_static_obj_obj(
    context.as_context().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @KotlinxCoroutinesFlow.Flow::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @KotlinxCoroutinesFlow.Flow::from_jobject(obj)
  }
}

///|
let m_profiling__register_for_all_profiling_results_executor_consumer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/Profiling", b"registerForAllProfilingResults", b"(Landroid/content/Context;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V",
  true,
)

///|
/// signature: (Landroid/content/Context;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer<Landroid/os/ProfilingResult;>;)V
/// Docs: <https://developer.android.com/reference/androidx/core/os/Profiling#registerForAllProfilingResults(android.content.Context,%20java.util.concurrent.Executor,%20java.util.function.Consumer)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T1 : @JavaUtilConcurrent.IsExecutor,
  T2 : @JavaUtilFunction.IsConsumer,
] Profiling::register_for_all_profiling_results_executor_consumer(
  context : T0,
  executor : T1,
  listener : T2,
) -> Unit {
  let args = m_profiling__register_for_all_profiling_results_executor_consumer.borrow_args(
    3,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = executor.as_executor().as_jobject()
  args.set_obj(1, held1)
  let held2 = listener.as_consumer().as_jobject()
  args.set_obj(2, held2)
  m_profiling__register_for_all_profiling_results_executor_consumer.invoke_static_void(
    args,
  )
  m_profiling__register_for_all_profiling_results_executor_consumer.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_profiling__request_profiling : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/Profiling", b"requestProfiling", b"(Landroid/content/Context;Landroidx/core/os/ProfilingRequest;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V",
  true,
)

///|
/// signature: (Landroid/content/Context;Landroidx/core/os/ProfilingRequest;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer<Landroid/os/ProfilingResult;>;)V
/// Docs: <https://developer.android.com/reference/androidx/core/os/Profiling#requestProfiling(android.content.Context,%20androidx.core.os.ProfilingRequest,%20java.util.concurrent.Executor,%20java.util.function.Consumer)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T1 : IsProfilingRequest,
  T2 : @JavaUtilConcurrent.IsExecutor,
  T3 : @JavaUtilFunction.IsConsumer,
] Profiling::request_profiling(
  context : T0,
  profiling_request : T1,
  executor : T2?,
  listener : T3?,
) -> Unit {
  let args = m_profiling__request_profiling.borrow_args(4)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = profiling_request.as_profiling_request().as_jobject()
  args.set_obj(1, held1)
  let held2 = match executor {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_executor().as_jobject()
  }
  args.set_obj(2, held2)
  let held3 = match listener {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_consumer().as_jobject()
  }
  args.set_obj(3, held3)
  m_profiling__request_profiling.invoke_static_void(args)
  m_profiling__request_profiling.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
}

///|
let m_profiling__unregister_for_all_profiling_results : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/Profiling", b"unregisterForAllProfilingResults", b"(Landroid/content/Context;Ljava/util/function/Consumer;)V",
  true,
)

///|
/// signature: (Landroid/content/Context;Ljava/util/function/Consumer<Landroid/os/ProfilingResult;>;)V
/// Docs: <https://developer.android.com/reference/androidx/core/os/Profiling#unregisterForAllProfilingResults(android.content.Context,%20java.util.function.Consumer)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @JavaUtilFunction.IsConsumer] Profiling::unregister_for_all_profiling_results(
  context : T0,
  listener : T1,
) -> Unit {
  let args = m_profiling__unregister_for_all_profiling_results.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = listener.as_consumer().as_jobject()
  args.set_obj(1, held1)
  m_profiling__unregister_for_all_profiling_results.invoke_static_void(args)
  m_profiling__unregister_for_all_profiling_results.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
pub fn[T : @JniRuntime.JavaObject] Profiling::cast(obj : T) -> Profiling? {
  @JniRuntime.cast(obj.as_jobject())
}
