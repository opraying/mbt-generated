///|
/// The AlarmClock provider contains an Intent action and extras that can be used to start an Activity to set a new alarm or timer in an alarm clock application.
/// Docs: <https://developer.android.com/reference/android/provider/AlarmClock>
/// java: android.provider.AlarmClock
pub struct AlarmClock(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AlarmClock with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AlarmClock with fn from_jobject(obj) {
  AlarmClock(obj)
}

///|
pub impl @JniRuntime.JavaObject for AlarmClock with fn static_class_name() {
  Some(b"android/provider/AlarmClock")
}

///|
pub impl Eq for AlarmClock with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AlarmClock with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AlarmClock with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AlarmClock with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AlarmClock with Eq::{equal, not_equal}

///|
pub extend AlarmClock with Hash::{hash_combine, hash}

///|
pub extend AlarmClock with Show::{output, to_string}

///|
pub impl @debug.Debug for AlarmClock with fn to_repr(self) {
  @debug.Repr::opaque_("AlarmClock", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend AlarmClock with @debug.Debug::{to_repr}

///|
pub(open) trait IsAlarmClock {
  fn as_alarm_clock(Self) -> AlarmClock
}

///|
pub impl IsAlarmClock for AlarmClock with fn as_alarm_clock(self) {
  self
}

///|
pub extend AlarmClock with IsAlarmClock::{as_alarm_clock}

///|
pub impl @JavaLang.IsObject for AlarmClock with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AlarmClock with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/AlarmClock#ACTION_DISMISS_ALARM>
pub const AlarmClock_ACTION_DISMISS_ALARM : String = "android.intent.action.DISMISS_ALARM"

///|
/// Docs: <https://developer.android.com/reference/android/provider/AlarmClock#ACTION_DISMISS_TIMER>
pub const AlarmClock_ACTION_DISMISS_TIMER : String = "android.intent.action.DISMISS_TIMER"

///|
/// Docs: <https://developer.android.com/reference/android/provider/AlarmClock#ACTION_SET_ALARM>
pub const AlarmClock_ACTION_SET_ALARM : String = "android.intent.action.SET_ALARM"

///|
/// Docs: <https://developer.android.com/reference/android/provider/AlarmClock#ACTION_SET_TIMER>
pub const AlarmClock_ACTION_SET_TIMER : String = "android.intent.action.SET_TIMER"

///|
/// Docs: <https://developer.android.com/reference/android/provider/AlarmClock#ACTION_SHOW_ALARMS>
pub const AlarmClock_ACTION_SHOW_ALARMS : String = "android.intent.action.SHOW_ALARMS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/AlarmClock#ACTION_SHOW_TIMERS>
pub const AlarmClock_ACTION_SHOW_TIMERS : String = "android.intent.action.SHOW_TIMERS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/AlarmClock#ACTION_SNOOZE_ALARM>
pub const AlarmClock_ACTION_SNOOZE_ALARM : String = "android.intent.action.SNOOZE_ALARM"

///|
/// Docs: <https://developer.android.com/reference/android/provider/AlarmClock#ALARM_SEARCH_MODE_ALL>
pub const AlarmClock_ALARM_SEARCH_MODE_ALL : String = "android.all"

///|
/// Docs: <https://developer.android.com/reference/android/provider/AlarmClock#ALARM_SEARCH_MODE_LABEL>
pub const AlarmClock_ALARM_SEARCH_MODE_LABEL : String = "android.label"

///|
/// Docs: <https://developer.android.com/reference/android/provider/AlarmClock#ALARM_SEARCH_MODE_NEXT>
pub const AlarmClock_ALARM_SEARCH_MODE_NEXT : String = "android.next"

///|
/// Docs: <https://developer.android.com/reference/android/provider/AlarmClock#ALARM_SEARCH_MODE_TIME>
pub const AlarmClock_ALARM_SEARCH_MODE_TIME : String = "android.time"

///|
/// Docs: <https://developer.android.com/reference/android/provider/AlarmClock#EXTRA_ALARM_SEARCH_MODE>
pub const AlarmClock_EXTRA_ALARM_SEARCH_MODE : String = "android.intent.extra.alarm.SEARCH_MODE"

///|
/// Docs: <https://developer.android.com/reference/android/provider/AlarmClock#EXTRA_ALARM_SNOOZE_DURATION>
pub const AlarmClock_EXTRA_ALARM_SNOOZE_DURATION : String = "android.intent.extra.alarm.SNOOZE_DURATION"

///|
/// Docs: <https://developer.android.com/reference/android/provider/AlarmClock#EXTRA_DAYS>
pub const AlarmClock_EXTRA_DAYS : String = "android.intent.extra.alarm.DAYS"

///|
/// Docs: <https://developer.android.com/reference/android/provider/AlarmClock#EXTRA_HOUR>
pub const AlarmClock_EXTRA_HOUR : String = "android.intent.extra.alarm.HOUR"

///|
/// Docs: <https://developer.android.com/reference/android/provider/AlarmClock#EXTRA_IS_PM>
pub const AlarmClock_EXTRA_IS_PM : String = "android.intent.extra.alarm.IS_PM"

///|
/// Docs: <https://developer.android.com/reference/android/provider/AlarmClock#EXTRA_LENGTH>
pub const AlarmClock_EXTRA_LENGTH : String = "android.intent.extra.alarm.LENGTH"

///|
/// Docs: <https://developer.android.com/reference/android/provider/AlarmClock#EXTRA_MESSAGE>
pub const AlarmClock_EXTRA_MESSAGE : String = "android.intent.extra.alarm.MESSAGE"

///|
/// Docs: <https://developer.android.com/reference/android/provider/AlarmClock#EXTRA_MINUTES>
pub const AlarmClock_EXTRA_MINUTES : String = "android.intent.extra.alarm.MINUTES"

///|
/// Docs: <https://developer.android.com/reference/android/provider/AlarmClock#EXTRA_RINGTONE>
pub const AlarmClock_EXTRA_RINGTONE : String = "android.intent.extra.alarm.RINGTONE"

///|
/// Docs: <https://developer.android.com/reference/android/provider/AlarmClock#EXTRA_SKIP_UI>
pub const AlarmClock_EXTRA_SKIP_UI : String = "android.intent.extra.alarm.SKIP_UI"

///|
/// Docs: <https://developer.android.com/reference/android/provider/AlarmClock#EXTRA_VIBRATE>
pub const AlarmClock_EXTRA_VIBRATE : String = "android.intent.extra.alarm.VIBRATE"

///|
/// Docs: <https://developer.android.com/reference/android/provider/AlarmClock#VALUE_RINGTONE_SILENT>
pub const AlarmClock_VALUE_RINGTONE_SILENT : String = "silent"

///|
let m_alarm_clock__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/AlarmClock", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/AlarmClock#AlarmClock()>
pub fn AlarmClock::new() -> AlarmClock {
  let made = m_alarm_clock__new.invoke_new_0()
  match made {
    Some(obj) => AlarmClock::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AlarmClock::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] AlarmClock::cast(obj : T) -> AlarmClock? {
  @JniRuntime.cast(obj.as_jobject())
}
