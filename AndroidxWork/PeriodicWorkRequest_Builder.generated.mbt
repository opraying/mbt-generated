///|
/// signature: Landroidx/work/WorkRequest$Builder<Landroidx/work/PeriodicWorkRequest$Builder;Landroidx/work/PeriodicWorkRequest;>;
/// Docs: <https://developer.android.com/reference/androidx/work/PeriodicWorkRequest.Builder>
/// java: androidx.work.PeriodicWorkRequest$Builder
pub struct PeriodicWorkRequest_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PeriodicWorkRequest_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PeriodicWorkRequest_Builder with fn from_jobject(
  obj,
) {
  PeriodicWorkRequest_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for PeriodicWorkRequest_Builder with fn static_class_name() {
  Some(b"androidx/work/PeriodicWorkRequest$Builder")
}

///|
pub impl Eq for PeriodicWorkRequest_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PeriodicWorkRequest_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PeriodicWorkRequest_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PeriodicWorkRequest_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PeriodicWorkRequest_Builder with Eq::{equal, not_equal}

///|
pub extend PeriodicWorkRequest_Builder with Hash::{hash_combine, hash}

///|
pub extend PeriodicWorkRequest_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for PeriodicWorkRequest_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PeriodicWorkRequest_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PeriodicWorkRequest_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsPeriodicWorkRequest_Builder {
  fn as_periodic_work_request_builder(Self) -> PeriodicWorkRequest_Builder
}

///|
pub impl IsPeriodicWorkRequest_Builder for PeriodicWorkRequest_Builder with fn as_periodic_work_request_builder(
  self,
) {
  self
}

///|
pub extend PeriodicWorkRequest_Builder with IsPeriodicWorkRequest_Builder::{
  as_periodic_work_request_builder,
}

///|
pub impl IsWorkRequest_Builder for PeriodicWorkRequest_Builder with fn as_work_request_builder(
  self,
) {
  WorkRequest_Builder::from_jobject(self.0)
}

///|
pub extend PeriodicWorkRequest_Builder with IsWorkRequest_Builder::{
  as_work_request_builder,
}

///|
pub impl @JavaLang.IsObject for PeriodicWorkRequest_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PeriodicWorkRequest_Builder with @JavaLang.IsObject::{as_object}

///|
let m_periodic_work_request_builder__clear_next_schedule_time_override : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/PeriodicWorkRequest$Builder", b"clearNextScheduleTimeOverride",
  b"()Landroidx/work/PeriodicWorkRequest$Builder;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/PeriodicWorkRequest.Builder#clearNextScheduleTimeOverride()>
pub fn PeriodicWorkRequest_Builder::clear_next_schedule_time_override(
  self : PeriodicWorkRequest_Builder,
) -> PeriodicWorkRequest_Builder {
  let value = m_periodic_work_request_builder__clear_next_schedule_time_override.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      PeriodicWorkRequest_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PeriodicWorkRequest_Builder::from_jobject(obj)
  }
}

///|
let m_periodic_work_request_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/PeriodicWorkRequest$Builder", b"<init>", b"(Ljava/lang/Class;Ljava/time/Duration;)V",
  false,
)

///|
/// signature: (Ljava/lang/Class<+Landroidx/work/ListenableWorker;>;Ljava/time/Duration;)V
/// Docs: <https://developer.android.com/reference/androidx/work/PeriodicWorkRequest.Builder#Builder(java.lang.Class,%20java.time.Duration)>
pub fn[T0 : @JavaLang.IsClass, T1 : @JavaTime.IsDuration] PeriodicWorkRequest_Builder::new(
  worker_class : T0,
  repeat_interval : T1,
) -> PeriodicWorkRequest_Builder {
  let args = m_periodic_work_request_builder__new.borrow_args(2)
  let held0 = worker_class.as_class().as_jobject()
  args.set_obj(0, held0)
  let held1 = repeat_interval.as_duration().as_jobject()
  args.set_obj(1, held1)
  let made = m_periodic_work_request_builder__new.invoke_new(args)
  m_periodic_work_request_builder__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => PeriodicWorkRequest_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PeriodicWorkRequest_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_periodic_work_request_builder__new_duration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/PeriodicWorkRequest$Builder", b"<init>", b"(Ljava/lang/Class;Ljava/time/Duration;Ljava/time/Duration;)V",
  false,
)

