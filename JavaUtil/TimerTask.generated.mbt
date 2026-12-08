///|
/// A task that can be scheduled for one-time or repeated execution by a `Timer`.
/// Docs: <https://developer.android.com/reference/java/util/TimerTask>
/// java: java.util.TimerTask
pub struct TimerTask(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TimerTask with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TimerTask with fn from_jobject(obj) {
  TimerTask(obj)
}

///|
pub impl @JniRuntime.JavaObject for TimerTask with fn static_class_name() {
  Some(b"java/util/TimerTask")
}

///|
pub impl Eq for TimerTask with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TimerTask with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TimerTask with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TimerTask with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TimerTask with Eq::{equal, not_equal}

///|
pub extend TimerTask with Hash::{hash_combine, hash}

///|
pub extend TimerTask with Show::{output, to_string}

///|
pub impl @debug.Debug for TimerTask with fn to_repr(self) {
  @debug.Repr::opaque_("TimerTask", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend TimerTask with @debug.Debug::{to_repr}

///|
pub(open) trait IsTimerTask {
  fn as_timer_task(Self) -> TimerTask
}

///|
pub impl IsTimerTask for TimerTask with fn as_timer_task(self) {
  self
}

///|
pub extend TimerTask with IsTimerTask::{as_timer_task}

///|
pub impl @JavaLang.IsObject for TimerTask with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TimerTask with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsRunnable for TimerTask with fn as_runnable(self) {
  @JavaLang.Runnable::from_jobject(self.0)
}

///|
pub extend TimerTask with @JavaLang.IsRunnable::{as_runnable}

///|
let m_timer_task__cancel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/TimerTask", b"cancel", b"()Z", false,
)

///|
/// Cancels this timer task.
/// Docs: <https://developer.android.com/reference/java/util/TimerTask#cancel()>
pub fn TimerTask::cancel(self : TimerTask) -> Bool {
  let value = m_timer_task__cancel.invoke_bool_0(self.0)
  value
}

///|
let m_timer_task__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/TimerTask", b"<init>", b"()V", false,
)

///|
/// Creates a new timer task.
/// Docs: <https://developer.android.com/reference/java/util/TimerTask#TimerTask()>
pub fn TimerTask::new() -> TimerTask {
  let made = m_timer_task__new.invoke_new_0()
  match made {
    Some(obj) => TimerTask::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TimerTask::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_timer_task__run : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/TimerTask", b"run", b"()V", false,
)

///|
/// The action to be performed by this timer task.
/// Docs: <https://developer.android.com/reference/java/util/TimerTask#run()>
pub fn TimerTask::run(self : TimerTask) -> Unit {
  m_timer_task__run.invoke_void_0(self.0)
}

///|
let m_timer_task__scheduled_execution_time : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/TimerTask", b"scheduledExecutionTime", b"()J", false,
)

///|
/// Returns the scheduled execution time of the most recent actual execution of this task.
/// Docs: <https://developer.android.com/reference/java/util/TimerTask#scheduledExecutionTime()>
pub fn TimerTask::scheduled_execution_time(self : TimerTask) -> Int64 {
  let value = m_timer_task__scheduled_execution_time.invoke_i64_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] TimerTask::cast(obj : T) -> TimerTask? {
  @JniRuntime.cast(obj.as_jobject())
}
