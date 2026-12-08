///|
/// Class that answers queries about the state of network connectivity.
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityManager>
/// java: android.net.ConnectivityManager
pub struct ConnectivityManager(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ConnectivityManager with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ConnectivityManager with fn from_jobject(
  obj,
) {
  ConnectivityManager(obj)
}

///|
pub impl @JniRuntime.JavaObject for ConnectivityManager with fn static_class_name() {
  Some(b"android/net/ConnectivityManager")
}

///|
pub impl Eq for ConnectivityManager with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ConnectivityManager with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ConnectivityManager with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ConnectivityManager with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ConnectivityManager with Eq::{equal, not_equal}

///|
pub extend ConnectivityManager with Hash::{hash_combine, hash}

///|
pub extend ConnectivityManager with Show::{output, to_string}

///|
pub impl @debug.Debug for ConnectivityManager with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ConnectivityManager",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ConnectivityManager with @debug.Debug::{to_repr}

///|
pub(open) trait IsConnectivityManager {
  fn as_connectivity_manager(Self) -> ConnectivityManager
}

///|
pub impl IsConnectivityManager for ConnectivityManager with fn as_connectivity_manager(
  self,
) {
  self
}

///|
pub extend ConnectivityManager with IsConnectivityManager::{
  as_connectivity_manager,
}

///|
pub impl @JavaLang.IsObject for ConnectivityManager with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ConnectivityManager with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityManager#ACTION_BACKGROUND_DATA_SETTING_CHANGED>
pub const ConnectivityManager_ACTION_BACKGROUND_DATA_SETTING_CHANGED : String = "android.net.conn.BACKGROUND_DATA_SETTING_CHANGED"

///|
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityManager#ACTION_CAPTIVE_PORTAL_SIGN_IN>
pub const ConnectivityManager_ACTION_CAPTIVE_PORTAL_SIGN_IN : String = "android.net.conn.CAPTIVE_PORTAL"

///|
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityManager#ACTION_RESTRICT_BACKGROUND_CHANGED>
pub const ConnectivityManager_ACTION_RESTRICT_BACKGROUND_CHANGED : String = "android.net.conn.RESTRICT_BACKGROUND_CHANGED"

///|
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityManager#CONNECTIVITY_ACTION>
pub const ConnectivityManager_CONNECTIVITY_ACTION : String = "android.net.conn.CONNECTIVITY_CHANGE"

///|
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityManager#DEFAULT_NETWORK_PREFERENCE>
pub const ConnectivityManager_DEFAULT_NETWORK_PREFERENCE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityManager#EXTRA_CAPTIVE_PORTAL>
pub const ConnectivityManager_EXTRA_CAPTIVE_PORTAL : String = "android.net.extra.CAPTIVE_PORTAL"

///|
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityManager#EXTRA_CAPTIVE_PORTAL_URL>
pub const ConnectivityManager_EXTRA_CAPTIVE_PORTAL_URL : String = "android.net.extra.CAPTIVE_PORTAL_URL"

///|
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityManager#EXTRA_EXTRA_INFO>
pub const ConnectivityManager_EXTRA_EXTRA_INFO : String = "extraInfo"

///|
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityManager#EXTRA_IS_FAILOVER>
pub const ConnectivityManager_EXTRA_IS_FAILOVER : String = "isFailover"

///|
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityManager#EXTRA_NETWORK>
pub const ConnectivityManager_EXTRA_NETWORK : String = "android.net.extra.NETWORK"

///|
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityManager#EXTRA_NETWORK_INFO>
pub const ConnectivityManager_EXTRA_NETWORK_INFO : String = "networkInfo"

///|
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityManager#EXTRA_NETWORK_REQUEST>
pub const ConnectivityManager_EXTRA_NETWORK_REQUEST : String = "android.net.extra.NETWORK_REQUEST"

///|
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityManager#EXTRA_NETWORK_TYPE>
pub const ConnectivityManager_EXTRA_NETWORK_TYPE : String = "networkType"

///|
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityManager#EXTRA_NO_CONNECTIVITY>
pub const ConnectivityManager_EXTRA_NO_CONNECTIVITY : String = "noConnectivity"

///|
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityManager#EXTRA_OTHER_NETWORK_INFO>
pub const ConnectivityManager_EXTRA_OTHER_NETWORK_INFO : String = "otherNetwork"

///|
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityManager#EXTRA_REASON>
pub const ConnectivityManager_EXTRA_REASON : String = "reason"

///|
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityManager#MULTIPATH_PREFERENCE_HANDOVER>
pub const ConnectivityManager_MULTIPATH_PREFERENCE_HANDOVER : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityManager#MULTIPATH_PREFERENCE_PERFORMANCE>
pub const ConnectivityManager_MULTIPATH_PREFERENCE_PERFORMANCE : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityManager#MULTIPATH_PREFERENCE_RELIABILITY>
pub const ConnectivityManager_MULTIPATH_PREFERENCE_RELIABILITY : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityManager#RESTRICT_BACKGROUND_STATUS_DISABLED>
pub const ConnectivityManager_RESTRICT_BACKGROUND_STATUS_DISABLED : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityManager#RESTRICT_BACKGROUND_STATUS_ENABLED>
pub const ConnectivityManager_RESTRICT_BACKGROUND_STATUS_ENABLED : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityManager#RESTRICT_BACKGROUND_STATUS_WHITELISTED>
pub const ConnectivityManager_RESTRICT_BACKGROUND_STATUS_WHITELISTED : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityManager#TYPE_BLUETOOTH>
pub const ConnectivityManager_TYPE_BLUETOOTH : Int32 = 7

///|
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityManager#TYPE_DUMMY>
pub const ConnectivityManager_TYPE_DUMMY : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityManager#TYPE_ETHERNET>
pub const ConnectivityManager_TYPE_ETHERNET : Int32 = 9

///|
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityManager#TYPE_MOBILE>
pub const ConnectivityManager_TYPE_MOBILE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityManager#TYPE_MOBILE_DUN>
pub const ConnectivityManager_TYPE_MOBILE_DUN : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityManager#TYPE_MOBILE_HIPRI>
pub const ConnectivityManager_TYPE_MOBILE_HIPRI : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityManager#TYPE_MOBILE_MMS>
pub const ConnectivityManager_TYPE_MOBILE_MMS : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityManager#TYPE_MOBILE_SUPL>
pub const ConnectivityManager_TYPE_MOBILE_SUPL : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityManager#TYPE_VPN>
pub const ConnectivityManager_TYPE_VPN : Int32 = 17

///|
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityManager#TYPE_WIFI>
pub const ConnectivityManager_TYPE_WIFI : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityManager#TYPE_WIMAX>
pub const ConnectivityManager_TYPE_WIMAX : Int32 = 6

///|
let m_connectivity_manager__active_network : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/ConnectivityManager", b"getActiveNetwork", b"()Landroid/net/Network;",
  false,
)

