///|
/// Docs: <https://developer.android.com/reference/androidx/work/Worker>
/// java: androidx.work.Worker
pub struct Worker(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Worker with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Worker with fn from_jobject(obj) {
  Worker(obj)
}

///|
pub impl @JniRuntime.JavaObject for Worker with fn static_class_name() {
  Some(b"androidx/work/Worker")
}

///|
pub impl Eq for Worker with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Worker with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Worker with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Worker with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Worker with Eq::{equal, not_equal}

///|
pub extend Worker with Hash::{hash_combine, hash}

///|
pub extend Worker with Show::{output, to_string}

///|
pub impl @debug.Debug for Worker with fn to_repr(self) {
  @debug.Repr::opaque_("Worker", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Worker with @debug.Debug::{to_repr}

///|
pub(open) trait IsWorker {
  fn as_worker(Self) -> Worker
}

///|
pub impl IsWorker for Worker with fn as_worker(self) {
  self
}

///|
pub extend Worker with IsWorker::{as_worker}

///|
pub impl IsListenableWorker for Worker with fn as_listenable_worker(self) {
  ListenableWorker::from_jobject(self.0)
}

///|
pub extend Worker with IsListenableWorker::{as_listenable_worker}

///|
pub impl @JavaLang.IsObject for Worker with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Worker with @JavaLang.IsObject::{as_object}

///|
let m_worker__do_work : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Worker", b"doWork", b"()Landroidx/work/ListenableWorker$Result;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Worker#doWork()>
pub fn Worker::do_work(self : Worker) -> ListenableWorker_Result {
  let value = m_worker__do_work.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ListenableWorker_Result::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ListenableWorker_Result::from_jobject(obj)
  }
}

///|
let m_worker__foreground_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Worker", b"getForegroundInfo", b"()Landroidx/work/ForegroundInfo;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Worker#getForegroundInfo()>
pub fn Worker::foreground_info(self : Worker) -> ForegroundInfo {
  let value = m_worker__foreground_info.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ForegroundInfo::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ForegroundInfo::from_jobject(obj)
  }
}

///|
let m_worker__foreground_info_async : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Worker", b"getForegroundInfoAsync", b"()Lcom/google/common/util/concurrent/ListenableFuture;",
  false,
)

///|
/// signature: ()Lcom/google/common/util/concurrent/ListenableFuture<Landroidx/work/ForegroundInfo;>;
/// Docs: <https://developer.android.com/reference/androidx/work/Worker#getForegroundInfoAsync()>
pub fn Worker::foreground_info_async(
  self : Worker,
) -> @ComGoogleCommonUtilConcurrent.ListenableFuture[ForegroundInfo] {
  let value = m_worker__foreground_info_async.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @ComGoogleCommonUtilConcurrent.ListenableFuture::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @ComGoogleCommonUtilConcurrent.ListenableFuture::from_jobject(obj)
  }
}

