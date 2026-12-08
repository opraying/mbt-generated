///|
/// A class that can perform work asynchronously in `WorkManager`.
/// Docs: <https://developer.android.com/reference/androidx/work/ListenableWorker>
/// java: androidx.work.ListenableWorker
pub struct ListenableWorker(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ListenableWorker with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ListenableWorker with fn from_jobject(obj) {
  ListenableWorker(obj)
}

///|
pub impl @JniRuntime.JavaObject for ListenableWorker with fn static_class_name() {
  Some(b"androidx/work/ListenableWorker")
}

///|
pub impl Eq for ListenableWorker with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ListenableWorker with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ListenableWorker with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ListenableWorker with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ListenableWorker with Eq::{equal, not_equal}

///|
pub extend ListenableWorker with Hash::{hash_combine, hash}

///|
pub extend ListenableWorker with Show::{output, to_string}

///|
pub impl @debug.Debug for ListenableWorker with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ListenableWorker",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ListenableWorker with @debug.Debug::{to_repr}

///|
pub(open) trait IsListenableWorker {
  fn as_listenable_worker(Self) -> ListenableWorker
}

///|
pub impl IsListenableWorker for ListenableWorker with fn as_listenable_worker(
  self,
) {
  self
}

///|
pub extend ListenableWorker with IsListenableWorker::{as_listenable_worker}

///|
pub impl @JavaLang.IsObject for ListenableWorker with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ListenableWorker with @JavaLang.IsObject::{as_object}

///|
let m_listenable_worker__application_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/ListenableWorker", b"getApplicationContext", b"()Landroid/content/Context;",
  false,
)

///|
/// Gets the application `android.content.Context`.
/// Docs: <https://developer.android.com/reference/androidx/work/ListenableWorker#getApplicationContext()>
pub fn ListenableWorker::application_context(
  self : ListenableWorker,
) -> @AndroidContent.Context {
  let value = m_listenable_worker__application_context.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidContent.Context::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidContent.Context::from_jobject(obj)
  }
}

///|
let m_listenable_worker__background_executor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/ListenableWorker", b"getBackgroundExecutor", b"()Ljava/util/concurrent/Executor;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/ListenableWorker#getBackgroundExecutor()>
pub fn ListenableWorker::background_executor(
  self : ListenableWorker,
) -> @JavaUtilConcurrent.Executor {
  let value = m_listenable_worker__background_executor.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtilConcurrent.Executor::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtilConcurrent.Executor::from_jobject(obj)
  }
}

///|
let m_listenable_worker__foreground_info_async : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/ListenableWorker", b"getForegroundInfoAsync", b"()Lcom/google/common/util/concurrent/ListenableFuture;",
  false,
)

///|
/// Return an instance of `ForegroundInfo` if the `WorkRequest` is important to the user.
/// signature: ()Lcom/google/common/util/concurrent/ListenableFuture<Landroidx/work/ForegroundInfo;>;
/// Docs: <https://developer.android.com/reference/androidx/work/ListenableWorker#getForegroundInfoAsync()>
pub fn ListenableWorker::foreground_info_async(
  self : ListenableWorker,
) -> @ComGoogleCommonUtilConcurrent.ListenableFuture[ForegroundInfo] {
  let value = m_listenable_worker__foreground_info_async.invoke_obj_0(self.0)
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
let m_listenable_worker__id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/ListenableWorker", b"getId", b"()Ljava/util/UUID;", false,
)

///|
/// Gets the ID of the `WorkRequest` that created this Worker.
/// Docs: <https://developer.android.com/reference/androidx/work/ListenableWorker#getId()>
pub fn ListenableWorker::id(self : ListenableWorker) -> @JavaUtil.UUID {
  let value = m_listenable_worker__id.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.UUID::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.UUID::from_jobject(obj)
  }
}

///|
let m_listenable_worker__input_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/ListenableWorker", b"getInputData", b"()Landroidx/work/Data;",
  false,
)

///|
/// Gets the input data.
/// Docs: <https://developer.android.com/reference/androidx/work/ListenableWorker#getInputData()>
pub fn ListenableWorker::input_data(self : ListenableWorker) -> Data {
  let value = m_listenable_worker__input_data.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Data::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Data::from_jobject(obj)
  }
}

///|
let m_listenable_worker__is_stopped : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/ListenableWorker", b"isStopped", b"()Z", false,
)

///|
/// Returns `true` if this Worker has been told to stop.
/// Docs: <https://developer.android.com/reference/androidx/work/ListenableWorker#isStopped()>
pub fn ListenableWorker::is_stopped(self : ListenableWorker) -> Bool {
  let value = m_listenable_worker__is_stopped.invoke_bool_0(self.0)
  value
}

