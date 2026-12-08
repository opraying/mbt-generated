///|
/// Compatibility library for `AlarmManager` with fallbacks for older platforms.
/// Docs: <https://developer.android.com/reference/androidx/core/app/AlarmManagerCompat>
/// java: androidx.core.app.AlarmManagerCompat
pub struct AlarmManagerCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AlarmManagerCompat with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AlarmManagerCompat with fn from_jobject(obj) {
  AlarmManagerCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for AlarmManagerCompat with fn static_class_name() {
  Some(b"androidx/core/app/AlarmManagerCompat")
}

///|
pub impl Eq for AlarmManagerCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AlarmManagerCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AlarmManagerCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AlarmManagerCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AlarmManagerCompat with Eq::{equal, not_equal}

///|
pub extend AlarmManagerCompat with Hash::{hash_combine, hash}

///|
pub extend AlarmManagerCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for AlarmManagerCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AlarmManagerCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AlarmManagerCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsAlarmManagerCompat {
  fn as_alarm_manager_compat(Self) -> AlarmManagerCompat
}

///|
pub impl IsAlarmManagerCompat for AlarmManagerCompat with fn as_alarm_manager_compat(
  self,
) {
  self
}

///|
pub extend AlarmManagerCompat with IsAlarmManagerCompat::{
  as_alarm_manager_compat,
}

///|
pub impl @JavaLang.IsObject for AlarmManagerCompat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AlarmManagerCompat with @JavaLang.IsObject::{as_object}

///|
let m_alarm_manager_compat__can_schedule_exact_alarms : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/AlarmManagerCompat", b"canScheduleExactAlarms", b"(Landroid/app/AlarmManager;)Z",
  true,
)

///|
/// Called to check if the caller can schedule exact alarms.
/// Docs: <https://developer.android.com/reference/androidx/core/app/AlarmManagerCompat#canScheduleExactAlarms(android.app.AlarmManager)>
pub fn[T : @AndroidApp.IsAlarmManager] AlarmManagerCompat::can_schedule_exact_alarms(
  alarm_manager : T,
) -> Bool {
  let value = m_alarm_manager_compat__can_schedule_exact_alarms.invoke_static_bool_obj(
    alarm_manager.as_alarm_manager().as_jobject(),
  )
  value
}

///|
let m_alarm_manager_compat__set_alarm_clock : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/AlarmManagerCompat", b"setAlarmClock", b"(Landroid/app/AlarmManager;JLandroid/app/PendingIntent;Landroid/app/PendingIntent;)V",
  true,
)

///|
/// Schedule an alarm that represents an alarm clock.
/// Docs: <https://developer.android.com/reference/androidx/core/app/AlarmManagerCompat#setAlarmClock(android.app.AlarmManager,%20long,%20android.app.PendingIntent,%20android.app.PendingIntent)>
pub fn[
  T0 : @AndroidApp.IsAlarmManager,
  T2 : @AndroidApp.IsPendingIntent,
  T3 : @AndroidApp.IsPendingIntent,
] AlarmManagerCompat::set_alarm_clock(
  alarm_manager : T0,
  trigger_time : Int64,
  show_intent : T2,
  operation : T3,
) -> Unit {
  let args = m_alarm_manager_compat__set_alarm_clock.borrow_args(4)
  let held0 = alarm_manager.as_alarm_manager().as_jobject()
  args.set_obj(0, held0)
  args.set_i64(1, trigger_time)
  let held2 = show_intent.as_pending_intent().as_jobject()
  args.set_obj(2, held2)
  let held3 = operation.as_pending_intent().as_jobject()
  args.set_obj(3, held3)
  m_alarm_manager_compat__set_alarm_clock.invoke_static_void(args)
  m_alarm_manager_compat__set_alarm_clock.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
}

///|
let m_alarm_manager_compat__set_and_allow_while_idle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/AlarmManagerCompat", b"setAndAllowWhileIdle", b"(Landroid/app/AlarmManager;IJLandroid/app/PendingIntent;)V",
  true,
)