///|
/// signature: (Ljava/lang/Class<+Landroidx/work/ListenableWorker;>;Ljava/time/Duration;Ljava/time/Duration;)V
/// Docs: <https://developer.android.com/reference/androidx/work/PeriodicWorkRequest.Builder#Builder(java.lang.Class,%20java.time.Duration,%20java.time.Duration)>
pub fn[
  T0 : @JavaLang.IsClass,
  T1 : @JavaTime.IsDuration,
  T2 : @JavaTime.IsDuration,
] PeriodicWorkRequest_Builder::new_duration(
  worker_class : T0,
  repeat_interval : T1,
  flex_interval : T2,
) -> PeriodicWorkRequest_Builder {
  let args = m_periodic_work_request_builder__new_duration.borrow_args(3)
  let held0 = worker_class.as_class().as_jobject()
  args.set_obj(0, held0)
  let held1 = repeat_interval.as_duration().as_jobject()
  args.set_obj(1, held1)
  let held2 = flex_interval.as_duration().as_jobject()
  args.set_obj(2, held2)
  let made = m_periodic_work_request_builder__new_duration.invoke_new(args)
  m_periodic_work_request_builder__new_duration.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => PeriodicWorkRequest_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PeriodicWorkRequest_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_periodic_work_request_builder__new_k_class_duration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/PeriodicWorkRequest$Builder", b"<init>", b"(Lkotlin/reflect/KClass;Ljava/time/Duration;)V",
  false,
)

///|
/// signature: (Lkotlin/reflect/KClass<+Landroidx/work/ListenableWorker;>;Ljava/time/Duration;)V
/// Docs: <https://developer.android.com/reference/androidx/work/PeriodicWorkRequest.Builder#Builder(kotlin.reflect.KClass,%20java.time.Duration)>
pub fn[T0 : @KotlinReflect.IsKClass, T1 : @JavaTime.IsDuration] PeriodicWorkRequest_Builder::new_k_class_duration(
  worker_class : T0,
  repeat_interval : T1,
) -> PeriodicWorkRequest_Builder {
  let args = m_periodic_work_request_builder__new_k_class_duration.borrow_args(
    2,
  )
  let held0 = worker_class.as_k_class().as_jobject()
  args.set_obj(0, held0)
  let held1 = repeat_interval.as_duration().as_jobject()
  args.set_obj(1, held1)
  let made = m_periodic_work_request_builder__new_k_class_duration.invoke_new(
    args,
  )
  m_periodic_work_request_builder__new_k_class_duration.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => PeriodicWorkRequest_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PeriodicWorkRequest_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_periodic_work_request_builder__new_k_class_duration_duration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/PeriodicWorkRequest$Builder", b"<init>", b"(Lkotlin/reflect/KClass;Ljava/time/Duration;Ljava/time/Duration;)V",
  false,
)

///|
/// signature: (Lkotlin/reflect/KClass<+Landroidx/work/ListenableWorker;>;Ljava/time/Duration;Ljava/time/Duration;)V
/// Docs: <https://developer.android.com/reference/androidx/work/PeriodicWorkRequest.Builder#Builder(kotlin.reflect.KClass,%20java.time.Duration,%20java.time.Duration)>
pub fn[
  T0 : @KotlinReflect.IsKClass,
  T1 : @JavaTime.IsDuration,
  T2 : @JavaTime.IsDuration,
] PeriodicWorkRequest_Builder::new_k_class_duration_duration(
  worker_class : T0,
  repeat_interval : T1,
  flex_interval : T2,
) -> PeriodicWorkRequest_Builder {
  let args = m_periodic_work_request_builder__new_k_class_duration_duration.borrow_args(
    3,
  )
  let held0 = worker_class.as_k_class().as_jobject()
  args.set_obj(0, held0)
  let held1 = repeat_interval.as_duration().as_jobject()
  args.set_obj(1, held1)
  let held2 = flex_interval.as_duration().as_jobject()
  args.set_obj(2, held2)
  let made = m_periodic_work_request_builder__new_k_class_duration_duration.invoke_new(
    args,
  )
  m_periodic_work_request_builder__new_k_class_duration_duration.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => PeriodicWorkRequest_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PeriodicWorkRequest_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_periodic_work_request_builder__new_k_class_long_time_unit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/PeriodicWorkRequest$Builder", b"<init>", b"(Lkotlin/reflect/KClass;JLjava/util/concurrent/TimeUnit;)V",
  false,
)

