///|
/// Docs: <https://developer.android.com/reference/androidx/work/CoroutineWorker>
/// java: androidx.work.CoroutineWorker
pub struct CoroutineWorker(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CoroutineWorker with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CoroutineWorker with fn from_jobject(obj) {
  CoroutineWorker(obj)
}

///|
pub impl @JniRuntime.JavaObject for CoroutineWorker with fn static_class_name() {
  Some(b"androidx/work/CoroutineWorker")
}

///|
pub impl Eq for CoroutineWorker with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CoroutineWorker with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CoroutineWorker with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CoroutineWorker with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CoroutineWorker with Eq::{equal, not_equal}

///|
pub extend CoroutineWorker with Hash::{hash_combine, hash}

///|
pub extend CoroutineWorker with Show::{output, to_string}

///|
pub impl @debug.Debug for CoroutineWorker with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CoroutineWorker",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CoroutineWorker with @debug.Debug::{to_repr}

///|
pub(open) trait IsCoroutineWorker {
  fn as_coroutine_worker(Self) -> CoroutineWorker
}

///|
pub impl IsCoroutineWorker for CoroutineWorker with fn as_coroutine_worker(self) {
  self
}

///|
pub extend CoroutineWorker with IsCoroutineWorker::{as_coroutine_worker}

///|
pub impl IsListenableWorker for CoroutineWorker with fn as_listenable_worker(
  self,
) {
  ListenableWorker::from_jobject(self.0)
}

///|
pub extend CoroutineWorker with IsListenableWorker::{as_listenable_worker}

///|
pub impl @JavaLang.IsObject for CoroutineWorker with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CoroutineWorker with @JavaLang.IsObject::{as_object}

///|
let m_coroutine_worker__coroutine_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/CoroutineWorker", b"getCoroutineContext", b"()Lkotlinx/coroutines/CoroutineDispatcher;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/CoroutineWorker#getCoroutineContext()>
pub fn CoroutineWorker::coroutine_context(
  self : CoroutineWorker,
) -> @KotlinxCoroutines.CoroutineDispatcher {
  let value = m_coroutine_worker__coroutine_context.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @KotlinxCoroutines.CoroutineDispatcher::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => @KotlinxCoroutines.CoroutineDispatcher::from_jobject(obj)
  }
}

///|
let m_coroutine_worker__foreground_info_async : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/CoroutineWorker", b"getForegroundInfoAsync", b"()Lcom/google/common/util/concurrent/ListenableFuture;",
  false,
)