///|
/// Returns a `Network` object corresponding to the currently active default data network.
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityManager#getActiveNetwork()>
pub fn ConnectivityManager::active_network(
  self : ConnectivityManager,
) -> Network? {
  let value = m_connectivity_manager__active_network.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Network::from_jobject(obj))
  }
}

///|
let m_connectivity_manager__active_network_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/ConnectivityManager", b"getActiveNetworkInfo", b"()Landroid/net/NetworkInfo;",
  false,
)

///|
/// Returns details about the currently active default data network.
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityManager#getActiveNetworkInfo()>
pub fn ConnectivityManager::active_network_info(
  self : ConnectivityManager,
) -> NetworkInfo? {
  let value = m_connectivity_manager__active_network_info.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(NetworkInfo::from_jobject(obj))
  }
}

///|
let m_connectivity_manager__add_default_network_active_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/ConnectivityManager", b"addDefaultNetworkActiveListener", b"(Landroid/net/ConnectivityManager$OnNetworkActiveListener;)V",
  false,
)

///|
/// Start listening to reports when the system's default data network is active, meaning it is a good time to perform network traffic.
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityManager#addDefaultNetworkActiveListener(android.net.ConnectivityManager.OnNetworkActiveListener)>
pub fn[T : IsConnectivityManager_OnNetworkActiveListener] ConnectivityManager::add_default_network_active_listener(
  self : ConnectivityManager,
  l : T,
) -> Unit {
  m_connectivity_manager__add_default_network_active_listener.invoke_void_obj(
    self.0,
    l.as_connectivity_manager_on_network_active_listener().as_jobject(),
  )
}

///|
let m_connectivity_manager__all_network_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/ConnectivityManager", b"getAllNetworkInfo", b"()[Landroid/net/NetworkInfo;",
  false,
)

///|
/// Returns connection status information about all network types supported by the device.
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityManager#getAllNetworkInfo()>
pub fn ConnectivityManager::all_network_info(
  self : ConnectivityManager,
) -> @JniRuntime.JObjectArray[NetworkInfo] {
  let value = m_connectivity_manager__all_network_info.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObjectArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObjectArray::from_jobject(obj)
  }
}

///|
let m_connectivity_manager__all_networks : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/ConnectivityManager", b"getAllNetworks", b"()[Landroid/net/Network;",
  false,
)

///|
/// Returns an array of all `Network` currently tracked by the framework.
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityManager#getAllNetworks()>
pub fn ConnectivityManager::all_networks(
  self : ConnectivityManager,
) -> @JniRuntime.JObjectArray[Network] {
  let value = m_connectivity_manager__all_networks.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObjectArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObjectArray::from_jobject(obj)
  }
}

///|
let m_connectivity_manager__background_data_setting : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/ConnectivityManager", b"getBackgroundDataSetting", b"()Z", false,
)

///|
/// Returns the value of the setting for background data usage.
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityManager#getBackgroundDataSetting()>
pub fn ConnectivityManager::background_data_setting(
  self : ConnectivityManager,
) -> Bool {
  let value = m_connectivity_manager__background_data_setting.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_connectivity_manager__bind_process_to_network : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/ConnectivityManager", b"bindProcessToNetwork", b"(Landroid/net/Network;)Z",
  false,
)

