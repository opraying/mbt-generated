///|
/// Describes a battery usage report.
/// Docs: <https://developer.android.com/reference/android/app/ApplicationErrorReport.BatteryInfo>
/// java: android.app.ApplicationErrorReport$BatteryInfo
pub struct ApplicationErrorReport_BatteryInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ApplicationErrorReport_BatteryInfo with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ApplicationErrorReport_BatteryInfo with fn from_jobject(
  obj,
) {
  ApplicationErrorReport_BatteryInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for ApplicationErrorReport_BatteryInfo with fn static_class_name() {
  Some(b"android/app/ApplicationErrorReport$BatteryInfo")
}

///|
pub impl Eq for ApplicationErrorReport_BatteryInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ApplicationErrorReport_BatteryInfo with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ApplicationErrorReport_BatteryInfo with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ApplicationErrorReport_BatteryInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ApplicationErrorReport_BatteryInfo with Eq::{equal, not_equal}

///|
pub extend ApplicationErrorReport_BatteryInfo with Hash::{hash_combine, hash}

///|
pub extend ApplicationErrorReport_BatteryInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for ApplicationErrorReport_BatteryInfo with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ApplicationErrorReport_BatteryInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ApplicationErrorReport_BatteryInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsApplicationErrorReport_BatteryInfo {
  fn as_application_error_report_battery_info(Self) -> ApplicationErrorReport_BatteryInfo
}

///|
pub impl IsApplicationErrorReport_BatteryInfo for ApplicationErrorReport_BatteryInfo with fn as_application_error_report_battery_info(
  self,
) {
  self
}

///|
pub extend ApplicationErrorReport_BatteryInfo with IsApplicationErrorReport_BatteryInfo::{
  as_application_error_report_battery_info,
}

///|
pub impl @JavaLang.IsObject for ApplicationErrorReport_BatteryInfo with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ApplicationErrorReport_BatteryInfo with @JavaLang.IsObject::{
  as_object,
}

///|
let f_application_error_report_battery_info__checkin_details : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/ApplicationErrorReport$BatteryInfo", b"checkinDetails", b"Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ApplicationErrorReport.BatteryInfo#checkinDetails>
pub fn ApplicationErrorReport_BatteryInfo::get_checkin_details(
  self : ApplicationErrorReport_BatteryInfo,
) -> String? {
  match
    f_application_error_report_battery_info__checkin_details.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn ApplicationErrorReport_BatteryInfo::set_checkin_details(
  self : ApplicationErrorReport_BatteryInfo,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_application_error_report_battery_info__checkin_details.set_obj(
    self.0,
    Some(held),
  )
  @JniRuntime.keepalive(held)
}

///|
let f_application_error_report_battery_info__duration_micros : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/ApplicationErrorReport$BatteryInfo", b"durationMicros", b"J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ApplicationErrorReport.BatteryInfo#durationMicros>
pub fn ApplicationErrorReport_BatteryInfo::get_duration_micros(
  self : ApplicationErrorReport_BatteryInfo,
) -> Int64 {
  f_application_error_report_battery_info__duration_micros.get_i64(self.0)
}

///|
pub fn ApplicationErrorReport_BatteryInfo::set_duration_micros(
  self : ApplicationErrorReport_BatteryInfo,
  value : Int64,
) -> Unit {
  f_application_error_report_battery_info__duration_micros.set_i64(
    self.0,
    value,
  )
}

///|
let f_application_error_report_battery_info__usage_details : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/ApplicationErrorReport$BatteryInfo", b"usageDetails", b"Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ApplicationErrorReport.BatteryInfo#usageDetails>
pub fn ApplicationErrorReport_BatteryInfo::get_usage_details(
  self : ApplicationErrorReport_BatteryInfo,
) -> String? {
  match f_application_error_report_battery_info__usage_details.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn ApplicationErrorReport_BatteryInfo::set_usage_details(
  self : ApplicationErrorReport_BatteryInfo,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_application_error_report_battery_info__usage_details.set_obj(
    self.0,
    Some(held),
  )
  @JniRuntime.keepalive(held)
}

///|
let f_application_error_report_battery_info__usage_percent : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/ApplicationErrorReport$BatteryInfo", b"usagePercent", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ApplicationErrorReport.BatteryInfo#usagePercent>
pub fn ApplicationErrorReport_BatteryInfo::get_usage_percent(
  self : ApplicationErrorReport_BatteryInfo,
) -> Int32 {
  f_application_error_report_battery_info__usage_percent.get_i32(self.0)
}

///|
pub fn ApplicationErrorReport_BatteryInfo::set_usage_percent(
  self : ApplicationErrorReport_BatteryInfo,
  value : Int32,
) -> Unit {
  f_application_error_report_battery_info__usage_percent.set_i32(self.0, value)
}

///|
let m_application_error_report_battery_info__dump : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ApplicationErrorReport$BatteryInfo", b"dump", b"(Landroid/util/Printer;Ljava/lang/String;)V",
  false,
)

///|
/// Dump a BatteryInfo instance to a Printer.
/// Docs: <https://developer.android.com/reference/android/app/ApplicationErrorReport.BatteryInfo#dump(android.util.Printer,%20java.lang.String)>
pub fn[T : @AndroidUtil.IsPrinter] ApplicationErrorReport_BatteryInfo::dump(
  self : ApplicationErrorReport_BatteryInfo,
  pw : T,
  prefix : String,
) -> Unit {
  let args = m_application_error_report_battery_info__dump.borrow_args(2)
  let held0 = pw.as_printer().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, prefix)
  m_application_error_report_battery_info__dump.invoke_void(self.0, args)
  args.drop_locals()
  m_application_error_report_battery_info__dump.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_application_error_report_battery_info__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ApplicationErrorReport$BatteryInfo", b"<init>", b"()V", false,
)

///|
/// Create an uninitialized instance of BatteryInfo.
/// Docs: <https://developer.android.com/reference/android/app/ApplicationErrorReport.BatteryInfo#BatteryInfo()>
pub fn ApplicationErrorReport_BatteryInfo::new() -> ApplicationErrorReport_BatteryInfo {
  let made = m_application_error_report_battery_info__new.invoke_new_0()
  match made {
    Some(obj) => ApplicationErrorReport_BatteryInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ApplicationErrorReport_BatteryInfo::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_application_error_report_battery_info__new_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ApplicationErrorReport$BatteryInfo", b"<init>", b"(Landroid/os/Parcel;)V",
  false,
)

///|
/// Create an instance of BatteryInfo initialized from a Parcel.
/// Docs: <https://developer.android.com/reference/android/app/ApplicationErrorReport.BatteryInfo#BatteryInfo(android.os.Parcel)>
pub fn[T : @AndroidOs.IsParcel] ApplicationErrorReport_BatteryInfo::new_parcel(
  in_ : T,
) -> ApplicationErrorReport_BatteryInfo {
  let made = m_application_error_report_battery_info__new_parcel.invoke_new_obj(
    in_.as_parcel().as_jobject(),
  )
  match made {
    Some(obj) => ApplicationErrorReport_BatteryInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ApplicationErrorReport_BatteryInfo::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_application_error_report_battery_info__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ApplicationErrorReport$BatteryInfo", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Save a BatteryInfo instance to a parcel.
/// Docs: <https://developer.android.com/reference/android/app/ApplicationErrorReport.BatteryInfo#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] ApplicationErrorReport_BatteryInfo::write_to_parcel(
  self : ApplicationErrorReport_BatteryInfo,
  dest : T,
  flags : Int32,
) -> Unit {
  m_application_error_report_battery_info__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ApplicationErrorReport_BatteryInfo::cast(
  obj : T,
) -> ApplicationErrorReport_BatteryInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