///|
/// signature: (Lkotlin/reflect/KClass<+Landroidx/work/ListenableWorker;>;JLjava/util/concurrent/TimeUnit;)V
/// Docs: <https://developer.android.com/reference/androidx/work/PeriodicWorkRequest.Builder#Builder(kotlin.reflect.KClass,%20long,%20java.util.concurrent.TimeUnit)>
pub fn[T0 : @KotlinReflect.IsKClass, T2 : @JavaUtilConcurrent.IsTimeUnit] PeriodicWorkRequest_Builder::new_k_class_long_time_unit(
  worker_class : T0,
  repeat_interval : Int64,
  repeat_interval_time_unit : T2,
) -> PeriodicWorkRequest_Builder {
  let args = m_periodic_work_request_builder__new_k_class_long_time_unit.borrow_args(
    3,
  )
  let held0 = worker_class.as_k_class().as_jobject()
  args.set_obj(0, held0)
  args.set_i64(1, repeat_interval)
  let held2 = repeat_interval_time_unit.as_time_unit().as_jobject()
  args.set_obj(2, held2)
  let made = m_periodic_work_request_builder__new_k_class_long_time_unit.invoke_new(
    args,
  )
  m_periodic_work_request_builder__new_k_class_long_time_unit.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => PeriodicWorkRequest_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PeriodicWorkRequest_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_periodic_work_request_builder__new_k_class_long_time_unit_long_time_unit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/PeriodicWorkRequest$Builder", b"<init>", b"(Lkotlin/reflect/KClass;JLjava/util/concurrent/TimeUnit;JLjava/util/concurrent/TimeUnit;)V",
  false,
)

///|
/// signature: (Lkotlin/reflect/KClass<+Landroidx/work/ListenableWorker;>;JLjava/util/concurrent/TimeUnit;JLjava/util/concurrent/TimeUnit;)V
/// Docs: <https://developer.android.com/reference/androidx/work/PeriodicWorkRequest.Builder#Builder(kotlin.reflect.KClass,%20long,%20java.util.concurrent.TimeUnit,%20long,%20java.util.concurrent.TimeUnit)>
pub fn[
  T0 : @KotlinReflect.IsKClass,
  T2 : @JavaUtilConcurrent.IsTimeUnit,
  T4 : @JavaUtilConcurrent.IsTimeUnit,
] PeriodicWorkRequest_Builder::new_k_class_long_time_unit_long_time_unit(
  worker_class : T0,
  repeat_interval : Int64,
  repeat_interval_time_unit : T2,
  flex_interval : Int64,
  flex_interval_time_unit : T4,
) -> PeriodicWorkRequest_Builder {
  let args = m_periodic_work_request_builder__new_k_class_long_time_unit_long_time_unit.borrow_args(
    5,
  )
  let held0 = worker_class.as_k_class().as_jobject()
  args.set_obj(0, held0)
  args.set_i64(1, repeat_interval)
  let held2 = repeat_interval_time_unit.as_time_unit().as_jobject()
  args.set_obj(2, held2)
  args.set_i64(3, flex_interval)
  let held4 = flex_interval_time_unit.as_time_unit().as_jobject()
  args.set_obj(4, held4)
  let made = m_periodic_work_request_builder__new_k_class_long_time_unit_long_time_unit.invoke_new(
    args,
  )
  m_periodic_work_request_builder__new_k_class_long_time_unit_long_time_unit.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held4)
  match made {
    Some(obj) => PeriodicWorkRequest_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PeriodicWorkRequest_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_periodic_work_request_builder__new_long_time_unit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/PeriodicWorkRequest$Builder", b"<init>", b"(Ljava/lang/Class;JLjava/util/concurrent/TimeUnit;)V",
  false,
)

