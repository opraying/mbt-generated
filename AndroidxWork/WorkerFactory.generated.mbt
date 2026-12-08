///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkerFactory>
/// java: androidx.work.WorkerFactory
pub struct WorkerFactory(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WorkerFactory with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WorkerFactory with fn from_jobject(obj) {
  WorkerFactory(obj)
}

///|
pub impl @JniRuntime.JavaObject for WorkerFactory with fn static_class_name() {
  Some(b"androidx/work/WorkerFactory")
}

///|
pub impl Eq for WorkerFactory with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WorkerFactory with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WorkerFactory with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WorkerFactory with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WorkerFactory with Eq::{equal, not_equal}

///|
pub extend WorkerFactory with Hash::{hash_combine, hash}

///|
pub extend WorkerFactory with Show::{output, to_string}

///|
pub impl @debug.Debug for WorkerFactory with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WorkerFactory",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WorkerFactory with @debug.Debug::{to_repr}

///|
pub(open) trait IsWorkerFactory {
  fn as_worker_factory(Self) -> WorkerFactory
}

///|
pub impl IsWorkerFactory for WorkerFactory with fn as_worker_factory(self) {
  self
}

///|
pub extend WorkerFactory with IsWorkerFactory::{as_worker_factory}

///|
pub impl @JavaLang.IsObject for WorkerFactory with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WorkerFactory with @JavaLang.IsObject::{as_object}

///|
let m_worker_factory__create_worker : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkerFactory", b"createWorker", b"(Landroid/content/Context;Ljava/lang/String;Landroidx/work/WorkerParameters;)Landroidx/work/ListenableWorker;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkerFactory#createWorker(android.content.Context,%20java.lang.String,%20androidx.work.WorkerParameters)>
pub fn[T0 : @AndroidContent.IsContext, T2 : IsWorkerParameters] WorkerFactory::create_worker(
  self : WorkerFactory,
  appContext : T0,
  workerClassName : String,
  workerParameters : T2,
) -> ListenableWorker? {
  let args = m_worker_factory__create_worker.borrow_args(3)
  let held0 = appContext.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, workerClassName)
  let held2 = workerParameters.as_worker_parameters().as_jobject()
  args.set_obj(2, held2)
  let value = m_worker_factory__create_worker.invoke_obj(self.0, args)
  args.drop_locals()
  m_worker_factory__create_worker.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(ListenableWorker::from_jobject(obj))
  }
}

///|
let m_worker_factory__create_worker_with_default_fallback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkerFactory", b"createWorkerWithDefaultFallback", b"(Landroid/content/Context;Ljava/lang/String;Landroidx/work/WorkerParameters;)Landroidx/work/ListenableWorker;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkerFactory#createWorkerWithDefaultFallback(android.content.Context,%20java.lang.String,%20androidx.work.WorkerParameters)>
pub fn[T0 : @AndroidContent.IsContext, T2 : IsWorkerParameters] WorkerFactory::create_worker_with_default_fallback(
  self : WorkerFactory,
  app_context : T0,
  worker_class_name : String,
  worker_parameters : T2,
) -> ListenableWorker {
  let args = m_worker_factory__create_worker_with_default_fallback.borrow_args(
    3,
  )
  let held0 = app_context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, worker_class_name)
  let held2 = worker_parameters.as_worker_parameters().as_jobject()
  args.set_obj(2, held2)
  let value = m_worker_factory__create_worker_with_default_fallback.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_worker_factory__create_worker_with_default_fallback.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      ListenableWorker::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ListenableWorker::from_jobject(obj)
  }
}

///|
let m_worker_factory__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkerFactory", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkerFactory#WorkerFactory()>
pub fn WorkerFactory::new() -> WorkerFactory {
  let made = m_worker_factory__new.invoke_new_0()
  match made {
    Some(obj) => WorkerFactory::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WorkerFactory::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] WorkerFactory::cast(
  obj : T,
) -> WorkerFactory? {
  @JniRuntime.cast(obj.as_jobject())
}
