///|
/// Docs: <https://developer.android.com/reference/androidx/work/Configuration>
/// java: androidx.work.Configuration
pub struct Configuration(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Configuration with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Configuration with fn from_jobject(obj) {
  Configuration(obj)
}

///|
pub impl @JniRuntime.JavaObject for Configuration with fn static_class_name() {
  Some(b"androidx/work/Configuration")
}

///|
pub impl Eq for Configuration with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Configuration with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Configuration with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Configuration with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Configuration with Eq::{equal, not_equal}

///|
pub extend Configuration with Hash::{hash_combine, hash}

///|
pub extend Configuration with Show::{output, to_string}

///|
pub impl @debug.Debug for Configuration with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Configuration",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Configuration with @debug.Debug::{to_repr}

///|
pub(open) trait IsConfiguration {
  fn as_configuration(Self) -> Configuration
}

///|
pub impl IsConfiguration for Configuration with fn as_configuration(self) {
  self
}

///|
pub extend Configuration with IsConfiguration::{as_configuration}

///|
pub impl @JavaLang.IsObject for Configuration with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Configuration with @JavaLang.IsObject::{as_object}

///|
let f_configuration__companion : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/work/Configuration", b"Companion", b"Landroidx/work/Configuration$Companion;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Configuration#Companion>
pub fn Configuration::get_companion() -> Configuration_Companion {
  match f_configuration__companion.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Configuration_Companion::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Configuration_Companion::from_jobject(obj)
  }
}

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Configuration#MIN_SCHEDULER_LIMIT>
pub const Configuration_MIN_SCHEDULER_LIMIT : Int32 = 20

///|
let m_configuration__calculate_executor_parallelism_limit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Configuration", b"calculateExecutorParallelismLimit", b"()I", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Configuration#calculateExecutorParallelismLimit()>
pub fn Configuration::calculate_executor_parallelism_limit() -> Int32 {
  let value = m_configuration__calculate_executor_parallelism_limit.invoke_static_i32_0()
  value
}

///|
let m_configuration__clock : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Configuration", b"getClock", b"()Landroidx/work/Clock;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Configuration#getClock()>
pub fn Configuration::clock(self : Configuration) -> Clock {
  let value = m_configuration__clock.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Clock::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Clock::from_jobject(obj)
  }
}

///|
let m_configuration__content_uri_trigger_workers_limit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Configuration", b"getContentUriTriggerWorkersLimit", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Configuration#getContentUriTriggerWorkersLimit()>
pub fn Configuration::content_uri_trigger_workers_limit(
  self : Configuration,
) -> Int32 {
  let value = m_configuration__content_uri_trigger_workers_limit.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_configuration__default_process_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Configuration", b"getDefaultProcessName", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Configuration#getDefaultProcessName()>
pub fn Configuration::default_process_name(self : Configuration) -> String? {
  let value = m_configuration__default_process_name.invoke_string_0(self.0)
  value
}

///|
let m_configuration__execution_event_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Configuration", b"getExecutionEventListener", b"()Landroidx/work/ExecutionEventListener;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Configuration#getExecutionEventListener()>
pub fn Configuration::execution_event_listener(
  self : Configuration,
) -> ExecutionEventListener? {
  let value = m_configuration__execution_event_listener.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ExecutionEventListener::from_jobject(obj))
  }
}

///|
let m_configuration__executor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Configuration", b"getExecutor", b"()Ljava/util/concurrent/Executor;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Configuration#getExecutor()>
pub fn Configuration::executor(
  self : Configuration,
) -> @JavaUtilConcurrent.Executor {
  let value = m_configuration__executor.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtilConcurrent.Executor::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtilConcurrent.Executor::from_jobject(obj)
  }
}

///|
let m_configuration__initialization_exception_handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Configuration", b"getInitializationExceptionHandler", b"()Landroidx/core/util/Consumer;",
  false,
)

///|
/// signature: ()Landroidx/core/util/Consumer<Ljava/lang/Throwable;>;
/// Docs: <https://developer.android.com/reference/androidx/work/Configuration#getInitializationExceptionHandler()>
pub fn Configuration::initialization_exception_handler(
  self : Configuration,
) -> @AndroidxCoreUtil.Consumer[@JavaLang.Throwable]? {
  let value = m_configuration__initialization_exception_handler.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidxCoreUtil.Consumer::from_jobject(obj))
  }
}

