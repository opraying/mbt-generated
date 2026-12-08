///|
/// This class provides access to the system alarm services.
/// Docs: <https://developer.android.com/reference/android/app/AlarmManager>
/// java: android.app.AlarmManager
pub struct AlarmManager(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AlarmManager with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AlarmManager with fn from_jobject(obj) {
  AlarmManager(obj)
}

///|
pub impl @JniRuntime.JavaObject for AlarmManager with fn static_class_name() {
  Some(b"android/app/AlarmManager")
}

///|
pub impl Eq for AlarmManager with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AlarmManager with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AlarmManager with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AlarmManager with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AlarmManager with Eq::{equal, not_equal}

///|
pub extend AlarmManager with Hash::{hash_combine, hash}

///|
pub extend AlarmManager with Show::{output, to_string}

///|
pub impl @debug.Debug for AlarmManager with fn to_repr(self) {
  @debug.Repr::opaque_("AlarmManager", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend AlarmManager with @debug.Debug::{to_repr}

///|
pub(open) trait IsAlarmManager {
  fn as_alarm_manager(Self) -> AlarmManager
}

///|
pub impl IsAlarmManager for AlarmManager with fn as_alarm_manager(self) {
  self
}

///|
pub extend AlarmManager with IsAlarmManager::{as_alarm_manager}

///|
pub impl @JavaLang.IsObject for AlarmManager with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AlarmManager with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/app/AlarmManager#ACTION_NEXT_ALARM_CLOCK_CHANGED>
pub const AlarmManager_ACTION_NEXT_ALARM_CLOCK_CHANGED : String = "android.app.action.NEXT_ALARM_CLOCK_CHANGED"

///|
/// Docs: <https://developer.android.com/reference/android/app/AlarmManager#ACTION_SCHEDULE_EXACT_ALARM_PERMISSION_STATE_CHANGED>
pub const AlarmManager_ACTION_SCHEDULE_EXACT_ALARM_PERMISSION_STATE_CHANGED : String = "android.app.action.SCHEDULE_EXACT_ALARM_PERMISSION_STATE_CHANGED"

///|
/// Docs: <https://developer.android.com/reference/android/app/AlarmManager#ELAPSED_REALTIME>
pub const AlarmManager_ELAPSED_REALTIME : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/app/AlarmManager#ELAPSED_REALTIME_WAKEUP>
pub const AlarmManager_ELAPSED_REALTIME_WAKEUP : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/app/AlarmManager#INTERVAL_DAY>
pub const AlarmManager_INTERVAL_DAY : Int64 = 86400000L

///|
/// Docs: <https://developer.android.com/reference/android/app/AlarmManager#INTERVAL_FIFTEEN_MINUTES>
pub const AlarmManager_INTERVAL_FIFTEEN_MINUTES : Int64 = 900000L

///|
/// Docs: <https://developer.android.com/reference/android/app/AlarmManager#INTERVAL_HALF_DAY>
pub const AlarmManager_INTERVAL_HALF_DAY : Int64 = 43200000L

///|
/// Docs: <https://developer.android.com/reference/android/app/AlarmManager#INTERVAL_HALF_HOUR>
pub const AlarmManager_INTERVAL_HALF_HOUR : Int64 = 1800000L

///|
/// Docs: <https://developer.android.com/reference/android/app/AlarmManager#INTERVAL_HOUR>
pub const AlarmManager_INTERVAL_HOUR : Int64 = 3600000L

///|
/// Docs: <https://developer.android.com/reference/android/app/AlarmManager#RTC>
pub const AlarmManager_RTC : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/app/AlarmManager#RTC_WAKEUP>
pub const AlarmManager_RTC_WAKEUP : Int32 = 0

///|
let m_alarm_manager__can_schedule_exact_alarms : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AlarmManager", b"canScheduleExactAlarms", b"()Z", false,
)

///|
/// Called to check if the caller can schedule exact alarms.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/AlarmManager#canScheduleExactAlarms()>
pub fn AlarmManager::can_schedule_exact_alarms(
  self : AlarmManager,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_alarm_manager__can_schedule_exact_alarms.invoke_bool_0(self.0)
  value
}

///|
pub fn AlarmManager::can_schedule_exact_alarms_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_alarm_manager__cancel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AlarmManager", b"cancel", b"(Landroid/app/PendingIntent;)V", false,
)

///|
/// Remove any alarms with a matching `Intent`.
/// Docs: <https://developer.android.com/reference/android/app/AlarmManager#cancel(android.app.PendingIntent)>
pub fn[T : IsPendingIntent] AlarmManager::cancel(
  self : AlarmManager,
  operation : T,
) -> Unit {
  m_alarm_manager__cancel.invoke_void_obj(
    self.0,
    operation.as_pending_intent().as_jobject(),
  )
}

///|
let m_alarm_manager__cancel_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AlarmManager", b"cancelAll", b"()V", false,
)