///|
/// Like `AlarmManager#set(int, long, PendingIntent)`, but this alarm will be allowed to execute even when the system is in low-power idle modes.
/// Docs: <https://developer.android.com/reference/androidx/core/app/AlarmManagerCompat#setAndAllowWhileIdle(android.app.AlarmManager,%20int,%20long,%20android.app.PendingIntent)>
pub fn[T0 : @AndroidApp.IsAlarmManager, T3 : @AndroidApp.IsPendingIntent] AlarmManagerCompat::set_and_allow_while_idle(
  alarm_manager : T0,
  type_ : Int32,
  trigger_at_millis : Int64,
  operation : T3,
) -> Unit {
  let args = m_alarm_manager_compat__set_and_allow_while_idle.borrow_args(4)
  let held0 = alarm_manager.as_alarm_manager().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, type_)
  args.set_i64(2, trigger_at_millis)
  let held3 = operation.as_pending_intent().as_jobject()
  args.set_obj(3, held3)
  m_alarm_manager_compat__set_and_allow_while_idle.invoke_static_void(args)
  m_alarm_manager_compat__set_and_allow_while_idle.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
}

///|
let m_alarm_manager_compat__set_exact : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/AlarmManagerCompat", b"setExact", b"(Landroid/app/AlarmManager;IJLandroid/app/PendingIntent;)V",
  true,
)

///|
/// Schedule an alarm to be delivered precisely at the stated time.
/// Docs: <https://developer.android.com/reference/androidx/core/app/AlarmManagerCompat#setExact(android.app.AlarmManager,%20int,%20long,%20android.app.PendingIntent)>
pub fn[T0 : @AndroidApp.IsAlarmManager, T3 : @AndroidApp.IsPendingIntent] AlarmManagerCompat::set_exact(
  alarm_manager : T0,
  type_ : Int32,
  trigger_at_millis : Int64,
  operation : T3,
) -> Unit {
  let args = m_alarm_manager_compat__set_exact.borrow_args(4)
  let held0 = alarm_manager.as_alarm_manager().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, type_)
  args.set_i64(2, trigger_at_millis)
  let held3 = operation.as_pending_intent().as_jobject()
  args.set_obj(3, held3)
  m_alarm_manager_compat__set_exact.invoke_static_void(args)
  m_alarm_manager_compat__set_exact.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
}

///|
let m_alarm_manager_compat__set_exact_and_allow_while_idle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/AlarmManagerCompat", b"setExactAndAllowWhileIdle", b"(Landroid/app/AlarmManager;IJLandroid/app/PendingIntent;)V",
  true,
)

///|
/// Like `#setExact`, but this alarm will be allowed to execute even when the system is in low-power idle modes.
/// Docs: <https://developer.android.com/reference/androidx/core/app/AlarmManagerCompat#setExactAndAllowWhileIdle(android.app.AlarmManager,%20int,%20long,%20android.app.PendingIntent)>
pub fn[T0 : @AndroidApp.IsAlarmManager, T3 : @AndroidApp.IsPendingIntent] AlarmManagerCompat::set_exact_and_allow_while_idle(
  alarm_manager : T0,
  type_ : Int32,
  trigger_at_millis : Int64,
  operation : T3,
) -> Unit {
  let args = m_alarm_manager_compat__set_exact_and_allow_while_idle.borrow_args(
    4,
  )
  let held0 = alarm_manager.as_alarm_manager().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, type_)
  args.set_i64(2, trigger_at_millis)
  let held3 = operation.as_pending_intent().as_jobject()
  args.set_obj(3, held3)
  m_alarm_manager_compat__set_exact_and_allow_while_idle.invoke_static_void(
    args,
  )
  m_alarm_manager_compat__set_exact_and_allow_while_idle.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
}

///|
pub fn[T : @JniRuntime.JavaObject] AlarmManagerCompat::cast(
  obj : T,
) -> AlarmManagerCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
