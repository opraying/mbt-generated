///|
/// Class that includes information for a suspected data stall on a specific Network
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityDiagnosticsManager.DataStallReport>
/// java: android.net.ConnectivityDiagnosticsManager$DataStallReport
pub struct ConnectivityDiagnosticsManager_DataStallReport(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ConnectivityDiagnosticsManager_DataStallReport with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ConnectivityDiagnosticsManager_DataStallReport with fn from_jobject(
  obj,
) {
  ConnectivityDiagnosticsManager_DataStallReport(obj)
}

///|
pub impl @JniRuntime.JavaObject for ConnectivityDiagnosticsManager_DataStallReport with fn static_class_name() {
  Some(b"android/net/ConnectivityDiagnosticsManager$DataStallReport")
}

///|
pub impl Eq for ConnectivityDiagnosticsManager_DataStallReport with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ConnectivityDiagnosticsManager_DataStallReport with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ConnectivityDiagnosticsManager_DataStallReport with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ConnectivityDiagnosticsManager_DataStallReport with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ConnectivityDiagnosticsManager_DataStallReport with Eq::{
  equal,
  not_equal,
}

///|
pub extend ConnectivityDiagnosticsManager_DataStallReport with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ConnectivityDiagnosticsManager_DataStallReport with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ConnectivityDiagnosticsManager_DataStallReport with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ConnectivityDiagnosticsManager_DataStallReport",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ConnectivityDiagnosticsManager_DataStallReport with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsConnectivityDiagnosticsManager_DataStallReport {
  fn as_connectivity_diagnostics_manager_data_stall_report(Self) -> ConnectivityDiagnosticsManager_DataStallReport
}

///|
pub impl IsConnectivityDiagnosticsManager_DataStallReport for ConnectivityDiagnosticsManager_DataStallReport with fn as_connectivity_diagnostics_manager_data_stall_report(
  self,
) {
  self
}

///|
pub extend ConnectivityDiagnosticsManager_DataStallReport with IsConnectivityDiagnosticsManager_DataStallReport::{
  as_connectivity_diagnostics_manager_data_stall_report,
}

///|
pub impl @AndroidOs.IsParcelable for ConnectivityDiagnosticsManager_DataStallReport with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend ConnectivityDiagnosticsManager_DataStallReport with @AndroidOs.IsParcelable::{
  as_parcelable,
}

///|
pub impl @JavaLang.IsObject for ConnectivityDiagnosticsManager_DataStallReport with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ConnectivityDiagnosticsManager_DataStallReport with @JavaLang.IsObject::{
  as_object,
}

///|
let f_connectivity_diagnostics_manager_data_stall_report__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/net/ConnectivityDiagnosticsManager$DataStallReport", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/net/ConnectivityDiagnosticsManager$DataStallReport;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityDiagnosticsManager.DataStallReport#CREATOR>
pub fn ConnectivityDiagnosticsManager_DataStallReport::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  match
    f_connectivity_diagnostics_manager_data_stall_report__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn ConnectivityDiagnosticsManager_DataStallReport::creator_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityDiagnosticsManager.DataStallReport#DETECTION_METHOD_DNS_EVENTS>
pub const ConnectivityDiagnosticsManager_DataStallReport_DETECTION_METHOD_DNS_EVENTS : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityDiagnosticsManager.DataStallReport#DETECTION_METHOD_TCP_METRICS>
pub const ConnectivityDiagnosticsManager_DataStallReport_DETECTION_METHOD_TCP_METRICS : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityDiagnosticsManager.DataStallReport#KEY_DNS_CONSECUTIVE_TIMEOUTS>
pub const ConnectivityDiagnosticsManager_DataStallReport_KEY_DNS_CONSECUTIVE_TIMEOUTS : String = "dnsConsecutiveTimeouts"

///|
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityDiagnosticsManager.DataStallReport#KEY_TCP_METRICS_COLLECTION_PERIOD_MILLIS>
pub const ConnectivityDiagnosticsManager_DataStallReport_KEY_TCP_METRICS_COLLECTION_PERIOD_MILLIS : String = "tcpMetricsCollectionPeriodMillis"

///|
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityDiagnosticsManager.DataStallReport#KEY_TCP_PACKET_FAIL_RATE>
pub const ConnectivityDiagnosticsManager_DataStallReport_KEY_TCP_PACKET_FAIL_RATE : String = "tcpPacketFailRate"