///|
/// Binds the current process to `network`.
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityManager#bindProcessToNetwork(android.net.Network)>
pub fn[T : IsNetwork] ConnectivityManager::bind_process_to_network(
  self : ConnectivityManager,
  network : T?,
) -> Bool {
  let held0 = match network {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_network().as_jobject()
  }
  let value = m_connectivity_manager__bind_process_to_network.invoke_bool_obj(
    self.0,
    held0,
  )
  value
}

///|
let m_connectivity_manager__bound_network_for_process : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/ConnectivityManager", b"getBoundNetworkForProcess", b"()Landroid/net/Network;",
  false,
)

///|
/// Returns the `Network` currently bound to this process via `#bindProcessToNetwork`, or `null` if no `Network` is explicitly bound.
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityManager#getBoundNetworkForProcess()>
pub fn ConnectivityManager::bound_network_for_process(
  self : ConnectivityManager,
) -> Network? {
  let value = m_connectivity_manager__bound_network_for_process.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(Network::from_jobject(obj))
  }
}

///|
let m_connectivity_manager__create_socket_keepalive : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/ConnectivityManager", b"createSocketKeepalive", b"(Landroid/net/Network;Landroid/net/IpSecManager$UdpEncapsulationSocket;Ljava/net/InetAddress;Ljava/net/InetAddress;Ljava/util/concurrent/Executor;Landroid/net/SocketKeepalive$Callback;)Landroid/net/SocketKeepalive;",
  false,
)

///|
/// Request that keepalives be started on a IPsec NAT-T socket.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityManager#createSocketKeepalive(android.net.Network,%20android.net.IpSecManager.UdpEncapsulationSocket,%20java.net.InetAddress,%20java.net.InetAddress,%20java.util.concurrent.Executor,%20android.net.SocketKeepalive.Callback)>
pub fn[
  T0 : IsNetwork,
  T1 : IsIpSecManager_UdpEncapsulationSocket,
  T2 : @JavaNet.IsInetAddress,
  T3 : @JavaNet.IsInetAddress,
  T4 : @JavaUtilConcurrent.IsExecutor,
  T5 : IsSocketKeepalive_Callback,
] ConnectivityManager::create_socket_keepalive(
  self : ConnectivityManager,
  network : T0,
  socket : T1,
  source : T2,
  destination : T3,
  executor : T4,
  callback : T5,
) -> SocketKeepalive raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_connectivity_manager__create_socket_keepalive.borrow_args(6)
  let held0 = network.as_network().as_jobject()
  args.set_obj(0, held0)
  let held1 = socket.as_ip_sec_manager_udp_encapsulation_socket().as_jobject()
  args.set_obj(1, held1)
  let held2 = source.as_inet_address().as_jobject()
  args.set_obj(2, held2)
  let held3 = destination.as_inet_address().as_jobject()
  args.set_obj(3, held3)
  let held4 = executor.as_executor().as_jobject()
  args.set_obj(4, held4)
  let held5 = callback.as_socket_keepalive_callback().as_jobject()
  args.set_obj(5, held5)
  let value = m_connectivity_manager__create_socket_keepalive.invoke_obj(
    self.0,
    args,
  )
  m_connectivity_manager__create_socket_keepalive.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
  match value {
    None => {
      @JniRuntime.abort_null()
      SocketKeepalive::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SocketKeepalive::from_jobject(obj)
  }
}

///|
pub fn ConnectivityManager::create_socket_keepalive_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_connectivity_manager__default_proxy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/ConnectivityManager", b"getDefaultProxy", b"()Landroid/net/ProxyInfo;",
  false,
)

///|
/// Get the current default HTTP proxy settings.
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityManager#getDefaultProxy()>
pub fn ConnectivityManager::default_proxy(
  self : ConnectivityManager,
) -> ProxyInfo? {
  let value = m_connectivity_manager__default_proxy.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ProxyInfo::from_jobject(obj))
  }
}

///|
let m_connectivity_manager__get_connection_owner_uid : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/ConnectivityManager", b"getConnectionOwnerUid", b"(ILjava/net/InetSocketAddress;Ljava/net/InetSocketAddress;)I",
  false,
)

///|
/// Returns the `uid` of the owner of a network connection.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityManager#getConnectionOwnerUid(int,%20java.net.InetSocketAddress,%20java.net.InetSocketAddress)>
pub fn[T1 : @JavaNet.IsInetSocketAddress, T2 : @JavaNet.IsInetSocketAddress] ConnectivityManager::get_connection_owner_uid(
  self : ConnectivityManager,
  protocol : Int32,
  local_ : T1,
  remote : T2,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_connectivity_manager__get_connection_owner_uid.borrow_args(3)
  args.set_i32(0, protocol)
  let held1 = local_.as_inet_socket_address().as_jobject()
  args.set_obj(1, held1)
  let held2 = remote.as_inet_socket_address().as_jobject()
  args.set_obj(2, held2)
  let value = m_connectivity_manager__get_connection_owner_uid.invoke_i32(
    self.0,
    args,
  )
  m_connectivity_manager__get_connection_owner_uid.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
pub fn ConnectivityManager::get_connection_owner_uid_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_connectivity_manager__get_link_properties : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/ConnectivityManager", b"getLinkProperties", b"(Landroid/net/Network;)Landroid/net/LinkProperties;",
  false,
)

