///|
/// Direct-notification alarms: the requester must be running continuously from the time the alarm is set to the time it is delivered, or delivery will fail.
/// Docs: <https://developer.android.com/reference/android/app/AlarmManager.OnAlarmListener>
/// java: android.app.AlarmManager$OnAlarmListener
pub struct AlarmManager_OnAlarmListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AlarmManager_OnAlarmListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AlarmManager_OnAlarmListener with fn from_jobject(
  obj,
) {
  AlarmManager_OnAlarmListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for AlarmManager_OnAlarmListener with fn static_class_name() {
  Some(b"android/app/AlarmManager$OnAlarmListener")
}

///|
pub impl Eq for AlarmManager_OnAlarmListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AlarmManager_OnAlarmListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AlarmManager_OnAlarmListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AlarmManager_OnAlarmListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AlarmManager_OnAlarmListener with Eq::{equal, not_equal}

///|
pub extend AlarmManager_OnAlarmListener with Hash::{hash_combine, hash}

///|
pub extend AlarmManager_OnAlarmListener with Show::{output, to_string}

///|
pub impl @debug.Debug for AlarmManager_OnAlarmListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AlarmManager_OnAlarmListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AlarmManager_OnAlarmListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsAlarmManager_OnAlarmListener {
  fn as_alarm_manager_on_alarm_listener(Self) -> AlarmManager_OnAlarmListener
}

///|
pub impl IsAlarmManager_OnAlarmListener for AlarmManager_OnAlarmListener with fn as_alarm_manager_on_alarm_listener(
  self,
) {
  self
}

///|
pub extend AlarmManager_OnAlarmListener with IsAlarmManager_OnAlarmListener::{
  as_alarm_manager_on_alarm_listener,
}

///|
pub impl @JavaLang.IsObject for AlarmManager_OnAlarmListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AlarmManager_OnAlarmListener with @JavaLang.IsObject::{as_object}

///|
let m_alarm_manager_on_alarm_listener__on_alarm : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AlarmManager$OnAlarmListener", b"onAlarm", b"()V", false,
)

///|
/// Callback method that is invoked by the system when the alarm time is reached.
/// Docs: <https://developer.android.com/reference/android/app/AlarmManager.OnAlarmListener#onAlarm()>
pub fn AlarmManager_OnAlarmListener::on_alarm(
  self : AlarmManager_OnAlarmListener,
) -> Unit {
  m_alarm_manager_on_alarm_listener__on_alarm.invoke_void_0(self.0)
}

///|
pub fn[T : @JniRuntime.JavaObject] AlarmManager_OnAlarmListener::cast(
  obj : T,
) -> AlarmManager_OnAlarmListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.app.AlarmManager$OnAlarmListener.onAlarm`.
pub fn AlarmManager_OnAlarmListener::implement(
  on_alarm : () -> Unit raise?,
) -> AlarmManager_OnAlarmListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/app/AlarmManager$OnAlarmListener"],
    (__sig, _args) => {
      if __sig == "onAlarm()V" {
        on_alarm()
        None
      } else {
        None
      }
    },
  )
  AlarmManager_OnAlarmListener::from_jobject(__proxy)
}
