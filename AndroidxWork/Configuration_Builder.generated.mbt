///|
/// Docs: <https://developer.android.com/reference/androidx/work/Configuration.Builder>
/// java: androidx.work.Configuration$Builder
pub struct Configuration_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Configuration_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Configuration_Builder with fn from_jobject(
  obj,
) {
  Configuration_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for Configuration_Builder with fn static_class_name() {
  Some(b"androidx/work/Configuration$Builder")
}

///|
pub impl Eq for Configuration_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Configuration_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Configuration_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Configuration_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Configuration_Builder with Eq::{equal, not_equal}

///|
pub extend Configuration_Builder with Hash::{hash_combine, hash}

///|
pub extend Configuration_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for Configuration_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Configuration_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Configuration_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsConfiguration_Builder {
  fn as_configuration_builder(Self) -> Configuration_Builder
}

///|
pub impl IsConfiguration_Builder for Configuration_Builder with fn as_configuration_builder(
  self,
) {
  self
}

///|
pub extend Configuration_Builder with IsConfiguration_Builder::{
  as_configuration_builder,
}

///|
pub impl @JavaLang.IsObject for Configuration_Builder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Configuration_Builder with @JavaLang.IsObject::{as_object}

///|
let m_configuration_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Configuration$Builder", b"build", b"()Landroidx/work/Configuration;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Configuration.Builder#build()>
pub fn Configuration_Builder::build(
  self : Configuration_Builder,
) -> Configuration {
  let value = m_configuration_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Configuration::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Configuration::from_jobject(obj)
  }
}

