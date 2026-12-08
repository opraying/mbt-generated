///|
/// Class that includes connectivity information for a specific Network at a specific time.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityDiagnosticsManager.ConnectivityReport>
/// java: android.net.ConnectivityDiagnosticsManager$ConnectivityReport
pub struct ConnectivityDiagnosticsManager_ConnectivityReport(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for ConnectivityDiagnosticsManager_ConnectivityReport with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ConnectivityDiagnosticsManager_ConnectivityReport with fn from_jobject(
  obj,
) {
  ConnectivityDiagnosticsManager_ConnectivityReport(obj)
}

///|
pub impl @JniRuntime.JavaObject for ConnectivityDiagnosticsManager_ConnectivityReport with fn static_class_name() {
  Some(b"android/net/ConnectivityDiagnosticsManager$ConnectivityReport")
}

///|
pub impl Eq for ConnectivityDiagnosticsManager_ConnectivityReport with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ConnectivityDiagnosticsManager_ConnectivityReport with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ConnectivityDiagnosticsManager_ConnectivityReport with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ConnectivityDiagnosticsManager_ConnectivityReport with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ConnectivityDiagnosticsManager_ConnectivityReport with Eq::{
  equal,
  not_equal,
}

///|
pub extend ConnectivityDiagnosticsManager_ConnectivityReport with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ConnectivityDiagnosticsManager_ConnectivityReport with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ConnectivityDiagnosticsManager_ConnectivityReport with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ConnectivityDiagnosticsManager_ConnectivityReport",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ConnectivityDiagnosticsManager_ConnectivityReport with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsConnectivityDiagnosticsManager_ConnectivityReport {
  fn as_connectivity_diagnostics_manager_connectivity_report(Self) -> ConnectivityDiagnosticsManager_ConnectivityReport
}

///|
pub impl IsConnectivityDiagnosticsManager_ConnectivityReport for ConnectivityDiagnosticsManager_ConnectivityReport with fn as_connectivity_diagnostics_manager_connectivity_report(
  self,
) {
  self
}

///|
pub extend ConnectivityDiagnosticsManager_ConnectivityReport with IsConnectivityDiagnosticsManager_ConnectivityReport::{
  as_connectivity_diagnostics_manager_connectivity_report,
}

///|
pub impl @AndroidOs.IsParcelable for ConnectivityDiagnosticsManager_ConnectivityReport with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend ConnectivityDiagnosticsManager_ConnectivityReport with @AndroidOs.IsParcelable::{
  as_parcelable,
}

///|
pub impl @JavaLang.IsObject for ConnectivityDiagnosticsManager_ConnectivityReport with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ConnectivityDiagnosticsManager_ConnectivityReport with @JavaLang.IsObject::{
  as_object,
}

///|
let f_connectivity_diagnostics_manager_connectivity_report__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/net/ConnectivityDiagnosticsManager$ConnectivityReport", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/net/ConnectivityDiagnosticsManager$ConnectivityReport;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityDiagnosticsManager.ConnectivityReport#CREATOR>
pub fn ConnectivityDiagnosticsManager_ConnectivityReport::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  match
    f_connectivity_diagnostics_manager_connectivity_report__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn ConnectivityDiagnosticsManager_ConnectivityReport::creator_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityDiagnosticsManager.ConnectivityReport#KEY_NETWORK_PROBES_ATTEMPTED_BITMASK>
pub const ConnectivityDiagnosticsManager_ConnectivityReport_KEY_NETWORK_PROBES_ATTEMPTED_BITMASK : String = "networkProbesAttempted"

///|
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityDiagnosticsManager.ConnectivityReport#KEY_NETWORK_PROBES_SUCCEEDED_BITMASK>
pub const ConnectivityDiagnosticsManager_ConnectivityReport_KEY_NETWORK_PROBES_SUCCEEDED_BITMASK : String = "networkProbesSucceeded"

///|
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityDiagnosticsManager.ConnectivityReport#KEY_NETWORK_VALIDATION_RESULT>
pub const ConnectivityDiagnosticsManager_ConnectivityReport_KEY_NETWORK_VALIDATION_RESULT : String = "networkValidationResult"

///|
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityDiagnosticsManager.ConnectivityReport#NETWORK_PROBE_DNS>
pub const ConnectivityDiagnosticsManager_ConnectivityReport_NETWORK_PROBE_DNS : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityDiagnosticsManager.ConnectivityReport#NETWORK_PROBE_FALLBACK>
pub const ConnectivityDiagnosticsManager_ConnectivityReport_NETWORK_PROBE_FALLBACK : Int32 = 32

