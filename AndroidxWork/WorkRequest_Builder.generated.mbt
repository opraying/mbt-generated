///|
/// signature: <B:Landroidx/work/WorkRequest$Builder<TB;*>;W:Landroidx/work/WorkRequest;>Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkRequest.Builder>
/// java: androidx.work.WorkRequest$Builder
pub struct WorkRequest_Builder[B, W](@JniRuntime.JObject)

///|
pub impl[B, W] @JniRuntime.JavaObject for WorkRequest_Builder[B, W] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[B, W] @JniRuntime.JavaObject for WorkRequest_Builder[B, W] with fn from_jobject(
  obj,
) {
  WorkRequest_Builder(obj)
}

///|
pub impl[B, W] @JniRuntime.JavaObject for WorkRequest_Builder[B, W] with fn static_class_name() {
  Some(b"androidx/work/WorkRequest$Builder")
}

///|
pub impl[B, W] Eq for WorkRequest_Builder[B, W] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[B, W] Hash for WorkRequest_Builder[B, W] with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[B, W] Show for WorkRequest_Builder[B, W] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WorkRequest_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WorkRequest_Builder with Eq::{equal, not_equal}

///|
pub extend WorkRequest_Builder with Hash::{hash_combine, hash}

///|
pub extend WorkRequest_Builder with Show::{output, to_string}

///|
pub impl[B, W] @debug.Debug for WorkRequest_Builder[B, W] with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WorkRequest_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WorkRequest_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsWorkRequest_Builder {
  fn as_work_request_builder(Self) -> WorkRequest_Builder[
    @JniRuntime.JObject,
    @JniRuntime.JObject,
  ]
}

///|
pub impl[B, W] IsWorkRequest_Builder for WorkRequest_Builder[B, W] with fn as_work_request_builder(
  self,
) {
  WorkRequest_Builder::from_jobject(self.0)
}

///|
pub extend WorkRequest_Builder with IsWorkRequest_Builder::{
  as_work_request_builder,
}

///|
pub impl[B, W] @JavaLang.IsObject for WorkRequest_Builder[B, W] with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WorkRequest_Builder with @JavaLang.IsObject::{as_object}

///|
let m_work_request_builder__add_tag : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkRequest$Builder", b"addTag", b"(Ljava/lang/String;)Landroidx/work/WorkRequest$Builder;",
  false,
)

///|
/// signature: (Ljava/lang/String;)TB;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkRequest.Builder#addTag(java.lang.String)>
pub fn[B : @JniRuntime.JavaObject, W] WorkRequest_Builder::add_tag(
  self : WorkRequest_Builder[B, W],
  tag : String,
) -> B {
  let args = m_work_request_builder__add_tag.borrow_args(1)
  args.set_string(0, tag)
  let value = m_work_request_builder__add_tag.invoke_obj(self.0, args)
  args.drop_locals()
  m_work_request_builder__add_tag.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      B::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => B::from_jobject(obj)
  }
}

///|
let m_work_request_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkRequest$Builder", b"build", b"()Landroidx/work/WorkRequest;",
  false,
)

///|
/// signature: ()TW;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkRequest.Builder#build()>
pub fn[B, W : @JniRuntime.JavaObject] WorkRequest_Builder::build(
  self : WorkRequest_Builder[B, W],
) -> W {
  let value = m_work_request_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      W::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => W::from_jobject(obj)
  }
}

///|
let m_work_request_builder__keep_results_for_at_least : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkRequest$Builder", b"keepResultsForAtLeast", b"(Ljava/time/Duration;)Landroidx/work/WorkRequest$Builder;",
  false,
)

///|
/// signature: (Ljava/time/Duration;)TB;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkRequest.Builder#keepResultsForAtLeast(java.time.Duration)>
pub fn[B : @JniRuntime.JavaObject, W, T : @JavaTime.IsDuration] WorkRequest_Builder::keep_results_for_at_least(
  self : WorkRequest_Builder[B, W],
  duration : T,
) -> B {
  let value = m_work_request_builder__keep_results_for_at_least.invoke_obj_obj(
    self.0,
    duration.as_duration().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      B::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => B::from_jobject(obj)
  }
}

///|
let m_work_request_builder__keep_results_for_at_least_long_time_unit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkRequest$Builder", b"keepResultsForAtLeast", b"(JLjava/util/concurrent/TimeUnit;)Landroidx/work/WorkRequest$Builder;",
  false,
)

