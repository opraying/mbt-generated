///|
/// Docs: <https://developer.android.com/reference/android/net/nsd/NsdManager>
/// java: android.net.nsd.NsdManager
pub struct NsdManager(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NsdManager with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NsdManager with fn from_jobject(obj) {
  NsdManager(obj)
}

///|
pub impl @JniRuntime.JavaObject for NsdManager with fn static_class_name() {
  Some(b"android/net/nsd/NsdManager")
}

///|
pub impl Eq for NsdManager with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NsdManager with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NsdManager with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NsdManager with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NsdManager with Eq::{equal, not_equal}

///|
pub extend NsdManager with Hash::{hash_combine, hash}

///|
pub extend NsdManager with Show::{output, to_string}

///|
pub impl @debug.Debug for NsdManager with fn to_repr(self) {
  @debug.Repr::opaque_("NsdManager", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend NsdManager with @debug.Debug::{to_repr}

///|
pub(open) trait IsNsdManager {
  fn as_nsd_manager(Self) -> NsdManager
}

///|
pub impl IsNsdManager for NsdManager with fn as_nsd_manager(self) {
  self
}

///|
pub extend NsdManager with IsNsdManager::{as_nsd_manager}

///|
pub impl @JavaLang.IsObject for NsdManager with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NsdManager with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/net/nsd/NsdManager#ACTION_NSD_STATE_CHANGED>
pub const NsdManager_ACTION_NSD_STATE_CHANGED : String = "android.net.nsd.STATE_CHANGED"

///|
/// Docs: <https://developer.android.com/reference/android/net/nsd/NsdManager#EXTRA_NSD_STATE>
pub const NsdManager_EXTRA_NSD_STATE : String = "nsd_state"

///|
/// Docs: <https://developer.android.com/reference/android/net/nsd/NsdManager#FAILURE_ALREADY_ACTIVE>
pub const NsdManager_FAILURE_ALREADY_ACTIVE : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/net/nsd/NsdManager#FAILURE_BAD_PARAMETERS>
pub const NsdManager_FAILURE_BAD_PARAMETERS : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/android/net/nsd/NsdManager#FAILURE_INTERNAL_ERROR>
pub const NsdManager_FAILURE_INTERNAL_ERROR : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/net/nsd/NsdManager#FAILURE_MAX_LIMIT>
pub const NsdManager_FAILURE_MAX_LIMIT : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/net/nsd/NsdManager#FAILURE_OPERATION_NOT_RUNNING>
pub const NsdManager_FAILURE_OPERATION_NOT_RUNNING : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/net/nsd/NsdManager#NSD_STATE_DISABLED>
pub const NsdManager_NSD_STATE_DISABLED : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/net/nsd/NsdManager#NSD_STATE_ENABLED>
pub const NsdManager_NSD_STATE_ENABLED : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/net/nsd/NsdManager#PROTOCOL_DNS_SD>
pub const NsdManager_PROTOCOL_DNS_SD : Int32 = 1

///|
let m_nsd_manager__discover_services : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/nsd/NsdManager", b"discoverServices", b"(Ljava/lang/String;ILandroid/net/nsd/NsdManager$DiscoveryListener;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/nsd/NsdManager#discoverServices(java.lang.String,%20int,%20android.net.nsd.NsdManager.DiscoveryListener)>
pub fn[T : IsNsdManager_DiscoveryListener] NsdManager::discover_services(
  self : NsdManager,
  service_type : String,
  protocol_type : Int32,
  listener : T,
) -> Unit {
  let args = m_nsd_manager__discover_services.borrow_args(3)
  args.set_string(0, service_type)
  args.set_i32(1, protocol_type)
  let held2 = listener.as_nsd_manager_discovery_listener().as_jobject()
  args.set_obj(2, held2)
  m_nsd_manager__discover_services.invoke_void(self.0, args)
  args.drop_locals()
  m_nsd_manager__discover_services.release_args()
  @JniRuntime.keepalive(held2)
}

///|
let m_nsd_manager__discover_services_discovery_request_executor_discovery_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/nsd/NsdManager", b"discoverServices", b"(Landroid/net/nsd/DiscoveryRequest;Ljava/util/concurrent/Executor;Landroid/net/nsd/NsdManager$DiscoveryListener;)V",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/nsd/NsdManager#discoverServices(android.net.nsd.DiscoveryRequest,%20java.util.concurrent.Executor,%20android.net.nsd.NsdManager.DiscoveryListener)>
pub fn[
  T0 : IsDiscoveryRequest,
  T1 : @JavaUtilConcurrent.IsExecutor,
  T2 : IsNsdManager_DiscoveryListener,
] NsdManager::discover_services_discovery_request_executor_discovery_listener(
  self : NsdManager,
  discovery_request : T0,
  executor : T1,
  listener : T2,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_nsd_manager__discover_services_discovery_request_executor_discovery_listener.borrow_args(
    3,
  )
  let held0 = discovery_request.as_discovery_request().as_jobject()
  args.set_obj(0, held0)
  let held1 = executor.as_executor().as_jobject()
  args.set_obj(1, held1)
  let held2 = listener.as_nsd_manager_discovery_listener().as_jobject()
  args.set_obj(2, held2)
  m_nsd_manager__discover_services_discovery_request_executor_discovery_listener.invoke_void(
    self.0,
    args,
  )
  m_nsd_manager__discover_services_discovery_request_executor_discovery_listener.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
pub fn NsdManager::discover_services_discovery_request_executor_discovery_listener_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_nsd_manager__discover_services_network_executor_discovery_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/nsd/NsdManager", b"discoverServices", b"(Ljava/lang/String;ILandroid/net/Network;Ljava/util/concurrent/Executor;Landroid/net/nsd/NsdManager$DiscoveryListener;)V",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/nsd/NsdManager#discoverServices(java.lang.String,%20int,%20android.net.Network,%20java.util.concurrent.Executor,%20android.net.nsd.NsdManager.DiscoveryListener)>
pub fn[
  T2 : @AndroidNet.IsNetwork,
  T3 : @JavaUtilConcurrent.IsExecutor,
  T4 : IsNsdManager_DiscoveryListener,
] NsdManager::discover_services_network_executor_discovery_listener(
  self : NsdManager,
  service_type : String,
  protocol_type : Int32,
  network : T2?,
  executor : T3,
  listener : T4,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_nsd_manager__discover_services_network_executor_discovery_listener.borrow_args(
    5,
  )
  args.set_string(0, service_type)
  args.set_i32(1, protocol_type)
  let held2 = match network {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_network().as_jobject()
  }
  args.set_obj(2, held2)
  let held3 = executor.as_executor().as_jobject()
  args.set_obj(3, held3)
  let held4 = listener.as_nsd_manager_discovery_listener().as_jobject()
  args.set_obj(4, held4)
  m_nsd_manager__discover_services_network_executor_discovery_listener.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_nsd_manager__discover_services_network_executor_discovery_listener.release_args()
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
}

///|
pub fn NsdManager::discover_services_network_executor_discovery_listener_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_nsd_manager__discover_services_network_request_executor_discovery_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/nsd/NsdManager", b"discoverServices", b"(Ljava/lang/String;ILandroid/net/NetworkRequest;Ljava/util/concurrent/Executor;Landroid/net/nsd/NsdManager$DiscoveryListener;)V",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/nsd/NsdManager#discoverServices(java.lang.String,%20int,%20android.net.NetworkRequest,%20java.util.concurrent.Executor,%20android.net.nsd.NsdManager.DiscoveryListener)>
pub fn[
  T2 : @AndroidNet.IsNetworkRequest,
  T3 : @JavaUtilConcurrent.IsExecutor,
  T4 : IsNsdManager_DiscoveryListener,
] NsdManager::discover_services_network_request_executor_discovery_listener(
  self : NsdManager,
  service_type : String,
  protocol_type : Int32,
  network_request : T2,
  executor : T3,
  listener : T4,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_nsd_manager__discover_services_network_request_executor_discovery_listener.borrow_args(
    5,
  )
  args.set_string(0, service_type)
  args.set_i32(1, protocol_type)
  let held2 = network_request.as_network_request().as_jobject()
  args.set_obj(2, held2)
  let held3 = executor.as_executor().as_jobject()
  args.set_obj(3, held3)
  let held4 = listener.as_nsd_manager_discovery_listener().as_jobject()
  args.set_obj(4, held4)
  m_nsd_manager__discover_services_network_request_executor_discovery_listener.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_nsd_manager__discover_services_network_request_executor_discovery_listener.release_args()
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
}

///|
pub fn NsdManager::discover_services_network_request_executor_discovery_listener_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_nsd_manager__register_service : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/nsd/NsdManager", b"registerService", b"(Landroid/net/nsd/NsdServiceInfo;ILandroid/net/nsd/NsdManager$RegistrationListener;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/nsd/NsdManager#registerService(android.net.nsd.NsdServiceInfo,%20int,%20android.net.nsd.NsdManager.RegistrationListener)>
pub fn[T0 : IsNsdServiceInfo, T2 : IsNsdManager_RegistrationListener] NsdManager::register_service(
  self : NsdManager,
  service_info : T0,
  protocol_type : Int32,
  listener : T2,
) -> Unit {
  let args = m_nsd_manager__register_service.borrow_args(3)
  let held0 = service_info.as_nsd_service_info().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, protocol_type)
  let held2 = listener.as_nsd_manager_registration_listener().as_jobject()
  args.set_obj(2, held2)
  m_nsd_manager__register_service.invoke_void(self.0, args)
  m_nsd_manager__register_service.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
}

///|
let m_nsd_manager__register_service_executor_registration_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/nsd/NsdManager", b"registerService", b"(Landroid/net/nsd/NsdServiceInfo;ILjava/util/concurrent/Executor;Landroid/net/nsd/NsdManager$RegistrationListener;)V",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/nsd/NsdManager#registerService(android.net.nsd.NsdServiceInfo,%20int,%20java.util.concurrent.Executor,%20android.net.nsd.NsdManager.RegistrationListener)>
pub fn[
  T0 : IsNsdServiceInfo,
  T2 : @JavaUtilConcurrent.IsExecutor,
  T3 : IsNsdManager_RegistrationListener,
] NsdManager::register_service_executor_registration_listener(
  self : NsdManager,
  service_info : T0,
  protocol_type : Int32,
  executor : T2,
  listener : T3,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_nsd_manager__register_service_executor_registration_listener.borrow_args(
    4,
  )
  let held0 = service_info.as_nsd_service_info().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, protocol_type)
  let held2 = executor.as_executor().as_jobject()
  args.set_obj(2, held2)
  let held3 = listener.as_nsd_manager_registration_listener().as_jobject()
  args.set_obj(3, held3)
  m_nsd_manager__register_service_executor_registration_listener.invoke_void(
    self.0,
    args,
  )
  m_nsd_manager__register_service_executor_registration_listener.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
}

///|
pub fn NsdManager::register_service_executor_registration_listener_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_nsd_manager__register_service_info_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/nsd/NsdManager", b"registerServiceInfoCallback", b"(Landroid/net/nsd/NsdServiceInfo;Ljava/util/concurrent/Executor;Landroid/net/nsd/NsdManager$ServiceInfoCallback;)V",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/nsd/NsdManager#registerServiceInfoCallback(android.net.nsd.NsdServiceInfo,%20java.util.concurrent.Executor,%20android.net.nsd.NsdManager.ServiceInfoCallback)>
pub fn[
  T0 : IsNsdServiceInfo,
  T1 : @JavaUtilConcurrent.IsExecutor,
  T2 : IsNsdManager_ServiceInfoCallback,
] NsdManager::register_service_info_callback(
  self : NsdManager,
  service_info : T0,
  executor : T1,
  listener : T2,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_nsd_manager__register_service_info_callback.borrow_args(3)
  let held0 = service_info.as_nsd_service_info().as_jobject()
  args.set_obj(0, held0)
  let held1 = executor.as_executor().as_jobject()
  args.set_obj(1, held1)
  let held2 = listener.as_nsd_manager_service_info_callback().as_jobject()
  args.set_obj(2, held2)
  m_nsd_manager__register_service_info_callback.invoke_void(self.0, args)
  m_nsd_manager__register_service_info_callback.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
pub fn NsdManager::register_service_info_callback_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_nsd_manager__resolve_service : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/nsd/NsdManager", b"resolveService", b"(Landroid/net/nsd/NsdServiceInfo;Landroid/net/nsd/NsdManager$ResolveListener;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/nsd/NsdManager#resolveService(android.net.nsd.NsdServiceInfo,%20android.net.nsd.NsdManager.ResolveListener)>
pub fn[T0 : IsNsdServiceInfo, T1 : IsNsdManager_ResolveListener] NsdManager::resolve_service(
  self : NsdManager,
  service_info : T0,
  listener : T1,
) -> Unit {
  m_nsd_manager__resolve_service.invoke_void_obj_obj(
    self.0,
    service_info.as_nsd_service_info().as_jobject(),
    listener.as_nsd_manager_resolve_listener().as_jobject(),
  )
}

///|
let m_nsd_manager__resolve_service_executor_resolve_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/nsd/NsdManager", b"resolveService", b"(Landroid/net/nsd/NsdServiceInfo;Ljava/util/concurrent/Executor;Landroid/net/nsd/NsdManager$ResolveListener;)V",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/nsd/NsdManager#resolveService(android.net.nsd.NsdServiceInfo,%20java.util.concurrent.Executor,%20android.net.nsd.NsdManager.ResolveListener)>
pub fn[
  T0 : IsNsdServiceInfo,
  T1 : @JavaUtilConcurrent.IsExecutor,
  T2 : IsNsdManager_ResolveListener,
] NsdManager::resolve_service_executor_resolve_listener(
  self : NsdManager,
  service_info : T0,
  executor : T1,
  listener : T2,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_nsd_manager__resolve_service_executor_resolve_listener.borrow_args(
    3,
  )
  let held0 = service_info.as_nsd_service_info().as_jobject()
  args.set_obj(0, held0)
  let held1 = executor.as_executor().as_jobject()
  args.set_obj(1, held1)
  let held2 = listener.as_nsd_manager_resolve_listener().as_jobject()
  args.set_obj(2, held2)
  m_nsd_manager__resolve_service_executor_resolve_listener.invoke_void(
    self.0,
    args,
  )
  m_nsd_manager__resolve_service_executor_resolve_listener.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
pub fn NsdManager::resolve_service_executor_resolve_listener_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_nsd_manager__stop_service_discovery : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/nsd/NsdManager", b"stopServiceDiscovery", b"(Landroid/net/nsd/NsdManager$DiscoveryListener;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/nsd/NsdManager#stopServiceDiscovery(android.net.nsd.NsdManager.DiscoveryListener)>
pub fn[T : IsNsdManager_DiscoveryListener] NsdManager::stop_service_discovery(
  self : NsdManager,
  listener : T,
) -> Unit {
  m_nsd_manager__stop_service_discovery.invoke_void_obj(
    self.0,
    listener.as_nsd_manager_discovery_listener().as_jobject(),
  )
}

///|
let m_nsd_manager__stop_service_resolution : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/nsd/NsdManager", b"stopServiceResolution", b"(Landroid/net/nsd/NsdManager$ResolveListener;)V",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/nsd/NsdManager#stopServiceResolution(android.net.nsd.NsdManager.ResolveListener)>
pub fn[T : IsNsdManager_ResolveListener] NsdManager::stop_service_resolution(
  self : NsdManager,
  listener : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_nsd_manager__stop_service_resolution.invoke_void_obj(
    self.0,
    listener.as_nsd_manager_resolve_listener().as_jobject(),
  )
}

///|
pub fn NsdManager::stop_service_resolution_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_nsd_manager__unregister_service : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/nsd/NsdManager", b"unregisterService", b"(Landroid/net/nsd/NsdManager$RegistrationListener;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/nsd/NsdManager#unregisterService(android.net.nsd.NsdManager.RegistrationListener)>
pub fn[T : IsNsdManager_RegistrationListener] NsdManager::unregister_service(
  self : NsdManager,
  listener : T,
) -> Unit {
  m_nsd_manager__unregister_service.invoke_void_obj(
    self.0,
    listener.as_nsd_manager_registration_listener().as_jobject(),
  )
}

///|
let m_nsd_manager__unregister_service_info_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/nsd/NsdManager", b"unregisterServiceInfoCallback", b"(Landroid/net/nsd/NsdManager$ServiceInfoCallback;)V",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/nsd/NsdManager#unregisterServiceInfoCallback(android.net.nsd.NsdManager.ServiceInfoCallback)>
pub fn[T : IsNsdManager_ServiceInfoCallback] NsdManager::unregister_service_info_callback(
  self : NsdManager,
  listener : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_nsd_manager__unregister_service_info_callback.invoke_void_obj(
    self.0,
    listener.as_nsd_manager_service_info_callback().as_jobject(),
  )
}

///|
pub fn NsdManager::unregister_service_info_callback_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] NsdManager::cast(obj : T) -> NsdManager? {
  @JniRuntime.cast(obj.as_jobject())
}
