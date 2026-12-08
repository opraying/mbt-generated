///|
/// Describes a running service report.
/// Docs: <https://developer.android.com/reference/android/app/ApplicationErrorReport.RunningServiceInfo>
/// java: android.app.ApplicationErrorReport$RunningServiceInfo
pub struct ApplicationErrorReport_RunningServiceInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ApplicationErrorReport_RunningServiceInfo with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ApplicationErrorReport_RunningServiceInfo with fn from_jobject(
  obj,
) {
  ApplicationErrorReport_RunningServiceInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for ApplicationErrorReport_RunningServiceInfo with fn static_class_name() {
  Some(b"android/app/ApplicationErrorReport$RunningServiceInfo")
}

///|
pub impl Eq for ApplicationErrorReport_RunningServiceInfo with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ApplicationErrorReport_RunningServiceInfo with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ApplicationErrorReport_RunningServiceInfo with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ApplicationErrorReport_RunningServiceInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ApplicationErrorReport_RunningServiceInfo with Eq::{equal, not_equal}

///|
pub extend ApplicationErrorReport_RunningServiceInfo with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ApplicationErrorReport_RunningServiceInfo with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ApplicationErrorReport_RunningServiceInfo with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ApplicationErrorReport_RunningServiceInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ApplicationErrorReport_RunningServiceInfo with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsApplicationErrorReport_RunningServiceInfo {
  fn as_application_error_report_running_service_info(Self) -> ApplicationErrorReport_RunningServiceInfo
}

///|
pub impl IsApplicationErrorReport_RunningServiceInfo for ApplicationErrorReport_RunningServiceInfo with fn as_application_error_report_running_service_info(
  self,
) {
  self
}

///|
pub extend ApplicationErrorReport_RunningServiceInfo with IsApplicationErrorReport_RunningServiceInfo::{
  as_application_error_report_running_service_info,
}

///|
pub impl @JavaLang.IsObject for ApplicationErrorReport_RunningServiceInfo with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ApplicationErrorReport_RunningServiceInfo with @JavaLang.IsObject::{
  as_object,
}

///|
let f_application_error_report_running_service_info__duration_millis : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/ApplicationErrorReport$RunningServiceInfo", b"durationMillis", b"J",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ApplicationErrorReport.RunningServiceInfo#durationMillis>
pub fn ApplicationErrorReport_RunningServiceInfo::get_duration_millis(
  self : ApplicationErrorReport_RunningServiceInfo,
) -> Int64 {
  f_application_error_report_running_service_info__duration_millis.get_i64(
    self.0,
  )
}

///|
pub fn ApplicationErrorReport_RunningServiceInfo::set_duration_millis(
  self : ApplicationErrorReport_RunningServiceInfo,
  value : Int64,
) -> Unit {
  f_application_error_report_running_service_info__duration_millis.set_i64(
    self.0,
    value,
  )
}

///|
let f_application_error_report_running_service_info__service_details : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/ApplicationErrorReport$RunningServiceInfo", b"serviceDetails", b"Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ApplicationErrorReport.RunningServiceInfo#serviceDetails>
pub fn ApplicationErrorReport_RunningServiceInfo::get_service_details(
  self : ApplicationErrorReport_RunningServiceInfo,
) -> String? {
  match
    f_application_error_report_running_service_info__service_details.get_obj(
      self.0,
    ) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn ApplicationErrorReport_RunningServiceInfo::set_service_details(
  self : ApplicationErrorReport_RunningServiceInfo,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_application_error_report_running_service_info__service_details.set_obj(
    self.0,
    Some(held),
  )
  @JniRuntime.keepalive(held)
}

///|
let m_application_error_report_running_service_info__dump : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ApplicationErrorReport$RunningServiceInfo", b"dump", b"(Landroid/util/Printer;Ljava/lang/String;)V",
  false,
)

///|
/// Dump a BatteryInfo instance to a Printer.
/// Docs: <https://developer.android.com/reference/android/app/ApplicationErrorReport.RunningServiceInfo#dump(android.util.Printer,%20java.lang.String)>
pub fn[T : @AndroidUtil.IsPrinter] ApplicationErrorReport_RunningServiceInfo::dump(
  self : ApplicationErrorReport_RunningServiceInfo,
  pw : T,
  prefix : String,
) -> Unit {
  let args = m_application_error_report_running_service_info__dump.borrow_args(
    2,
  )
  let held0 = pw.as_printer().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, prefix)
  m_application_error_report_running_service_info__dump.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_application_error_report_running_service_info__dump.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_application_error_report_running_service_info__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ApplicationErrorReport$RunningServiceInfo", b"<init>", b"()V", false,
)

///|
/// Create an uninitialized instance of RunningServiceInfo.
/// Docs: <https://developer.android.com/reference/android/app/ApplicationErrorReport.RunningServiceInfo#RunningServiceInfo()>
pub fn ApplicationErrorReport_RunningServiceInfo::new() -> ApplicationErrorReport_RunningServiceInfo {
  let made = m_application_error_report_running_service_info__new.invoke_new_0()
  match made {
    Some(obj) => ApplicationErrorReport_RunningServiceInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ApplicationErrorReport_RunningServiceInfo::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_application_error_report_running_service_info__new_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ApplicationErrorReport$RunningServiceInfo", b"<init>", b"(Landroid/os/Parcel;)V",
  false,
)

///|
/// Create an instance of RunningServiceInfo initialized from a Parcel.
/// Docs: <https://developer.android.com/reference/android/app/ApplicationErrorReport.RunningServiceInfo#RunningServiceInfo(android.os.Parcel)>
pub fn[T : @AndroidOs.IsParcel] ApplicationErrorReport_RunningServiceInfo::new_parcel(
  in_ : T,
) -> ApplicationErrorReport_RunningServiceInfo {
  let made = m_application_error_report_running_service_info__new_parcel.invoke_new_obj(
    in_.as_parcel().as_jobject(),
  )
  match made {
    Some(obj) => ApplicationErrorReport_RunningServiceInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ApplicationErrorReport_RunningServiceInfo::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_application_error_report_running_service_info__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ApplicationErrorReport$RunningServiceInfo", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Save a RunningServiceInfo instance to a parcel.
/// Docs: <https://developer.android.com/reference/android/app/ApplicationErrorReport.RunningServiceInfo#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] ApplicationErrorReport_RunningServiceInfo::write_to_parcel(
  self : ApplicationErrorReport_RunningServiceInfo,
  dest : T,
  flags : Int32,
) -> Unit {
  m_application_error_report_running_service_info__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ApplicationErrorReport_RunningServiceInfo::cast(
  obj : T,
) -> ApplicationErrorReport_RunningServiceInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