///|
let m_configuration_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Configuration$Builder", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Configuration.Builder#Builder()>
pub fn Configuration_Builder::new() -> Configuration_Builder {
  let made = m_configuration_builder__new.invoke_new_0()
  match made {
    Some(obj) => Configuration_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Configuration_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_configuration_builder__new_configuration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Configuration$Builder", b"<init>", b"(Landroidx/work/Configuration;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Configuration.Builder#Builder(androidx.work.Configuration)>
pub fn[T : IsConfiguration] Configuration_Builder::new_configuration(
  configuration : T,
) -> Configuration_Builder {
  let made = m_configuration_builder__new_configuration.invoke_new_obj(
    configuration.as_configuration().as_jobject(),
  )
  match made {
    Some(obj) => Configuration_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Configuration_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_configuration_builder__set_clock : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Configuration$Builder", b"setClock", b"(Landroidx/work/Clock;)Landroidx/work/Configuration$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Configuration.Builder#setClock(androidx.work.Clock)>
pub fn[T : IsClock] Configuration_Builder::set_clock(
  self : Configuration_Builder,
  clock : T,
) -> Configuration_Builder {
  let value = m_configuration_builder__set_clock.invoke_obj_obj(
    self.0,
    clock.as_clock().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Configuration_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Configuration_Builder::from_jobject(obj)
  }
}

///|
let m_configuration_builder__set_content_uri_trigger_workers_limit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Configuration$Builder", b"setContentUriTriggerWorkersLimit", b"(I)Landroidx/work/Configuration$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Configuration.Builder#setContentUriTriggerWorkersLimit(int)>
pub fn Configuration_Builder::set_content_uri_trigger_workers_limit(
  self : Configuration_Builder,
  content_uri_trigger_workers_limit : Int32,
) -> Configuration_Builder {
  let value = m_configuration_builder__set_content_uri_trigger_workers_limit.invoke_obj_i32(
    self.0,
    content_uri_trigger_workers_limit,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Configuration_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Configuration_Builder::from_jobject(obj)
  }
}

///|
let m_configuration_builder__set_default_process_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Configuration$Builder", b"setDefaultProcessName", b"(Ljava/lang/String;)Landroidx/work/Configuration$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Configuration.Builder#setDefaultProcessName(java.lang.String)>
pub fn Configuration_Builder::set_default_process_name(
  self : Configuration_Builder,
  process_name : String,
) -> Configuration_Builder {
  let args = m_configuration_builder__set_default_process_name.borrow_args(1)
  args.set_string(0, process_name)
  let value = m_configuration_builder__set_default_process_name.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_configuration_builder__set_default_process_name.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Configuration_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Configuration_Builder::from_jobject(obj)
  }
}

///|
let m_configuration_builder__set_execution_event_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Configuration$Builder", b"setExecutionEventListener", b"(Landroidx/work/ExecutionEventListener;)Landroidx/work/Configuration$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Configuration.Builder#setExecutionEventListener(androidx.work.ExecutionEventListener)>
pub fn[T : IsExecutionEventListener] Configuration_Builder::set_execution_event_listener(
  self : Configuration_Builder,
  listener : T,
) -> Configuration_Builder {
  let value = m_configuration_builder__set_execution_event_listener.invoke_obj_obj(
    self.0,
    listener.as_execution_event_listener().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Configuration_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Configuration_Builder::from_jobject(obj)
  }
}

///|
let m_configuration_builder__set_executor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Configuration$Builder", b"setExecutor", b"(Ljava/util/concurrent/Executor;)Landroidx/work/Configuration$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Configuration.Builder#setExecutor(java.util.concurrent.Executor)>
pub fn[T : @JavaUtilConcurrent.IsExecutor] Configuration_Builder::set_executor(
  self : Configuration_Builder,
  executor : T,
) -> Configuration_Builder {
  let value = m_configuration_builder__set_executor.invoke_obj_obj(
    self.0,
    executor.as_executor().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Configuration_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Configuration_Builder::from_jobject(obj)
  }
}

///|
let m_configuration_builder__set_greedy_scheduler_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Configuration$Builder", b"setGreedySchedulerEnabled", b"(Z)Landroidx/work/Configuration$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Configuration.Builder#setGreedySchedulerEnabled(boolean)>
pub fn Configuration_Builder::set_greedy_scheduler_enabled(
  self : Configuration_Builder,
  enabled : Bool,
) -> Configuration_Builder {
  let args = m_configuration_builder__set_greedy_scheduler_enabled.borrow_args(
    1,
  )
  args.set_bool(0, enabled)
  let value = m_configuration_builder__set_greedy_scheduler_enabled.invoke_obj(
    self.0,
    args,
  )
  m_configuration_builder__set_greedy_scheduler_enabled.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Configuration_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Configuration_Builder::from_jobject(obj)
  }
}

///|
let m_configuration_builder__set_initialization_exception_handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Configuration$Builder", b"setInitializationExceptionHandler", b"(Landroidx/core/util/Consumer;)Landroidx/work/Configuration$Builder;",
  false,
)

///|
/// signature: (Landroidx/core/util/Consumer<Ljava/lang/Throwable;>;)Landroidx/work/Configuration$Builder;
/// Docs: <https://developer.android.com/reference/androidx/work/Configuration.Builder#setInitializationExceptionHandler(androidx.core.util.Consumer)>
pub fn[T : @AndroidxCoreUtil.IsConsumer] Configuration_Builder::set_initialization_exception_handler(
  self : Configuration_Builder,
  exception_handler : T,
) -> Configuration_Builder {
  let value = m_configuration_builder__set_initialization_exception_handler.invoke_obj_obj(
    self.0,
    exception_handler.as_consumer().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Configuration_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Configuration_Builder::from_jobject(obj)
  }
}

///|
let m_configuration_builder__set_input_merger_factory : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Configuration$Builder", b"setInputMergerFactory", b"(Landroidx/work/InputMergerFactory;)Landroidx/work/Configuration$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Configuration.Builder#setInputMergerFactory(androidx.work.InputMergerFactory)>
pub fn[T : IsInputMergerFactory] Configuration_Builder::set_input_merger_factory(
  self : Configuration_Builder,
  input_merger_factory : T,
) -> Configuration_Builder {
  let value = m_configuration_builder__set_input_merger_factory.invoke_obj_obj(
    self.0,
    input_merger_factory.as_input_merger_factory().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Configuration_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Configuration_Builder::from_jobject(obj)
  }
}

///|
let m_configuration_builder__set_job_scheduler_job_id_range : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Configuration$Builder", b"setJobSchedulerJobIdRange", b"(II)Landroidx/work/Configuration$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Configuration.Builder#setJobSchedulerJobIdRange(int,%20int)>
pub fn Configuration_Builder::set_job_scheduler_job_id_range(
  self : Configuration_Builder,
  min_job_scheduler_id : Int32,
  max_job_scheduler_id : Int32,
) -> Configuration_Builder {
  let value = m_configuration_builder__set_job_scheduler_job_id_range.invoke_obj_i32_i32(
    self.0,
    min_job_scheduler_id,
    max_job_scheduler_id,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Configuration_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Configuration_Builder::from_jobject(obj)
  }
}

///|
let m_configuration_builder__set_marking_jobs_as_important_while_foreground : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Configuration$Builder", b"setMarkingJobsAsImportantWhileForeground",
  b"(Z)Landroidx/work/Configuration$Builder;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Configuration.Builder#setMarkingJobsAsImportantWhileForeground(boolean)>
pub fn Configuration_Builder::set_marking_jobs_as_important_while_foreground(
  self : Configuration_Builder,
  mark_as_important : Bool,
) -> Configuration_Builder {
  let args = m_configuration_builder__set_marking_jobs_as_important_while_foreground.borrow_args(
    1,
  )
  args.set_bool(0, mark_as_important)
  let value = m_configuration_builder__set_marking_jobs_as_important_while_foreground.invoke_obj(
    self.0,
    args,
  )
  m_configuration_builder__set_marking_jobs_as_important_while_foreground.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Configuration_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Configuration_Builder::from_jobject(obj)
  }
}

///|
let m_configuration_builder__set_max_scheduler_limit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Configuration$Builder", b"setMaxSchedulerLimit", b"(I)Landroidx/work/Configuration$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Configuration.Builder#setMaxSchedulerLimit(int)>
pub fn Configuration_Builder::set_max_scheduler_limit(
  self : Configuration_Builder,
  max_scheduler_limit : Int32,
) -> Configuration_Builder {
  let value = m_configuration_builder__set_max_scheduler_limit.invoke_obj_i32(
    self.0,
    max_scheduler_limit,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Configuration_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Configuration_Builder::from_jobject(obj)
  }
}

///|
let m_configuration_builder__set_minimum_logging_level : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Configuration$Builder", b"setMinimumLoggingLevel", b"(I)Landroidx/work/Configuration$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Configuration.Builder#setMinimumLoggingLevel(int)>
pub fn Configuration_Builder::set_minimum_logging_level(
  self : Configuration_Builder,
  logging_level : Int32,
) -> Configuration_Builder {
  let value = m_configuration_builder__set_minimum_logging_level.invoke_obj_i32(
    self.0,
    logging_level,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Configuration_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Configuration_Builder::from_jobject(obj)
  }
}

///|
let m_configuration_builder__set_remote_cancellation_propagation_fix_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Configuration$Builder", b"setRemoteCancellationPropagationFixEnabled",
  b"(Z)Landroidx/work/Configuration$Builder;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Configuration.Builder#setRemoteCancellationPropagationFixEnabled(boolean)>
pub fn Configuration_Builder::set_remote_cancellation_propagation_fix_enabled(
  self : Configuration_Builder,
  enabled : Bool,
) -> Configuration_Builder {
  let args = m_configuration_builder__set_remote_cancellation_propagation_fix_enabled.borrow_args(
    1,
  )
  args.set_bool(0, enabled)
  let value = m_configuration_builder__set_remote_cancellation_propagation_fix_enabled.invoke_obj(
    self.0,
    args,
  )
  m_configuration_builder__set_remote_cancellation_propagation_fix_enabled.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Configuration_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Configuration_Builder::from_jobject(obj)
  }
}