///|
let m_listenable_worker__is_used : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/ListenableWorker", b"isUsed", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/ListenableWorker#isUsed()>
pub fn ListenableWorker::is_used(self : ListenableWorker) -> Bool {
  let value = m_listenable_worker__is_used.invoke_bool_0(self.0)
  value
}

///|
let m_listenable_worker__network : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/ListenableWorker", b"getNetwork", b"()Landroid/net/Network;", false,
)

///|
/// Gets the `android.net.Network` to use for this Worker.
/// Docs: <https://developer.android.com/reference/androidx/work/ListenableWorker#getNetwork()>
pub fn ListenableWorker::network(
  self : ListenableWorker,
) -> @AndroidNet.Network? {
  let value = m_listenable_worker__network.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Network::from_jobject(obj))
  }
}

///|
let m_listenable_worker__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/ListenableWorker", b"<init>", b"(Landroid/content/Context;Landroidx/work/WorkerParameters;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/ListenableWorker#ListenableWorker(android.content.Context,%20androidx.work.WorkerParameters)>
pub fn[T0 : @AndroidContent.IsContext, T1 : IsWorkerParameters] ListenableWorker::new(
  app_context : T0,
  worker_params : T1,
) -> ListenableWorker {
  let args = m_listenable_worker__new.borrow_args(2)
  let held0 = app_context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = worker_params.as_worker_parameters().as_jobject()
  args.set_obj(1, held1)
  let made = m_listenable_worker__new.invoke_new(args)
  m_listenable_worker__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => ListenableWorker::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ListenableWorker::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_listenable_worker__on_stopped : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/ListenableWorker", b"onStopped", b"()V", false,
)

///|
/// This method is invoked when this Worker has been told to stop.
/// Docs: <https://developer.android.com/reference/androidx/work/ListenableWorker#onStopped()>
pub fn ListenableWorker::on_stopped(self : ListenableWorker) -> Unit {
  m_listenable_worker__on_stopped.invoke_void_0(self.0)
}

///|
let m_listenable_worker__run_attempt_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/ListenableWorker", b"getRunAttemptCount", b"()I", false,
)

///|
/// Gets the current run attempt count for this work.
/// Docs: <https://developer.android.com/reference/androidx/work/ListenableWorker#getRunAttemptCount()>
pub fn ListenableWorker::run_attempt_count(self : ListenableWorker) -> Int32 {
  let value = m_listenable_worker__run_attempt_count.invoke_i32_0(self.0)
  value
}

///|
let m_listenable_worker__set_foreground_async : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/ListenableWorker", b"setForegroundAsync", b"(Landroidx/work/ForegroundInfo;)Lcom/google/common/util/concurrent/ListenableFuture;",
  false,
)

///|
/// This specifies that the `WorkRequest` is long-running or otherwise important.
/// signature: (Landroidx/work/ForegroundInfo;)Lcom/google/common/util/concurrent/ListenableFuture<Ljava/lang/Void;>;
/// Docs: <https://developer.android.com/reference/androidx/work/ListenableWorker#setForegroundAsync(androidx.work.ForegroundInfo)>
pub fn[T : IsForegroundInfo] ListenableWorker::set_foreground_async(
  self : ListenableWorker,
  foreground_info : T,
) -> @ComGoogleCommonUtilConcurrent.ListenableFuture[@JavaLang.Void] {
  let value = m_listenable_worker__set_foreground_async.invoke_obj_obj(
    self.0,
    foreground_info.as_foreground_info().as_jobject(),
  )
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
let m_listenable_worker__set_progress_async : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/ListenableWorker", b"setProgressAsync", b"(Landroidx/work/Data;)Lcom/google/common/util/concurrent/ListenableFuture;",
  false,
)

///|
/// Updates `ListenableWorker` progress.
/// signature: (Landroidx/work/Data;)Lcom/google/common/util/concurrent/ListenableFuture<Ljava/lang/Void;>;
/// Docs: <https://developer.android.com/reference/androidx/work/ListenableWorker#setProgressAsync(androidx.work.Data)>
pub fn[T : IsData] ListenableWorker::set_progress_async(
  self : ListenableWorker,
  data : T,
) -> @ComGoogleCommonUtilConcurrent.ListenableFuture[@JavaLang.Void] {
  let value = m_listenable_worker__set_progress_async.invoke_obj_obj(
    self.0,
    data.as_data().as_jobject(),
  )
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
let m_listenable_worker__set_used : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/ListenableWorker", b"setUsed", b"()V", false,
)