///|
let m_connectivity_diagnostics_manager_data_stall_report__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/ConnectivityDiagnosticsManager$DataStallReport", b"describeContents",
  b"()I", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityDiagnosticsManager.DataStallReport#describeContents()>
pub fn ConnectivityDiagnosticsManager_DataStallReport::describe_contents(
  self : ConnectivityDiagnosticsManager_DataStallReport,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_connectivity_diagnostics_manager_data_stall_report__describe_contents.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn ConnectivityDiagnosticsManager_DataStallReport::describe_contents_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_connectivity_diagnostics_manager_data_stall_report__detection_method : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/ConnectivityDiagnosticsManager$DataStallReport", b"getDetectionMethod",
  b"()I", false,
)

///|
/// Returns the bitmask of detection methods used to identify this suspected data stall.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityDiagnosticsManager.DataStallReport#getDetectionMethod()>
pub fn ConnectivityDiagnosticsManager_DataStallReport::detection_method(
  self : ConnectivityDiagnosticsManager_DataStallReport,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_connectivity_diagnostics_manager_data_stall_report__detection_method.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn ConnectivityDiagnosticsManager_DataStallReport::detection_method_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_connectivity_diagnostics_manager_data_stall_report__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/ConnectivityDiagnosticsManager$DataStallReport", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityDiagnosticsManager.DataStallReport#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] ConnectivityDiagnosticsManager_DataStallReport::equals(
  self : ConnectivityDiagnosticsManager_DataStallReport,
  o : T?,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_connectivity_diagnostics_manager_data_stall_report__equals.invoke_bool_obj(
    self.0,
    held0,
  )
  value
}

///|
pub fn ConnectivityDiagnosticsManager_DataStallReport::equals_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_connectivity_diagnostics_manager_data_stall_report__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/ConnectivityDiagnosticsManager$DataStallReport", b"hashCode", b"()I",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityDiagnosticsManager.DataStallReport#hashCode()>
pub fn ConnectivityDiagnosticsManager_DataStallReport::hash_code(
  self : ConnectivityDiagnosticsManager_DataStallReport,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_connectivity_diagnostics_manager_data_stall_report__hash_code.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn ConnectivityDiagnosticsManager_DataStallReport::hash_code_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_connectivity_diagnostics_manager_data_stall_report__link_properties : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/ConnectivityDiagnosticsManager$DataStallReport", b"getLinkProperties",
  b"()Landroid/net/LinkProperties;", false,
)

///|
/// Returns the LinkProperties available when this report was taken.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityDiagnosticsManager.DataStallReport#getLinkProperties()>
pub fn ConnectivityDiagnosticsManager_DataStallReport::link_properties(
  self : ConnectivityDiagnosticsManager_DataStallReport,
) -> LinkProperties raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_connectivity_diagnostics_manager_data_stall_report__link_properties.invoke_obj_0(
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
pub fn ConnectivityDiagnosticsManager_DataStallReport::link_properties_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_connectivity_diagnostics_manager_data_stall_report__network : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/ConnectivityDiagnosticsManager$DataStallReport", b"getNetwork", b"()Landroid/net/Network;",
  false,
)

///|
/// Returns the Network for this DataStallReport.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityDiagnosticsManager.DataStallReport#getNetwork()>
pub fn ConnectivityDiagnosticsManager_DataStallReport::network(
  self : ConnectivityDiagnosticsManager_DataStallReport,
) -> Network raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_connectivity_diagnostics_manager_data_stall_report__network.invoke_obj_0(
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
pub fn ConnectivityDiagnosticsManager_DataStallReport::network_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_connectivity_diagnostics_manager_data_stall_report__network_capabilities : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/ConnectivityDiagnosticsManager$DataStallReport", b"getNetworkCapabilities",
  b"()Landroid/net/NetworkCapabilities;", false,
)

