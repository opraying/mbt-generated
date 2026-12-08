///|
/// AsyncTask was intended to enable proper and easy use of the UI thread.
/// signature: <Params:Ljava/lang/Object;Progress:Ljava/lang/Object;Result:Ljava/lang/Object;>Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/android/os/AsyncTask>
/// java: android.os.AsyncTask
pub struct AsyncTask[TParams, TProgress, TResult](@JniRuntime.JObject)

///|
pub impl[TParams, TProgress, TResult] @JniRuntime.JavaObject for AsyncTask[
  TParams,
  TProgress,
  TResult,
] with fn as_jobject(self) {
  self.0
}

///|
pub impl[TParams, TProgress, TResult] @JniRuntime.JavaObject for AsyncTask[
  TParams,
  TProgress,
  TResult,
] with fn from_jobject(obj) {
  AsyncTask(obj)
}

///|
pub impl[TParams, TProgress, TResult] @JniRuntime.JavaObject for AsyncTask[
  TParams,
  TProgress,
  TResult,
] with fn static_class_name() {
  Some(b"android/os/AsyncTask")
}

///|
pub impl[TParams, TProgress, TResult] Eq for AsyncTask[
  TParams,
  TProgress,
  TResult,
] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[TParams, TProgress, TResult] Hash for AsyncTask[
  TParams,
  TProgress,
  TResult,
] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[TParams, TProgress, TResult] Show for AsyncTask[
  TParams,
  TProgress,
  TResult,
] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AsyncTask with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AsyncTask with Eq::{equal, not_equal}

///|
pub extend AsyncTask with Hash::{hash_combine, hash}

///|
pub extend AsyncTask with Show::{output, to_string}

///|
pub impl[TParams, TProgress, TResult] @debug.Debug for AsyncTask[
  TParams,
  TProgress,
  TResult,
] with fn to_repr(self) {
  @debug.Repr::opaque_("AsyncTask", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend AsyncTask with @debug.Debug::{to_repr}

///|
pub(open) trait IsAsyncTask {
  fn as_async_task(Self) -> AsyncTask[
    @JniRuntime.JObject,
    @JniRuntime.JObject,
    @JniRuntime.JObject,
  ]
}

///|
pub impl[TParams, TProgress, TResult] IsAsyncTask for AsyncTask[
  TParams,
  TProgress,
  TResult,
] with fn as_async_task(self) {
  AsyncTask::from_jobject(self.0)
}

///|
pub extend AsyncTask with IsAsyncTask::{as_async_task}

///|
pub impl[TParams, TProgress, TResult] @JavaLang.IsObject for AsyncTask[
  TParams,
  TProgress,
  TResult,
] with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AsyncTask with @JavaLang.IsObject::{as_object}

///|
let f_async_task__serial_executor : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/os/AsyncTask", b"SERIAL_EXECUTOR", b"Ljava/util/concurrent/Executor;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/AsyncTask#SERIAL_EXECUTOR>
pub fn AsyncTask::get_serial_executor() -> @JavaUtilConcurrent.Executor? {
  match f_async_task__serial_executor.get_static_obj() {
    None => None
    Some(obj) => Some(@JavaUtilConcurrent.Executor::from_jobject(obj))
  }
}

///|
let f_async_task__thread_pool_executor : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/os/AsyncTask", b"THREAD_POOL_EXECUTOR", b"Ljava/util/concurrent/Executor;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/AsyncTask#THREAD_POOL_EXECUTOR>
pub fn AsyncTask::get_thread_pool_executor() -> @JavaUtilConcurrent.Executor? {
  match f_async_task__thread_pool_executor.get_static_obj() {
    None => None
    Some(obj) => Some(@JavaUtilConcurrent.Executor::from_jobject(obj))
  }
}

///|
let m_async_task__cancel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/AsyncTask", b"cancel", b"(Z)Z", false,
)

///|
/// Attempts to cancel execution of this task.
/// Docs: <https://developer.android.com/reference/android/os/AsyncTask#cancel(boolean)>
pub fn[TParams, TProgress, TResult] AsyncTask::cancel(
  self : AsyncTask[TParams, TProgress, TResult],
  may_interrupt_if_running : Bool,
) -> Bool {
  let args = m_async_task__cancel.borrow_args(1)
  args.set_bool(0, may_interrupt_if_running)
  let value = m_async_task__cancel.invoke_bool(self.0, args)
  m_async_task__cancel.release_args()
  value
}

///|
let m_async_task__do_in_background : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/AsyncTask", b"doInBackground", b"([Ljava/lang/Object;)Ljava/lang/Object;",
  false,
)

///|
/// Override this method to perform a computation on a background thread.
/// signature: ([TParams;)TResult;
/// Docs: <https://developer.android.com/reference/android/os/AsyncTask#doInBackground(java.lang.Object[])>
pub fn[TParams, TProgress, TResult : @JniRuntime.JavaObject] AsyncTask::do_in_background(
  self : AsyncTask[TParams, TProgress, TResult],
  params : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> TResult? {
  let value = m_async_task__do_in_background.invoke_obj_obj(
    self.0,
    params.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(TResult::from_jobject(obj))
  }
}

///|
let m_async_task__execute : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/AsyncTask", b"execute", b"([Ljava/lang/Object;)Landroid/os/AsyncTask;",
  false,
)

///|
/// Executes the task with the specified parameters.
/// signature: ([TParams;)Landroid/os/AsyncTask<TParams;TProgress;TResult;>;
/// Docs: <https://developer.android.com/reference/android/os/AsyncTask#execute(java.lang.Object[])>
pub fn[TParams, TProgress, TResult] AsyncTask::execute(
  self : AsyncTask[TParams, TProgress, TResult],
  params : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> AsyncTask[TParams, TProgress, TResult]? {
  let value = m_async_task__execute.invoke_obj_obj(self.0, params.as_jobject())
  match value {
    None => None
    Some(obj) => Some(AsyncTask::from_jobject(obj))
  }
}

///|
let m_async_task__execute_on_executor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/AsyncTask", b"executeOnExecutor", b"(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;",
  false,
)

///|
/// Executes the task with the specified parameters.
/// signature: (Ljava/util/concurrent/Executor;[TParams;)Landroid/os/AsyncTask<TParams;TProgress;TResult;>;
/// Docs: <https://developer.android.com/reference/android/os/AsyncTask#executeOnExecutor(java.util.concurrent.Executor,%20java.lang.Object[])>
pub fn[TParams, TProgress, TResult, T : @JavaUtilConcurrent.IsExecutor] AsyncTask::execute_on_executor(
  self : AsyncTask[TParams, TProgress, TResult],
  exec : T,
  params : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> AsyncTask[TParams, TProgress, TResult]? {
  let value = m_async_task__execute_on_executor.invoke_obj_obj_obj(
    self.0,
    exec.as_executor().as_jobject(),
    params.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(AsyncTask::from_jobject(obj))
  }
}

///|
let m_async_task__execute_runnable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/AsyncTask", b"execute", b"(Ljava/lang/Runnable;)V", true,
)

///|
/// Convenience version of `#execute(Object...)` for use with a simple Runnable object.
/// Docs: <https://developer.android.com/reference/android/os/AsyncTask#execute(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] AsyncTask::execute_runnable(
  runnable : T,
) -> Unit {
  m_async_task__execute_runnable.invoke_static_void_obj(
    runnable.as_runnable().as_jobject(),
  )
}

///|
let m_async_task__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/AsyncTask", b"get", b"()Ljava/lang/Object;", false,
)

///|
/// Waits if necessary for the computation to complete, and then retrieves its result.
/// signature: ()TResult;
/// Docs: <https://developer.android.com/reference/android/os/AsyncTask#get()>
pub fn[TParams, TProgress, TResult : @JniRuntime.JavaObject] AsyncTask::get(
  self : AsyncTask[TParams, TProgress, TResult],
) -> TResult? raise @JniRuntime.JniError {
  let value = m_async_task__get.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(TResult::from_jobject(obj))
  }
}