///|
let m_configuration_builder__set_remote_session_timeout_millis : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Configuration$Builder", b"setRemoteSessionTimeoutMillis", b"(J)Landroidx/work/Configuration$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Configuration.Builder#setRemoteSessionTimeoutMillis(long)>
pub fn Configuration_Builder::set_remote_session_timeout_millis(
  self : Configuration_Builder,
  timeout_millis : Int64,
) -> Configuration_Builder {
  let value = m_configuration_builder__set_remote_session_timeout_millis.invoke_obj_i64(
    self.0,
    timeout_millis,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Configuration_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Configuration_Builder::from_jobject(obj)
  }
}

///|
let m_configuration_builder__set_representative_jobs_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Configuration$Builder", b"setRepresentativeJobsEnabled", b"(Z)Landroidx/work/Configuration$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Configuration.Builder#setRepresentativeJobsEnabled(boolean)>
pub fn Configuration_Builder::set_representative_jobs_enabled(
  self : Configuration_Builder,
  enabled : Bool,
) -> Configuration_Builder {
  let args = m_configuration_builder__set_representative_jobs_enabled.borrow_args(
    1,
  )
  args.set_bool(0, enabled)
  let value = m_configuration_builder__set_representative_jobs_enabled.invoke_obj(
    self.0,
    args,
  )
  m_configuration_builder__set_representative_jobs_enabled.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Configuration_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Configuration_Builder::from_jobject(obj)
  }
}

