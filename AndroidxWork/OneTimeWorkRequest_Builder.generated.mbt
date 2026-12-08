///|
/// signature: Landroidx/work/WorkRequest$Builder<Landroidx/work/OneTimeWorkRequest$Builder;Landroidx/work/OneTimeWorkRequest;>;
/// Docs: <https://developer.android.com/reference/androidx/work/OneTimeWorkRequest.Builder>
/// java: androidx.work.OneTimeWorkRequest$Builder
pub struct OneTimeWorkRequest_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for OneTimeWorkRequest_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for OneTimeWorkRequest_Builder with fn from_jobject(
  obj,
) {
  OneTimeWorkRequest_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for OneTimeWorkRequest_Builder with fn static_class_name() {
  Some(b"androidx/work/OneTimeWorkRequest$Builder")
}

///|
pub impl Eq for OneTimeWorkRequest_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for OneTimeWorkRequest_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for OneTimeWorkRequest_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend OneTimeWorkRequest_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend OneTimeWorkRequest_Builder with Eq::{equal, not_equal}

///|
pub extend OneTimeWorkRequest_Builder with Hash::{hash_combine, hash}

///|
pub extend OneTimeWorkRequest_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for OneTimeWorkRequest_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "OneTimeWorkRequest_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend OneTimeWorkRequest_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsOneTimeWorkRequest_Builder {
  fn as_one_time_work_request_builder(Self) -> OneTimeWorkRequest_Builder
}

///|
pub impl IsOneTimeWorkRequest_Builder for OneTimeWorkRequest_Builder with fn as_one_time_work_request_builder(
  self,
) {
  self
}

///|
pub extend OneTimeWorkRequest_Builder with IsOneTimeWorkRequest_Builder::{
  as_one_time_work_request_builder,
}

///|
pub impl IsWorkRequest_Builder for OneTimeWorkRequest_Builder with fn as_work_request_builder(
  self,
) {
  WorkRequest_Builder::from_jobject(self.0)
}

///|
pub extend OneTimeWorkRequest_Builder with IsWorkRequest_Builder::{
  as_work_request_builder,
}

///|
pub impl @JavaLang.IsObject for OneTimeWorkRequest_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend OneTimeWorkRequest_Builder with @JavaLang.IsObject::{as_object}

///|
let m_one_time_work_request_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/OneTimeWorkRequest$Builder", b"<init>", b"(Ljava/lang/Class;)V",
  false,
)