///|
/// Remove all alarms previously set by the caller, if any.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/AlarmManager#cancelAll()>
pub fn AlarmManager::cancel_all(
  self : AlarmManager,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_alarm_manager__cancel_all.invoke_void_0(self.0)
}

///|
pub fn AlarmManager::cancel_all_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_alarm_manager__cancel_on_alarm_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AlarmManager", b"cancel", b"(Landroid/app/AlarmManager$OnAlarmListener;)V",
  false,
)

///|
/// Remove any alarm scheduled to be delivered to the given `OnAlarmListener`.
/// Docs: <https://developer.android.com/reference/android/app/AlarmManager#cancel(android.app.AlarmManager.OnAlarmListener)>
pub fn[T : IsAlarmManager_OnAlarmListener] AlarmManager::cancel_on_alarm_listener(
  self : AlarmManager,
  listener : T,
) -> Unit {
  m_alarm_manager__cancel_on_alarm_listener.invoke_void_obj(
    self.0,
    listener.as_alarm_manager_on_alarm_listener().as_jobject(),
  )
}

///|
let m_alarm_manager__next_alarm_clock : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AlarmManager", b"getNextAlarmClock", b"()Landroid/app/AlarmManager$AlarmClockInfo;",
  false,
)

///|
/// Gets information about the next alarm clock currently scheduled.
/// Docs: <https://developer.android.com/reference/android/app/AlarmManager#getNextAlarmClock()>
pub fn AlarmManager::next_alarm_clock(
  self : AlarmManager,
) -> AlarmManager_AlarmClockInfo? {
  let value = m_alarm_manager__next_alarm_clock.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(AlarmManager_AlarmClockInfo::from_jobject(obj))
  }
}

///|
let m_alarm_manager__set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AlarmManager", b"set", b"(IJLandroid/app/PendingIntent;)V", false,
)

///|
/// Schedule an alarm. Note: for timing operations (ticks, timeouts, etc) it is easier and much more efficient to use `android.os.Handler`. If there is already an alarm scheduled for the
/// Docs: <https://developer.android.com/reference/android/app/AlarmManager#set(int,%20long,%20android.app.PendingIntent)>
pub fn[T : IsPendingIntent] AlarmManager::set(
  self : AlarmManager,
  type_ : Int32,
  trigger_at_millis : Int64,
  operation : T,
) -> Unit {
  let args = m_alarm_manager__set.borrow_args(3)
  args.set_i32(0, type_)
  args.set_i64(1, trigger_at_millis)
  let held2 = operation.as_pending_intent().as_jobject()
  args.set_obj(2, held2)
  m_alarm_manager__set.invoke_void(self.0, args)
  m_alarm_manager__set.release_args()
  @JniRuntime.keepalive(held2)
}

///|
let m_alarm_manager__set_alarm_clock : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AlarmManager", b"setAlarmClock", b"(Landroid/app/AlarmManager$AlarmClockInfo;Landroid/app/PendingIntent;)V",
  false,
)

///|
/// Schedule an alarm that represents an alarm clock, which will be used to notify the user when it goes off.
/// Docs: <https://developer.android.com/reference/android/app/AlarmManager#setAlarmClock(android.app.AlarmManager.AlarmClockInfo,%20android.app.PendingIntent)>
pub fn[T0 : IsAlarmManager_AlarmClockInfo, T1 : IsPendingIntent] AlarmManager::set_alarm_clock(
  self : AlarmManager,
  info : T0,
  operation : T1,
) -> Unit {
  m_alarm_manager__set_alarm_clock.invoke_void_obj_obj(
    self.0,
    info.as_alarm_manager_alarm_clock_info().as_jobject(),
    operation.as_pending_intent().as_jobject(),
  )
}

///|
let m_alarm_manager__set_and_allow_while_idle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AlarmManager", b"setAndAllowWhileIdle", b"(IJLandroid/app/PendingIntent;)V",
  false,
)