///|
/// Get the `LinkProperties` for the given `Network`.
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityManager#getLinkProperties(android.net.Network)>
pub fn[T : IsNetwork] ConnectivityManager::get_link_properties(
  self : ConnectivityManager,
  network : T?,
) -> LinkProperties? {
  let held0 = match network {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_network().as_jobject()
  }
  let value = m_connectivity_manager__get_link_properties.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => None
    Some(obj) => Some(LinkProperties::from_jobject(obj))
  }
}

///|
let m_connectivity_manager__get_multipath_preference : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/ConnectivityManager", b"getMultipathPreference", b"(Landroid/net/Network;)I",
  false,
)

///|
/// Provides a hint to the calling application on whether it is desirable to use the multinetwork APIs (e.g., `Network#openConnection`, `Network#bindSocket`, etc.) for multipath data transfer
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityManager#getMultipathPreference(android.net.Network)>
pub fn[T : IsNetwork] ConnectivityManager::get_multipath_preference(
  self : ConnectivityManager,
  network : T?,
) -> Int32 {
  let held0 = match network {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_network().as_jobject()
  }
  let value = m_connectivity_manager__get_multipath_preference.invoke_i32_obj(
    self.0,
    held0,
  )
  value
}

///|
let m_connectivity_manager__get_network_capabilities : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/ConnectivityManager", b"getNetworkCapabilities", b"(Landroid/net/Network;)Landroid/net/NetworkCapabilities;",
  false,
)

///|
/// Get the `NetworkCapabilities` for the given `Network`, or null.
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityManager#getNetworkCapabilities(android.net.Network)>
pub fn[T : IsNetwork] ConnectivityManager::get_network_capabilities(
  self : ConnectivityManager,
  network : T?,
) -> NetworkCapabilities? {
  let held0 = match network {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_network().as_jobject()
  }
  let value = m_connectivity_manager__get_network_capabilities.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => None
    Some(obj) => Some(NetworkCapabilities::from_jobject(obj))
  }
}

///|
let m_connectivity_manager__get_network_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/ConnectivityManager", b"getNetworkInfo", b"(I)Landroid/net/NetworkInfo;",
  false,
)

///|
/// Returns connection status information about a particular network type.
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityManager#getNetworkInfo(int)>
pub fn ConnectivityManager::get_network_info(
  self : ConnectivityManager,
  network_type : Int32,
) -> NetworkInfo? {
  let value = m_connectivity_manager__get_network_info.invoke_obj_i32(
    self.0,
    network_type,
  )
  match value {
    None => None
    Some(obj) => Some(NetworkInfo::from_jobject(obj))
  }
}

///|
let m_connectivity_manager__get_network_info_network : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/ConnectivityManager", b"getNetworkInfo", b"(Landroid/net/Network;)Landroid/net/NetworkInfo;",
  false,
)

///|
/// Returns connection status information about a particular Network.
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityManager#getNetworkInfo(android.net.Network)>
pub fn[T : IsNetwork] ConnectivityManager::get_network_info_network(
  self : ConnectivityManager,
  network : T?,
) -> NetworkInfo? {
  let held0 = match network {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_network().as_jobject()
  }
  let value = m_connectivity_manager__get_network_info_network.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => None
    Some(obj) => Some(NetworkInfo::from_jobject(obj))
  }
}

///|
let m_connectivity_manager__is_active_network_metered : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/ConnectivityManager", b"isActiveNetworkMetered", b"()Z", false,
)

///|
/// Returns if the currently active data network is metered.
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityManager#isActiveNetworkMetered()>
pub fn ConnectivityManager::is_active_network_metered(
  self : ConnectivityManager,
) -> Bool {
  let value = m_connectivity_manager__is_active_network_metered.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_connectivity_manager__is_default_network_active : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/ConnectivityManager", b"isDefaultNetworkActive", b"()Z", false,
)

///|
/// Return whether the data network is currently active.
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityManager#isDefaultNetworkActive()>
pub fn ConnectivityManager::is_default_network_active(
  self : ConnectivityManager,
) -> Bool {
  let value = m_connectivity_manager__is_default_network_active.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_connectivity_manager__is_network_type_valid : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/ConnectivityManager", b"isNetworkTypeValid", b"(I)Z", true,
)

///|
/// Tests if a given integer represents a valid network type.
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityManager#isNetworkTypeValid(int)>
pub fn ConnectivityManager::is_network_type_valid(network_type : Int32) -> Bool {
  let args = m_connectivity_manager__is_network_type_valid.borrow_args(1)
  args.set_i32(0, network_type)
  let value = m_connectivity_manager__is_network_type_valid.invoke_static_bool(
    args,
  )
  m_connectivity_manager__is_network_type_valid.release_args()
  value
}