///|
let m_worker__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Worker", b"<init>", b"(Landroid/content/Context;Landroidx/work/WorkerParameters;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Worker#Worker(android.content.Context,%20androidx.work.WorkerParameters)>
pub fn[T0 : @AndroidContent.IsContext, T1 : IsWorkerParameters] Worker::new(
  context : T0,
  worker_params : T1,
) -> Worker {
  let args = m_worker__new.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = worker_params.as_worker_parameters().as_jobject()
  args.set_obj(1, held1)
  let made = m_worker__new.invoke_new(args)
  m_worker__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => Worker::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Worker::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_worker__start_work : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Worker", b"startWork", b"()Lcom/google/common/util/concurrent/ListenableFuture;",
  false,
)

///|
/// signature: ()Lcom/google/common/util/concurrent/ListenableFuture<Landroidx/work/ListenableWorker$Result;>;
/// Docs: <https://developer.android.com/reference/androidx/work/Worker#startWork()>
pub fn Worker::start_work(
  self : Worker,
) -> @ComGoogleCommonUtilConcurrent.ListenableFuture[ListenableWorker_Result] {
  let value = m_worker__start_work.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @ComGoogleCommonUtilConcurrent.ListenableFuture::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @ComGoogleCommonUtilConcurrent.ListenableFuture::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Worker::cast(obj : T) -> Worker? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Gets the application `android.content.Context`.
/// Docs: <https://developer.android.com/reference/androidx/work/ListenableWorker#getApplicationContext()>
pub fn Worker::application_context(self : Worker) -> @AndroidContent.Context {
  self.as_listenable_worker().application_context()
}

///|
/// Gets the ID of the `WorkRequest` that created this Worker.
/// Docs: <https://developer.android.com/reference/androidx/work/ListenableWorker#getId()>
pub fn Worker::id(self : Worker) -> @JavaUtil.UUID {
  self.as_listenable_worker().id()
}

///|
/// Gets the input data.
/// Docs: <https://developer.android.com/reference/androidx/work/ListenableWorker#getInputData()>
pub fn Worker::input_data(self : Worker) -> Data {
  self.as_listenable_worker().input_data()
}

///|
/// Gets a `java.util.Set` of tags associated with this Worker's `WorkRequest`.
/// signature: ()Ljava/util/Set<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/androidx/work/ListenableWorker#getTags()>
pub fn Worker::tags(self : Worker) -> @JavaUtil.Set[@JavaLang.JString] {
  self.as_listenable_worker().tags()
}

///|
/// Gets the list of content `android.net.Uri`s that caused this Worker to execute.
/// signature: ()Ljava/util/List<Landroid/net/Uri;>;
/// Docs: <https://developer.android.com/reference/androidx/work/ListenableWorker#getTriggeredContentUris()>
pub fn Worker::triggered_content_uris(
  self : Worker,
) -> @JavaUtil.List[@AndroidNet.Uri] {
  self.as_listenable_worker().triggered_content_uris()
}

///|
/// Gets the list of content authorities that caused this Worker to execute.
/// signature: ()Ljava/util/List<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/androidx/work/ListenableWorker#getTriggeredContentAuthorities()>
pub fn Worker::triggered_content_authorities(
  self : Worker,
) -> @JavaUtil.List[@JavaLang.JString] {
  self.as_listenable_worker().triggered_content_authorities()
}

///|
/// Gets the `android.net.Network` to use for this Worker.
/// Docs: <https://developer.android.com/reference/androidx/work/ListenableWorker#getNetwork()>
pub fn Worker::network(self : Worker) -> @AndroidNet.Network? {
  self.as_listenable_worker().network()
}

///|
/// Gets the current run attempt count for this work.
/// Docs: <https://developer.android.com/reference/androidx/work/ListenableWorker#getRunAttemptCount()>
pub fn Worker::run_attempt_count(self : Worker) -> Int32 {
  self.as_listenable_worker().run_attempt_count()
}

///|
/// Updates `ListenableWorker` progress.
/// signature: (Landroidx/work/Data;)Lcom/google/common/util/concurrent/ListenableFuture<Ljava/lang/Void;>;
/// Docs: <https://developer.android.com/reference/androidx/work/ListenableWorker#setProgressAsync(androidx.work.Data)>
pub fn[T : IsData] Worker::set_progress_async(
  self : Worker,
  data : T,
) -> @ComGoogleCommonUtilConcurrent.ListenableFuture[@JavaLang.Void] {
  self.as_listenable_worker().set_progress_async(data)
}

///|
/// This specifies that the `WorkRequest` is long-running or otherwise important.
/// signature: (Landroidx/work/ForegroundInfo;)Lcom/google/common/util/concurrent/ListenableFuture<Ljava/lang/Void;>;
/// Docs: <https://developer.android.com/reference/androidx/work/ListenableWorker#setForegroundAsync(androidx.work.ForegroundInfo)>
pub fn[T : IsForegroundInfo] Worker::set_foreground_async(
  self : Worker,
  foreground_info : T,
) -> @ComGoogleCommonUtilConcurrent.ListenableFuture[@JavaLang.Void] {
  self.as_listenable_worker().set_foreground_async(foreground_info)
}

///|
/// Returns `true` if this Worker has been told to stop.
/// Docs: <https://developer.android.com/reference/androidx/work/ListenableWorker#isStopped()>
pub fn Worker::is_stopped(self : Worker) -> Bool {
  self.as_listenable_worker().is_stopped()
}

///|
/// Returns a reason why this worker has been stopped.
/// Docs: <https://developer.android.com/reference/androidx/work/ListenableWorker#getStopReason()>
pub fn Worker::stop_reason(self : Worker) -> Int32 {
  self.as_listenable_worker().stop_reason()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/work/ListenableWorker#stop(int)>
pub fn Worker::stop(self : Worker, reason : Int32) -> Unit {
  self.as_listenable_worker().stop(reason)
}

///|
/// This method is invoked when this Worker has been told to stop.
/// Docs: <https://developer.android.com/reference/androidx/work/ListenableWorker#onStopped()>
pub fn Worker::on_stopped(self : Worker) -> Unit {
  self.as_listenable_worker().on_stopped()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/work/ListenableWorker#isUsed()>
pub fn Worker::is_used(self : Worker) -> Bool {
  self.as_listenable_worker().is_used()
}

///|
/// Marks this worker as used to make sure we enforce the policy that workers can only be used once and that WorkerFactories return a new instance each time.
/// Docs: <https://developer.android.com/reference/androidx/work/ListenableWorker#setUsed()>
pub fn Worker::set_used(self : Worker) -> Unit {
  self.as_listenable_worker().set_used()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/work/ListenableWorker#getBackgroundExecutor()>
pub fn Worker::background_executor(
  self : Worker,
) -> @JavaUtilConcurrent.Executor {
  self.as_listenable_worker().background_executor()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/work/ListenableWorker#getTaskExecutor()>
pub fn Worker::task_executor(
  self : Worker,
) -> @AndroidxWorkImplUtilsTaskexecutor.TaskExecutor {
  self.as_listenable_worker().task_executor()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/work/ListenableWorker#getWorkerFactory()>
pub fn Worker::worker_factory(self : Worker) -> WorkerFactory {
  self.as_listenable_worker().worker_factory()
}

///|
/// MoonBit side of `mbt.sub.androidx.work.Worker`, a generated Java subclass of this type.
/// Each method gets the Java object first. A `raise` becomes a
/// `RuntimeException` in Java. Methods marked `= _` default to nothing (when
/// void auto-super runs first) or call `super_<method>`.
pub(open) trait WorkerImpl {
  fn do_work(Self, Worker) -> ListenableWorker_Result raise
}

///|
fn dispatch_worker_impl(
  target : &WorkerImpl,
  obj : @JniRuntime.JObject,
  key : String,
  args : Array[@JniRuntime.JObject?],
) -> @JniRuntime.JObject? raise {
  ignore(args)
  let host : Worker = Worker::from_jobject(obj)
  match key {
    "do_work" => Some(target.do_work(host).as_jobject())
    _ => None
  }
}

///|
let m_worker_impl_new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"mbt/sub/androidx/work/Worker", b"<init>", b"(JLandroid/content/Context;Landroidx/work/WorkerParameters;)V",
  false,
)

///|
/// A new `mbt.sub.androidx.work.Worker` whose overridden methods call `target`.
/// The Java object owns `target`: it is released after the object is
/// collected. Keep a `JWeak`, not the object itself, inside `target`.
pub fn Worker::from_impl(
  target : &WorkerImpl,
  context : @AndroidContent.Context,
  worker_params : WorkerParameters,
) -> Worker raise @JniRuntime.JniError {
  let handle = @JniRuntime.pin_override((obj, key, args) => {
    dispatch_worker_impl(target, obj, key, args)
  })
  let args = @JniRuntime.Args::make(3)
  args.set_i64(0, handle)
  let held0 = context.as_jobject()
  args.set_obj(1, held0)
  let held1 = worker_params.as_jobject()
  args.set_obj(2, held1)
  let made = m_worker_impl_new.invoke_new(args)
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => Worker::from_jobject(obj)
    None => {
      @JniRuntime.drop_override(handle)
      @JniRuntime.check_jni()
      raise @JniRuntime.JniError::Missing
    }
  }
}

///|
/// Java code that creates `mbt.sub.androidx.work.Worker` itself (WorkManager, FragmentManager,
/// a manifest entry) gets its MoonBit side from `make`. One factory per class:
/// raises `JniError` (`IllegalStateException`) when one is registered already;
/// use `Worker::replace_impl_factory` to swap it.
pub fn Worker::register_impl_factory(
  make : (Worker) -> &WorkerImpl raise,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.register_override_factory("mbt/sub/androidx/work/Worker", obj => {
    let target = make(Worker::from_jobject(obj))
    @JniRuntime.pin_override((stub, key, args) => {
      dispatch_worker_impl(target, stub, key, args)
    })
  })
}

///|
/// Installs `make` as the factory of `mbt.sub.androidx.work.Worker`, replacing an earlier one
/// (or registering the first). A Java constructor already running the old
/// factory finishes with it; the old factory is released after.
pub fn Worker::replace_impl_factory(
  make : (Worker) -> &WorkerImpl raise,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.replace_override_factory("mbt/sub/androidx/work/Worker", obj => {
    let target = make(Worker::from_jobject(obj))
    @JniRuntime.pin_override((stub, key, args) => {
      dispatch_worker_impl(target, stub, key, args)
    })
  })
}

///|
/// `mbt.sub.androidx.work.Worker`, for `Class` arguments and manifests.
pub fn Worker::impl_class_name() -> String {
  "mbt.sub.androidx.work.Worker"
}