///|
/// Like `#set(int, long, PendingIntent)`, but this alarm will be allowed to execute even when the system is in low-power idle (a.k.a.
/// Docs: <https://developer.android.com/reference/android/app/AlarmManager#setAndAllowWhileIdle(int,%20long,%20android.app.PendingIntent)>
pub fn[T : IsPendingIntent] AlarmManager::set_and_allow_while_idle(
  self : AlarmManager,
  type_ : Int32,
  trigger_at_millis : Int64,
  operation : T,
) -> Unit {
  let args = m_alarm_manager__set_and_allow_while_idle.borrow_args(3)
  args.set_i32(0, type_)
  args.set_i64(1, trigger_at_millis)
  let held2 = operation.as_pending_intent().as_jobject()
  args.set_obj(2, held2)
  m_alarm_manager__set_and_allow_while_idle.invoke_void(self.0, args)
  m_alarm_manager__set_and_allow_while_idle.release_args()
  @JniRuntime.keepalive(held2)
}

///|
let m_alarm_manager__set_exact : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AlarmManager", b"setExact", b"(IJLandroid/app/PendingIntent;)V",
  false,
)

///|
/// Schedule an alarm to be delivered precisely at the stated time.
/// Docs: <https://developer.android.com/reference/android/app/AlarmManager#setExact(int,%20long,%20android.app.PendingIntent)>
pub fn[T : IsPendingIntent] AlarmManager::set_exact(
  self : AlarmManager,
  type_ : Int32,
  trigger_at_millis : Int64,
  operation : T,
) -> Unit {
  let args = m_alarm_manager__set_exact.borrow_args(3)
  args.set_i32(0, type_)
  args.set_i64(1, trigger_at_millis)
  let held2 = operation.as_pending_intent().as_jobject()
  args.set_obj(2, held2)
  m_alarm_manager__set_exact.invoke_void(self.0, args)
  m_alarm_manager__set_exact.release_args()
  @JniRuntime.keepalive(held2)
}

///|
let m_alarm_manager__set_exact_and_allow_while_idle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AlarmManager", b"setExactAndAllowWhileIdle", b"(IJLandroid/app/PendingIntent;)V",
  false,
)

///|
/// Like `#setExact(int, long, PendingIntent)`, but this alarm will be allowed to execute even when the system is in low-power idle modes.
/// Docs: <https://developer.android.com/reference/android/app/AlarmManager#setExactAndAllowWhileIdle(int,%20long,%20android.app.PendingIntent)>
pub fn[T : IsPendingIntent] AlarmManager::set_exact_and_allow_while_idle(
  self : AlarmManager,
  type_ : Int32,
  trigger_at_millis : Int64,
  operation : T,
) -> Unit {
  let args = m_alarm_manager__set_exact_and_allow_while_idle.borrow_args(3)
  args.set_i32(0, type_)
  args.set_i64(1, trigger_at_millis)
  let held2 = operation.as_pending_intent().as_jobject()
  args.set_obj(2, held2)
  m_alarm_manager__set_exact_and_allow_while_idle.invoke_void(self.0, args)
  m_alarm_manager__set_exact_and_allow_while_idle.release_args()
  @JniRuntime.keepalive(held2)
}

///|
let m_alarm_manager__set_exact_string_on_alarm_listener_handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AlarmManager", b"setExact", b"(IJLjava/lang/String;Landroid/app/AlarmManager$OnAlarmListener;Landroid/os/Handler;)V",
  false,
)

///|
/// Direct callback version of `#setExact(int, long, PendingIntent)`.
/// Docs: <https://developer.android.com/reference/android/app/AlarmManager#setExact(int,%20long,%20java.lang.String,%20android.app.AlarmManager.OnAlarmListener,%20android.os.Handler)>
pub fn[T3 : IsAlarmManager_OnAlarmListener, T4 : @AndroidOs.IsHandler] AlarmManager::set_exact_string_on_alarm_listener_handler(
  self : AlarmManager,
  type_ : Int32,
  trigger_at_millis : Int64,
  tag : String?,
  listener : T3,
  target_handler : T4?,
) -> Unit {
  let args = m_alarm_manager__set_exact_string_on_alarm_listener_handler.borrow_args(
    5,
  )
  args.set_i32(0, type_)
  args.set_i64(1, trigger_at_millis)
  args.set_string_opt(2, tag)
  let held3 = listener.as_alarm_manager_on_alarm_listener().as_jobject()
  args.set_obj(3, held3)
  let held4 = match target_handler {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_handler().as_jobject()
  }
  args.set_obj(4, held4)
  m_alarm_manager__set_exact_string_on_alarm_listener_handler.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_alarm_manager__set_exact_string_on_alarm_listener_handler.release_args()
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
}

///|
let m_alarm_manager__set_inexact_repeating : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AlarmManager", b"setInexactRepeating", b"(IJJLandroid/app/PendingIntent;)V",
  false,
)