///|
let m_configuration__input_merger_factory : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Configuration", b"getInputMergerFactory", b"()Landroidx/work/InputMergerFactory;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Configuration#getInputMergerFactory()>
pub fn Configuration::input_merger_factory(
  self : Configuration,
) -> InputMergerFactory {
  let value = m_configuration__input_merger_factory.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      InputMergerFactory::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => InputMergerFactory::from_jobject(obj)
  }
}

///|
let m_configuration__is_greedy_scheduler_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Configuration", b"isGreedySchedulerEnabled", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Configuration#isGreedySchedulerEnabled()>
pub fn Configuration::is_greedy_scheduler_enabled(self : Configuration) -> Bool {
  let value = m_configuration__is_greedy_scheduler_enabled.invoke_bool_0(self.0)
  value
}

///|
let m_configuration__is_marking_jobs_as_important_while_foreground : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Configuration", b"isMarkingJobsAsImportantWhileForeground", b"()Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Configuration#isMarkingJobsAsImportantWhileForeground()>
pub fn Configuration::is_marking_jobs_as_important_while_foreground(
  self : Configuration,
) -> Bool {
  let value = m_configuration__is_marking_jobs_as_important_while_foreground.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_configuration__is_remote_cancellation_propagation_fix_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Configuration", b"isRemoteCancellationPropagationFixEnabled", b"()Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Configuration#isRemoteCancellationPropagationFixEnabled()>
pub fn Configuration::is_remote_cancellation_propagation_fix_enabled(
  self : Configuration,
) -> Bool {
  let value = m_configuration__is_remote_cancellation_propagation_fix_enabled.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_configuration__is_representative_jobs_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Configuration", b"isRepresentativeJobsEnabled", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Configuration#isRepresentativeJobsEnabled()>
pub fn Configuration::is_representative_jobs_enabled(
  self : Configuration,
) -> Bool {
  let value = m_configuration__is_representative_jobs_enabled.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_configuration__is_using_default_task_executor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Configuration", b"isUsingDefaultTaskExecutor", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Configuration#isUsingDefaultTaskExecutor()>
pub fn Configuration::is_using_default_task_executor(
  self : Configuration,
) -> Bool {
  let value = m_configuration__is_using_default_task_executor.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_configuration__max_job_scheduler_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Configuration", b"getMaxJobSchedulerId", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Configuration#getMaxJobSchedulerId()>
pub fn Configuration::max_job_scheduler_id(self : Configuration) -> Int32 {
  let value = m_configuration__max_job_scheduler_id.invoke_i32_0(self.0)
  value
}

///|
let m_configuration__max_scheduler_limit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Configuration", b"getMaxSchedulerLimit", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Configuration#getMaxSchedulerLimit()>
pub fn Configuration::max_scheduler_limit(self : Configuration) -> Int32 {
  let value = m_configuration__max_scheduler_limit.invoke_i32_0(self.0)
  value
}

///|
let m_configuration__min_job_scheduler_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Configuration", b"getMinJobSchedulerId", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Configuration#getMinJobSchedulerId()>
pub fn Configuration::min_job_scheduler_id(self : Configuration) -> Int32 {
  let value = m_configuration__min_job_scheduler_id.invoke_i32_0(self.0)
  value
}

///|
let m_configuration__minimum_logging_level : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Configuration", b"getMinimumLoggingLevel", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Configuration#getMinimumLoggingLevel()>
pub fn Configuration::minimum_logging_level(self : Configuration) -> Int32 {
  let value = m_configuration__minimum_logging_level.invoke_i32_0(self.0)
  value
}

///|
let m_configuration__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Configuration", b"<init>", b"(Landroidx/work/Configuration$Builder;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Configuration#Configuration(androidx.work.Configuration.Builder)>
pub fn[T : IsConfiguration_Builder] Configuration::new(
  builder : T,
) -> Configuration {
  let made = m_configuration__new.invoke_new_obj(
    builder.as_configuration_builder().as_jobject(),
  )
  match made {
    Some(obj) => Configuration::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Configuration::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_configuration__remote_session_timeout_millis : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Configuration", b"getRemoteSessionTimeoutMillis", b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Configuration#getRemoteSessionTimeoutMillis()>
pub fn Configuration::remote_session_timeout_millis(
  self : Configuration,
) -> Int64 {
  let value = m_configuration__remote_session_timeout_millis.invoke_i64_0(
    self.0,
  )
  value
}

///|
let m_configuration__runnable_scheduler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Configuration", b"getRunnableScheduler", b"()Landroidx/work/RunnableScheduler;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Configuration#getRunnableScheduler()>
pub fn Configuration::runnable_scheduler(
  self : Configuration,
) -> RunnableScheduler {
  let value = m_configuration__runnable_scheduler.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      RunnableScheduler::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => RunnableScheduler::from_jobject(obj)
  }
}

///|
let m_configuration__schedule_event_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Configuration", b"getScheduleEventListener", b"()Landroidx/work/ScheduleEventListener;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Configuration#getScheduleEventListener()>
pub fn Configuration::schedule_event_listener(
  self : Configuration,
) -> ScheduleEventListener? {
  let value = m_configuration__schedule_event_listener.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ScheduleEventListener::from_jobject(obj))
  }
}

///|
let m_configuration__scheduling_exception_handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Configuration", b"getSchedulingExceptionHandler", b"()Landroidx/core/util/Consumer;",
  false,
)

///|
/// signature: ()Landroidx/core/util/Consumer<Ljava/lang/Throwable;>;
/// Docs: <https://developer.android.com/reference/androidx/work/Configuration#getSchedulingExceptionHandler()>
pub fn Configuration::scheduling_exception_handler(
  self : Configuration,
) -> @AndroidxCoreUtil.Consumer[@JavaLang.Throwable]? {
  let value = m_configuration__scheduling_exception_handler.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidxCoreUtil.Consumer::from_jobject(obj))
  }
}

///|
let m_configuration__task_executor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Configuration", b"getTaskExecutor", b"()Ljava/util/concurrent/Executor;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Configuration#getTaskExecutor()>
pub fn Configuration::task_executor(
  self : Configuration,
) -> @JavaUtilConcurrent.Executor {
  let value = m_configuration__task_executor.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtilConcurrent.Executor::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtilConcurrent.Executor::from_jobject(obj)
  }
}