///|
/// signature: (Ljava/lang/Class<+Landroidx/work/ListenableWorker;>;)V
/// Docs: <https://developer.android.com/reference/androidx/work/OneTimeWorkRequest.Builder#Builder(java.lang.Class)>
pub fn[T : @JavaLang.IsClass] OneTimeWorkRequest_Builder::new(
  worker_class : T,
) -> OneTimeWorkRequest_Builder {
  let made = m_one_time_work_request_builder__new.invoke_new_obj(
    worker_class.as_class().as_jobject(),
  )
  match made {
    Some(obj) => OneTimeWorkRequest_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      OneTimeWorkRequest_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_one_time_work_request_builder__new_k_class : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/OneTimeWorkRequest$Builder", b"<init>", b"(Lkotlin/reflect/KClass;)V",
  false,
)

///|
/// signature: (Lkotlin/reflect/KClass<+Landroidx/work/ListenableWorker;>;)V
/// Docs: <https://developer.android.com/reference/androidx/work/OneTimeWorkRequest.Builder#Builder(kotlin.reflect.KClass)>
pub fn[T : @KotlinReflect.IsKClass] OneTimeWorkRequest_Builder::new_k_class(
  worker_class : T,
) -> OneTimeWorkRequest_Builder {
  let made = m_one_time_work_request_builder__new_k_class.invoke_new_obj(
    worker_class.as_k_class().as_jobject(),
  )
  match made {
    Some(obj) => OneTimeWorkRequest_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      OneTimeWorkRequest_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_one_time_work_request_builder__set_input_merger : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/OneTimeWorkRequest$Builder", b"setInputMerger", b"(Ljava/lang/Class;)Landroidx/work/OneTimeWorkRequest$Builder;",
  false,
)

///|
/// signature: (Ljava/lang/Class<+Landroidx/work/InputMerger;>;)Landroidx/work/OneTimeWorkRequest$Builder;
/// Docs: <https://developer.android.com/reference/androidx/work/OneTimeWorkRequest.Builder#setInputMerger(java.lang.Class)>
pub fn[T : @JavaLang.IsClass] OneTimeWorkRequest_Builder::set_input_merger(
  self : OneTimeWorkRequest_Builder,
  input_merger : T,
) -> OneTimeWorkRequest_Builder {
  let value = m_one_time_work_request_builder__set_input_merger.invoke_obj_obj(
    self.0,
    input_merger.as_class().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      OneTimeWorkRequest_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => OneTimeWorkRequest_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] OneTimeWorkRequest_Builder::cast(
  obj : T,
) -> OneTimeWorkRequest_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// signature: (Ljava/util/UUID;)TB;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkRequest.Builder#setId(java.util.UUID)>
pub fn[T : @JavaUtil.IsUUID] OneTimeWorkRequest_Builder::set_id(
  self : OneTimeWorkRequest_Builder,
  id : T,
) -> OneTimeWorkRequest_Builder {
  let super_ : WorkRequest_Builder[
    OneTimeWorkRequest_Builder,
    OneTimeWorkRequest,
  ] = WorkRequest_Builder::from_jobject(self.0)
  super_.set_id(id)
}

///|
/// signature: (Landroidx/work/BackoffPolicy;JLjava/util/concurrent/TimeUnit;)TB;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkRequest.Builder#setBackoffCriteria(androidx.work.BackoffPolicy,%20long,%20java.util.concurrent.TimeUnit)>
pub fn[T0 : IsBackoffPolicy, T2 : @JavaUtilConcurrent.IsTimeUnit] OneTimeWorkRequest_Builder::set_backoff_criteria_long_time_unit(
  self : OneTimeWorkRequest_Builder,
  backoff_policy : T0,
  backoff_delay : Int64,
  time_unit : T2,
) -> OneTimeWorkRequest_Builder {
  let super_ : WorkRequest_Builder[
    OneTimeWorkRequest_Builder,
    OneTimeWorkRequest,
  ] = WorkRequest_Builder::from_jobject(self.0)
  super_.set_backoff_criteria_long_time_unit(
    backoff_policy, backoff_delay, time_unit,
  )
}

///|
/// signature: (Landroidx/work/BackoffPolicy;Ljava/time/Duration;)TB;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkRequest.Builder#setBackoffCriteria(androidx.work.BackoffPolicy,%20java.time.Duration)>
pub fn[T0 : IsBackoffPolicy, T1 : @JavaTime.IsDuration] OneTimeWorkRequest_Builder::set_backoff_criteria(
  self : OneTimeWorkRequest_Builder,
  backoff_policy : T0,
  duration : T1,
) -> OneTimeWorkRequest_Builder {
  let super_ : WorkRequest_Builder[
    OneTimeWorkRequest_Builder,
    OneTimeWorkRequest,
  ] = WorkRequest_Builder::from_jobject(self.0)
  super_.set_backoff_criteria(backoff_policy, duration)
}

///|
/// signature: (Landroidx/work/Constraints;)TB;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkRequest.Builder#setConstraints(androidx.work.Constraints)>
pub fn[T : IsConstraints] OneTimeWorkRequest_Builder::set_constraints(
  self : OneTimeWorkRequest_Builder,
  constraints : T,
) -> OneTimeWorkRequest_Builder {
  let super_ : WorkRequest_Builder[
    OneTimeWorkRequest_Builder,
    OneTimeWorkRequest,
  ] = WorkRequest_Builder::from_jobject(self.0)
  super_.set_constraints(constraints)
}

///|
/// signature: (Landroidx/work/Data;)TB;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkRequest.Builder#setInputData(androidx.work.Data)>
pub fn[T : IsData] OneTimeWorkRequest_Builder::set_input_data(
  self : OneTimeWorkRequest_Builder,
  input_data : T,
) -> OneTimeWorkRequest_Builder {
  let super_ : WorkRequest_Builder[
    OneTimeWorkRequest_Builder,
    OneTimeWorkRequest,
  ] = WorkRequest_Builder::from_jobject(self.0)
  super_.set_input_data(input_data)
}

///|
/// signature: (Ljava/lang/String;)TB;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkRequest.Builder#addTag(java.lang.String)>
pub fn OneTimeWorkRequest_Builder::add_tag(
  self : OneTimeWorkRequest_Builder,
  tag : String,
) -> OneTimeWorkRequest_Builder {
  let super_ : WorkRequest_Builder[
    OneTimeWorkRequest_Builder,
    OneTimeWorkRequest,
  ] = WorkRequest_Builder::from_jobject(self.0)
  super_.add_tag(tag)
}

///|
/// signature: (Ljava/lang/String;)TB;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkRequest.Builder#setTraceTag(java.lang.String)>
pub fn OneTimeWorkRequest_Builder::set_trace_tag(
  self : OneTimeWorkRequest_Builder,
  trace_tag : String,
) -> OneTimeWorkRequest_Builder {
  let super_ : WorkRequest_Builder[
    OneTimeWorkRequest_Builder,
    OneTimeWorkRequest,
  ] = WorkRequest_Builder::from_jobject(self.0)
  super_.set_trace_tag(trace_tag)
}

///|
/// signature: (JLjava/util/concurrent/TimeUnit;)TB;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkRequest.Builder#keepResultsForAtLeast(long,%20java.util.concurrent.TimeUnit)>
pub fn[T : @JavaUtilConcurrent.IsTimeUnit] OneTimeWorkRequest_Builder::keep_results_for_at_least_long_time_unit(
  self : OneTimeWorkRequest_Builder,
  duration : Int64,
  time_unit : T,
) -> OneTimeWorkRequest_Builder {
  let super_ : WorkRequest_Builder[
    OneTimeWorkRequest_Builder,
    OneTimeWorkRequest,
  ] = WorkRequest_Builder::from_jobject(self.0)
  super_.keep_results_for_at_least_long_time_unit(duration, time_unit)
}

///|
/// signature: ()TB;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkRequest.Builder#setBackoffForSystemInterruptions()>
pub fn OneTimeWorkRequest_Builder::set_backoff_for_system_interruptions(
  self : OneTimeWorkRequest_Builder,
) -> OneTimeWorkRequest_Builder {
  let super_ : WorkRequest_Builder[
    OneTimeWorkRequest_Builder,
    OneTimeWorkRequest,
  ] = WorkRequest_Builder::from_jobject(self.0)
  super_.set_backoff_for_system_interruptions()
}

///|
/// signature: (Ljava/time/Duration;)TB;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkRequest.Builder#keepResultsForAtLeast(java.time.Duration)>
pub fn[T : @JavaTime.IsDuration] OneTimeWorkRequest_Builder::keep_results_for_at_least(
  self : OneTimeWorkRequest_Builder,
  duration : T,
) -> OneTimeWorkRequest_Builder {
  let super_ : WorkRequest_Builder[
    OneTimeWorkRequest_Builder,
    OneTimeWorkRequest,
  ] = WorkRequest_Builder::from_jobject(self.0)
  super_.keep_results_for_at_least(duration)
}

///|
/// signature: (JLjava/util/concurrent/TimeUnit;)TB;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkRequest.Builder#setInitialDelay(long,%20java.util.concurrent.TimeUnit)>
pub fn[T : @JavaUtilConcurrent.IsTimeUnit] OneTimeWorkRequest_Builder::set_initial_delay_long_time_unit(
  self : OneTimeWorkRequest_Builder,
  duration : Int64,
  time_unit : T,
) -> OneTimeWorkRequest_Builder {
  let super_ : WorkRequest_Builder[
    OneTimeWorkRequest_Builder,
    OneTimeWorkRequest,
  ] = WorkRequest_Builder::from_jobject(self.0)
  super_.set_initial_delay_long_time_unit(duration, time_unit)
}

///|
/// signature: (Ljava/time/Duration;)TB;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkRequest.Builder#setInitialDelay(java.time.Duration)>
pub fn[T : @JavaTime.IsDuration] OneTimeWorkRequest_Builder::set_initial_delay(
  self : OneTimeWorkRequest_Builder,
  duration : T,
) -> OneTimeWorkRequest_Builder {
  let super_ : WorkRequest_Builder[
    OneTimeWorkRequest_Builder,
    OneTimeWorkRequest,
  ] = WorkRequest_Builder::from_jobject(self.0)
  super_.set_initial_delay(duration)
}

///|
/// signature: (Landroidx/work/OutOfQuotaPolicy;)TB;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkRequest.Builder#setExpedited(androidx.work.OutOfQuotaPolicy)>
pub fn[T : IsOutOfQuotaPolicy] OneTimeWorkRequest_Builder::set_expedited(
  self : OneTimeWorkRequest_Builder,
  policy : T,
) -> OneTimeWorkRequest_Builder {
  let super_ : WorkRequest_Builder[
    OneTimeWorkRequest_Builder,
    OneTimeWorkRequest,
  ] = WorkRequest_Builder::from_jobject(self.0)
  super_.set_expedited(policy)
}

///|
/// signature: ()TW;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkRequest.Builder#build()>
pub fn OneTimeWorkRequest_Builder::build(
  self : OneTimeWorkRequest_Builder,
) -> OneTimeWorkRequest {
  let super_ : WorkRequest_Builder[
    OneTimeWorkRequest_Builder,
    OneTimeWorkRequest,
  ] = WorkRequest_Builder::from_jobject(self.0)
  super_.build()
}

///|
/// signature: (Landroidx/work/WorkInfo$State;)TB;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkRequest.Builder#setInitialState(androidx.work.WorkInfo.State)>
pub fn[T : IsWorkInfo_State] OneTimeWorkRequest_Builder::set_initial_state(
  self : OneTimeWorkRequest_Builder,
  state : T,
) -> OneTimeWorkRequest_Builder {
  let super_ : WorkRequest_Builder[
    OneTimeWorkRequest_Builder,
    OneTimeWorkRequest,
  ] = WorkRequest_Builder::from_jobject(self.0)
  super_.set_initial_state(state)
}

///|
/// signature: (I)TB;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkRequest.Builder#setInitialRunAttemptCount(int)>
pub fn OneTimeWorkRequest_Builder::set_initial_run_attempt_count(
  self : OneTimeWorkRequest_Builder,
  run_attempt_count : Int32,
) -> OneTimeWorkRequest_Builder {
  let super_ : WorkRequest_Builder[
    OneTimeWorkRequest_Builder,
    OneTimeWorkRequest,
  ] = WorkRequest_Builder::from_jobject(self.0)
  super_.set_initial_run_attempt_count(run_attempt_count)
}

///|
/// signature: (JLjava/util/concurrent/TimeUnit;)TB;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkRequest.Builder#setLastEnqueueTime(long,%20java.util.concurrent.TimeUnit)>
pub fn[T : @JavaUtilConcurrent.IsTimeUnit] OneTimeWorkRequest_Builder::set_last_enqueue_time(
  self : OneTimeWorkRequest_Builder,
  last_enqueue_time : Int64,
  time_unit : T,
) -> OneTimeWorkRequest_Builder {
  let super_ : WorkRequest_Builder[
    OneTimeWorkRequest_Builder,
    OneTimeWorkRequest,
  ] = WorkRequest_Builder::from_jobject(self.0)
  super_.set_last_enqueue_time(last_enqueue_time, time_unit)
}

///|
/// signature: (JLjava/util/concurrent/TimeUnit;)TB;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkRequest.Builder#setScheduleRequestedAt(long,%20java.util.concurrent.TimeUnit)>
pub fn[T : @JavaUtilConcurrent.IsTimeUnit] OneTimeWorkRequest_Builder::set_schedule_requested_at(
  self : OneTimeWorkRequest_Builder,
  schedule_requested_at : Int64,
  time_unit : T,
) -> OneTimeWorkRequest_Builder {
  let super_ : WorkRequest_Builder[
    OneTimeWorkRequest_Builder,
    OneTimeWorkRequest,
  ] = WorkRequest_Builder::from_jobject(self.0)
  super_.set_schedule_requested_at(schedule_requested_at, time_unit)
}
