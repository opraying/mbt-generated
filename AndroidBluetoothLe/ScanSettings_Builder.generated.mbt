///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanSettings.Builder>
/// java: android.bluetooth.le.ScanSettings$Builder
pub struct ScanSettings_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ScanSettings_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ScanSettings_Builder with fn from_jobject(
  obj,
) {
  ScanSettings_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ScanSettings_Builder with fn static_class_name() {
  Some(b"android/bluetooth/le/ScanSettings$Builder")
}

///|
pub impl Eq for ScanSettings_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ScanSettings_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ScanSettings_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ScanSettings_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ScanSettings_Builder with Eq::{equal, not_equal}

///|
pub extend ScanSettings_Builder with Hash::{hash_combine, hash}

///|
pub extend ScanSettings_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for ScanSettings_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ScanSettings_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ScanSettings_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsScanSettings_Builder {
  fn as_scan_settings_builder(Self) -> ScanSettings_Builder
}

///|
pub impl IsScanSettings_Builder for ScanSettings_Builder with fn as_scan_settings_builder(
  self,
) {
  self
}

///|
pub extend ScanSettings_Builder with IsScanSettings_Builder::{
  as_scan_settings_builder,
}

///|
pub impl @JavaLang.IsObject for ScanSettings_Builder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ScanSettings_Builder with @JavaLang.IsObject::{as_object}

///|
let m_scan_settings_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/ScanSettings$Builder", b"build", b"()Landroid/bluetooth/le/ScanSettings;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanSettings.Builder#build()>
pub fn ScanSettings_Builder::build(
  self : ScanSettings_Builder,
) -> ScanSettings? {
  let value = m_scan_settings_builder__build.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ScanSettings::from_jobject(obj))
  }
}

///|
let m_scan_settings_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/ScanSettings$Builder", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanSettings.Builder#Builder()>
pub fn ScanSettings_Builder::new() -> ScanSettings_Builder {
  let made = m_scan_settings_builder__new.invoke_new_0()
  match made {
    Some(obj) => ScanSettings_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ScanSettings_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_scan_settings_builder__set_callback_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/ScanSettings$Builder", b"setCallbackType", b"(I)Landroid/bluetooth/le/ScanSettings$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanSettings.Builder#setCallbackType(int)>
pub fn ScanSettings_Builder::set_callback_type(
  self : ScanSettings_Builder,
  callback_type : Int32,
) -> ScanSettings_Builder {
  let value = m_scan_settings_builder__set_callback_type.invoke_obj_i32(
    self.0,
    callback_type,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ScanSettings_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ScanSettings_Builder::from_jobject(obj)
  }
}

///|
let m_scan_settings_builder__set_legacy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/ScanSettings$Builder", b"setLegacy", b"(Z)Landroid/bluetooth/le/ScanSettings$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanSettings.Builder#setLegacy(boolean)>
pub fn ScanSettings_Builder::set_legacy(
  self : ScanSettings_Builder,
  legacy : Bool,
) -> ScanSettings_Builder {
  let args = m_scan_settings_builder__set_legacy.borrow_args(1)
  args.set_bool(0, legacy)
  let value = m_scan_settings_builder__set_legacy.invoke_obj(self.0, args)
  m_scan_settings_builder__set_legacy.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ScanSettings_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ScanSettings_Builder::from_jobject(obj)
  }
}

///|
let m_scan_settings_builder__set_match_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/ScanSettings$Builder", b"setMatchMode", b"(I)Landroid/bluetooth/le/ScanSettings$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanSettings.Builder#setMatchMode(int)>
pub fn ScanSettings_Builder::set_match_mode(
  self : ScanSettings_Builder,
  match_mode : Int32,
) -> ScanSettings_Builder {
  let value = m_scan_settings_builder__set_match_mode.invoke_obj_i32(
    self.0,
    match_mode,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ScanSettings_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ScanSettings_Builder::from_jobject(obj)
  }
}

///|
let m_scan_settings_builder__set_num_of_matches : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/ScanSettings$Builder", b"setNumOfMatches", b"(I)Landroid/bluetooth/le/ScanSettings$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanSettings.Builder#setNumOfMatches(int)>
pub fn ScanSettings_Builder::set_num_of_matches(
  self : ScanSettings_Builder,
  num_of_matches : Int32,
) -> ScanSettings_Builder {
  let value = m_scan_settings_builder__set_num_of_matches.invoke_obj_i32(
    self.0,
    num_of_matches,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ScanSettings_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ScanSettings_Builder::from_jobject(obj)
  }
}

///|
let m_scan_settings_builder__set_phy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/ScanSettings$Builder", b"setPhy", b"(I)Landroid/bluetooth/le/ScanSettings$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanSettings.Builder#setPhy(int)>
pub fn ScanSettings_Builder::set_phy(
  self : ScanSettings_Builder,
  phy : Int32,
) -> ScanSettings_Builder {
  let value = m_scan_settings_builder__set_phy.invoke_obj_i32(self.0, phy)
  match value {
    None => {
      @JniRuntime.abort_null()
      ScanSettings_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ScanSettings_Builder::from_jobject(obj)
  }
}

///|
let m_scan_settings_builder__set_report_delay : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/ScanSettings$Builder", b"setReportDelay", b"(J)Landroid/bluetooth/le/ScanSettings$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanSettings.Builder#setReportDelay(long)>
pub fn ScanSettings_Builder::set_report_delay(
  self : ScanSettings_Builder,
  report_delay_millis : Int64,
) -> ScanSettings_Builder {
  let value = m_scan_settings_builder__set_report_delay.invoke_obj_i64(
    self.0,
    report_delay_millis,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ScanSettings_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ScanSettings_Builder::from_jobject(obj)
  }
}

///|
let m_scan_settings_builder__set_scan_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/le/ScanSettings$Builder", b"setScanMode", b"(I)Landroid/bluetooth/le/ScanSettings$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/le/ScanSettings.Builder#setScanMode(int)>
pub fn ScanSettings_Builder::set_scan_mode(
  self : ScanSettings_Builder,
  scan_mode : Int32,
) -> ScanSettings_Builder {
  let value = m_scan_settings_builder__set_scan_mode.invoke_obj_i32(
    self.0,
    scan_mode,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ScanSettings_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ScanSettings_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ScanSettings_Builder::cast(
  obj : T,
) -> ScanSettings_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