///|
let m_connectivity_manager__network_preference : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/ConnectivityManager", b"getNetworkPreference", b"()I", false,
)

///|
/// Retrieves the current preferred network type.
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityManager#getNetworkPreference()>
pub fn ConnectivityManager::network_preference(
  self : ConnectivityManager,
) -> Int32 {
  let value = m_connectivity_manager__network_preference.invoke_i32_0(self.0)
  value
}

///|
let m_connectivity_manager__network_watchlist_config_hash : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/ConnectivityManager", b"getNetworkWatchlistConfigHash", b"()[B",
  false,
)

///|
/// The network watchlist is a list of domains and IP addresses that are associated with potentially harmful apps.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityManager#getNetworkWatchlistConfigHash()>
pub fn ConnectivityManager::network_watchlist_config_hash(
  self : ConnectivityManager,
) -> @JniRuntime.JByteArray? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_connectivity_manager__network_watchlist_config_hash.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
pub fn ConnectivityManager::network_watchlist_config_hash_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_connectivity_manager__process_default_network : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/ConnectivityManager", b"getProcessDefaultNetwork", b"()Landroid/net/Network;",
  true,
)

///|
/// Returns the `Network` currently bound to this process via `#bindProcessToNetwork`, or `null` if no `Network` is explicitly bound.
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityManager#getProcessDefaultNetwork()>
pub fn ConnectivityManager::process_default_network() -> Network? {
  let value = m_connectivity_manager__process_default_network.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(Network::from_jobject(obj))
  }
}

///|
let m_connectivity_manager__register_best_matching_network_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/ConnectivityManager", b"registerBestMatchingNetworkCallback", b"(Landroid/net/NetworkRequest;Landroid/net/ConnectivityManager$NetworkCallback;Landroid/os/Handler;)V",
  false,
)

///|
/// Registers to receive notifications about the best matching network which satisfy the given `NetworkRequest`.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityManager#registerBestMatchingNetworkCallback(android.net.NetworkRequest,%20android.net.ConnectivityManager.NetworkCallback,%20android.os.Handler)>
pub fn[
  T0 : IsNetworkRequest,
  T1 : IsConnectivityManager_NetworkCallback,
  T2 : @AndroidOs.IsHandler,
] ConnectivityManager::register_best_matching_network_callback(
  self : ConnectivityManager,
  request : T0,
  network_callback : T1,
  handler : T2,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_connectivity_manager__register_best_matching_network_callback.borrow_args(
    3,
  )
  let held0 = request.as_network_request().as_jobject()
  args.set_obj(0, held0)
  let held1 = network_callback
    .as_connectivity_manager_network_callback()
    .as_jobject()
  args.set_obj(1, held1)
  let held2 = handler.as_handler().as_jobject()
  args.set_obj(2, held2)
  m_connectivity_manager__register_best_matching_network_callback.invoke_void(
    self.0,
    args,
  )
  m_connectivity_manager__register_best_matching_network_callback.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
pub fn ConnectivityManager::register_best_matching_network_callback_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_connectivity_manager__register_default_network_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/ConnectivityManager", b"registerDefaultNetworkCallback", b"(Landroid/net/ConnectivityManager$NetworkCallback;)V",
  false,
)

///|
/// Registers to receive notifications about changes in the application's default network.
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityManager#registerDefaultNetworkCallback(android.net.ConnectivityManager.NetworkCallback)>
pub fn[T : IsConnectivityManager_NetworkCallback] ConnectivityManager::register_default_network_callback(
  self : ConnectivityManager,
  network_callback : T,
) -> Unit {
  m_connectivity_manager__register_default_network_callback.invoke_void_obj(
    self.0,
    network_callback.as_connectivity_manager_network_callback().as_jobject(),
  )
}

///|
let m_connectivity_manager__register_default_network_callback_handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/ConnectivityManager", b"registerDefaultNetworkCallback", b"(Landroid/net/ConnectivityManager$NetworkCallback;Landroid/os/Handler;)V",
  false,
)

///|
/// Registers to receive notifications about changes in the application's default network.
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityManager#registerDefaultNetworkCallback(android.net.ConnectivityManager.NetworkCallback,%20android.os.Handler)>
pub fn[T0 : IsConnectivityManager_NetworkCallback, T1 : @AndroidOs.IsHandler] ConnectivityManager::register_default_network_callback_handler(
  self : ConnectivityManager,
  network_callback : T0,
  handler : T1,
) -> Unit {
  m_connectivity_manager__register_default_network_callback_handler.invoke_void_obj_obj(
    self.0,
    network_callback.as_connectivity_manager_network_callback().as_jobject(),
    handler.as_handler().as_jobject(),
  )
}

///|
let m_connectivity_manager__register_network_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/ConnectivityManager", b"registerNetworkCallback", b"(Landroid/net/NetworkRequest;Landroid/net/ConnectivityManager$NetworkCallback;)V",
  false,
)

