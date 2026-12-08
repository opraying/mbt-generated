///|
/// Setup parameters for a `ListenableWorker`.
/// Docs: <https://developer.android.com/reference/androidx/work/WorkerParameters>
/// java: androidx.work.WorkerParameters
pub struct WorkerParameters(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WorkerParameters with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WorkerParameters with fn from_jobject(obj) {
  WorkerParameters(obj)
}

///|
pub impl @JniRuntime.JavaObject for WorkerParameters with fn static_class_name() {
  Some(b"androidx/work/WorkerParameters")
}

///|
pub impl Eq for WorkerParameters with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WorkerParameters with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WorkerParameters with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WorkerParameters with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WorkerParameters with Eq::{equal, not_equal}

///|
pub extend WorkerParameters with Hash::{hash_combine, hash}

///|
pub extend WorkerParameters with Show::{output, to_string}

///|
pub impl @debug.Debug for WorkerParameters with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WorkerParameters",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WorkerParameters with @debug.Debug::{to_repr}

///|
pub(open) trait IsWorkerParameters {
  fn as_worker_parameters(Self) -> WorkerParameters
}

///|
pub impl IsWorkerParameters for WorkerParameters with fn as_worker_parameters(
  self,
) {
  self
}

///|
pub extend WorkerParameters with IsWorkerParameters::{as_worker_parameters}

///|
pub impl @JavaLang.IsObject for WorkerParameters with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WorkerParameters with @JavaLang.IsObject::{as_object}

///|
let m_worker_parameters__background_executor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkerParameters", b"getBackgroundExecutor", b"()Ljava/util/concurrent/Executor;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkerParameters#getBackgroundExecutor()>
pub fn WorkerParameters::background_executor(
  self : WorkerParameters,
) -> @JavaUtilConcurrent.Executor {
  let value = m_worker_parameters__background_executor.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtilConcurrent.Executor::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtilConcurrent.Executor::from_jobject(obj)
  }
}

///|
let m_worker_parameters__foreground_updater : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkerParameters", b"getForegroundUpdater", b"()Landroidx/work/ForegroundUpdater;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkerParameters#getForegroundUpdater()>
pub fn WorkerParameters::foreground_updater(
  self : WorkerParameters,
) -> ForegroundUpdater {
  let value = m_worker_parameters__foreground_updater.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ForegroundUpdater::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ForegroundUpdater::from_jobject(obj)
  }
}

///|
let m_worker_parameters__generation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkerParameters", b"getGeneration", b"()I", false,
)

///|
/// Gets the generation of this Worker.
/// Docs: <https://developer.android.com/reference/androidx/work/WorkerParameters#getGeneration()>
pub fn WorkerParameters::generation(self : WorkerParameters) -> Int32 {
  let value = m_worker_parameters__generation.invoke_i32_0(self.0)
  value
}

///|
let m_worker_parameters__id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkerParameters", b"getId", b"()Ljava/util/UUID;", false,
)

///|
/// Gets the ID of the `WorkRequest` that created this `ListenableWorker`.
/// Docs: <https://developer.android.com/reference/androidx/work/WorkerParameters#getId()>
pub fn WorkerParameters::id(self : WorkerParameters) -> @JavaUtil.UUID {
  let value = m_worker_parameters__id.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.UUID::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.UUID::from_jobject(obj)
  }
}

///|
let m_worker_parameters__input_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkerParameters", b"getInputData", b"()Landroidx/work/Data;",
  false,
)

///|
/// Gets the input data.
/// Docs: <https://developer.android.com/reference/androidx/work/WorkerParameters#getInputData()>
pub fn WorkerParameters::input_data(self : WorkerParameters) -> Data {
  let value = m_worker_parameters__input_data.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Data::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Data::from_jobject(obj)
  }
}

///|
let m_worker_parameters__network : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkerParameters", b"getNetwork", b"()Landroid/net/Network;", false,
)

///|
/// Gets the `android.net.Network` to use for this Worker.
/// Docs: <https://developer.android.com/reference/androidx/work/WorkerParameters#getNetwork()>
pub fn WorkerParameters::network(
  self : WorkerParameters,
) -> @AndroidNet.Network? {
  let value = m_worker_parameters__network.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Network::from_jobject(obj))
  }
}

