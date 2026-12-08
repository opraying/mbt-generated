///|
/// Docs: <https://developer.android.com/reference/androidx/work/DelegatingWorkerFactory>
/// java: androidx.work.DelegatingWorkerFactory
pub struct DelegatingWorkerFactory(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DelegatingWorkerFactory with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DelegatingWorkerFactory with fn from_jobject(
  obj,
) {
  DelegatingWorkerFactory(obj)
}

///|
pub impl @JniRuntime.JavaObject for DelegatingWorkerFactory with fn static_class_name() {
  Some(b"androidx/work/DelegatingWorkerFactory")
}

///|
pub impl Eq for DelegatingWorkerFactory with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DelegatingWorkerFactory with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DelegatingWorkerFactory with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DelegatingWorkerFactory with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DelegatingWorkerFactory with Eq::{equal, not_equal}

///|
pub extend DelegatingWorkerFactory with Hash::{hash_combine, hash}

///|
pub extend DelegatingWorkerFactory with Show::{output, to_string}

///|
pub impl @debug.Debug for DelegatingWorkerFactory with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DelegatingWorkerFactory",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DelegatingWorkerFactory with @debug.Debug::{to_repr}

///|
pub(open) trait IsDelegatingWorkerFactory {
  fn as_delegating_worker_factory(Self) -> DelegatingWorkerFactory
}

///|
pub impl IsDelegatingWorkerFactory for DelegatingWorkerFactory with fn as_delegating_worker_factory(
  self,
) {
  self
}

///|
pub extend DelegatingWorkerFactory with IsDelegatingWorkerFactory::{
  as_delegating_worker_factory,
}

///|
pub impl IsWorkerFactory for DelegatingWorkerFactory with fn as_worker_factory(
  self,
) {
  WorkerFactory::from_jobject(self.0)
}

///|
pub extend DelegatingWorkerFactory with IsWorkerFactory::{as_worker_factory}

///|
pub impl @JavaLang.IsObject for DelegatingWorkerFactory with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DelegatingWorkerFactory with @JavaLang.IsObject::{as_object}

///|
let m_delegating_worker_factory__add_factory : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/DelegatingWorkerFactory", b"addFactory", b"(Landroidx/work/WorkerFactory;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/DelegatingWorkerFactory#addFactory(androidx.work.WorkerFactory)>
pub fn[T : IsWorkerFactory] DelegatingWorkerFactory::add_factory(
  self : DelegatingWorkerFactory,
  worker_factory : T,
) -> Unit {
  m_delegating_worker_factory__add_factory.invoke_void_obj(
    self.0,
    worker_factory.as_worker_factory().as_jobject(),
  )
}

///|
let m_delegating_worker_factory__create_worker : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/DelegatingWorkerFactory", b"createWorker", b"(Landroid/content/Context;Ljava/lang/String;Landroidx/work/WorkerParameters;)Landroidx/work/ListenableWorker;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/DelegatingWorkerFactory#createWorker(android.content.Context,%20java.lang.String,%20androidx.work.WorkerParameters)>
pub fn[T0 : @AndroidContent.IsContext, T2 : IsWorkerParameters] DelegatingWorkerFactory::create_worker(
  self : DelegatingWorkerFactory,
  app_context : T0,
  worker_class_name : String,
  worker_parameters : T2,
) -> ListenableWorker? {
  let args = m_delegating_worker_factory__create_worker.borrow_args(3)
  let held0 = app_context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, worker_class_name)
  let held2 = worker_parameters.as_worker_parameters().as_jobject()
  args.set_obj(2, held2)
  let value = m_delegating_worker_factory__create_worker.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_delegating_worker_factory__create_worker.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(ListenableWorker::from_jobject(obj))
  }
}

///|
let m_delegating_worker_factory__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/DelegatingWorkerFactory", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/DelegatingWorkerFactory#DelegatingWorkerFactory()>
pub fn DelegatingWorkerFactory::new() -> DelegatingWorkerFactory {
  let made = m_delegating_worker_factory__new.invoke_new_0()
  match made {
    Some(obj) => DelegatingWorkerFactory::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DelegatingWorkerFactory::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DelegatingWorkerFactory::cast(
  obj : T,
) -> DelegatingWorkerFactory? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkerFactory#createWorkerWithDefaultFallback(android.content.Context,%20java.lang.String,%20androidx.work.WorkerParameters)>
pub fn[T0 : @AndroidContent.IsContext, T2 : IsWorkerParameters] DelegatingWorkerFactory::create_worker_with_default_fallback(
  self : DelegatingWorkerFactory,
  app_context : T0,
  worker_class_name : String,
  worker_parameters : T2,
) -> ListenableWorker {
  self
  .as_worker_factory()
  .create_worker_with_default_fallback(
    app_context, worker_class_name, worker_parameters,
  )
}