///|
let m_configuration_builder__set_runnable_scheduler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Configuration$Builder", b"setRunnableScheduler", b"(Landroidx/work/RunnableScheduler;)Landroidx/work/Configuration$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Configuration.Builder#setRunnableScheduler(androidx.work.RunnableScheduler)>
pub fn[T : IsRunnableScheduler] Configuration_Builder::set_runnable_scheduler(
  self : Configuration_Builder,
  runnable_scheduler : T,
) -> Configuration_Builder {
  let value = m_configuration_builder__set_runnable_scheduler.invoke_obj_obj(
    self.0,
    runnable_scheduler.as_runnable_scheduler().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Configuration_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Configuration_Builder::from_jobject(obj)
  }
}

///|
let m_configuration_builder__set_schedule_event_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Configuration$Builder", b"setScheduleEventListener", b"(Landroidx/work/ScheduleEventListener;)Landroidx/work/Configuration$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Configuration.Builder#setScheduleEventListener(androidx.work.ScheduleEventListener)>
pub fn[T : IsScheduleEventListener] Configuration_Builder::set_schedule_event_listener(
  self : Configuration_Builder,
  listener : T,
) -> Configuration_Builder {
  let value = m_configuration_builder__set_schedule_event_listener.invoke_obj_obj(
    self.0,
    listener.as_schedule_event_listener().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Configuration_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Configuration_Builder::from_jobject(obj)
  }
}

///|
let m_configuration_builder__set_scheduling_exception_handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Configuration$Builder", b"setSchedulingExceptionHandler", b"(Landroidx/core/util/Consumer;)Landroidx/work/Configuration$Builder;",
  false,
)

///|
/// signature: (Landroidx/core/util/Consumer<Ljava/lang/Throwable;>;)Landroidx/work/Configuration$Builder;
/// Docs: <https://developer.android.com/reference/androidx/work/Configuration.Builder#setSchedulingExceptionHandler(androidx.core.util.Consumer)>
pub fn[T : @AndroidxCoreUtil.IsConsumer] Configuration_Builder::set_scheduling_exception_handler(
  self : Configuration_Builder,
  scheduling_exception_handler : T,
) -> Configuration_Builder {
  let value = m_configuration_builder__set_scheduling_exception_handler.invoke_obj_obj(
    self.0,
    scheduling_exception_handler.as_consumer().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Configuration_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Configuration_Builder::from_jobject(obj)
  }
}

///|
let m_configuration_builder__set_task_executor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Configuration$Builder", b"setTaskExecutor", b"(Ljava/util/concurrent/Executor;)Landroidx/work/Configuration$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Configuration.Builder#setTaskExecutor(java.util.concurrent.Executor)>
pub fn[T : @JavaUtilConcurrent.IsExecutor] Configuration_Builder::set_task_executor(
  self : Configuration_Builder,
  task_executor : T,
) -> Configuration_Builder {
  let value = m_configuration_builder__set_task_executor.invoke_obj_obj(
    self.0,
    task_executor.as_executor().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Configuration_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Configuration_Builder::from_jobject(obj)
  }
}