///|
/// Marks this worker as used to make sure we enforce the policy that workers can only be used once and that WorkerFactories return a new instance each time.
/// Docs: <https://developer.android.com/reference/androidx/work/ListenableWorker#setUsed()>
pub fn ListenableWorker::set_used(self : ListenableWorker) -> Unit {
  m_listenable_worker__set_used.invoke_void_0(self.0)
}

///|
let m_listenable_worker__start_work : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/ListenableWorker", b"startWork", b"()Lcom/google/common/util/concurrent/ListenableFuture;",
  false,
)

///|
/// Override this method to start your actual background processing.
/// signature: ()Lcom/google/common/util/concurrent/ListenableFuture<Landroidx/work/ListenableWorker$Result;>;
/// Docs: <https://developer.android.com/reference/androidx/work/ListenableWorker#startWork()>
pub fn ListenableWorker::start_work(
  self : ListenableWorker,
) -> @ComGoogleCommonUtilConcurrent.ListenableFuture[ListenableWorker_Result] {
  let value = m_listenable_worker__start_work.invoke_obj_0(self.0)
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
let m_listenable_worker__stop : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/ListenableWorker", b"stop", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/ListenableWorker#stop(int)>
pub fn ListenableWorker::stop(self : ListenableWorker, reason : Int32) -> Unit {
  m_listenable_worker__stop.invoke_void_i32(self.0, reason)
}

///|
let m_listenable_worker__stop_reason : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/ListenableWorker", b"getStopReason", b"()I", false,
)

///|
/// Returns a reason why this worker has been stopped.
/// Docs: <https://developer.android.com/reference/androidx/work/ListenableWorker#getStopReason()>
pub fn ListenableWorker::stop_reason(self : ListenableWorker) -> Int32 {
  let value = m_listenable_worker__stop_reason.invoke_i32_0(self.0)
  value
}

///|
let m_listenable_worker__tags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/ListenableWorker", b"getTags", b"()Ljava/util/Set;", false,
)

///|
/// Gets a `java.util.Set` of tags associated with this Worker's `WorkRequest`.
/// signature: ()Ljava/util/Set<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/androidx/work/ListenableWorker#getTags()>
pub fn ListenableWorker::tags(
  self : ListenableWorker,
) -> @JavaUtil.Set[@JavaLang.JString] {
  let value = m_listenable_worker__tags.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Set::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Set::from_jobject(obj)
  }
}

///|
let m_listenable_worker__task_executor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/ListenableWorker", b"getTaskExecutor", b"()Landroidx/work/impl/utils/taskexecutor/TaskExecutor;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/ListenableWorker#getTaskExecutor()>
pub fn ListenableWorker::task_executor(
  self : ListenableWorker,
) -> @AndroidxWorkImplUtilsTaskexecutor.TaskExecutor {
  let value = m_listenable_worker__task_executor.invoke_obj_0(self.0)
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
let m_listenable_worker__triggered_content_authorities : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/ListenableWorker", b"getTriggeredContentAuthorities", b"()Ljava/util/List;",
  false,
)

///|
/// Gets the list of content authorities that caused this Worker to execute.
/// signature: ()Ljava/util/List<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/androidx/work/ListenableWorker#getTriggeredContentAuthorities()>
pub fn ListenableWorker::triggered_content_authorities(
  self : ListenableWorker,
) -> @JavaUtil.List[@JavaLang.JString] {
  let value = m_listenable_worker__triggered_content_authorities.invoke_obj_0(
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
let m_listenable_worker__triggered_content_uris : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/ListenableWorker", b"getTriggeredContentUris", b"()Ljava/util/List;",
  false,
)

///|
/// Gets the list of content `android.net.Uri`s that caused this Worker to execute.
/// signature: ()Ljava/util/List<Landroid/net/Uri;>;
/// Docs: <https://developer.android.com/reference/androidx/work/ListenableWorker#getTriggeredContentUris()>
pub fn ListenableWorker::triggered_content_uris(
  self : ListenableWorker,
) -> @JavaUtil.List[@AndroidNet.Uri] {
  let value = m_listenable_worker__triggered_content_uris.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_listenable_worker__worker_factory : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/ListenableWorker", b"getWorkerFactory", b"()Landroidx/work/WorkerFactory;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/ListenableWorker#getWorkerFactory()>
pub fn ListenableWorker::worker_factory(
  self : ListenableWorker,
) -> WorkerFactory {
  let value = m_listenable_worker__worker_factory.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      WorkerFactory::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WorkerFactory::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ListenableWorker::cast(
  obj : T,
) -> ListenableWorker? {
  @JniRuntime.cast(obj.as_jobject())
}
