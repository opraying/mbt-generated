///|
/// Describes an application crash.
/// Docs: <https://developer.android.com/reference/android/app/ApplicationErrorReport.CrashInfo>
/// java: android.app.ApplicationErrorReport$CrashInfo
pub struct ApplicationErrorReport_CrashInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ApplicationErrorReport_CrashInfo with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ApplicationErrorReport_CrashInfo with fn from_jobject(
  obj,
) {
  ApplicationErrorReport_CrashInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for ApplicationErrorReport_CrashInfo with fn static_class_name() {
  Some(b"android/app/ApplicationErrorReport$CrashInfo")
}

///|
pub impl Eq for ApplicationErrorReport_CrashInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ApplicationErrorReport_CrashInfo with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ApplicationErrorReport_CrashInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ApplicationErrorReport_CrashInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ApplicationErrorReport_CrashInfo with Eq::{equal, not_equal}

///|
pub extend ApplicationErrorReport_CrashInfo with Hash::{hash_combine, hash}

///|
pub extend ApplicationErrorReport_CrashInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for ApplicationErrorReport_CrashInfo with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ApplicationErrorReport_CrashInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ApplicationErrorReport_CrashInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsApplicationErrorReport_CrashInfo {
  fn as_application_error_report_crash_info(Self) -> ApplicationErrorReport_CrashInfo
}

///|
pub impl IsApplicationErrorReport_CrashInfo for ApplicationErrorReport_CrashInfo with fn as_application_error_report_crash_info(
  self,
) {
  self
}

///|
pub extend ApplicationErrorReport_CrashInfo with IsApplicationErrorReport_CrashInfo::{
  as_application_error_report_crash_info,
}

///|
pub impl @JavaLang.IsObject for ApplicationErrorReport_CrashInfo with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ApplicationErrorReport_CrashInfo with @JavaLang.IsObject::{as_object}

///|
let f_application_error_report_crash_info__exception_class_name : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/ApplicationErrorReport$CrashInfo", b"exceptionClassName", b"Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ApplicationErrorReport.CrashInfo#exceptionClassName>
pub fn ApplicationErrorReport_CrashInfo::get_exception_class_name(
  self : ApplicationErrorReport_CrashInfo,
) -> String? {
  match
    f_application_error_report_crash_info__exception_class_name.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn ApplicationErrorReport_CrashInfo::set_exception_class_name(
  self : ApplicationErrorReport_CrashInfo,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_application_error_report_crash_info__exception_class_name.set_obj(
    self.0,
    Some(held),
  )
  @JniRuntime.keepalive(held)
}

///|
let f_application_error_report_crash_info__exception_message : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/ApplicationErrorReport$CrashInfo", b"exceptionMessage", b"Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ApplicationErrorReport.CrashInfo#exceptionMessage>
pub fn ApplicationErrorReport_CrashInfo::get_exception_message(
  self : ApplicationErrorReport_CrashInfo,
) -> String? {
  match
    f_application_error_report_crash_info__exception_message.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn ApplicationErrorReport_CrashInfo::set_exception_message(
  self : ApplicationErrorReport_CrashInfo,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_application_error_report_crash_info__exception_message.set_obj(
    self.0,
    Some(held),
  )
  @JniRuntime.keepalive(held)
}

///|
let f_application_error_report_crash_info__stack_trace : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/ApplicationErrorReport$CrashInfo", b"stackTrace", b"Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ApplicationErrorReport.CrashInfo#stackTrace>
pub fn ApplicationErrorReport_CrashInfo::get_stack_trace(
  self : ApplicationErrorReport_CrashInfo,
) -> String? {
  match f_application_error_report_crash_info__stack_trace.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn ApplicationErrorReport_CrashInfo::set_stack_trace(
  self : ApplicationErrorReport_CrashInfo,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_application_error_report_crash_info__stack_trace.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let f_application_error_report_crash_info__throw_class_name : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/ApplicationErrorReport$CrashInfo", b"throwClassName", b"Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ApplicationErrorReport.CrashInfo#throwClassName>
pub fn ApplicationErrorReport_CrashInfo::get_throw_class_name(
  self : ApplicationErrorReport_CrashInfo,
) -> String? {
  match
    f_application_error_report_crash_info__throw_class_name.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn ApplicationErrorReport_CrashInfo::set_throw_class_name(
  self : ApplicationErrorReport_CrashInfo,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_application_error_report_crash_info__throw_class_name.set_obj(
    self.0,
    Some(held),
  )
  @JniRuntime.keepalive(held)
}

///|
let f_application_error_report_crash_info__throw_file_name : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/ApplicationErrorReport$CrashInfo", b"throwFileName", b"Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ApplicationErrorReport.CrashInfo#throwFileName>
pub fn ApplicationErrorReport_CrashInfo::get_throw_file_name(
  self : ApplicationErrorReport_CrashInfo,
) -> String? {
  match f_application_error_report_crash_info__throw_file_name.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn ApplicationErrorReport_CrashInfo::set_throw_file_name(
  self : ApplicationErrorReport_CrashInfo,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_application_error_report_crash_info__throw_file_name.set_obj(
    self.0,
    Some(held),
  )
  @JniRuntime.keepalive(held)
}

///|
let f_application_error_report_crash_info__throw_line_number : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/ApplicationErrorReport$CrashInfo", b"throwLineNumber", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ApplicationErrorReport.CrashInfo#throwLineNumber>
pub fn ApplicationErrorReport_CrashInfo::get_throw_line_number(
  self : ApplicationErrorReport_CrashInfo,
) -> Int32 {
  f_application_error_report_crash_info__throw_line_number.get_i32(self.0)
}

///|
pub fn ApplicationErrorReport_CrashInfo::set_throw_line_number(
  self : ApplicationErrorReport_CrashInfo,
  value : Int32,
) -> Unit {
  f_application_error_report_crash_info__throw_line_number.set_i32(
    self.0,
    value,
  )
}

///|
let f_application_error_report_crash_info__throw_method_name : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/ApplicationErrorReport$CrashInfo", b"throwMethodName", b"Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ApplicationErrorReport.CrashInfo#throwMethodName>
pub fn ApplicationErrorReport_CrashInfo::get_throw_method_name(
  self : ApplicationErrorReport_CrashInfo,
) -> String? {
  match
    f_application_error_report_crash_info__throw_method_name.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn ApplicationErrorReport_CrashInfo::set_throw_method_name(
  self : ApplicationErrorReport_CrashInfo,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_application_error_report_crash_info__throw_method_name.set_obj(
    self.0,
    Some(held),
  )
  @JniRuntime.keepalive(held)
}

///|
let m_application_error_report_crash_info__dump : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ApplicationErrorReport$CrashInfo", b"dump", b"(Landroid/util/Printer;Ljava/lang/String;)V",
  false,
)

///|
/// Dump a CrashInfo instance to a Printer.
/// Docs: <https://developer.android.com/reference/android/app/ApplicationErrorReport.CrashInfo#dump(android.util.Printer,%20java.lang.String)>
pub fn[T : @AndroidUtil.IsPrinter] ApplicationErrorReport_CrashInfo::dump(
  self : ApplicationErrorReport_CrashInfo,
  pw : T,
  prefix : String,
) -> Unit {
  let args = m_application_error_report_crash_info__dump.borrow_args(2)
  let held0 = pw.as_printer().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, prefix)
  m_application_error_report_crash_info__dump.invoke_void(self.0, args)
  args.drop_locals()
  m_application_error_report_crash_info__dump.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_application_error_report_crash_info__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ApplicationErrorReport$CrashInfo", b"<init>", b"()V", false,
)

///|
/// Create an uninitialized instance of CrashInfo.
/// Docs: <https://developer.android.com/reference/android/app/ApplicationErrorReport.CrashInfo#CrashInfo()>
pub fn ApplicationErrorReport_CrashInfo::new() -> ApplicationErrorReport_CrashInfo {
  let made = m_application_error_report_crash_info__new.invoke_new_0()
  match made {
    Some(obj) => ApplicationErrorReport_CrashInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ApplicationErrorReport_CrashInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_application_error_report_crash_info__new_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ApplicationErrorReport$CrashInfo", b"<init>", b"(Landroid/os/Parcel;)V",
  false,
)

///|
/// Create an instance of CrashInfo initialized from a Parcel.
/// Docs: <https://developer.android.com/reference/android/app/ApplicationErrorReport.CrashInfo#CrashInfo(android.os.Parcel)>
pub fn[T : @AndroidOs.IsParcel] ApplicationErrorReport_CrashInfo::new_parcel(
  in_ : T,
) -> ApplicationErrorReport_CrashInfo {
  let made = m_application_error_report_crash_info__new_parcel.invoke_new_obj(
    in_.as_parcel().as_jobject(),
  )
  match made {
    Some(obj) => ApplicationErrorReport_CrashInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ApplicationErrorReport_CrashInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_application_error_report_crash_info__new_throwable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ApplicationErrorReport$CrashInfo", b"<init>", b"(Ljava/lang/Throwable;)V",
  false,
)

///|
/// Create an instance of CrashInfo initialized from an exception.
/// Docs: <https://developer.android.com/reference/android/app/ApplicationErrorReport.CrashInfo#CrashInfo(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] ApplicationErrorReport_CrashInfo::new_throwable(
  tr : T,
) -> ApplicationErrorReport_CrashInfo {
  let made = m_application_error_report_crash_info__new_throwable.invoke_new_obj(
    tr.as_throwable().as_jobject(),
  )
  match made {
    Some(obj) => ApplicationErrorReport_CrashInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ApplicationErrorReport_CrashInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_application_error_report_crash_info__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ApplicationErrorReport$CrashInfo", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Save a CrashInfo instance to a parcel.
/// Docs: <https://developer.android.com/reference/android/app/ApplicationErrorReport.CrashInfo#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] ApplicationErrorReport_CrashInfo::write_to_parcel(
  self : ApplicationErrorReport_CrashInfo,
  dest : T,
  flags : Int32,
) -> Unit {
  m_application_error_report_crash_info__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ApplicationErrorReport_CrashInfo::cast(
  obj : T,
) -> ApplicationErrorReport_CrashInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