///|
/// signature: (Ljava/lang/Class<+Landroidx/work/ListenableWorker;>;JLjava/util/concurrent/TimeUnit;)V
/// Docs: <https://developer.android.com/reference/androidx/work/PeriodicWorkRequest.Builder#Builder(java.lang.Class,%20long,%20java.util.concurrent.TimeUnit)>
pub fn[T0 : @JavaLang.IsClass, T2 : @JavaUtilConcurrent.IsTimeUnit] PeriodicWorkRequest_Builder::new_long_time_unit(
  worker_class : T0,
  repeat_interval : Int64,
  repeat_interval_time_unit : T2,
) -> PeriodicWorkRequest_Builder {
  let args = m_periodic_work_request_builder__new_long_time_unit.borrow_args(3)
  let held0 = worker_class.as_class().as_jobject()
  args.set_obj(0, held0)
  args.set_i64(1, repeat_interval)
  let held2 = repeat_interval_time_unit.as_time_unit().as_jobject()
  args.set_obj(2, held2)
  let made = m_periodic_work_request_builder__new_long_time_unit.invoke_new(
    args,
  )
  m_periodic_work_request_builder__new_long_time_unit.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => PeriodicWorkRequest_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PeriodicWorkRequest_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_periodic_work_request_builder__new_long_time_unit_long_time_unit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/PeriodicWorkRequest$Builder", b"<init>", b"(Ljava/lang/Class;JLjava/util/concurrent/TimeUnit;JLjava/util/concurrent/TimeUnit;)V",
  false,
)