///|
let m_async_task__get_long_time_unit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/AsyncTask", b"get", b"(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;",
  false,
)

///|
/// Waits if necessary for at most the given time for the computation to complete, and then retrieves its result.
/// signature: (JLjava/util/concurrent/TimeUnit;)TResult;
/// Docs: <https://developer.android.com/reference/android/os/AsyncTask#get(long,%20java.util.concurrent.TimeUnit)>
pub fn[
  TParams,
  TProgress,
  TResult : @JniRuntime.JavaObject,
  T : @JavaUtilConcurrent.IsTimeUnit,
] AsyncTask::get_long_time_unit(
  self : AsyncTask[TParams, TProgress, TResult],
  timeout : Int64,
  unit : T,
) -> TResult? raise @JniRuntime.JniError {
  let args = m_async_task__get_long_time_unit.borrow_args(2)
  args.set_i64(0, timeout)
  let held1 = unit.as_time_unit().as_jobject()
  args.set_obj(1, held1)
  let value = m_async_task__get_long_time_unit.invoke_obj(self.0, args)
  m_async_task__get_long_time_unit.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(TResult::from_jobject(obj))
  }
}

///|
let m_async_task__is_cancelled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/AsyncTask", b"isCancelled", b"()Z", false,
)

///|
/// Returns true if this task was cancelled before it completed normally.
/// Docs: <https://developer.android.com/reference/android/os/AsyncTask#isCancelled()>
pub fn[TParams, TProgress, TResult] AsyncTask::is_cancelled(
  self : AsyncTask[TParams, TProgress, TResult],
) -> Bool {
  let value = m_async_task__is_cancelled.invoke_bool_0(self.0)
  value
}