///|
/// Registers to receive notifications about all networks which satisfy the given `NetworkRequest`.
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityManager#registerNetworkCallback(android.net.NetworkRequest,%20android.net.ConnectivityManager.NetworkCallback)>
pub fn[T0 : IsNetworkRequest, T1 : IsConnectivityManager_NetworkCallback] ConnectivityManager::register_network_callback(
  self : ConnectivityManager,
  request : T0,
  network_callback : T1,
) -> Unit {
  m_connectivity_manager__register_network_callback.invoke_void_obj_obj(
    self.0,
    request.as_network_request().as_jobject(),
    network_callback.as_connectivity_manager_network_callback().as_jobject(),
  )
}

///|
let m_connectivity_manager__register_network_callback_handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/ConnectivityManager", b"registerNetworkCallback", b"(Landroid/net/NetworkRequest;Landroid/net/ConnectivityManager$NetworkCallback;Landroid/os/Handler;)V",
  false,
)

///|
/// Registers to receive notifications about all networks which satisfy the given `NetworkRequest`.
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityManager#registerNetworkCallback(android.net.NetworkRequest,%20android.net.ConnectivityManager.NetworkCallback,%20android.os.Handler)>
pub fn[
  T0 : IsNetworkRequest,
  T1 : IsConnectivityManager_NetworkCallback,
  T2 : @AndroidOs.IsHandler,
] ConnectivityManager::register_network_callback_handler(
  self : ConnectivityManager,
  request : T0,
  network_callback : T1,
  handler : T2,
) -> Unit {
  let args = m_connectivity_manager__register_network_callback_handler.borrow_args(
    3,
  )
  let held0 = request.as_network_request().as_jobject()
  args.set_obj(0, held0)
  let held1 = network_callback
    .as_connectivity_manager_network_callback()
    .as_jobject()
  args.set_obj(1, held1)
  let held2 = handler.as_handler().as_jobject()
  args.set_obj(2, held2)
  m_connectivity_manager__register_network_callback_handler.invoke_void(
    self.0,
    args,
  )
  m_connectivity_manager__register_network_callback_handler.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_connectivity_manager__register_network_callback_pending_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/ConnectivityManager", b"registerNetworkCallback", b"(Landroid/net/NetworkRequest;Landroid/app/PendingIntent;)V",
  false,
)

///|
/// Registers a PendingIntent to be sent when a network is available which satisfies the given `NetworkRequest`.
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityManager#registerNetworkCallback(android.net.NetworkRequest,%20android.app.PendingIntent)>
pub fn[T : IsNetworkRequest] ConnectivityManager::register_network_callback_pending_intent(
  self : ConnectivityManager,
  request : T,
  operation : @JniRuntime.JObject,
) -> Unit {
  m_connectivity_manager__register_network_callback_pending_intent.invoke_void_obj_obj(
    self.0,
    request.as_network_request().as_jobject(),
    operation.as_jobject(),
  )
}

///|
let m_connectivity_manager__release_network_request : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/ConnectivityManager", b"releaseNetworkRequest", b"(Landroid/app/PendingIntent;)V",
  false,
)

///|
/// Removes a request made via `#requestNetwork(NetworkRequest, android.app.PendingIntent)`
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityManager#releaseNetworkRequest(android.app.PendingIntent)>
pub fn ConnectivityManager::release_network_request(
  self : ConnectivityManager,
  operation : @JniRuntime.JObject,
) -> Unit {
  m_connectivity_manager__release_network_request.invoke_void_obj(
    self.0,
    operation.as_jobject(),
  )
}

///|
let m_connectivity_manager__remove_default_network_active_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/ConnectivityManager", b"removeDefaultNetworkActiveListener", b"(Landroid/net/ConnectivityManager$OnNetworkActiveListener;)V",
  false,
)

///|
/// Remove network active listener previously registered with `#addDefaultNetworkActiveListener`.
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityManager#removeDefaultNetworkActiveListener(android.net.ConnectivityManager.OnNetworkActiveListener)>
pub fn[T : IsConnectivityManager_OnNetworkActiveListener] ConnectivityManager::remove_default_network_active_listener(
  self : ConnectivityManager,
  l : T,
) -> Unit {
  m_connectivity_manager__remove_default_network_active_listener.invoke_void_obj(
    self.0,
    l.as_connectivity_manager_on_network_active_listener().as_jobject(),
  )
}

///|
let m_connectivity_manager__report_bad_network : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/ConnectivityManager", b"reportBadNetwork", b"(Landroid/net/Network;)V",
  false,
)

///|
/// Report a problem network to the framework.
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityManager#reportBadNetwork(android.net.Network)>
pub fn[T : IsNetwork] ConnectivityManager::report_bad_network(
  self : ConnectivityManager,
  network : T?,
) -> Unit {
  let held0 = match network {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_network().as_jobject()
  }
  m_connectivity_manager__report_bad_network.invoke_void_obj(self.0, held0)
}

