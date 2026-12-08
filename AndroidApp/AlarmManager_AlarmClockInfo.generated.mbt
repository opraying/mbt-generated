///|
/// An immutable description of a scheduled "alarm clock" event.
/// Docs: <https://developer.android.com/reference/android/app/AlarmManager.AlarmClockInfo>
/// java: android.app.AlarmManager$AlarmClockInfo
pub struct AlarmManager_AlarmClockInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AlarmManager_AlarmClockInfo with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AlarmManager_AlarmClockInfo with fn from_jobject(
  obj,
) {
  AlarmManager_AlarmClockInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for AlarmManager_AlarmClockInfo with fn static_class_name() {
  Some(b"android/app/AlarmManager$AlarmClockInfo")
}

///|
pub impl Eq for AlarmManager_AlarmClockInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AlarmManager_AlarmClockInfo with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AlarmManager_AlarmClockInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AlarmManager_AlarmClockInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AlarmManager_AlarmClockInfo with Eq::{equal, not_equal}

///|
pub extend AlarmManager_AlarmClockInfo with Hash::{hash_combine, hash}

///|
pub extend AlarmManager_AlarmClockInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for AlarmManager_AlarmClockInfo with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AlarmManager_AlarmClockInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AlarmManager_AlarmClockInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsAlarmManager_AlarmClockInfo {
  fn as_alarm_manager_alarm_clock_info(Self) -> AlarmManager_AlarmClockInfo
}

///|
pub impl IsAlarmManager_AlarmClockInfo for AlarmManager_AlarmClockInfo with fn as_alarm_manager_alarm_clock_info(
  self,
) {
  self
}

///|
pub extend AlarmManager_AlarmClockInfo with IsAlarmManager_AlarmClockInfo::{
  as_alarm_manager_alarm_clock_info,
}

///|
pub impl @AndroidOs.IsParcelable for AlarmManager_AlarmClockInfo with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend AlarmManager_AlarmClockInfo with @AndroidOs.IsParcelable::{
  as_parcelable,
}

///|
pub impl @JavaLang.IsObject for AlarmManager_AlarmClockInfo with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AlarmManager_AlarmClockInfo with @JavaLang.IsObject::{as_object}

///|
let f_alarm_manager_alarm_clock_info__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/AlarmManager$AlarmClockInfo", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/app/AlarmManager$AlarmClockInfo;>;
/// Docs: <https://developer.android.com/reference/android/app/AlarmManager.AlarmClockInfo#CREATOR>
pub fn AlarmManager_AlarmClockInfo::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_alarm_manager_alarm_clock_info__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
let m_alarm_manager_alarm_clock_info__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AlarmManager$AlarmClockInfo", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/AlarmManager.AlarmClockInfo#describeContents()>
pub fn AlarmManager_AlarmClockInfo::describe_contents(
  self : AlarmManager_AlarmClockInfo,
) -> Int32 {
  let value = m_alarm_manager_alarm_clock_info__describe_contents.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_alarm_manager_alarm_clock_info__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AlarmManager$AlarmClockInfo", b"<init>", b"(JLandroid/app/PendingIntent;)V",
  false,
)

///|
/// Creates a new alarm clock description.
/// Docs: <https://developer.android.com/reference/android/app/AlarmManager.AlarmClockInfo#AlarmClockInfo(long,%20android.app.PendingIntent)>
pub fn[T : IsPendingIntent] AlarmManager_AlarmClockInfo::new(
  trigger_time : Int64,
  show_intent : T,
) -> AlarmManager_AlarmClockInfo {
  let args = m_alarm_manager_alarm_clock_info__new.borrow_args(2)
  args.set_i64(0, trigger_time)
  let held1 = show_intent.as_pending_intent().as_jobject()
  args.set_obj(1, held1)
  let made = m_alarm_manager_alarm_clock_info__new.invoke_new(args)
  m_alarm_manager_alarm_clock_info__new.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => AlarmManager_AlarmClockInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AlarmManager_AlarmClockInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_alarm_manager_alarm_clock_info__show_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AlarmManager$AlarmClockInfo", b"getShowIntent", b"()Landroid/app/PendingIntent;",
  false,
)

///|
/// Returns an intent that can be used to show or edit details of the alarm clock in the application that scheduled it.
/// Docs: <https://developer.android.com/reference/android/app/AlarmManager.AlarmClockInfo#getShowIntent()>
pub fn AlarmManager_AlarmClockInfo::show_intent(
  self : AlarmManager_AlarmClockInfo,
) -> PendingIntent? {
  let value = m_alarm_manager_alarm_clock_info__show_intent.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(PendingIntent::from_jobject(obj))
  }
}

///|
let m_alarm_manager_alarm_clock_info__trigger_time : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AlarmManager$AlarmClockInfo", b"getTriggerTime", b"()J", false,
)

///|
/// Returns the time at which the alarm is going to trigger.
/// Docs: <https://developer.android.com/reference/android/app/AlarmManager.AlarmClockInfo#getTriggerTime()>
pub fn AlarmManager_AlarmClockInfo::trigger_time(
  self : AlarmManager_AlarmClockInfo,
) -> Int64 {
  let value = m_alarm_manager_alarm_clock_info__trigger_time.invoke_i64_0(
    self.0,
  )
  value
}

///|
let m_alarm_manager_alarm_clock_info__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AlarmManager$AlarmClockInfo", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/AlarmManager.AlarmClockInfo#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] AlarmManager_AlarmClockInfo::write_to_parcel(
  self : AlarmManager_AlarmClockInfo,
  dest : T,
  flags : Int32,
) -> Unit {
  m_alarm_manager_alarm_clock_info__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] AlarmManager_AlarmClockInfo::cast(
  obj : T,
) -> AlarmManager_AlarmClockInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