///|
/// signature: (Ljava/lang/Class<+Landroidx/work/ListenableWorker;>;JLjava/util/concurrent/TimeUnit;JLjava/util/concurrent/TimeUnit;)V
/// Docs: <https://developer.android.com/reference/androidx/work/PeriodicWorkRequest.Builder#Builder(java.lang.Class,%20long,%20java.util.concurrent.TimeUnit,%20long,%20java.util.concurrent.TimeUnit)>
pub fn[
  T0 : @JavaLang.IsClass,
  T2 : @JavaUtilConcurrent.IsTimeUnit,
  T4 : @JavaUtilConcurrent.IsTimeUnit,
] PeriodicWorkRequest_Builder::new_long_time_unit_long_time_unit(
  worker_class : T0,
  repeat_interval : Int64,
  repeat_interval_time_unit : T2,
  flex_interval : Int64,
  flex_interval_time_unit : T4,
) -> PeriodicWorkRequest_Builder {
  let args = m_periodic_work_request_builder__new_long_time_unit_long_time_unit.borrow_args(
    5,
  )
  let held0 = worker_class.as_class().as_jobject()
  args.set_obj(0, held0)
  args.set_i64(1, repeat_interval)
  let held2 = repeat_interval_time_unit.as_time_unit().as_jobject()
  args.set_obj(2, held2)
  args.set_i64(3, flex_interval)
  let held4 = flex_interval_time_unit.as_time_unit().as_jobject()
  args.set_obj(4, held4)
  let made = m_periodic_work_request_builder__new_long_time_unit_long_time_unit.invoke_new(
    args,
  )
  m_periodic_work_request_builder__new_long_time_unit_long_time_unit.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held4)
  match made {
    Some(obj) => PeriodicWorkRequest_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PeriodicWorkRequest_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_periodic_work_request_builder__set_next_schedule_time_override : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/PeriodicWorkRequest$Builder", b"setNextScheduleTimeOverride", b"(J)Landroidx/work/PeriodicWorkRequest$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/PeriodicWorkRequest.Builder#setNextScheduleTimeOverride(long)>
pub fn PeriodicWorkRequest_Builder::set_next_schedule_time_override(
  self : PeriodicWorkRequest_Builder,
  next_schedule_time_override_millis : Int64,
) -> PeriodicWorkRequest_Builder {
  let value = m_periodic_work_request_builder__set_next_schedule_time_override.invoke_obj_i64(
    self.0,
    next_schedule_time_override_millis,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      PeriodicWorkRequest_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PeriodicWorkRequest_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] PeriodicWorkRequest_Builder::cast(
  obj : T,
) -> PeriodicWorkRequest_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// signature: (Ljava/util/UUID;)TB;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkRequest.Builder#setId(java.util.UUID)>
pub fn[T : @JavaUtil.IsUUID] PeriodicWorkRequest_Builder::set_id(
  self : PeriodicWorkRequest_Builder,
  id : T,
) -> PeriodicWorkRequest_Builder {
  let super_ : WorkRequest_Builder[
    PeriodicWorkRequest_Builder,
    PeriodicWorkRequest,
  ] = WorkRequest_Builder::from_jobject(self.0)
  super_.set_id(id)
}

///|
/// signature: (Landroidx/work/BackoffPolicy;JLjava/util/concurrent/TimeUnit;)TB;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkRequest.Builder#setBackoffCriteria(androidx.work.BackoffPolicy,%20long,%20java.util.concurrent.TimeUnit)>
pub fn[T0 : IsBackoffPolicy, T2 : @JavaUtilConcurrent.IsTimeUnit] PeriodicWorkRequest_Builder::set_backoff_criteria_long_time_unit(
  self : PeriodicWorkRequest_Builder,
  backoff_policy : T0,
  backoff_delay : Int64,
  time_unit : T2,
) -> PeriodicWorkRequest_Builder {
  let super_ : WorkRequest_Builder[
    PeriodicWorkRequest_Builder,
    PeriodicWorkRequest,
  ] = WorkRequest_Builder::from_jobject(self.0)
  super_.set_backoff_criteria_long_time_unit(
    backoff_policy, backoff_delay, time_unit,
  )
}

///|
/// signature: (Landroidx/work/BackoffPolicy;Ljava/time/Duration;)TB;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkRequest.Builder#setBackoffCriteria(androidx.work.BackoffPolicy,%20java.time.Duration)>
pub fn[T0 : IsBackoffPolicy, T1 : @JavaTime.IsDuration] PeriodicWorkRequest_Builder::set_backoff_criteria(
  self : PeriodicWorkRequest_Builder,
  backoff_policy : T0,
  duration : T1,
) -> PeriodicWorkRequest_Builder {
  let super_ : WorkRequest_Builder[
    PeriodicWorkRequest_Builder,
    PeriodicWorkRequest,
  ] = WorkRequest_Builder::from_jobject(self.0)
  super_.set_backoff_criteria(backoff_policy, duration)
}

///|
/// signature: (Landroidx/work/Constraints;)TB;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkRequest.Builder#setConstraints(androidx.work.Constraints)>
pub fn[T : IsConstraints] PeriodicWorkRequest_Builder::set_constraints(
  self : PeriodicWorkRequest_Builder,
  constraints : T,
) -> PeriodicWorkRequest_Builder {
  let super_ : WorkRequest_Builder[
    PeriodicWorkRequest_Builder,
    PeriodicWorkRequest,
  ] = WorkRequest_Builder::from_jobject(self.0)
  super_.set_constraints(constraints)
}

///|
/// signature: (Landroidx/work/Data;)TB;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkRequest.Builder#setInputData(androidx.work.Data)>
pub fn[T : IsData] PeriodicWorkRequest_Builder::set_input_data(
  self : PeriodicWorkRequest_Builder,
  input_data : T,
) -> PeriodicWorkRequest_Builder {
  let super_ : WorkRequest_Builder[
    PeriodicWorkRequest_Builder,
    PeriodicWorkRequest,
  ] = WorkRequest_Builder::from_jobject(self.0)
  super_.set_input_data(input_data)
}

///|
/// signature: (Ljava/lang/String;)TB;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkRequest.Builder#addTag(java.lang.String)>
pub fn PeriodicWorkRequest_Builder::add_tag(
  self : PeriodicWorkRequest_Builder,
  tag : String,
) -> PeriodicWorkRequest_Builder {
  let super_ : WorkRequest_Builder[
    PeriodicWorkRequest_Builder,
    PeriodicWorkRequest,
  ] = WorkRequest_Builder::from_jobject(self.0)
  super_.add_tag(tag)
}

///|
/// signature: (Ljava/lang/String;)TB;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkRequest.Builder#setTraceTag(java.lang.String)>
pub fn PeriodicWorkRequest_Builder::set_trace_tag(
  self : PeriodicWorkRequest_Builder,
  trace_tag : String,
) -> PeriodicWorkRequest_Builder {
  let super_ : WorkRequest_Builder[
    PeriodicWorkRequest_Builder,
    PeriodicWorkRequest,
  ] = WorkRequest_Builder::from_jobject(self.0)
  super_.set_trace_tag(trace_tag)
}

///|
/// signature: (JLjava/util/concurrent/TimeUnit;)TB;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkRequest.Builder#keepResultsForAtLeast(long,%20java.util.concurrent.TimeUnit)>
pub fn[T : @JavaUtilConcurrent.IsTimeUnit] PeriodicWorkRequest_Builder::keep_results_for_at_least_long_time_unit(
  self : PeriodicWorkRequest_Builder,
  duration : Int64,
  time_unit : T,
) -> PeriodicWorkRequest_Builder {
  let super_ : WorkRequest_Builder[
    PeriodicWorkRequest_Builder,
    PeriodicWorkRequest,
  ] = WorkRequest_Builder::from_jobject(self.0)
  super_.keep_results_for_at_least_long_time_unit(duration, time_unit)
}

///|
/// signature: ()TB;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkRequest.Builder#setBackoffForSystemInterruptions()>
pub fn PeriodicWorkRequest_Builder::set_backoff_for_system_interruptions(
  self : PeriodicWorkRequest_Builder,
) -> PeriodicWorkRequest_Builder {
  let super_ : WorkRequest_Builder[
    PeriodicWorkRequest_Builder,
    PeriodicWorkRequest,
  ] = WorkRequest_Builder::from_jobject(self.0)
  super_.set_backoff_for_system_interruptions()
}

///|
/// signature: (Ljava/time/Duration;)TB;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkRequest.Builder#keepResultsForAtLeast(java.time.Duration)>
pub fn[T : @JavaTime.IsDuration] PeriodicWorkRequest_Builder::keep_results_for_at_least(
  self : PeriodicWorkRequest_Builder,
  duration : T,
) -> PeriodicWorkRequest_Builder {
  let super_ : WorkRequest_Builder[
    PeriodicWorkRequest_Builder,
    PeriodicWorkRequest,
  ] = WorkRequest_Builder::from_jobject(self.0)
  super_.keep_results_for_at_least(duration)
}

///|
/// signature: (JLjava/util/concurrent/TimeUnit;)TB;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkRequest.Builder#setInitialDelay(long,%20java.util.concurrent.TimeUnit)>
pub fn[T : @JavaUtilConcurrent.IsTimeUnit] PeriodicWorkRequest_Builder::set_initial_delay_long_time_unit(
  self : PeriodicWorkRequest_Builder,
  duration : Int64,
  time_unit : T,
) -> PeriodicWorkRequest_Builder {
  let super_ : WorkRequest_Builder[
    PeriodicWorkRequest_Builder,
    PeriodicWorkRequest,
  ] = WorkRequest_Builder::from_jobject(self.0)
  super_.set_initial_delay_long_time_unit(duration, time_unit)
}

///|
/// signature: (Ljava/time/Duration;)TB;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkRequest.Builder#setInitialDelay(java.time.Duration)>
pub fn[T : @JavaTime.IsDuration] PeriodicWorkRequest_Builder::set_initial_delay(
  self : PeriodicWorkRequest_Builder,
  duration : T,
) -> PeriodicWorkRequest_Builder {
  let super_ : WorkRequest_Builder[
    PeriodicWorkRequest_Builder,
    PeriodicWorkRequest,
  ] = WorkRequest_Builder::from_jobject(self.0)
  super_.set_initial_delay(duration)
}

///|
/// signature: (Landroidx/work/OutOfQuotaPolicy;)TB;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkRequest.Builder#setExpedited(androidx.work.OutOfQuotaPolicy)>
pub fn[T : IsOutOfQuotaPolicy] PeriodicWorkRequest_Builder::set_expedited(
  self : PeriodicWorkRequest_Builder,
  policy : T,
) -> PeriodicWorkRequest_Builder {
  let super_ : WorkRequest_Builder[
    PeriodicWorkRequest_Builder,
    PeriodicWorkRequest,
  ] = WorkRequest_Builder::from_jobject(self.0)
  super_.set_expedited(policy)
}

///|
/// signature: ()TW;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkRequest.Builder#build()>
pub fn PeriodicWorkRequest_Builder::build(
  self : PeriodicWorkRequest_Builder,
) -> PeriodicWorkRequest {
  let super_ : WorkRequest_Builder[
    PeriodicWorkRequest_Builder,
    PeriodicWorkRequest,
  ] = WorkRequest_Builder::from_jobject(self.0)
  super_.build()
}

///|
/// signature: (Landroidx/work/WorkInfo$State;)TB;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkRequest.Builder#setInitialState(androidx.work.WorkInfo.State)>
pub fn[T : IsWorkInfo_State] PeriodicWorkRequest_Builder::set_initial_state(
  self : PeriodicWorkRequest_Builder,
  state : T,
) -> PeriodicWorkRequest_Builder {
  let super_ : WorkRequest_Builder[
    PeriodicWorkRequest_Builder,
    PeriodicWorkRequest,
  ] = WorkRequest_Builder::from_jobject(self.0)
  super_.set_initial_state(state)
}

///|
/// signature: (I)TB;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkRequest.Builder#setInitialRunAttemptCount(int)>
pub fn PeriodicWorkRequest_Builder::set_initial_run_attempt_count(
  self : PeriodicWorkRequest_Builder,
  run_attempt_count : Int32,
) -> PeriodicWorkRequest_Builder {
  let super_ : WorkRequest_Builder[
    PeriodicWorkRequest_Builder,
    PeriodicWorkRequest,
  ] = WorkRequest_Builder::from_jobject(self.0)
  super_.set_initial_run_attempt_count(run_attempt_count)
}

///|
/// signature: (JLjava/util/concurrent/TimeUnit;)TB;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkRequest.Builder#setLastEnqueueTime(long,%20java.util.concurrent.TimeUnit)>
pub fn[T : @JavaUtilConcurrent.IsTimeUnit] PeriodicWorkRequest_Builder::set_last_enqueue_time(
  self : PeriodicWorkRequest_Builder,
  last_enqueue_time : Int64,
  time_unit : T,
) -> PeriodicWorkRequest_Builder {
  let super_ : WorkRequest_Builder[
    PeriodicWorkRequest_Builder,
    PeriodicWorkRequest,
  ] = WorkRequest_Builder::from_jobject(self.0)
  super_.set_last_enqueue_time(last_enqueue_time, time_unit)
}

///|
/// signature: (JLjava/util/concurrent/TimeUnit;)TB;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkRequest.Builder#setScheduleRequestedAt(long,%20java.util.concurrent.TimeUnit)>
pub fn[T : @JavaUtilConcurrent.IsTimeUnit] PeriodicWorkRequest_Builder::set_schedule_requested_at(
  self : PeriodicWorkRequest_Builder,
  schedule_requested_at : Int64,
  time_unit : T,
) -> PeriodicWorkRequest_Builder {
  let super_ : WorkRequest_Builder[
    PeriodicWorkRequest_Builder,
    PeriodicWorkRequest,
  ] = WorkRequest_Builder::from_jobject(self.0)
  super_.set_schedule_requested_at(schedule_requested_at, time_unit)
}