///|
let m_connectivity_manager__report_network_connectivity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/ConnectivityManager", b"reportNetworkConnectivity", b"(Landroid/net/Network;Z)V",
  false,
)

///|
/// Report to the framework whether a network has working connectivity.
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityManager#reportNetworkConnectivity(android.net.Network,%20boolean)>
pub fn[T : IsNetwork] ConnectivityManager::report_network_connectivity(
  self : ConnectivityManager,
  network : T?,
  has_connectivity : Bool,
) -> Unit {
  let args = m_connectivity_manager__report_network_connectivity.borrow_args(2)
  let held0 = match network {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_network().as_jobject()
  }
  args.set_obj(0, held0)
  args.set_bool(1, has_connectivity)
  m_connectivity_manager__report_network_connectivity.invoke_void(self.0, args)
  m_connectivity_manager__report_network_connectivity.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_connectivity_manager__request_bandwidth_update : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/ConnectivityManager", b"requestBandwidthUpdate", b"(Landroid/net/Network;)Z",
  false,
)

///|
/// Requests bandwidth update for a given `Network` and returns whether the update request is accepted by ConnectivityService.
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityManager#requestBandwidthUpdate(android.net.Network)>
pub fn[T : IsNetwork] ConnectivityManager::request_bandwidth_update(
  self : ConnectivityManager,
  network : T,
) -> Bool {
  let value = m_connectivity_manager__request_bandwidth_update.invoke_bool_obj(
    self.0,
    network.as_network().as_jobject(),
  )
  value
}

///|
let m_connectivity_manager__request_network : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/ConnectivityManager", b"requestNetwork", b"(Landroid/net/NetworkRequest;Landroid/net/ConnectivityManager$NetworkCallback;)V",
  false,
)

///|
/// Request a network to satisfy a set of `NetworkCapabilities`.
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityManager#requestNetwork(android.net.NetworkRequest,%20android.net.ConnectivityManager.NetworkCallback)>
pub fn[T0 : IsNetworkRequest, T1 : IsConnectivityManager_NetworkCallback] ConnectivityManager::request_network(
  self : ConnectivityManager,
  request : T0,
  network_callback : T1,
) -> Unit {
  m_connectivity_manager__request_network.invoke_void_obj_obj(
    self.0,
    request.as_network_request().as_jobject(),
    network_callback.as_connectivity_manager_network_callback().as_jobject(),
  )
}

///|
let m_connectivity_manager__request_network_handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/ConnectivityManager", b"requestNetwork", b"(Landroid/net/NetworkRequest;Landroid/net/ConnectivityManager$NetworkCallback;Landroid/os/Handler;)V",
  false,
)

///|
/// Request a network to satisfy a set of `NetworkCapabilities`.
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityManager#requestNetwork(android.net.NetworkRequest,%20android.net.ConnectivityManager.NetworkCallback,%20android.os.Handler)>
pub fn[
  T0 : IsNetworkRequest,
  T1 : IsConnectivityManager_NetworkCallback,
  T2 : @AndroidOs.IsHandler,
] ConnectivityManager::request_network_handler(
  self : ConnectivityManager,
  request : T0,
  network_callback : T1,
  handler : T2,
) -> Unit {
  let args = m_connectivity_manager__request_network_handler.borrow_args(3)
  let held0 = request.as_network_request().as_jobject()
  args.set_obj(0, held0)
  let held1 = network_callback
    .as_connectivity_manager_network_callback()
    .as_jobject()
  args.set_obj(1, held1)
  let held2 = handler.as_handler().as_jobject()
  args.set_obj(2, held2)
  m_connectivity_manager__request_network_handler.invoke_void(self.0, args)
  m_connectivity_manager__request_network_handler.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_connectivity_manager__request_network_handler_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/ConnectivityManager", b"requestNetwork", b"(Landroid/net/NetworkRequest;Landroid/net/ConnectivityManager$NetworkCallback;Landroid/os/Handler;I)V",
  false,
)

///|
/// Request a network to satisfy a set of `NetworkCapabilities`, limited by a timeout.
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityManager#requestNetwork(android.net.NetworkRequest,%20android.net.ConnectivityManager.NetworkCallback,%20android.os.Handler,%20int)>
pub fn[
  T0 : IsNetworkRequest,
  T1 : IsConnectivityManager_NetworkCallback,
  T2 : @AndroidOs.IsHandler,
] ConnectivityManager::request_network_handler_int(
  self : ConnectivityManager,
  request : T0,
  network_callback : T1,
  handler : T2,
  timeout_ms : Int32,
) -> Unit {
  let args = m_connectivity_manager__request_network_handler_int.borrow_args(4)
  let held0 = request.as_network_request().as_jobject()
  args.set_obj(0, held0)
  let held1 = network_callback
    .as_connectivity_manager_network_callback()
    .as_jobject()
  args.set_obj(1, held1)
  let held2 = handler.as_handler().as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, timeout_ms)
  m_connectivity_manager__request_network_handler_int.invoke_void(self.0, args)
  m_connectivity_manager__request_network_handler_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_connectivity_manager__request_network_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/ConnectivityManager", b"requestNetwork", b"(Landroid/net/NetworkRequest;Landroid/net/ConnectivityManager$NetworkCallback;I)V",
  false,
)