///|
/// signature: (JLjava/util/concurrent/TimeUnit;)TB;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkRequest.Builder#keepResultsForAtLeast(long,%20java.util.concurrent.TimeUnit)>
pub fn[B : @JniRuntime.JavaObject, W, T : @JavaUtilConcurrent.IsTimeUnit] WorkRequest_Builder::keep_results_for_at_least_long_time_unit(
  self : WorkRequest_Builder[B, W],
  duration : Int64,
  time_unit : T,
) -> B {
  let args = m_work_request_builder__keep_results_for_at_least_long_time_unit.borrow_args(
    2,
  )
  args.set_i64(0, duration)
  let held1 = time_unit.as_time_unit().as_jobject()
  args.set_obj(1, held1)
  let value = m_work_request_builder__keep_results_for_at_least_long_time_unit.invoke_obj(
    self.0,
    args,
  )
  m_work_request_builder__keep_results_for_at_least_long_time_unit.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      B::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => B::from_jobject(obj)
  }
}

///|
let m_work_request_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkRequest$Builder", b"<init>", b"(Ljava/lang/Class;)V", false,
)

///|
/// signature: (Ljava/lang/Class<+Landroidx/work/ListenableWorker;>;)V
/// Docs: <https://developer.android.com/reference/androidx/work/WorkRequest.Builder#Builder(java.lang.Class)>
pub fn[B, W, T : @JavaLang.IsClass] WorkRequest_Builder::new(
  worker_class : T,
) -> WorkRequest_Builder[B, W] {
  let made = m_work_request_builder__new.invoke_new_obj(
    worker_class.as_class().as_jobject(),
  )
  match made {
    Some(obj) => WorkRequest_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WorkRequest_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_work_request_builder__set_backoff_criteria : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkRequest$Builder", b"setBackoffCriteria", b"(Landroidx/work/BackoffPolicy;Ljava/time/Duration;)Landroidx/work/WorkRequest$Builder;",
  false,
)

///|
/// signature: (Landroidx/work/BackoffPolicy;Ljava/time/Duration;)TB;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkRequest.Builder#setBackoffCriteria(androidx.work.BackoffPolicy,%20java.time.Duration)>
pub fn[
  B : @JniRuntime.JavaObject,
  W,
  T0 : IsBackoffPolicy,
  T1 : @JavaTime.IsDuration,
] WorkRequest_Builder::set_backoff_criteria(
  self : WorkRequest_Builder[B, W],
  backoff_policy : T0,
  duration : T1,
) -> B {
  let value = m_work_request_builder__set_backoff_criteria.invoke_obj_obj_obj(
    self.0,
    backoff_policy.as_backoff_policy().as_jobject(),
    duration.as_duration().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      B::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => B::from_jobject(obj)
  }
}

///|
let m_work_request_builder__set_backoff_criteria_long_time_unit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkRequest$Builder", b"setBackoffCriteria", b"(Landroidx/work/BackoffPolicy;JLjava/util/concurrent/TimeUnit;)Landroidx/work/WorkRequest$Builder;",
  false,
)

///|
/// signature: (Landroidx/work/BackoffPolicy;JLjava/util/concurrent/TimeUnit;)TB;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkRequest.Builder#setBackoffCriteria(androidx.work.BackoffPolicy,%20long,%20java.util.concurrent.TimeUnit)>
pub fn[
  B : @JniRuntime.JavaObject,
  W,
  T0 : IsBackoffPolicy,
  T2 : @JavaUtilConcurrent.IsTimeUnit,
] WorkRequest_Builder::set_backoff_criteria_long_time_unit(
  self : WorkRequest_Builder[B, W],
  backoff_policy : T0,
  backoff_delay : Int64,
  time_unit : T2,
) -> B {
  let args = m_work_request_builder__set_backoff_criteria_long_time_unit.borrow_args(
    3,
  )
  let held0 = backoff_policy.as_backoff_policy().as_jobject()
  args.set_obj(0, held0)
  args.set_i64(1, backoff_delay)
  let held2 = time_unit.as_time_unit().as_jobject()
  args.set_obj(2, held2)
  let value = m_work_request_builder__set_backoff_criteria_long_time_unit.invoke_obj(
    self.0,
    args,
  )
  m_work_request_builder__set_backoff_criteria_long_time_unit.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      B::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => B::from_jobject(obj)
  }
}

///|
let m_work_request_builder__set_backoff_for_system_interruptions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkRequest$Builder", b"setBackoffForSystemInterruptions", b"()Landroidx/work/WorkRequest$Builder;",
  false,
)

///|
/// signature: ()TB;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkRequest.Builder#setBackoffForSystemInterruptions()>
pub fn[B : @JniRuntime.JavaObject, W] WorkRequest_Builder::set_backoff_for_system_interruptions(
  self : WorkRequest_Builder[B, W],
) -> B {
  let value = m_work_request_builder__set_backoff_for_system_interruptions.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      B::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => B::from_jobject(obj)
  }
}

///|
let m_work_request_builder__set_constraints : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkRequest$Builder", b"setConstraints", b"(Landroidx/work/Constraints;)Landroidx/work/WorkRequest$Builder;",
  false,
)

