///|
/// Docs: <https://developer.android.com/reference/androidx/work/DefaultWorkerFactory>
/// java: androidx.work.DefaultWorkerFactory
pub struct DefaultWorkerFactory(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DefaultWorkerFactory with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DefaultWorkerFactory with fn from_jobject(
  obj,
) {
  DefaultWorkerFactory(obj)
}

///|
pub impl @JniRuntime.JavaObject for DefaultWorkerFactory with fn static_class_name() {
  Some(b"androidx/work/DefaultWorkerFactory")
}

///|
pub impl Eq for DefaultWorkerFactory with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DefaultWorkerFactory with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DefaultWorkerFactory with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DefaultWorkerFactory with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DefaultWorkerFactory with Eq::{equal, not_equal}

///|
pub extend DefaultWorkerFactory with Hash::{hash_combine, hash}

///|
pub extend DefaultWorkerFactory with Show::{output, to_string}

///|
pub impl @debug.Debug for DefaultWorkerFactory with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DefaultWorkerFactory",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DefaultWorkerFactory with @debug.Debug::{to_repr}

///|
pub(open) trait IsDefaultWorkerFactory {
  fn as_default_worker_factory(Self) -> DefaultWorkerFactory
}

///|
pub impl IsDefaultWorkerFactory for DefaultWorkerFactory with fn as_default_worker_factory(
  self,
) {
  self
}

///|
pub extend DefaultWorkerFactory with IsDefaultWorkerFactory::{
  as_default_worker_factory,
}

///|
pub impl IsWorkerFactory for DefaultWorkerFactory with fn as_worker_factory(
  self,
) {
  WorkerFactory::from_jobject(self.0)
}

///|
pub extend DefaultWorkerFactory with IsWorkerFactory::{as_worker_factory}

///|
pub impl @JavaLang.IsObject for DefaultWorkerFactory with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DefaultWorkerFactory with @JavaLang.IsObject::{as_object}

///|
let f_default_worker_factory__instance : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/work/DefaultWorkerFactory", b"INSTANCE", b"Landroidx/work/DefaultWorkerFactory;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/DefaultWorkerFactory#INSTANCE>
pub fn DefaultWorkerFactory::get_instance() -> DefaultWorkerFactory {
  match f_default_worker_factory__instance.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      DefaultWorkerFactory::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DefaultWorkerFactory::from_jobject(obj)
  }
}

///|
let m_default_worker_factory__create_worker : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/DefaultWorkerFactory", b"createWorker", b"(Landroid/content/Context;Ljava/lang/String;Landroidx/work/WorkerParameters;)Ljava/lang/Void;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/DefaultWorkerFactory#createWorker(android.content.Context,%20java.lang.String,%20androidx.work.WorkerParameters)>
pub fn[T0 : @AndroidContent.IsContext, T2 : IsWorkerParameters] DefaultWorkerFactory::create_worker(
  self : DefaultWorkerFactory,
  app_context : T0,
  worker_class_name : String,
  worker_parameters : T2,
) -> @JavaLang.Void? {
  let args = m_default_worker_factory__create_worker.borrow_args(3)
  let held0 = app_context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, worker_class_name)
  let held2 = worker_parameters.as_worker_parameters().as_jobject()
  args.set_obj(2, held2)
  let value = m_default_worker_factory__create_worker.invoke_obj(self.0, args)
  args.drop_locals()
  m_default_worker_factory__create_worker.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Void::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DefaultWorkerFactory::cast(
  obj : T,
) -> DefaultWorkerFactory? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkerFactory#createWorkerWithDefaultFallback(android.content.Context,%20java.lang.String,%20androidx.work.WorkerParameters)>
pub fn[T0 : @AndroidContent.IsContext, T2 : IsWorkerParameters] DefaultWorkerFactory::create_worker_with_default_fallback(
  self : DefaultWorkerFactory,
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
