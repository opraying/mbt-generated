///|
/// Describes an application not responding error.
/// Docs: <https://developer.android.com/reference/android/app/ApplicationErrorReport.AnrInfo>
/// java: android.app.ApplicationErrorReport$AnrInfo
pub struct ApplicationErrorReport_AnrInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ApplicationErrorReport_AnrInfo with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ApplicationErrorReport_AnrInfo with fn from_jobject(
  obj,
) {
  ApplicationErrorReport_AnrInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for ApplicationErrorReport_AnrInfo with fn static_class_name() {
  Some(b"android/app/ApplicationErrorReport$AnrInfo")
}

///|
pub impl Eq for ApplicationErrorReport_AnrInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ApplicationErrorReport_AnrInfo with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ApplicationErrorReport_AnrInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ApplicationErrorReport_AnrInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ApplicationErrorReport_AnrInfo with Eq::{equal, not_equal}

///|
pub extend ApplicationErrorReport_AnrInfo with Hash::{hash_combine, hash}

///|
pub extend ApplicationErrorReport_AnrInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for ApplicationErrorReport_AnrInfo with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ApplicationErrorReport_AnrInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ApplicationErrorReport_AnrInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsApplicationErrorReport_AnrInfo {
  fn as_application_error_report_anr_info(Self) -> ApplicationErrorReport_AnrInfo
}

///|
pub impl IsApplicationErrorReport_AnrInfo for ApplicationErrorReport_AnrInfo with fn as_application_error_report_anr_info(
  self,
) {
  self
}

///|
pub extend ApplicationErrorReport_AnrInfo with IsApplicationErrorReport_AnrInfo::{
  as_application_error_report_anr_info,
}

///|
pub impl @JavaLang.IsObject for ApplicationErrorReport_AnrInfo with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ApplicationErrorReport_AnrInfo with @JavaLang.IsObject::{as_object}

///|
let f_application_error_report_anr_info__activity : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/ApplicationErrorReport$AnrInfo", b"activity", b"Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ApplicationErrorReport.AnrInfo#activity>
pub fn ApplicationErrorReport_AnrInfo::get_activity(
  self : ApplicationErrorReport_AnrInfo,
) -> String? {
  match f_application_error_report_anr_info__activity.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn ApplicationErrorReport_AnrInfo::set_activity(
  self : ApplicationErrorReport_AnrInfo,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_application_error_report_anr_info__activity.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let f_application_error_report_anr_info__cause : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/ApplicationErrorReport$AnrInfo", b"cause", b"Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ApplicationErrorReport.AnrInfo#cause>
pub fn ApplicationErrorReport_AnrInfo::get_cause(
  self : ApplicationErrorReport_AnrInfo,
) -> String? {
  match f_application_error_report_anr_info__cause.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn ApplicationErrorReport_AnrInfo::set_cause(
  self : ApplicationErrorReport_AnrInfo,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_application_error_report_anr_info__cause.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let f_application_error_report_anr_info__info : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/ApplicationErrorReport$AnrInfo", b"info", b"Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ApplicationErrorReport.AnrInfo#info>
pub fn ApplicationErrorReport_AnrInfo::get_info(
  self : ApplicationErrorReport_AnrInfo,
) -> String? {
  match f_application_error_report_anr_info__info.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn ApplicationErrorReport_AnrInfo::set_info(
  self : ApplicationErrorReport_AnrInfo,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_application_error_report_anr_info__info.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let m_application_error_report_anr_info__dump : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ApplicationErrorReport$AnrInfo", b"dump", b"(Landroid/util/Printer;Ljava/lang/String;)V",
  false,
)

///|
/// Dump an AnrInfo instance to a Printer.
/// Docs: <https://developer.android.com/reference/android/app/ApplicationErrorReport.AnrInfo#dump(android.util.Printer,%20java.lang.String)>
pub fn[T : @AndroidUtil.IsPrinter] ApplicationErrorReport_AnrInfo::dump(
  self : ApplicationErrorReport_AnrInfo,
  pw : T,
  prefix : String,
) -> Unit {
  let args = m_application_error_report_anr_info__dump.borrow_args(2)
  let held0 = pw.as_printer().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, prefix)
  m_application_error_report_anr_info__dump.invoke_void(self.0, args)
  args.drop_locals()
  m_application_error_report_anr_info__dump.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_application_error_report_anr_info__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ApplicationErrorReport$AnrInfo", b"<init>", b"()V", false,
)

///|
/// Create an uninitialized instance of AnrInfo.
/// Docs: <https://developer.android.com/reference/android/app/ApplicationErrorReport.AnrInfo#AnrInfo()>
pub fn ApplicationErrorReport_AnrInfo::new() -> ApplicationErrorReport_AnrInfo {
  let made = m_application_error_report_anr_info__new.invoke_new_0()
  match made {
    Some(obj) => ApplicationErrorReport_AnrInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ApplicationErrorReport_AnrInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_application_error_report_anr_info__new_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ApplicationErrorReport$AnrInfo", b"<init>", b"(Landroid/os/Parcel;)V",
  false,
)

///|
/// Create an instance of AnrInfo initialized from a Parcel.
/// Docs: <https://developer.android.com/reference/android/app/ApplicationErrorReport.AnrInfo#AnrInfo(android.os.Parcel)>
pub fn[T : @AndroidOs.IsParcel] ApplicationErrorReport_AnrInfo::new_parcel(
  in_ : T,
) -> ApplicationErrorReport_AnrInfo {
  let made = m_application_error_report_anr_info__new_parcel.invoke_new_obj(
    in_.as_parcel().as_jobject(),
  )
  match made {
    Some(obj) => ApplicationErrorReport_AnrInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ApplicationErrorReport_AnrInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_application_error_report_anr_info__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ApplicationErrorReport$AnrInfo", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Save an AnrInfo instance to a parcel.
/// Docs: <https://developer.android.com/reference/android/app/ApplicationErrorReport.AnrInfo#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] ApplicationErrorReport_AnrInfo::write_to_parcel(
  self : ApplicationErrorReport_AnrInfo,
  dest : T,
  flags : Int32,
) -> Unit {
  m_application_error_report_anr_info__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ApplicationErrorReport_AnrInfo::cast(
  obj : T,
) -> ApplicationErrorReport_AnrInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
