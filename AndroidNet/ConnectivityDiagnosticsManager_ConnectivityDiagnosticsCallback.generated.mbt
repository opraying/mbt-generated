///|
/// Abstract base class for Connectivity Diagnostics callbacks.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityDiagnosticsManager.ConnectivityDiagnosticsCallback>
/// java: android.net.ConnectivityDiagnosticsManager$ConnectivityDiagnosticsCallback
pub struct ConnectivityDiagnosticsManager_ConnectivityDiagnosticsCallback(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for ConnectivityDiagnosticsManager_ConnectivityDiagnosticsCallback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ConnectivityDiagnosticsManager_ConnectivityDiagnosticsCallback with fn from_jobject(
  obj,
) {
  ConnectivityDiagnosticsManager_ConnectivityDiagnosticsCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for ConnectivityDiagnosticsManager_ConnectivityDiagnosticsCallback with fn static_class_name() {
  Some(
    b"android/net/ConnectivityDiagnosticsManager$ConnectivityDiagnosticsCallback",
  )
}

///|
pub impl Eq for ConnectivityDiagnosticsManager_ConnectivityDiagnosticsCallback with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ConnectivityDiagnosticsManager_ConnectivityDiagnosticsCallback with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ConnectivityDiagnosticsManager_ConnectivityDiagnosticsCallback with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ConnectivityDiagnosticsManager_ConnectivityDiagnosticsCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ConnectivityDiagnosticsManager_ConnectivityDiagnosticsCallback with Eq::{
  equal,
  not_equal,
}

///|
pub extend ConnectivityDiagnosticsManager_ConnectivityDiagnosticsCallback with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ConnectivityDiagnosticsManager_ConnectivityDiagnosticsCallback with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ConnectivityDiagnosticsManager_ConnectivityDiagnosticsCallback with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ConnectivityDiagnosticsManager_ConnectivityDiagnosticsCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ConnectivityDiagnosticsManager_ConnectivityDiagnosticsCallback with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsConnectivityDiagnosticsManager_ConnectivityDiagnosticsCallback {
  fn as_connectivity_diagnostics_manager_connectivity_diagnostics_callback(Self) -> ConnectivityDiagnosticsManager_ConnectivityDiagnosticsCallback
}

///|
pub impl IsConnectivityDiagnosticsManager_ConnectivityDiagnosticsCallback for ConnectivityDiagnosticsManager_ConnectivityDiagnosticsCallback with fn as_connectivity_diagnostics_manager_connectivity_diagnostics_callback(
  self,
) {
  self
}

///|
pub extend ConnectivityDiagnosticsManager_ConnectivityDiagnosticsCallback with IsConnectivityDiagnosticsManager_ConnectivityDiagnosticsCallback::{
  as_connectivity_diagnostics_manager_connectivity_diagnostics_callback,
}

///|
pub impl @JavaLang.IsObject for ConnectivityDiagnosticsManager_ConnectivityDiagnosticsCallback with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ConnectivityDiagnosticsManager_ConnectivityDiagnosticsCallback with @JavaLang.IsObject::{
  as_object,
}

///|
let m_connectivity_diagnostics_manager_connectivity_diagnostics_callback__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/ConnectivityDiagnosticsManager$ConnectivityDiagnosticsCallback",
  b"<init>", b"()V", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityDiagnosticsManager.ConnectivityDiagnosticsCallback#ConnectivityDiagnosticsCallback()>
pub fn ConnectivityDiagnosticsManager_ConnectivityDiagnosticsCallback::new() -> ConnectivityDiagnosticsManager_ConnectivityDiagnosticsCallback raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let made = m_connectivity_diagnostics_manager_connectivity_diagnostics_callback__new.invoke_new_0()
  match made {
    Some(obj) =>
      ConnectivityDiagnosticsManager_ConnectivityDiagnosticsCallback::from_jobject(
        obj,
      )
    None => {
      @JniRuntime.abort_null()
      ConnectivityDiagnosticsManager_ConnectivityDiagnosticsCallback::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn ConnectivityDiagnosticsManager_ConnectivityDiagnosticsCallback::new_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_connectivity_diagnostics_manager_connectivity_diagnostics_callback__on_connectivity_report_available : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/ConnectivityDiagnosticsManager$ConnectivityDiagnosticsCallback",
  b"onConnectivityReportAvailable", b"(Landroid/net/ConnectivityDiagnosticsManager$ConnectivityReport;)V",
  false,
)

///|
/// Called when the platform completes a data connectivity check.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityDiagnosticsManager.ConnectivityDiagnosticsCallback#onConnectivityReportAvailable(android.net.ConnectivityDiagnosticsManager.ConnectivityReport)>
pub fn[T : IsConnectivityDiagnosticsManager_ConnectivityReport] ConnectivityDiagnosticsManager_ConnectivityDiagnosticsCallback::on_connectivity_report_available(
  self : ConnectivityDiagnosticsManager_ConnectivityDiagnosticsCallback,
  report : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_connectivity_diagnostics_manager_connectivity_diagnostics_callback__on_connectivity_report_available.invoke_void_obj(
    self.0,
    report
    .as_connectivity_diagnostics_manager_connectivity_report()
    .as_jobject(),
  )
}

///|
pub fn ConnectivityDiagnosticsManager_ConnectivityDiagnosticsCallback::on_connectivity_report_available_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_connectivity_diagnostics_manager_connectivity_diagnostics_callback__on_data_stall_suspected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/ConnectivityDiagnosticsManager$ConnectivityDiagnosticsCallback",
  b"onDataStallSuspected", b"(Landroid/net/ConnectivityDiagnosticsManager$DataStallReport;)V",
  false,
)

///|
/// Called when the platform suspects a data stall on some Network.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityDiagnosticsManager.ConnectivityDiagnosticsCallback#onDataStallSuspected(android.net.ConnectivityDiagnosticsManager.DataStallReport)>
pub fn[T : IsConnectivityDiagnosticsManager_DataStallReport] ConnectivityDiagnosticsManager_ConnectivityDiagnosticsCallback::on_data_stall_suspected(
  self : ConnectivityDiagnosticsManager_ConnectivityDiagnosticsCallback,
  report : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_connectivity_diagnostics_manager_connectivity_diagnostics_callback__on_data_stall_suspected.invoke_void_obj(
    self.0,
    report.as_connectivity_diagnostics_manager_data_stall_report().as_jobject(),
  )
}

///|
pub fn ConnectivityDiagnosticsManager_ConnectivityDiagnosticsCallback::on_data_stall_suspected_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_connectivity_diagnostics_manager_connectivity_diagnostics_callback__on_network_connectivity_reported : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/ConnectivityDiagnosticsManager$ConnectivityDiagnosticsCallback",
  b"onNetworkConnectivityReported", b"(Landroid/net/Network;Z)V", false,
)

///|
/// Called when any app reports connectivity to the System.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityDiagnosticsManager.ConnectivityDiagnosticsCallback#onNetworkConnectivityReported(android.net.Network,%20boolean)>
pub fn[T : IsNetwork] ConnectivityDiagnosticsManager_ConnectivityDiagnosticsCallback::on_network_connectivity_reported(
  self : ConnectivityDiagnosticsManager_ConnectivityDiagnosticsCallback,
  network : T,
  has_connectivity : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_connectivity_diagnostics_manager_connectivity_diagnostics_callback__on_network_connectivity_reported.borrow_args(
    2,
  )
  let held0 = network.as_network().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, has_connectivity)
  m_connectivity_diagnostics_manager_connectivity_diagnostics_callback__on_network_connectivity_reported.invoke_void(
    self.0,
    args,
  )
  m_connectivity_diagnostics_manager_connectivity_diagnostics_callback__on_network_connectivity_reported.release_args()
  @JniRuntime.keepalive(held0)
}

///|
pub fn ConnectivityDiagnosticsManager_ConnectivityDiagnosticsCallback::on_network_connectivity_reported_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] ConnectivityDiagnosticsManager_ConnectivityDiagnosticsCallback::cast(
  obj : T,
) -> ConnectivityDiagnosticsManager_ConnectivityDiagnosticsCallback? {
  @JniRuntime.cast(obj.as_jobject())
}