///|
/// signature: ()Lcom/google/common/util/concurrent/ListenableFuture<Landroidx/work/ForegroundInfo;>;
/// Docs: <https://developer.android.com/reference/androidx/work/CoroutineWorker#getForegroundInfoAsync()>
pub fn CoroutineWorker::foreground_info_async(
  self : CoroutineWorker,
) -> @ComGoogleCommonUtilConcurrent.ListenableFuture[ForegroundInfo] {
  let value = m_coroutine_worker__foreground_info_async.invoke_obj_0(self.0)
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
let m_coroutine_worker__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/CoroutineWorker", b"<init>", b"(Landroid/content/Context;Landroidx/work/WorkerParameters;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/CoroutineWorker#CoroutineWorker(android.content.Context,%20androidx.work.WorkerParameters)>
pub fn[T0 : @AndroidContent.IsContext, T1 : IsWorkerParameters] CoroutineWorker::new(
  app_context : T0,
  params : T1,
) -> CoroutineWorker {
  let args = m_coroutine_worker__new.borrow_args(2)
  let held0 = app_context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = params.as_worker_parameters().as_jobject()
  args.set_obj(1, held1)
  let made = m_coroutine_worker__new.invoke_new(args)
  m_coroutine_worker__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => CoroutineWorker::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CoroutineWorker::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_coroutine_worker__on_stopped : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/CoroutineWorker", b"onStopped", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/CoroutineWorker#onStopped()>
pub fn CoroutineWorker::on_stopped(self : CoroutineWorker) -> Unit {
  m_coroutine_worker__on_stopped.invoke_void_0(self.0)
}

///|
let m_coroutine_worker__start_work : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/CoroutineWorker", b"startWork", b"()Lcom/google/common/util/concurrent/ListenableFuture;",
  false,
)

///|
/// signature: ()Lcom/google/common/util/concurrent/ListenableFuture<Landroidx/work/ListenableWorker$Result;>;
/// Docs: <https://developer.android.com/reference/androidx/work/CoroutineWorker#startWork()>
pub fn CoroutineWorker::start_work(
  self : CoroutineWorker,
) -> @ComGoogleCommonUtilConcurrent.ListenableFuture[ListenableWorker_Result] {
  let value = m_coroutine_worker__start_work.invoke_obj_0(self.0)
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
pub fn[T : @JniRuntime.JavaObject] CoroutineWorker::cast(
  obj : T,
) -> CoroutineWorker? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Gets the application `android.content.Context`.
/// Docs: <https://developer.android.com/reference/androidx/work/ListenableWorker#getApplicationContext()>
pub fn CoroutineWorker::application_context(
  self : CoroutineWorker,
) -> @AndroidContent.Context {
  self.as_listenable_worker().application_context()
}

///|
/// Gets the ID of the `WorkRequest` that created this Worker.
/// Docs: <https://developer.android.com/reference/androidx/work/ListenableWorker#getId()>
pub fn CoroutineWorker::id(self : CoroutineWorker) -> @JavaUtil.UUID {
  self.as_listenable_worker().id()
}

///|
/// Gets the input data.
/// Docs: <https://developer.android.com/reference/androidx/work/ListenableWorker#getInputData()>
pub fn CoroutineWorker::input_data(self : CoroutineWorker) -> Data {
  self.as_listenable_worker().input_data()
}

///|
/// Gets a `java.util.Set` of tags associated with this Worker's `WorkRequest`.
/// signature: ()Ljava/util/Set<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/androidx/work/ListenableWorker#getTags()>
pub fn CoroutineWorker::tags(
  self : CoroutineWorker,
) -> @JavaUtil.Set[@JavaLang.JString] {
  self.as_listenable_worker().tags()
}

///|
/// Gets the list of content `android.net.Uri`s that caused this Worker to execute.
/// signature: ()Ljava/util/List<Landroid/net/Uri;>;
/// Docs: <https://developer.android.com/reference/androidx/work/ListenableWorker#getTriggeredContentUris()>
pub fn CoroutineWorker::triggered_content_uris(
  self : CoroutineWorker,
) -> @JavaUtil.List[@AndroidNet.Uri] {
  self.as_listenable_worker().triggered_content_uris()
}

///|
/// Gets the list of content authorities that caused this Worker to execute.
/// signature: ()Ljava/util/List<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/androidx/work/ListenableWorker#getTriggeredContentAuthorities()>
pub fn CoroutineWorker::triggered_content_authorities(
  self : CoroutineWorker,
) -> @JavaUtil.List[@JavaLang.JString] {
  self.as_listenable_worker().triggered_content_authorities()
}

///|
/// Gets the `android.net.Network` to use for this Worker.
/// Docs: <https://developer.android.com/reference/androidx/work/ListenableWorker#getNetwork()>
pub fn CoroutineWorker::network(self : CoroutineWorker) -> @AndroidNet.Network? {
  self.as_listenable_worker().network()
}

///|
/// Gets the current run attempt count for this work.
/// Docs: <https://developer.android.com/reference/androidx/work/ListenableWorker#getRunAttemptCount()>
pub fn CoroutineWorker::run_attempt_count(self : CoroutineWorker) -> Int32 {
  self.as_listenable_worker().run_attempt_count()
}

///|
/// Updates `ListenableWorker` progress.
/// signature: (Landroidx/work/Data;)Lcom/google/common/util/concurrent/ListenableFuture<Ljava/lang/Void;>;
/// Docs: <https://developer.android.com/reference/androidx/work/ListenableWorker#setProgressAsync(androidx.work.Data)>
pub fn[T : IsData] CoroutineWorker::set_progress_async(
  self : CoroutineWorker,
  data : T,
) -> @ComGoogleCommonUtilConcurrent.ListenableFuture[@JavaLang.Void] {
  self.as_listenable_worker().set_progress_async(data)
}

///|
/// This specifies that the `WorkRequest` is long-running or otherwise important.
/// signature: (Landroidx/work/ForegroundInfo;)Lcom/google/common/util/concurrent/ListenableFuture<Ljava/lang/Void;>;
/// Docs: <https://developer.android.com/reference/androidx/work/ListenableWorker#setForegroundAsync(androidx.work.ForegroundInfo)>
pub fn[T : IsForegroundInfo] CoroutineWorker::set_foreground_async(
  self : CoroutineWorker,
  foreground_info : T,
) -> @ComGoogleCommonUtilConcurrent.ListenableFuture[@JavaLang.Void] {
  self.as_listenable_worker().set_foreground_async(foreground_info)
}

///|
/// Returns `true` if this Worker has been told to stop.
/// Docs: <https://developer.android.com/reference/androidx/work/ListenableWorker#isStopped()>
pub fn CoroutineWorker::is_stopped(self : CoroutineWorker) -> Bool {
  self.as_listenable_worker().is_stopped()
}

///|
/// Returns a reason why this worker has been stopped.
/// Docs: <https://developer.android.com/reference/androidx/work/ListenableWorker#getStopReason()>
pub fn CoroutineWorker::stop_reason(self : CoroutineWorker) -> Int32 {
  self.as_listenable_worker().stop_reason()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/work/ListenableWorker#stop(int)>
pub fn CoroutineWorker::stop(self : CoroutineWorker, reason : Int32) -> Unit {
  self.as_listenable_worker().stop(reason)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/work/ListenableWorker#isUsed()>
pub fn CoroutineWorker::is_used(self : CoroutineWorker) -> Bool {
  self.as_listenable_worker().is_used()
}

///|
/// Marks this worker as used to make sure we enforce the policy that workers can only be used once and that WorkerFactories return a new instance each time.
/// Docs: <https://developer.android.com/reference/androidx/work/ListenableWorker#setUsed()>
pub fn CoroutineWorker::set_used(self : CoroutineWorker) -> Unit {
  self.as_listenable_worker().set_used()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/work/ListenableWorker#getBackgroundExecutor()>
pub fn CoroutineWorker::background_executor(
  self : CoroutineWorker,
) -> @JavaUtilConcurrent.Executor {
  self.as_listenable_worker().background_executor()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/work/ListenableWorker#getTaskExecutor()>
pub fn CoroutineWorker::task_executor(
  self : CoroutineWorker,
) -> @AndroidxWorkImplUtilsTaskexecutor.TaskExecutor {
  self.as_listenable_worker().task_executor()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/work/ListenableWorker#getWorkerFactory()>
pub fn CoroutineWorker::worker_factory(self : CoroutineWorker) -> WorkerFactory {
  self.as_listenable_worker().worker_factory()
}