///|
let m_configuration_builder__set_tracer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Configuration$Builder", b"setTracer", b"(Landroidx/work/Tracer;)Landroidx/work/Configuration$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Configuration.Builder#setTracer(androidx.work.Tracer)>
pub fn[T : IsTracer] Configuration_Builder::set_tracer(
  self : Configuration_Builder,
  tracer : T,
) -> Configuration_Builder {
  let value = m_configuration_builder__set_tracer.invoke_obj_obj(
    self.0,
    tracer.as_tracer().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Configuration_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Configuration_Builder::from_jobject(obj)
  }
}

///|
let m_configuration_builder__set_worker_coroutine_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Configuration$Builder", b"setWorkerCoroutineContext", b"(Lkotlin/coroutines/CoroutineContext;)Landroidx/work/Configuration$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Configuration.Builder#setWorkerCoroutineContext(kotlin.coroutines.CoroutineContext)>
pub fn[T : @KotlinCoroutines.IsCoroutineContext] Configuration_Builder::set_worker_coroutine_context(
  self : Configuration_Builder,
  context : T,
) -> Configuration_Builder {
  let value = m_configuration_builder__set_worker_coroutine_context.invoke_obj_obj(
    self.0,
    context.as_coroutine_context().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Configuration_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Configuration_Builder::from_jobject(obj)
  }
}

///|
let m_configuration_builder__set_worker_execution_exception_handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Configuration$Builder", b"setWorkerExecutionExceptionHandler",
  b"(Landroidx/core/util/Consumer;)Landroidx/work/Configuration$Builder;", false,
)

///|
/// signature: (Landroidx/core/util/Consumer<Landroidx/work/WorkerExceptionInfo;>;)Landroidx/work/Configuration$Builder;
/// Docs: <https://developer.android.com/reference/androidx/work/Configuration.Builder#setWorkerExecutionExceptionHandler(androidx.core.util.Consumer)>
pub fn[T : @AndroidxCoreUtil.IsConsumer] Configuration_Builder::set_worker_execution_exception_handler(
  self : Configuration_Builder,
  worker_exception_handler : T,
) -> Configuration_Builder {
  let value = m_configuration_builder__set_worker_execution_exception_handler.invoke_obj_obj(
    self.0,
    worker_exception_handler.as_consumer().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Configuration_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Configuration_Builder::from_jobject(obj)
  }
}

///|
let m_configuration_builder__set_worker_factory : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Configuration$Builder", b"setWorkerFactory", b"(Landroidx/work/WorkerFactory;)Landroidx/work/Configuration$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Configuration.Builder#setWorkerFactory(androidx.work.WorkerFactory)>
pub fn[T : IsWorkerFactory] Configuration_Builder::set_worker_factory(
  self : Configuration_Builder,
  worker_factory : T,
) -> Configuration_Builder {
  let value = m_configuration_builder__set_worker_factory.invoke_obj_obj(
    self.0,
    worker_factory.as_worker_factory().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Configuration_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Configuration_Builder::from_jobject(obj)
  }
}

///|
let m_configuration_builder__set_worker_initialization_exception_handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Configuration$Builder", b"setWorkerInitializationExceptionHandler",
  b"(Landroidx/core/util/Consumer;)Landroidx/work/Configuration$Builder;", false,
)

///|
/// signature: (Landroidx/core/util/Consumer<Landroidx/work/WorkerExceptionInfo;>;)Landroidx/work/Configuration$Builder;
/// Docs: <https://developer.android.com/reference/androidx/work/Configuration.Builder#setWorkerInitializationExceptionHandler(androidx.core.util.Consumer)>
pub fn[T : @AndroidxCoreUtil.IsConsumer] Configuration_Builder::set_worker_initialization_exception_handler(
  self : Configuration_Builder,
  worker_exception_handler : T,
) -> Configuration_Builder {
  let value = m_configuration_builder__set_worker_initialization_exception_handler.invoke_obj_obj(
    self.0,
    worker_exception_handler.as_consumer().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Configuration_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Configuration_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Configuration_Builder::cast(
  obj : T,
) -> Configuration_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