///|
let m_worker_parameters__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkerParameters", b"<init>", b"(Ljava/util/UUID;Landroidx/work/Data;Ljava/util/Collection;Landroidx/work/WorkerParameters$RuntimeExtras;IILjava/util/concurrent/Executor;Lkotlin/coroutines/CoroutineContext;Landroidx/work/impl/utils/taskexecutor/TaskExecutor;Landroidx/work/WorkerFactory;Landroidx/work/ProgressUpdater;Landroidx/work/ForegroundUpdater;)V",
  false,
)

///|
/// signature: (Ljava/util/UUID;Landroidx/work/Data;Ljava/util/Collection<Ljava/lang/String;>;Landroidx/work/WorkerParameters$RuntimeExtras;IILjava/util/concurrent/Executor;Lkotlin/coroutines/CoroutineContext;Landroidx/work/impl/utils/taskexecutor/TaskExecutor;Landroidx/work/WorkerFactory;Landroidx/work/ProgressUpdater;Landroidx/work/ForegroundUpdater;)V
/// Docs: <https://developer.android.com/reference/androidx/work/WorkerParameters#WorkerParameters(java.util.UUID,%20androidx.work.Data,%20java.util.Collection,%20androidx.work.WorkerParameters.RuntimeExtras,%20int,%20int,%20java.util.concurrent.Executor,%20kotlin.coroutines.CoroutineContext,%20androidx.work.impl.utils.taskexecutor.TaskExecutor,%20androidx.work.WorkerFactory,%20androidx.work.ProgressUpdater,%20androidx.work.ForegroundUpdater)>
pub fn[
  T0 : @JavaUtil.IsUUID,
  T1 : IsData,
  T2 : @JavaUtil.IsCollection,
  T3 : IsWorkerParameters_RuntimeExtras,
  T6 : @JavaUtilConcurrent.IsExecutor,
  T7 : @KotlinCoroutines.IsCoroutineContext,
  T8 : @AndroidxWorkImplUtilsTaskexecutor.IsTaskExecutor,
  T9 : IsWorkerFactory,
  T10 : IsProgressUpdater,
  T11 : IsForegroundUpdater,
] WorkerParameters::new(
  id : T0,
  input_data : T1,
  tags : T2,
  runtime_extras : T3,
  run_attempt_count : Int32,
  generation : Int32,
  background_executor : T6,
  worker_context : T7,
  work_task_executor : T8,
  worker_factory : T9,
  progress_updater : T10,
  foreground_updater : T11,
) -> WorkerParameters {
  let args = m_worker_parameters__new.borrow_args(12)
  let held0 = id.as_uuid().as_jobject()
  args.set_obj(0, held0)
  let held1 = input_data.as_data().as_jobject()
  args.set_obj(1, held1)
  let held2 = tags.as_collection().as_jobject()
  args.set_obj(2, held2)
  let held3 = runtime_extras.as_worker_parameters_runtime_extras().as_jobject()
  args.set_obj(3, held3)
  args.set_i32(4, run_attempt_count)
  args.set_i32(5, generation)
  let held6 = background_executor.as_executor().as_jobject()
  args.set_obj(6, held6)
  let held7 = worker_context.as_coroutine_context().as_jobject()
  args.set_obj(7, held7)
  let held8 = work_task_executor.as_task_executor().as_jobject()
  args.set_obj(8, held8)
  let held9 = worker_factory.as_worker_factory().as_jobject()
  args.set_obj(9, held9)
  let held10 = progress_updater.as_progress_updater().as_jobject()
  args.set_obj(10, held10)
  let held11 = foreground_updater.as_foreground_updater().as_jobject()
  args.set_obj(11, held11)
  let made = m_worker_parameters__new.invoke_new(args)
  m_worker_parameters__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held6)
  @JniRuntime.keepalive(held7)
  @JniRuntime.keepalive(held8)
  @JniRuntime.keepalive(held9)
  @JniRuntime.keepalive(held10)
  @JniRuntime.keepalive(held11)
  match made {
    Some(obj) => WorkerParameters::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WorkerParameters::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_worker_parameters__progress_updater : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkerParameters", b"getProgressUpdater", b"()Landroidx/work/ProgressUpdater;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkerParameters#getProgressUpdater()>
pub fn WorkerParameters::progress_updater(
  self : WorkerParameters,
) -> ProgressUpdater {
  let value = m_worker_parameters__progress_updater.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ProgressUpdater::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ProgressUpdater::from_jobject(obj)
  }
}