///|
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityDiagnosticsManager.ConnectivityReport#NETWORK_PROBE_HTTP>
pub const ConnectivityDiagnosticsManager_ConnectivityReport_NETWORK_PROBE_HTTP : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityDiagnosticsManager.ConnectivityReport#NETWORK_PROBE_HTTPS>
pub const ConnectivityDiagnosticsManager_ConnectivityReport_NETWORK_PROBE_HTTPS : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityDiagnosticsManager.ConnectivityReport#NETWORK_PROBE_PRIVATE_DNS>
pub const ConnectivityDiagnosticsManager_ConnectivityReport_NETWORK_PROBE_PRIVATE_DNS : Int32 = 64

///|
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityDiagnosticsManager.ConnectivityReport#NETWORK_VALIDATION_RESULT_INVALID>
pub const ConnectivityDiagnosticsManager_ConnectivityReport_NETWORK_VALIDATION_RESULT_INVALID : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityDiagnosticsManager.ConnectivityReport#NETWORK_VALIDATION_RESULT_PARTIALLY_VALID>
pub const ConnectivityDiagnosticsManager_ConnectivityReport_NETWORK_VALIDATION_RESULT_PARTIALLY_VALID : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityDiagnosticsManager.ConnectivityReport#NETWORK_VALIDATION_RESULT_SKIPPED>
pub const ConnectivityDiagnosticsManager_ConnectivityReport_NETWORK_VALIDATION_RESULT_SKIPPED : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityDiagnosticsManager.ConnectivityReport#NETWORK_VALIDATION_RESULT_VALID>
pub const ConnectivityDiagnosticsManager_ConnectivityReport_NETWORK_VALIDATION_RESULT_VALID : Int32 = 1

///|
let m_connectivity_diagnostics_manager_connectivity_report__additional_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/ConnectivityDiagnosticsManager$ConnectivityReport", b"getAdditionalInfo",
  b"()Landroid/os/PersistableBundle;", false,
)

///|
/// Returns a PersistableBundle with additional info for this report.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityDiagnosticsManager.ConnectivityReport#getAdditionalInfo()>
pub fn ConnectivityDiagnosticsManager_ConnectivityReport::additional_info(
  self : ConnectivityDiagnosticsManager_ConnectivityReport,
) -> @AndroidOs.PersistableBundle raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_connectivity_diagnostics_manager_connectivity_report__additional_info.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.PersistableBundle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.PersistableBundle::from_jobject(obj)
  }
}

///|
pub fn ConnectivityDiagnosticsManager_ConnectivityReport::additional_info_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_connectivity_diagnostics_manager_connectivity_report__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/ConnectivityDiagnosticsManager$ConnectivityReport", b"describeContents",
  b"()I", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityDiagnosticsManager.ConnectivityReport#describeContents()>
pub fn ConnectivityDiagnosticsManager_ConnectivityReport::describe_contents(
  self : ConnectivityDiagnosticsManager_ConnectivityReport,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_connectivity_diagnostics_manager_connectivity_report__describe_contents.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn ConnectivityDiagnosticsManager_ConnectivityReport::describe_contents_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_connectivity_diagnostics_manager_connectivity_report__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/ConnectivityDiagnosticsManager$ConnectivityReport", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityDiagnosticsManager.ConnectivityReport#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] ConnectivityDiagnosticsManager_ConnectivityReport::equals(
  self : ConnectivityDiagnosticsManager_ConnectivityReport,
  o : T?,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_connectivity_diagnostics_manager_connectivity_report__equals.invoke_bool_obj(
    self.0,
    held0,
  )
  value
}

///|
pub fn ConnectivityDiagnosticsManager_ConnectivityReport::equals_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_connectivity_diagnostics_manager_connectivity_report__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/ConnectivityDiagnosticsManager$ConnectivityReport", b"hashCode",
  b"()I", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityDiagnosticsManager.ConnectivityReport#hashCode()>
pub fn ConnectivityDiagnosticsManager_ConnectivityReport::hash_code(
  self : ConnectivityDiagnosticsManager_ConnectivityReport,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_connectivity_diagnostics_manager_connectivity_report__hash_code.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn ConnectivityDiagnosticsManager_ConnectivityReport::hash_code_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_connectivity_diagnostics_manager_connectivity_report__link_properties : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/ConnectivityDiagnosticsManager$ConnectivityReport", b"getLinkProperties",
  b"()Landroid/net/LinkProperties;", false,
)

///|
/// Returns the LinkProperties available when this report was taken.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityDiagnosticsManager.ConnectivityReport#getLinkProperties()>
pub fn ConnectivityDiagnosticsManager_ConnectivityReport::link_properties(
  self : ConnectivityDiagnosticsManager_ConnectivityReport,
) -> LinkProperties raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_connectivity_diagnostics_manager_connectivity_report__link_properties.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LinkProperties::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LinkProperties::from_jobject(obj)
  }
}

///|
pub fn ConnectivityDiagnosticsManager_ConnectivityReport::link_properties_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_connectivity_diagnostics_manager_connectivity_report__network : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/ConnectivityDiagnosticsManager$ConnectivityReport", b"getNetwork",
  b"()Landroid/net/Network;", false,
)