///|
/// signature: (Landroidx/work/Constraints;)TB;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkRequest.Builder#setConstraints(androidx.work.Constraints)>
pub fn[B : @JniRuntime.JavaObject, W, T : IsConstraints] WorkRequest_Builder::set_constraints(
  self : WorkRequest_Builder[B, W],
  constraints : T,
) -> B {
  let value = m_work_request_builder__set_constraints.invoke_obj_obj(
    self.0,
    constraints.as_constraints().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      B::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => B::from_jobject(obj)
  }
}

///|
let m_work_request_builder__set_expedited : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkRequest$Builder", b"setExpedited", b"(Landroidx/work/OutOfQuotaPolicy;)Landroidx/work/WorkRequest$Builder;",
  false,
)

///|
/// signature: (Landroidx/work/OutOfQuotaPolicy;)TB;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkRequest.Builder#setExpedited(androidx.work.OutOfQuotaPolicy)>
pub fn[B : @JniRuntime.JavaObject, W, T : IsOutOfQuotaPolicy] WorkRequest_Builder::set_expedited(
  self : WorkRequest_Builder[B, W],
  policy : T,
) -> B {
  let value = m_work_request_builder__set_expedited.invoke_obj_obj(
    self.0,
    policy.as_out_of_quota_policy().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      B::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => B::from_jobject(obj)
  }
}

///|
let m_work_request_builder__set_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkRequest$Builder", b"setId", b"(Ljava/util/UUID;)Landroidx/work/WorkRequest$Builder;",
  false,
)

///|
/// signature: (Ljava/util/UUID;)TB;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkRequest.Builder#setId(java.util.UUID)>
pub fn[B : @JniRuntime.JavaObject, W, T : @JavaUtil.IsUUID] WorkRequest_Builder::set_id(
  self : WorkRequest_Builder[B, W],
  id : T,
) -> B {
  let value = m_work_request_builder__set_id.invoke_obj_obj(
    self.0,
    id.as_uuid().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      B::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => B::from_jobject(obj)
  }
}

///|
let m_work_request_builder__set_initial_delay : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkRequest$Builder", b"setInitialDelay", b"(Ljava/time/Duration;)Landroidx/work/WorkRequest$Builder;",
  false,
)

///|
/// signature: (Ljava/time/Duration;)TB;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkRequest.Builder#setInitialDelay(java.time.Duration)>
pub fn[B : @JniRuntime.JavaObject, W, T : @JavaTime.IsDuration] WorkRequest_Builder::set_initial_delay(
  self : WorkRequest_Builder[B, W],
  duration : T,
) -> B {
  let value = m_work_request_builder__set_initial_delay.invoke_obj_obj(
    self.0,
    duration.as_duration().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      B::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => B::from_jobject(obj)
  }
}

///|
let m_work_request_builder__set_initial_delay_long_time_unit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkRequest$Builder", b"setInitialDelay", b"(JLjava/util/concurrent/TimeUnit;)Landroidx/work/WorkRequest$Builder;",
  false,
)

///|
/// signature: (JLjava/util/concurrent/TimeUnit;)TB;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkRequest.Builder#setInitialDelay(long,%20java.util.concurrent.TimeUnit)>
pub fn[B : @JniRuntime.JavaObject, W, T : @JavaUtilConcurrent.IsTimeUnit] WorkRequest_Builder::set_initial_delay_long_time_unit(
  self : WorkRequest_Builder[B, W],
  duration : Int64,
  time_unit : T,
) -> B {
  let args = m_work_request_builder__set_initial_delay_long_time_unit.borrow_args(
    2,
  )
  args.set_i64(0, duration)
  let held1 = time_unit.as_time_unit().as_jobject()
  args.set_obj(1, held1)
  let value = m_work_request_builder__set_initial_delay_long_time_unit.invoke_obj(
    self.0,
    args,
  )
  m_work_request_builder__set_initial_delay_long_time_unit.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      B::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => B::from_jobject(obj)
  }
}

///|
let m_work_request_builder__set_initial_run_attempt_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkRequest$Builder", b"setInitialRunAttemptCount", b"(I)Landroidx/work/WorkRequest$Builder;",
  false,
)

///|
/// signature: (I)TB;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkRequest.Builder#setInitialRunAttemptCount(int)>
pub fn[B : @JniRuntime.JavaObject, W] WorkRequest_Builder::set_initial_run_attempt_count(
  self : WorkRequest_Builder[B, W],
  run_attempt_count : Int32,
) -> B {
  let value = m_work_request_builder__set_initial_run_attempt_count.invoke_obj_i32(
    self.0,
    run_attempt_count,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      B::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => B::from_jobject(obj)
  }
}