///|
let m_worker_parameters__run_attempt_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkerParameters", b"getRunAttemptCount", b"()I", false,
)

///|
/// Gets the current run attempt count for this work.
/// Docs: <https://developer.android.com/reference/androidx/work/WorkerParameters#getRunAttemptCount()>
pub fn WorkerParameters::run_attempt_count(self : WorkerParameters) -> Int32 {
  let value = m_worker_parameters__run_attempt_count.invoke_i32_0(self.0)
  value
}

///|
let m_worker_parameters__runtime_extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkerParameters", b"getRuntimeExtras", b"()Landroidx/work/WorkerParameters$RuntimeExtras;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkerParameters#getRuntimeExtras()>
pub fn WorkerParameters::runtime_extras(
  self : WorkerParameters,
) -> WorkerParameters_RuntimeExtras {
  let value = m_worker_parameters__runtime_extras.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      WorkerParameters_RuntimeExtras::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WorkerParameters_RuntimeExtras::from_jobject(obj)
  }
}

///|
let m_worker_parameters__tags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkerParameters", b"getTags", b"()Ljava/util/Set;", false,
)

///|
/// Gets a `java.util.Set` of tags associated with this Worker's `WorkRequest`.
/// signature: ()Ljava/util/Set<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkerParameters#getTags()>
pub fn WorkerParameters::tags(
  self : WorkerParameters,
) -> @JavaUtil.Set[@JavaLang.JString] {
  let value = m_worker_parameters__tags.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Set::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Set::from_jobject(obj)
  }
}

///|
let m_worker_parameters__task_executor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkerParameters", b"getTaskExecutor", b"()Landroidx/work/impl/utils/taskexecutor/TaskExecutor;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkerParameters#getTaskExecutor()>
pub fn WorkerParameters::task_executor(
  self : WorkerParameters,
) -> @AndroidxWorkImplUtilsTaskexecutor.TaskExecutor {
  let value = m_worker_parameters__task_executor.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWorkImplUtilsTaskexecutor.TaskExecutor::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWorkImplUtilsTaskexecutor.TaskExecutor::from_jobject(obj)
  }
}

///|
let m_worker_parameters__triggered_content_authorities : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkerParameters", b"getTriggeredContentAuthorities", b"()Ljava/util/List;",
  false,
)

///|
/// Gets the list of content authorities that caused this Worker to execute.
/// signature: ()Ljava/util/List<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkerParameters#getTriggeredContentAuthorities()>
pub fn WorkerParameters::triggered_content_authorities(
  self : WorkerParameters,
) -> @JavaUtil.List[@JavaLang.JString] {
  let value = m_worker_parameters__triggered_content_authorities.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_worker_parameters__triggered_content_uris : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkerParameters", b"getTriggeredContentUris", b"()Ljava/util/List;",
  false,
)

///|
/// Gets the list of content `android.net.Uri`s that caused this Worker to execute.
/// signature: ()Ljava/util/List<Landroid/net/Uri;>;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkerParameters#getTriggeredContentUris()>
pub fn WorkerParameters::triggered_content_uris(
  self : WorkerParameters,
) -> @JavaUtil.List[@AndroidNet.Uri] {
  let value = m_worker_parameters__triggered_content_uris.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_worker_parameters__worker_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkerParameters", b"getWorkerContext", b"()Lkotlin/coroutines/CoroutineContext;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkerParameters#getWorkerContext()>
pub fn WorkerParameters::worker_context(
  self : WorkerParameters,
) -> @KotlinCoroutines.CoroutineContext {
  let value = m_worker_parameters__worker_context.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @KotlinCoroutines.CoroutineContext::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => @KotlinCoroutines.CoroutineContext::from_jobject(obj)
  }
}

///|
let m_worker_parameters__worker_factory : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkerParameters", b"getWorkerFactory", b"()Landroidx/work/WorkerFactory;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkerParameters#getWorkerFactory()>
pub fn WorkerParameters::worker_factory(
  self : WorkerParameters,
) -> WorkerFactory {
  let value = m_worker_parameters__worker_factory.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      WorkerFactory::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WorkerFactory::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] WorkerParameters::cast(
  obj : T,
) -> WorkerParameters? {
  @JniRuntime.cast(obj.as_jobject())
}
