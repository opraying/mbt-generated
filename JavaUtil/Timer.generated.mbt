///|
/// A facility for threads to schedule tasks for future execution in a background thread.
/// Docs: <https://developer.android.com/reference/java/util/Timer>
/// java: java.util.Timer
pub struct Timer(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Timer with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Timer with fn from_jobject(obj) {
  Timer(obj)
}

///|
pub impl @JniRuntime.JavaObject for Timer with fn static_class_name() {
  Some(b"java/util/Timer")
}

///|
pub impl Eq for Timer with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Timer with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Timer with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Timer with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Timer with Eq::{equal, not_equal}

///|
pub extend Timer with Hash::{hash_combine, hash}

///|
pub extend Timer with Show::{output, to_string}

///|
pub impl @debug.Debug for Timer with fn to_repr(self) {
  @debug.Repr::opaque_("Timer", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Timer with @debug.Debug::{to_repr}

///|
pub(open) trait IsTimer {
  fn as_timer(Self) -> Timer
}

///|
pub impl IsTimer for Timer with fn as_timer(self) {
  self
}

///|
pub extend Timer with IsTimer::{as_timer}

///|
pub impl @JavaLang.IsObject for Timer with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Timer with @JavaLang.IsObject::{as_object}

///|
let m_timer__cancel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Timer", b"cancel", b"()V", false,
)

///|
/// Terminates this timer, discarding any currently scheduled tasks.
/// Docs: <https://developer.android.com/reference/java/util/Timer#cancel()>
pub fn Timer::cancel(self : Timer) -> Unit {
  m_timer__cancel.invoke_void_0(self.0)
}

///|
let m_timer__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Timer", b"<init>", b"()V", false,
)

///|
/// Creates a new timer.
/// Docs: <https://developer.android.com/reference/java/util/Timer#Timer()>
pub fn Timer::new() -> Timer {
  let made = m_timer__new.invoke_new_0()
  match made {
    Some(obj) => Timer::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Timer::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_timer__new_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Timer", b"<init>", b"(Z)V", false,
)

///|
/// Creates a new timer whose associated thread may be specified to `Thread#setDaemon run as a daemon`.
/// Docs: <https://developer.android.com/reference/java/util/Timer#Timer(boolean)>
pub fn Timer::new_bool(is_daemon : Bool) -> Timer {
  let args = m_timer__new_bool.borrow_args(1)
  args.set_bool(0, is_daemon)
  let made = m_timer__new_bool.invoke_new(args)
  m_timer__new_bool.release_args()
  match made {
    Some(obj) => Timer::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Timer::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_timer__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Timer", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Creates a new timer whose associated thread has the specified name.
/// Docs: <https://developer.android.com/reference/java/util/Timer#Timer(java.lang.String)>
pub fn Timer::new_string(name : String) -> Timer {
  let args = m_timer__new_string.borrow_args(1)
  args.set_string(0, name)
  let made = m_timer__new_string.invoke_new(args)
  args.drop_locals()
  m_timer__new_string.release_args()
  match made {
    Some(obj) => Timer::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Timer::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_timer__new_string_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Timer", b"<init>", b"(Ljava/lang/String;Z)V", false,
)

///|
/// Creates a new timer whose associated thread has the specified name, and may be specified to `Thread#setDaemon run as a daemon`.
/// Docs: <https://developer.android.com/reference/java/util/Timer#Timer(java.lang.String,%20boolean)>
pub fn Timer::new_string_bool(name : String, is_daemon : Bool) -> Timer {
  let args = m_timer__new_string_bool.borrow_args(2)
  args.set_string(0, name)
  args.set_bool(1, is_daemon)
  let made = m_timer__new_string_bool.invoke_new(args)
  args.drop_locals()
  m_timer__new_string_bool.release_args()
  match made {
    Some(obj) => Timer::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Timer::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_timer__purge : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Timer", b"purge", b"()I", false,
)

///|
/// Removes all cancelled tasks from this timer's task queue.
/// Docs: <https://developer.android.com/reference/java/util/Timer#purge()>
pub fn Timer::purge(self : Timer) -> Int32 {
  let value = m_timer__purge.invoke_i32_0(self.0)
  value
}

///|
let m_timer__schedule : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Timer", b"schedule", b"(Ljava/util/TimerTask;Ljava/util/Date;)V", false,
)

///|
/// Schedules the specified task for execution at the specified time.
/// Docs: <https://developer.android.com/reference/java/util/Timer#schedule(java.util.TimerTask,%20java.util.Date)>
pub fn[T0 : IsTimerTask, T1 : IsDate] Timer::schedule(
  self : Timer,
  task : T0,
  time : T1,
) -> Unit {
  m_timer__schedule.invoke_void_obj_obj(
    self.0,
    task.as_timer_task().as_jobject(),
    time.as_date().as_jobject(),
  )
}

///|
let m_timer__schedule_at_fixed_rate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Timer", b"scheduleAtFixedRate", b"(Ljava/util/TimerTask;Ljava/util/Date;J)V",
  false,
)

///|
/// Schedules the specified task for repeated fixed-rate execution, beginning at the specified time.
/// Docs: <https://developer.android.com/reference/java/util/Timer#scheduleAtFixedRate(java.util.TimerTask,%20java.util.Date,%20long)>
pub fn[T0 : IsTimerTask, T1 : IsDate] Timer::schedule_at_fixed_rate(
  self : Timer,
  task : T0,
  first_time : T1,
  period : Int64,
) -> Unit {
  let args = m_timer__schedule_at_fixed_rate.borrow_args(3)
  let held0 = task.as_timer_task().as_jobject()
  args.set_obj(0, held0)
  let held1 = first_time.as_date().as_jobject()
  args.set_obj(1, held1)
  args.set_i64(2, period)
  m_timer__schedule_at_fixed_rate.invoke_void(self.0, args)
  m_timer__schedule_at_fixed_rate.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_timer__schedule_at_fixed_rate_long_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Timer", b"scheduleAtFixedRate", b"(Ljava/util/TimerTask;JJ)V", false,
)

///|
/// Schedules the specified task for repeated fixed-rate execution, beginning after the specified delay.
/// Docs: <https://developer.android.com/reference/java/util/Timer#scheduleAtFixedRate(java.util.TimerTask,%20long,%20long)>
pub fn[T : IsTimerTask] Timer::schedule_at_fixed_rate_long_long(
  self : Timer,
  task : T,
  delay : Int64,
  period : Int64,
) -> Unit {
  let args = m_timer__schedule_at_fixed_rate_long_long.borrow_args(3)
  let held0 = task.as_timer_task().as_jobject()
  args.set_obj(0, held0)
  args.set_i64(1, delay)
  args.set_i64(2, period)
  m_timer__schedule_at_fixed_rate_long_long.invoke_void(self.0, args)
  m_timer__schedule_at_fixed_rate_long_long.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_timer__schedule_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Timer", b"schedule", b"(Ljava/util/TimerTask;J)V", false,
)

///|
/// Schedules the specified task for execution after the specified delay.
/// Docs: <https://developer.android.com/reference/java/util/Timer#schedule(java.util.TimerTask,%20long)>
pub fn[T : IsTimerTask] Timer::schedule_long(
  self : Timer,
  task : T,
  delay : Int64,
) -> Unit {
  let args = m_timer__schedule_long.borrow_args(2)
  let held0 = task.as_timer_task().as_jobject()
  args.set_obj(0, held0)
  args.set_i64(1, delay)
  m_timer__schedule_long.invoke_void(self.0, args)
  m_timer__schedule_long.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_timer__schedule_long_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Timer", b"schedule", b"(Ljava/util/TimerTask;JJ)V", false,
)

///|
/// Schedules the specified task for repeated fixed-delay execution, beginning after the specified delay.
/// Docs: <https://developer.android.com/reference/java/util/Timer#schedule(java.util.TimerTask,%20long,%20long)>
pub fn[T : IsTimerTask] Timer::schedule_long_long(
  self : Timer,
  task : T,
  delay : Int64,
  period : Int64,
) -> Unit {
  let args = m_timer__schedule_long_long.borrow_args(3)
  let held0 = task.as_timer_task().as_jobject()
  args.set_obj(0, held0)
  args.set_i64(1, delay)
  args.set_i64(2, period)
  m_timer__schedule_long_long.invoke_void(self.0, args)
  m_timer__schedule_long_long.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_timer__schedule_long_void : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Timer", b"schedule", b"(Ljava/util/TimerTask;Ljava/util/Date;J)V",
  false,
)

///|
/// Schedules the specified task for repeated fixed-delay execution, beginning at the specified time.
/// Docs: <https://developer.android.com/reference/java/util/Timer#schedule(java.util.TimerTask,%20java.util.Date,%20long)>
pub fn[T0 : IsTimerTask, T1 : IsDate] Timer::schedule_long_void(
  self : Timer,
  task : T0,
  first_time : T1,
  period : Int64,
) -> Unit {
  let args = m_timer__schedule_long_void.borrow_args(3)
  let held0 = task.as_timer_task().as_jobject()
  args.set_obj(0, held0)
  let held1 = first_time.as_date().as_jobject()
  args.set_obj(1, held1)
  args.set_i64(2, period)
  m_timer__schedule_long_void.invoke_void(self.0, args)
  m_timer__schedule_long_void.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
pub fn[T : @JniRuntime.JavaObject] Timer::cast(obj : T) -> Timer? {
  @JniRuntime.cast(obj.as_jobject())
}