///|
/// Request a network to satisfy a set of `NetworkCapabilities`, limited by a timeout.
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityManager#requestNetwork(android.net.NetworkRequest,%20android.net.ConnectivityManager.NetworkCallback,%20int)>
pub fn[T0 : IsNetworkRequest, T1 : IsConnectivityManager_NetworkCallback] ConnectivityManager::request_network_int(
  self : ConnectivityManager,
  request : T0,
  network_callback : T1,
  timeout_ms : Int32,
) -> Unit {
  let args = m_connectivity_manager__request_network_int.borrow_args(3)
  let held0 = request.as_network_request().as_jobject()
  args.set_obj(0, held0)
  let held1 = network_callback
    .as_connectivity_manager_network_callback()
    .as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, timeout_ms)
  m_connectivity_manager__request_network_int.invoke_void(self.0, args)
  m_connectivity_manager__request_network_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_connectivity_manager__request_network_pending_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/ConnectivityManager", b"requestNetwork", b"(Landroid/net/NetworkRequest;Landroid/app/PendingIntent;)V",
  false,
)

///|
/// Request a network to satisfy a set of `NetworkCapabilities`.
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityManager#requestNetwork(android.net.NetworkRequest,%20android.app.PendingIntent)>
pub fn[T : IsNetworkRequest] ConnectivityManager::request_network_pending_intent(
  self : ConnectivityManager,
  request : T,
  operation : @JniRuntime.JObject,
) -> Unit {
  m_connectivity_manager__request_network_pending_intent.invoke_void_obj_obj(
    self.0,
    request.as_network_request().as_jobject(),
    operation.as_jobject(),
  )
}

///|
let m_connectivity_manager__restrict_background_status : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/ConnectivityManager", b"getRestrictBackgroundStatus", b"()I", false,
)

///|
/// Determines if the calling application is subject to metered network restrictions while running on background.
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityManager#getRestrictBackgroundStatus()>
pub fn ConnectivityManager::restrict_background_status(
  self : ConnectivityManager,
) -> Int32 {
  let value = m_connectivity_manager__restrict_background_status.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_connectivity_manager__set_network_preference : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/ConnectivityManager", b"setNetworkPreference", b"(I)V", false,
)

///|
/// Specifies the preferred network type.
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityManager#setNetworkPreference(int)>
pub fn ConnectivityManager::set_network_preference(
  self : ConnectivityManager,
  preference : Int32,
) -> Unit {
  m_connectivity_manager__set_network_preference.invoke_void_i32(
    self.0,
    preference,
  )
}

///|
let m_connectivity_manager__set_process_default_network : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/ConnectivityManager", b"setProcessDefaultNetwork", b"(Landroid/net/Network;)Z",
  true,
)

///|
/// Binds the current process to `network`.
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityManager#setProcessDefaultNetwork(android.net.Network)>
pub fn[T : IsNetwork] ConnectivityManager::set_process_default_network(
  network : T?,
) -> Bool {
  let held0 = match network {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_network().as_jobject()
  }
  let value = m_connectivity_manager__set_process_default_network.invoke_static_bool_obj(
    held0,
  )
  value
}

///|
let m_connectivity_manager__unregister_network_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/ConnectivityManager", b"unregisterNetworkCallback", b"(Landroid/net/ConnectivityManager$NetworkCallback;)V",
  false,
)

///|
/// Unregisters a `NetworkCallback` and possibly releases networks originating from `#requestNetwork(NetworkRequest, NetworkCallback)` and `#registerNetworkCallback(NetworkRequest, NetworkCallback)`
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityManager#unregisterNetworkCallback(android.net.ConnectivityManager.NetworkCallback)>
pub fn[T : IsConnectivityManager_NetworkCallback] ConnectivityManager::unregister_network_callback(
  self : ConnectivityManager,
  network_callback : T,
) -> Unit {
  m_connectivity_manager__unregister_network_callback.invoke_void_obj(
    self.0,
    network_callback.as_connectivity_manager_network_callback().as_jobject(),
  )
}

///|
let m_connectivity_manager__unregister_network_callback_pending_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/ConnectivityManager", b"unregisterNetworkCallback", b"(Landroid/app/PendingIntent;)V",
  false,
)

///|
/// Unregisters a callback previously registered via `#registerNetworkCallback(NetworkRequest, android.app.PendingIntent)`.
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityManager#unregisterNetworkCallback(android.app.PendingIntent)>
pub fn ConnectivityManager::unregister_network_callback_pending_intent(
  self : ConnectivityManager,
  operation : @JniRuntime.JObject,
) -> Unit {
  m_connectivity_manager__unregister_network_callback_pending_intent.invoke_void_obj(
    self.0,
    operation.as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ConnectivityManager::cast(
  obj : T,
) -> ConnectivityManager? {
  @JniRuntime.cast(obj.as_jobject())
}
