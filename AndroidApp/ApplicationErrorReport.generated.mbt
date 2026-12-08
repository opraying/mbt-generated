///|
/// Describes an application error.
/// Docs: <https://developer.android.com/reference/android/app/ApplicationErrorReport>
/// java: android.app.ApplicationErrorReport
pub struct ApplicationErrorReport(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ApplicationErrorReport with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ApplicationErrorReport with fn from_jobject(
  obj,
) {
  ApplicationErrorReport(obj)
}

///|
pub impl @JniRuntime.JavaObject for ApplicationErrorReport with fn static_class_name() {
  Some(b"android/app/ApplicationErrorReport")
}

///|
pub impl Eq for ApplicationErrorReport with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ApplicationErrorReport with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ApplicationErrorReport with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ApplicationErrorReport with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ApplicationErrorReport with Eq::{equal, not_equal}

///|
pub extend ApplicationErrorReport with Hash::{hash_combine, hash}

///|
pub extend ApplicationErrorReport with Show::{output, to_string}

///|
pub impl @debug.Debug for ApplicationErrorReport with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ApplicationErrorReport",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ApplicationErrorReport with @debug.Debug::{to_repr}

///|
pub(open) trait IsApplicationErrorReport {
  fn as_application_error_report(Self) -> ApplicationErrorReport
}

///|
pub impl IsApplicationErrorReport for ApplicationErrorReport with fn as_application_error_report(
  self,
) {
  self
}

///|
pub extend ApplicationErrorReport with IsApplicationErrorReport::{
  as_application_error_report,
}

///|
pub impl @AndroidOs.IsParcelable for ApplicationErrorReport with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend ApplicationErrorReport with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for ApplicationErrorReport with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ApplicationErrorReport with @JavaLang.IsObject::{as_object}

///|
let f_application_error_report__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/ApplicationErrorReport", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/app/ApplicationErrorReport;>;
/// Docs: <https://developer.android.com/reference/android/app/ApplicationErrorReport#CREATOR>
pub fn ApplicationErrorReport::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_application_error_report__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/app/ApplicationErrorReport#TYPE_ANR>
pub const ApplicationErrorReport_TYPE_ANR : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/app/ApplicationErrorReport#TYPE_BATTERY>
pub const ApplicationErrorReport_TYPE_BATTERY : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/app/ApplicationErrorReport#TYPE_CRASH>
pub const ApplicationErrorReport_TYPE_CRASH : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/app/ApplicationErrorReport#TYPE_NONE>
pub const ApplicationErrorReport_TYPE_NONE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/app/ApplicationErrorReport#TYPE_RUNNING_SERVICE>
pub const ApplicationErrorReport_TYPE_RUNNING_SERVICE : Int32 = 5

///|
let f_application_error_report__anr_info : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/ApplicationErrorReport", b"anrInfo", b"Landroid/app/ApplicationErrorReport$AnrInfo;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ApplicationErrorReport#anrInfo>
pub fn ApplicationErrorReport::get_anr_info(
  self : ApplicationErrorReport,
) -> ApplicationErrorReport_AnrInfo? {
  match f_application_error_report__anr_info.get_obj(self.0) {
    None => None
    Some(obj) => Some(ApplicationErrorReport_AnrInfo::from_jobject(obj))
  }
}

///|
pub fn ApplicationErrorReport::set_anr_info(
  self : ApplicationErrorReport,
  value : ApplicationErrorReport_AnrInfo,
) -> Unit {
  f_application_error_report__anr_info.set_obj(self.0, Some(value.as_jobject()))
}

///|
let f_application_error_report__battery_info : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/ApplicationErrorReport", b"batteryInfo", b"Landroid/app/ApplicationErrorReport$BatteryInfo;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ApplicationErrorReport#batteryInfo>
pub fn ApplicationErrorReport::get_battery_info(
  self : ApplicationErrorReport,
) -> ApplicationErrorReport_BatteryInfo? {
  match f_application_error_report__battery_info.get_obj(self.0) {
    None => None
    Some(obj) => Some(ApplicationErrorReport_BatteryInfo::from_jobject(obj))
  }
}

///|
pub fn ApplicationErrorReport::set_battery_info(
  self : ApplicationErrorReport,
  value : ApplicationErrorReport_BatteryInfo,
) -> Unit {
  f_application_error_report__battery_info.set_obj(
    self.0,
    Some(value.as_jobject()),
  )
}

///|
let f_application_error_report__crash_info : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/ApplicationErrorReport", b"crashInfo", b"Landroid/app/ApplicationErrorReport$CrashInfo;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ApplicationErrorReport#crashInfo>
pub fn ApplicationErrorReport::get_crash_info(
  self : ApplicationErrorReport,
) -> ApplicationErrorReport_CrashInfo? {
  match f_application_error_report__crash_info.get_obj(self.0) {
    None => None
    Some(obj) => Some(ApplicationErrorReport_CrashInfo::from_jobject(obj))
  }
}

///|
pub fn ApplicationErrorReport::set_crash_info(
  self : ApplicationErrorReport,
  value : ApplicationErrorReport_CrashInfo,
) -> Unit {
  f_application_error_report__crash_info.set_obj(
    self.0,
    Some(value.as_jobject()),
  )
}

///|
let f_application_error_report__installer_package_name : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/ApplicationErrorReport", b"installerPackageName", b"Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ApplicationErrorReport#installerPackageName>
pub fn ApplicationErrorReport::get_installer_package_name(
  self : ApplicationErrorReport,
) -> String? {
  match f_application_error_report__installer_package_name.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn ApplicationErrorReport::set_installer_package_name(
  self : ApplicationErrorReport,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_application_error_report__installer_package_name.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let f_application_error_report__package_name : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/ApplicationErrorReport", b"packageName", b"Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ApplicationErrorReport#packageName>
pub fn ApplicationErrorReport::get_package_name(
  self : ApplicationErrorReport,
) -> String? {
  match f_application_error_report__package_name.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn ApplicationErrorReport::set_package_name(
  self : ApplicationErrorReport,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_application_error_report__package_name.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let f_application_error_report__process_name : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/ApplicationErrorReport", b"processName", b"Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ApplicationErrorReport#processName>
pub fn ApplicationErrorReport::get_process_name(
  self : ApplicationErrorReport,
) -> String? {
  match f_application_error_report__process_name.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn ApplicationErrorReport::set_process_name(
  self : ApplicationErrorReport,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_application_error_report__process_name.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let f_application_error_report__running_service_info : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/ApplicationErrorReport", b"runningServiceInfo", b"Landroid/app/ApplicationErrorReport$RunningServiceInfo;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ApplicationErrorReport#runningServiceInfo>
pub fn ApplicationErrorReport::get_running_service_info(
  self : ApplicationErrorReport,
) -> ApplicationErrorReport_RunningServiceInfo? {
  match f_application_error_report__running_service_info.get_obj(self.0) {
    None => None
    Some(obj) =>
      Some(ApplicationErrorReport_RunningServiceInfo::from_jobject(obj))
  }
}

///|
pub fn ApplicationErrorReport::set_running_service_info(
  self : ApplicationErrorReport,
  value : ApplicationErrorReport_RunningServiceInfo,
) -> Unit {
  f_application_error_report__running_service_info.set_obj(
    self.0,
    Some(value.as_jobject()),
  )
}

///|
let f_application_error_report__system_app : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/ApplicationErrorReport", b"systemApp", b"Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ApplicationErrorReport#systemApp>
pub fn ApplicationErrorReport::get_system_app(
  self : ApplicationErrorReport,
) -> Bool {
  f_application_error_report__system_app.get_bool(self.0)
}

///|
pub fn ApplicationErrorReport::set_system_app(
  self : ApplicationErrorReport,
  value : Bool,
) -> Unit {
  f_application_error_report__system_app.set_bool(self.0, value)
}

///|
let f_application_error_report__time : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/ApplicationErrorReport", b"time", b"J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ApplicationErrorReport#time>
pub fn ApplicationErrorReport::get_time(self : ApplicationErrorReport) -> Int64 {
  f_application_error_report__time.get_i64(self.0)
}

///|
pub fn ApplicationErrorReport::set_time(
  self : ApplicationErrorReport,
  value : Int64,
) -> Unit {
  f_application_error_report__time.set_i64(self.0, value)
}

///|
let f_application_error_report__type : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/ApplicationErrorReport", b"type", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ApplicationErrorReport#type>
pub fn ApplicationErrorReport::get_type(self : ApplicationErrorReport) -> Int32 {
  f_application_error_report__type.get_i32(self.0)
}

///|
pub fn ApplicationErrorReport::set_type(
  self : ApplicationErrorReport,
  value : Int32,
) -> Unit {
  f_application_error_report__type.set_i32(self.0, value)
}

///|
let m_application_error_report__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ApplicationErrorReport", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ApplicationErrorReport#describeContents()>
pub fn ApplicationErrorReport::describe_contents(
  self : ApplicationErrorReport,
) -> Int32 {
  let value = m_application_error_report__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_application_error_report__dump : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ApplicationErrorReport", b"dump", b"(Landroid/util/Printer;Ljava/lang/String;)V",
  false,
)

///|
/// Dump the report to a Printer.
/// Docs: <https://developer.android.com/reference/android/app/ApplicationErrorReport#dump(android.util.Printer,%20java.lang.String)>
pub fn[T : @AndroidUtil.IsPrinter] ApplicationErrorReport::dump(
  self : ApplicationErrorReport,
  pw : T,
  prefix : String,
) -> Unit {
  let args = m_application_error_report__dump.borrow_args(2)
  let held0 = pw.as_printer().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, prefix)
  m_application_error_report__dump.invoke_void(self.0, args)
  args.drop_locals()
  m_application_error_report__dump.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_application_error_report__get_error_report_receiver : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ApplicationErrorReport", b"getErrorReportReceiver", b"(Landroid/content/Context;Ljava/lang/String;I)Landroid/content/ComponentName;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ApplicationErrorReport#getErrorReportReceiver(android.content.Context,%20java.lang.String,%20int)>
pub fn[T : @AndroidContent.IsContext] ApplicationErrorReport::get_error_report_receiver(
  context : T,
  package_name : String,
  app_flags : Int32,
) -> @AndroidContent.ComponentName? {
  let args = m_application_error_report__get_error_report_receiver.borrow_args(
    3,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, package_name)
  args.set_i32(2, app_flags)
  let value = m_application_error_report__get_error_report_receiver.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_application_error_report__get_error_report_receiver.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.ComponentName::from_jobject(obj))
  }
}

///|
let m_application_error_report__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ApplicationErrorReport", b"<init>", b"()V", false,
)

///|
/// Create an uninitialized instance of `ApplicationErrorReport`.
/// Docs: <https://developer.android.com/reference/android/app/ApplicationErrorReport#ApplicationErrorReport()>
pub fn ApplicationErrorReport::new() -> ApplicationErrorReport {
  let made = m_application_error_report__new.invoke_new_0()
  match made {
    Some(obj) => ApplicationErrorReport::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ApplicationErrorReport::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_application_error_report__read_from_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ApplicationErrorReport", b"readFromParcel", b"(Landroid/os/Parcel;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ApplicationErrorReport#readFromParcel(android.os.Parcel)>
pub fn[T : @AndroidOs.IsParcel] ApplicationErrorReport::read_from_parcel(
  self : ApplicationErrorReport,
  in_ : T,
) -> Unit {
  m_application_error_report__read_from_parcel.invoke_void_obj(
    self.0,
    in_.as_parcel().as_jobject(),
  )
}

///|
let m_application_error_report__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ApplicationErrorReport", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ApplicationErrorReport#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] ApplicationErrorReport::write_to_parcel(
  self : ApplicationErrorReport,
  dest : T,
  flags : Int32,
) -> Unit {
  m_application_error_report__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ApplicationErrorReport::cast(
  obj : T,
) -> ApplicationErrorReport? {
  @JniRuntime.cast(obj.as_jobject())
}