///|
/// Schedule a repeating alarm that has inexact trigger time requirements; for example, an alarm that repeats every hour, but not necessarily at the top of every hour.
/// Docs: <https://developer.android.com/reference/android/app/AlarmManager#setInexactRepeating(int,%20long,%20long,%20android.app.PendingIntent)>
pub fn[T : IsPendingIntent] AlarmManager::set_inexact_repeating(
  self : AlarmManager,
  type_ : Int32,
  trigger_at_millis : Int64,
  interval_millis : Int64,
  operation : T,
) -> Unit {
  let args = m_alarm_manager__set_inexact_repeating.borrow_args(4)
  args.set_i32(0, type_)
  args.set_i64(1, trigger_at_millis)
  args.set_i64(2, interval_millis)
  let held3 = operation.as_pending_intent().as_jobject()
  args.set_obj(3, held3)
  m_alarm_manager__set_inexact_repeating.invoke_void(self.0, args)
  m_alarm_manager__set_inexact_repeating.release_args()
  @JniRuntime.keepalive(held3)
}

///|
let m_alarm_manager__set_repeating : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AlarmManager", b"setRepeating", b"(IJJLandroid/app/PendingIntent;)V",
  false,
)

///|
/// Schedule a repeating alarm.
/// Docs: <https://developer.android.com/reference/android/app/AlarmManager#setRepeating(int,%20long,%20long,%20android.app.PendingIntent)>
pub fn[T : IsPendingIntent] AlarmManager::set_repeating(
  self : AlarmManager,
  type_ : Int32,
  trigger_at_millis : Int64,
  interval_millis : Int64,
  operation : T,
) -> Unit {
  let args = m_alarm_manager__set_repeating.borrow_args(4)
  args.set_i32(0, type_)
  args.set_i64(1, trigger_at_millis)
  args.set_i64(2, interval_millis)
  let held3 = operation.as_pending_intent().as_jobject()
  args.set_obj(3, held3)
  m_alarm_manager__set_repeating.invoke_void(self.0, args)
  m_alarm_manager__set_repeating.release_args()
  @JniRuntime.keepalive(held3)
}

///|
let m_alarm_manager__set_string_on_alarm_listener_handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AlarmManager", b"set", b"(IJLjava/lang/String;Landroid/app/AlarmManager$OnAlarmListener;Landroid/os/Handler;)V",
  false,
)

///|
/// Direct callback version of `#set(int, long, PendingIntent)`.
/// Docs: <https://developer.android.com/reference/android/app/AlarmManager#set(int,%20long,%20java.lang.String,%20android.app.AlarmManager.OnAlarmListener,%20android.os.Handler)>
pub fn[T3 : IsAlarmManager_OnAlarmListener, T4 : @AndroidOs.IsHandler] AlarmManager::set_string_on_alarm_listener_handler(
  self : AlarmManager,
  type_ : Int32,
  trigger_at_millis : Int64,
  tag : String?,
  listener : T3,
  target_handler : T4?,
) -> Unit {
  let args = m_alarm_manager__set_string_on_alarm_listener_handler.borrow_args(
    5,
  )
  args.set_i32(0, type_)
  args.set_i64(1, trigger_at_millis)
  args.set_string_opt(2, tag)
  let held3 = listener.as_alarm_manager_on_alarm_listener().as_jobject()
  args.set_obj(3, held3)
  let held4 = match target_handler {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_handler().as_jobject()
  }
  args.set_obj(4, held4)
  m_alarm_manager__set_string_on_alarm_listener_handler.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_alarm_manager__set_string_on_alarm_listener_handler.release_args()
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
}

///|
let m_alarm_manager__set_time : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AlarmManager", b"setTime", b"(J)V", false,
)

///|
/// Set the system wall clock time.
/// Docs: <https://developer.android.com/reference/android/app/AlarmManager#setTime(long)>
pub fn AlarmManager::set_time(self : AlarmManager, millis : Int64) -> Unit {
  m_alarm_manager__set_time.invoke_void_i64(self.0, millis)
}

///|
let m_alarm_manager__set_time_zone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AlarmManager", b"setTimeZone", b"(Ljava/lang/String;)V", false,
)

///|
/// Sets the system's persistent default time zone.
/// Docs: <https://developer.android.com/reference/android/app/AlarmManager#setTimeZone(java.lang.String)>
pub fn AlarmManager::set_time_zone(
  self : AlarmManager,
  time_zone : String,
) -> Unit {
  let args = m_alarm_manager__set_time_zone.borrow_args(1)
  args.set_string(0, time_zone)
  m_alarm_manager__set_time_zone.invoke_void(self.0, args)
  args.drop_locals()
  m_alarm_manager__set_time_zone.release_args()
}