///|
/// Returns the Network for this ConnectivityReport.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityDiagnosticsManager.ConnectivityReport#getNetwork()>
pub fn ConnectivityDiagnosticsManager_ConnectivityReport::network(
  self : ConnectivityDiagnosticsManager_ConnectivityReport,
) -> Network raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_connectivity_diagnostics_manager_connectivity_report__network.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Network::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Network::from_jobject(obj)
  }
}

///|
pub fn ConnectivityDiagnosticsManager_ConnectivityReport::network_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_connectivity_diagnostics_manager_connectivity_report__network_capabilities : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/ConnectivityDiagnosticsManager$ConnectivityReport", b"getNetworkCapabilities",
  b"()Landroid/net/NetworkCapabilities;", false,
)

///|
/// Returns the NetworkCapabilities when this report was taken.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityDiagnosticsManager.ConnectivityReport#getNetworkCapabilities()>
pub fn ConnectivityDiagnosticsManager_ConnectivityReport::network_capabilities(
  self : ConnectivityDiagnosticsManager_ConnectivityReport,
) -> NetworkCapabilities raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_connectivity_diagnostics_manager_connectivity_report__network_capabilities.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NetworkCapabilities::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NetworkCapabilities::from_jobject(obj)
  }
}

///|
pub fn ConnectivityDiagnosticsManager_ConnectivityReport::network_capabilities_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_connectivity_diagnostics_manager_connectivity_report__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/ConnectivityDiagnosticsManager$ConnectivityReport", b"<init>", b"(Landroid/net/Network;JLandroid/net/LinkProperties;Landroid/net/NetworkCapabilities;Landroid/os/PersistableBundle;)V",
  false,
)

///|
/// Constructor for ConnectivityReport.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityDiagnosticsManager.ConnectivityReport#ConnectivityReport(android.net.Network,%20long,%20android.net.LinkProperties,%20android.net.NetworkCapabilities,%20android.os.PersistableBundle)>
pub fn[
  T0 : IsNetwork,
  T2 : IsLinkProperties,
  T3 : IsNetworkCapabilities,
  T4 : @AndroidOs.IsPersistableBundle,
] ConnectivityDiagnosticsManager_ConnectivityReport::new(
  network : T0,
  report_timestamp : Int64,
  link_properties : T2,
  network_capabilities : T3,
  additional_info : T4,
) -> ConnectivityDiagnosticsManager_ConnectivityReport raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_connectivity_diagnostics_manager_connectivity_report__new.borrow_args(
    5,
  )
  let held0 = network.as_network().as_jobject()
  args.set_obj(0, held0)
  args.set_i64(1, report_timestamp)
  let held2 = link_properties.as_link_properties().as_jobject()
  args.set_obj(2, held2)
  let held3 = network_capabilities.as_network_capabilities().as_jobject()
  args.set_obj(3, held3)
  let held4 = additional_info.as_persistable_bundle().as_jobject()
  args.set_obj(4, held4)
  let made = m_connectivity_diagnostics_manager_connectivity_report__new.invoke_new(
    args,
  )
  m_connectivity_diagnostics_manager_connectivity_report__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  match made {
    Some(obj) =>
      ConnectivityDiagnosticsManager_ConnectivityReport::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ConnectivityDiagnosticsManager_ConnectivityReport::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn ConnectivityDiagnosticsManager_ConnectivityReport::new_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_connectivity_diagnostics_manager_connectivity_report__report_timestamp : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/ConnectivityDiagnosticsManager$ConnectivityReport", b"getReportTimestamp",
  b"()J", false,
)

///|
/// Returns the epoch timestamp (milliseconds) for when this report was taken.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityDiagnosticsManager.ConnectivityReport#getReportTimestamp()>
pub fn ConnectivityDiagnosticsManager_ConnectivityReport::report_timestamp(
  self : ConnectivityDiagnosticsManager_ConnectivityReport,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_connectivity_diagnostics_manager_connectivity_report__report_timestamp.invoke_i64_0(
    self.0,
  )
  value
}

///|
pub fn ConnectivityDiagnosticsManager_ConnectivityReport::report_timestamp_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_connectivity_diagnostics_manager_connectivity_report__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/ConnectivityDiagnosticsManager$ConnectivityReport", b"writeToParcel",
  b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityDiagnosticsManager.ConnectivityReport#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] ConnectivityDiagnosticsManager_ConnectivityReport::write_to_parcel(
  self : ConnectivityDiagnosticsManager_ConnectivityReport,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_connectivity_diagnostics_manager_connectivity_report__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn ConnectivityDiagnosticsManager_ConnectivityReport::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] ConnectivityDiagnosticsManager_ConnectivityReport::cast(
  obj : T,
) -> ConnectivityDiagnosticsManager_ConnectivityReport? {
  @JniRuntime.cast(obj.as_jobject())
}