///|
let m_work_request_builder__set_initial_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkRequest$Builder", b"setInitialState", b"(Landroidx/work/WorkInfo$State;)Landroidx/work/WorkRequest$Builder;",
  false,
)

///|
/// signature: (Landroidx/work/WorkInfo$State;)TB;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkRequest.Builder#setInitialState(androidx.work.WorkInfo.State)>
pub fn[B : @JniRuntime.JavaObject, W, T : IsWorkInfo_State] WorkRequest_Builder::set_initial_state(
  self : WorkRequest_Builder[B, W],
  state : T,
) -> B {
  let value = m_work_request_builder__set_initial_state.invoke_obj_obj(
    self.0,
    state.as_work_info_state().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      B::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => B::from_jobject(obj)
  }
}

///|
let m_work_request_builder__set_input_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkRequest$Builder", b"setInputData", b"(Landroidx/work/Data;)Landroidx/work/WorkRequest$Builder;",
  false,
)

///|
/// signature: (Landroidx/work/Data;)TB;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkRequest.Builder#setInputData(androidx.work.Data)>
pub fn[B : @JniRuntime.JavaObject, W, T : IsData] WorkRequest_Builder::set_input_data(
  self : WorkRequest_Builder[B, W],
  input_data : T,
) -> B {
  let value = m_work_request_builder__set_input_data.invoke_obj_obj(
    self.0,
    input_data.as_data().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      B::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => B::from_jobject(obj)
  }
}

///|
let m_work_request_builder__set_last_enqueue_time : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkRequest$Builder", b"setLastEnqueueTime", b"(JLjava/util/concurrent/TimeUnit;)Landroidx/work/WorkRequest$Builder;",
  false,
)

///|
/// signature: (JLjava/util/concurrent/TimeUnit;)TB;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkRequest.Builder#setLastEnqueueTime(long,%20java.util.concurrent.TimeUnit)>
pub fn[B : @JniRuntime.JavaObject, W, T : @JavaUtilConcurrent.IsTimeUnit] WorkRequest_Builder::set_last_enqueue_time(
  self : WorkRequest_Builder[B, W],
  last_enqueue_time : Int64,
  time_unit : T,
) -> B {
  let args = m_work_request_builder__set_last_enqueue_time.borrow_args(2)
  args.set_i64(0, last_enqueue_time)
  let held1 = time_unit.as_time_unit().as_jobject()
  args.set_obj(1, held1)
  let value = m_work_request_builder__set_last_enqueue_time.invoke_obj(
    self.0,
    args,
  )
  m_work_request_builder__set_last_enqueue_time.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      B::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => B::from_jobject(obj)
  }
}

///|
let m_work_request_builder__set_schedule_requested_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkRequest$Builder", b"setScheduleRequestedAt", b"(JLjava/util/concurrent/TimeUnit;)Landroidx/work/WorkRequest$Builder;",
  false,
)

///|
/// signature: (JLjava/util/concurrent/TimeUnit;)TB;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkRequest.Builder#setScheduleRequestedAt(long,%20java.util.concurrent.TimeUnit)>
pub fn[B : @JniRuntime.JavaObject, W, T : @JavaUtilConcurrent.IsTimeUnit] WorkRequest_Builder::set_schedule_requested_at(
  self : WorkRequest_Builder[B, W],
  schedule_requested_at : Int64,
  time_unit : T,
) -> B {
  let args = m_work_request_builder__set_schedule_requested_at.borrow_args(2)
  args.set_i64(0, schedule_requested_at)
  let held1 = time_unit.as_time_unit().as_jobject()
  args.set_obj(1, held1)
  let value = m_work_request_builder__set_schedule_requested_at.invoke_obj(
    self.0,
    args,
  )
  m_work_request_builder__set_schedule_requested_at.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      B::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => B::from_jobject(obj)
  }
}

///|
let m_work_request_builder__set_trace_tag : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkRequest$Builder", b"setTraceTag", b"(Ljava/lang/String;)Landroidx/work/WorkRequest$Builder;",
  false,
)

///|
/// signature: (Ljava/lang/String;)TB;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkRequest.Builder#setTraceTag(java.lang.String)>
pub fn[B : @JniRuntime.JavaObject, W] WorkRequest_Builder::set_trace_tag(
  self : WorkRequest_Builder[B, W],
  trace_tag : String,
) -> B {
  let args = m_work_request_builder__set_trace_tag.borrow_args(1)
  args.set_string(0, trace_tag)
  let value = m_work_request_builder__set_trace_tag.invoke_obj(self.0, args)
  args.drop_locals()
  m_work_request_builder__set_trace_tag.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      B::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => B::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject, B, W] WorkRequest_Builder::cast(
  obj : T,
) -> WorkRequest_Builder[B, W]? {
  @JniRuntime.cast(obj.as_jobject())
}
