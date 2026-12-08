///|
/// Class that provides utilities for collecting network connectivity diagnostics information.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityDiagnosticsManager>
/// java: android.net.ConnectivityDiagnosticsManager
pub struct ConnectivityDiagnosticsManager(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ConnectivityDiagnosticsManager with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ConnectivityDiagnosticsManager with fn from_jobject(
  obj,
) {
  ConnectivityDiagnosticsManager(obj)
}

///|
pub impl @JniRuntime.JavaObject for ConnectivityDiagnosticsManager with fn static_class_name() {
  Some(b"android/net/ConnectivityDiagnosticsManager")
}

///|
pub impl Eq for ConnectivityDiagnosticsManager with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ConnectivityDiagnosticsManager with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ConnectivityDiagnosticsManager with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ConnectivityDiagnosticsManager with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ConnectivityDiagnosticsManager with Eq::{equal, not_equal}

///|
pub extend ConnectivityDiagnosticsManager with Hash::{hash_combine, hash}

///|
pub extend ConnectivityDiagnosticsManager with Show::{output, to_string}

///|
pub impl @debug.Debug for ConnectivityDiagnosticsManager with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ConnectivityDiagnosticsManager",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ConnectivityDiagnosticsManager with @debug.Debug::{to_repr}

///|
pub(open) trait IsConnectivityDiagnosticsManager {
  fn as_connectivity_diagnostics_manager(Self) -> ConnectivityDiagnosticsManager
}

///|
pub impl IsConnectivityDiagnosticsManager for ConnectivityDiagnosticsManager with fn as_connectivity_diagnostics_manager(
  self,
) {
  self
}

///|
pub extend ConnectivityDiagnosticsManager with IsConnectivityDiagnosticsManager::{
  as_connectivity_diagnostics_manager,
}

///|
pub impl @JavaLang.IsObject for ConnectivityDiagnosticsManager with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ConnectivityDiagnosticsManager with @JavaLang.IsObject::{as_object}

///|
let m_connectivity_diagnostics_manager__register_connectivity_diagnostics_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/ConnectivityDiagnosticsManager", b"registerConnectivityDiagnosticsCallback",
  b"(Landroid/net/NetworkRequest;Ljava/util/concurrent/Executor;Landroid/net/ConnectivityDiagnosticsManager$ConnectivityDiagnosticsCallback;)V",
  false,
)

///|
/// Registers a ConnectivityDiagnosticsCallback with the System.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityDiagnosticsManager#registerConnectivityDiagnosticsCallback(android.net.NetworkRequest,%20java.util.concurrent.Executor,%20android.net.ConnectivityDiagnosticsManager.ConnectivityDiagnosticsCallback)>
pub fn[
  T0 : IsNetworkRequest,
  T1 : @JavaUtilConcurrent.IsExecutor,
  T2 : IsConnectivityDiagnosticsManager_ConnectivityDiagnosticsCallback,
] ConnectivityDiagnosticsManager::register_connectivity_diagnostics_callback(
  self : ConnectivityDiagnosticsManager,
  request : T0,
  e : T1,
  callback : T2,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_connectivity_diagnostics_manager__register_connectivity_diagnostics_callback.borrow_args(
    3,
  )
  let held0 = request.as_network_request().as_jobject()
  args.set_obj(0, held0)
  let held1 = e.as_executor().as_jobject()
  args.set_obj(1, held1)
  let held2 = callback
    .as_connectivity_diagnostics_manager_connectivity_diagnostics_callback()
    .as_jobject()
  args.set_obj(2, held2)
  m_connectivity_diagnostics_manager__register_connectivity_diagnostics_callback.invoke_void(
    self.0,
    args,
  )
  m_connectivity_diagnostics_manager__register_connectivity_diagnostics_callback.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
pub fn ConnectivityDiagnosticsManager::register_connectivity_diagnostics_callback_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_connectivity_diagnostics_manager__unregister_connectivity_diagnostics_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/ConnectivityDiagnosticsManager", b"unregisterConnectivityDiagnosticsCallback",
  b"(Landroid/net/ConnectivityDiagnosticsManager$ConnectivityDiagnosticsCallback;)V",
  false,
)

///|
/// Unregisters a ConnectivityDiagnosticsCallback with the System.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityDiagnosticsManager#unregisterConnectivityDiagnosticsCallback(android.net.ConnectivityDiagnosticsManager.ConnectivityDiagnosticsCallback)>
pub fn[T : IsConnectivityDiagnosticsManager_ConnectivityDiagnosticsCallback] ConnectivityDiagnosticsManager::unregister_connectivity_diagnostics_callback(
  self : ConnectivityDiagnosticsManager,
  callback : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_connectivity_diagnostics_manager__unregister_connectivity_diagnostics_callback.invoke_void_obj(
    self.0,
    callback
    .as_connectivity_diagnostics_manager_connectivity_diagnostics_callback()
    .as_jobject(),
  )
}

///|
pub fn ConnectivityDiagnosticsManager::unregister_connectivity_diagnostics_callback_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] ConnectivityDiagnosticsManager::cast(
  obj : T,
) -> ConnectivityDiagnosticsManager? {
  @JniRuntime.cast(obj.as_jobject())
}