///|
let m_alarm_manager__set_window : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AlarmManager", b"setWindow", b"(IJJLandroid/app/PendingIntent;)V",
  false,
)

///|
/// Schedule an alarm to be delivered within a given window of time.
/// Docs: <https://developer.android.com/reference/android/app/AlarmManager#setWindow(int,%20long,%20long,%20android.app.PendingIntent)>
pub fn[T : IsPendingIntent] AlarmManager::set_window(
  self : AlarmManager,
  type_ : Int32,
  window_start_millis : Int64,
  window_length_millis : Int64,
  operation : T,
) -> Unit {
  let args = m_alarm_manager__set_window.borrow_args(4)
  args.set_i32(0, type_)
  args.set_i64(1, window_start_millis)
  args.set_i64(2, window_length_millis)
  let held3 = operation.as_pending_intent().as_jobject()
  args.set_obj(3, held3)
  m_alarm_manager__set_window.invoke_void(self.0, args)
  m_alarm_manager__set_window.release_args()
  @JniRuntime.keepalive(held3)
}

///|
let m_alarm_manager__set_window_string_executor_on_alarm_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AlarmManager", b"setWindow", b"(IJJLjava/lang/String;Ljava/util/concurrent/Executor;Landroid/app/AlarmManager$OnAlarmListener;)V",
  false,
)

///|
/// Direct callback version of `#setWindow(int, long, long, PendingIntent)`.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/AlarmManager#setWindow(int,%20long,%20long,%20java.lang.String,%20java.util.concurrent.Executor,%20android.app.AlarmManager.OnAlarmListener)>
pub fn[T4 : @JavaUtilConcurrent.IsExecutor, T5 : IsAlarmManager_OnAlarmListener] AlarmManager::set_window_string_executor_on_alarm_listener(
  self : AlarmManager,
  type_ : Int32,
  window_start_millis : Int64,
  window_length_millis : Int64,
  tag : String?,
  executor : T4,
  listener : T5,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_alarm_manager__set_window_string_executor_on_alarm_listener.borrow_args(
    6,
  )
  args.set_i32(0, type_)
  args.set_i64(1, window_start_millis)
  args.set_i64(2, window_length_millis)
  args.set_string_opt(3, tag)
  let held4 = executor.as_executor().as_jobject()
  args.set_obj(4, held4)
  let held5 = listener.as_alarm_manager_on_alarm_listener().as_jobject()
  args.set_obj(5, held5)
  m_alarm_manager__set_window_string_executor_on_alarm_listener.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_alarm_manager__set_window_string_executor_on_alarm_listener.release_args()
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
}

///|
pub fn AlarmManager::set_window_string_executor_on_alarm_listener_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_alarm_manager__set_window_string_on_alarm_listener_handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AlarmManager", b"setWindow", b"(IJJLjava/lang/String;Landroid/app/AlarmManager$OnAlarmListener;Landroid/os/Handler;)V",
  false,
)

///|
/// Direct callback version of `#setWindow(int, long, long, PendingIntent)`.
/// Docs: <https://developer.android.com/reference/android/app/AlarmManager#setWindow(int,%20long,%20long,%20java.lang.String,%20android.app.AlarmManager.OnAlarmListener,%20android.os.Handler)>
pub fn[T4 : IsAlarmManager_OnAlarmListener, T5 : @AndroidOs.IsHandler] AlarmManager::set_window_string_on_alarm_listener_handler(
  self : AlarmManager,
  type_ : Int32,
  window_start_millis : Int64,
  window_length_millis : Int64,
  tag : String?,
  listener : T4,
  target_handler : T5?,
) -> Unit {
  let args = m_alarm_manager__set_window_string_on_alarm_listener_handler.borrow_args(
    6,
  )
  args.set_i32(0, type_)
  args.set_i64(1, window_start_millis)
  args.set_i64(2, window_length_millis)
  args.set_string_opt(3, tag)
  let held4 = listener.as_alarm_manager_on_alarm_listener().as_jobject()
  args.set_obj(4, held4)
  let held5 = match target_handler {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_handler().as_jobject()
  }
  args.set_obj(5, held5)
  m_alarm_manager__set_window_string_on_alarm_listener_handler.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_alarm_manager__set_window_string_on_alarm_listener_handler.release_args()
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
}

///|
pub fn[T : @JniRuntime.JavaObject] AlarmManager::cast(obj : T) -> AlarmManager? {
  @JniRuntime.cast(obj.as_jobject())
}