///|
/// Returns the NetworkCapabilities when this report was taken.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityDiagnosticsManager.DataStallReport#getNetworkCapabilities()>
pub fn ConnectivityDiagnosticsManager_DataStallReport::network_capabilities(
  self : ConnectivityDiagnosticsManager_DataStallReport,
) -> NetworkCapabilities raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_connectivity_diagnostics_manager_data_stall_report__network_capabilities.invoke_obj_0(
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
pub fn ConnectivityDiagnosticsManager_DataStallReport::network_capabilities_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_connectivity_diagnostics_manager_data_stall_report__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/ConnectivityDiagnosticsManager$DataStallReport", b"<init>", b"(Landroid/net/Network;JILandroid/net/LinkProperties;Landroid/net/NetworkCapabilities;Landroid/os/PersistableBundle;)V",
  false,
)

///|
/// Constructor for DataStallReport.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityDiagnosticsManager.DataStallReport#DataStallReport(android.net.Network,%20long,%20int,%20android.net.LinkProperties,%20android.net.NetworkCapabilities,%20android.os.PersistableBundle)>
pub fn[
  T0 : IsNetwork,
  T3 : IsLinkProperties,
  T4 : IsNetworkCapabilities,
  T5 : @AndroidOs.IsPersistableBundle,
] ConnectivityDiagnosticsManager_DataStallReport::new(
  network : T0,
  report_timestamp : Int64,
  detection_method : Int32,
  link_properties : T3,
  network_capabilities : T4,
  stall_details : T5,
) -> ConnectivityDiagnosticsManager_DataStallReport raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_connectivity_diagnostics_manager_data_stall_report__new.borrow_args(
    6,
  )
  let held0 = network.as_network().as_jobject()
  args.set_obj(0, held0)
  args.set_i64(1, report_timestamp)
  args.set_i32(2, detection_method)
  let held3 = link_properties.as_link_properties().as_jobject()
  args.set_obj(3, held3)
  let held4 = network_capabilities.as_network_capabilities().as_jobject()
  args.set_obj(4, held4)
  let held5 = stall_details.as_persistable_bundle().as_jobject()
  args.set_obj(5, held5)
  let made = m_connectivity_diagnostics_manager_data_stall_report__new.invoke_new(
    args,
  )
  m_connectivity_diagnostics_manager_data_stall_report__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
  match made {
    Some(obj) =>
      ConnectivityDiagnosticsManager_DataStallReport::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ConnectivityDiagnosticsManager_DataStallReport::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn ConnectivityDiagnosticsManager_DataStallReport::new_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_connectivity_diagnostics_manager_data_stall_report__report_timestamp : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/ConnectivityDiagnosticsManager$DataStallReport", b"getReportTimestamp",
  b"()J", false,
)

///|
/// Returns the epoch timestamp (milliseconds) for when this report was taken.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityDiagnosticsManager.DataStallReport#getReportTimestamp()>
pub fn ConnectivityDiagnosticsManager_DataStallReport::report_timestamp(
  self : ConnectivityDiagnosticsManager_DataStallReport,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_connectivity_diagnostics_manager_data_stall_report__report_timestamp.invoke_i64_0(
    self.0,
  )
  value
}

///|
pub fn ConnectivityDiagnosticsManager_DataStallReport::report_timestamp_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_connectivity_diagnostics_manager_data_stall_report__stall_details : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/ConnectivityDiagnosticsManager$DataStallReport", b"getStallDetails",
  b"()Landroid/os/PersistableBundle;", false,
)

///|
/// Returns a PersistableBundle with additional info for this report.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityDiagnosticsManager.DataStallReport#getStallDetails()>
pub fn ConnectivityDiagnosticsManager_DataStallReport::stall_details(
  self : ConnectivityDiagnosticsManager_DataStallReport,
) -> @AndroidOs.PersistableBundle raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_connectivity_diagnostics_manager_data_stall_report__stall_details.invoke_obj_0(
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
pub fn ConnectivityDiagnosticsManager_DataStallReport::stall_details_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_connectivity_diagnostics_manager_data_stall_report__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/ConnectivityDiagnosticsManager$DataStallReport", b"writeToParcel",
  b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityDiagnosticsManager.DataStallReport#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] ConnectivityDiagnosticsManager_DataStallReport::write_to_parcel(
  self : ConnectivityDiagnosticsManager_DataStallReport,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_connectivity_diagnostics_manager_data_stall_report__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn ConnectivityDiagnosticsManager_DataStallReport::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] ConnectivityDiagnosticsManager_DataStallReport::cast(
  obj : T,
) -> ConnectivityDiagnosticsManager_DataStallReport? {
  @JniRuntime.cast(obj.as_jobject())
}