///|
let m_configuration__tracer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Configuration", b"getTracer", b"()Landroidx/work/Tracer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Configuration#getTracer()>
pub fn Configuration::tracer(self : Configuration) -> Tracer {
  let value = m_configuration__tracer.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Tracer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Tracer::from_jobject(obj)
  }
}

///|
let m_configuration__worker_coroutine_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Configuration", b"getWorkerCoroutineContext", b"()Lkotlin/coroutines/CoroutineContext;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Configuration#getWorkerCoroutineContext()>
pub fn Configuration::worker_coroutine_context(
  self : Configuration,
) -> @KotlinCoroutines.CoroutineContext {
  let value = m_configuration__worker_coroutine_context.invoke_obj_0(self.0)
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
let m_configuration__worker_execution_exception_handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Configuration", b"getWorkerExecutionExceptionHandler", b"()Landroidx/core/util/Consumer;",
  false,
)

///|
/// signature: ()Landroidx/core/util/Consumer<Landroidx/work/WorkerExceptionInfo;>;
/// Docs: <https://developer.android.com/reference/androidx/work/Configuration#getWorkerExecutionExceptionHandler()>
pub fn Configuration::worker_execution_exception_handler(
  self : Configuration,
) -> @AndroidxCoreUtil.Consumer[WorkerExceptionInfo]? {
  let value = m_configuration__worker_execution_exception_handler.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidxCoreUtil.Consumer::from_jobject(obj))
  }
}

///|
let m_configuration__worker_factory : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Configuration", b"getWorkerFactory", b"()Landroidx/work/WorkerFactory;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Configuration#getWorkerFactory()>
pub fn Configuration::worker_factory(self : Configuration) -> WorkerFactory {
  let value = m_configuration__worker_factory.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      WorkerFactory::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WorkerFactory::from_jobject(obj)
  }
}

///|
let m_configuration__worker_initialization_exception_handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Configuration", b"getWorkerInitializationExceptionHandler", b"()Landroidx/core/util/Consumer;",
  false,
)

///|
/// signature: ()Landroidx/core/util/Consumer<Landroidx/work/WorkerExceptionInfo;>;
/// Docs: <https://developer.android.com/reference/androidx/work/Configuration#getWorkerInitializationExceptionHandler()>
pub fn Configuration::worker_initialization_exception_handler(
  self : Configuration,
) -> @AndroidxCoreUtil.Consumer[WorkerExceptionInfo]? {
  let value = m_configuration__worker_initialization_exception_handler.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidxCoreUtil.Consumer::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Configuration::cast(
  obj : T,
) -> Configuration? {
  @JniRuntime.cast(obj.as_jobject())
}