///|
let m_async_task__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/AsyncTask", b"<init>", b"()V", false,
)

///|
/// Creates a new asynchronous task.
/// Docs: <https://developer.android.com/reference/android/os/AsyncTask#AsyncTask()>
pub fn[TParams, TProgress, TResult] AsyncTask::new() -> AsyncTask[
  TParams,
  TProgress,
  TResult,
] {
  let made = m_async_task__new.invoke_new_0()
  match made {
    Some(obj) => AsyncTask::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AsyncTask::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_async_task__on_cancelled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/AsyncTask", b"onCancelled", b"()V", false,
)

///|
/// Applications should preferably override `#onCancelled(Object)`.
/// Docs: <https://developer.android.com/reference/android/os/AsyncTask#onCancelled()>
pub fn[TParams, TProgress, TResult] AsyncTask::on_cancelled(
  self : AsyncTask[TParams, TProgress, TResult],
) -> Unit {
  m_async_task__on_cancelled.invoke_void_0(self.0)
}

///|
let m_async_task__on_cancelled_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/AsyncTask", b"onCancelled", b"(Ljava/lang/Object;)V", false,
)

///|
/// Runs on the UI thread after `#cancel(boolean)` is invoked and `#doInBackground(Object[])` has finished.
/// signature: (TResult;)V
/// Docs: <https://developer.android.com/reference/android/os/AsyncTask#onCancelled(java.lang.Object)>
pub fn[TParams, TProgress, TResult : @JniRuntime.JavaObject] AsyncTask::on_cancelled_object(
  self : AsyncTask[TParams, TProgress, TResult],
  result : TResult,
) -> Unit {
  m_async_task__on_cancelled_object.invoke_void_obj(self.0, result.as_jobject())
}

///|
let m_async_task__on_post_execute : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/AsyncTask", b"onPostExecute", b"(Ljava/lang/Object;)V", false,
)

///|
/// Runs on the UI thread after `#doInBackground`.
/// signature: (TResult;)V
/// Docs: <https://developer.android.com/reference/android/os/AsyncTask#onPostExecute(java.lang.Object)>
pub fn[TParams, TProgress, TResult : @JniRuntime.JavaObject] AsyncTask::on_post_execute(
  self : AsyncTask[TParams, TProgress, TResult],
  result : TResult,
) -> Unit {
  m_async_task__on_post_execute.invoke_void_obj(self.0, result.as_jobject())
}

///|
let m_async_task__on_pre_execute : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/AsyncTask", b"onPreExecute", b"()V", false,
)

///|
/// Runs on the UI thread before `#doInBackground`.
/// Docs: <https://developer.android.com/reference/android/os/AsyncTask#onPreExecute()>
pub fn[TParams, TProgress, TResult] AsyncTask::on_pre_execute(
  self : AsyncTask[TParams, TProgress, TResult],
) -> Unit {
  m_async_task__on_pre_execute.invoke_void_0(self.0)
}

///|
let m_async_task__on_progress_update : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/AsyncTask", b"onProgressUpdate", b"([Ljava/lang/Object;)V", false,
)

///|
/// Runs on the UI thread after `#publishProgress` is invoked.
/// signature: ([TProgress;)V
/// Docs: <https://developer.android.com/reference/android/os/AsyncTask#onProgressUpdate(java.lang.Object[])>
pub fn[TParams, TProgress, TResult] AsyncTask::on_progress_update(
  self : AsyncTask[TParams, TProgress, TResult],
  values : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> Unit {
  m_async_task__on_progress_update.invoke_void_obj(self.0, values.as_jobject())
}

///|
let m_async_task__publish_progress : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/AsyncTask", b"publishProgress", b"([Ljava/lang/Object;)V", false,
)

///|
/// This method can be invoked from `#doInBackground` to publish updates on the UI thread while the background computation is still running.
/// signature: ([TProgress;)V
/// Docs: <https://developer.android.com/reference/android/os/AsyncTask#publishProgress(java.lang.Object[])>
pub fn[TParams, TProgress, TResult] AsyncTask::publish_progress(
  self : AsyncTask[TParams, TProgress, TResult],
  values : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> Unit {
  m_async_task__publish_progress.invoke_void_obj(self.0, values.as_jobject())
}

///|
let m_async_task__status : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/AsyncTask", b"getStatus", b"()Landroid/os/AsyncTask$Status;", false,
)

///|
/// Returns the current status of this task.
/// Docs: <https://developer.android.com/reference/android/os/AsyncTask#getStatus()>
pub fn[TParams, TProgress, TResult] AsyncTask::status(
  self : AsyncTask[TParams, TProgress, TResult],
) -> AsyncTask_Status? {
  let value = m_async_task__status.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(AsyncTask_Status::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject, TParams, TProgress, TResult] AsyncTask::cast(
  obj : T,
) -> AsyncTask[TParams, TProgress, TResult]? {
  @JniRuntime.cast(obj.as_jobject())
}
