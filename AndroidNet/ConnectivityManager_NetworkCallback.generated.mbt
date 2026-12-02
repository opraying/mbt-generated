/// Base class for `NetworkRequest` callbacks.
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityManager.NetworkCallback>
/// java: android.net.ConnectivityManager$NetworkCallback
pub struct ConnectivityManager_NetworkCallback(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for ConnectivityManager_NetworkCallback with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for ConnectivityManager_NetworkCallback with from_jobject(obj) {
  ConnectivityManager_NetworkCallback(obj)
}

pub impl @JniRuntime.JavaObject for ConnectivityManager_NetworkCallback with static_class_name() {
  Some(b"android/net/ConnectivityManager$NetworkCallback")
}

pub impl Eq for ConnectivityManager_NetworkCallback with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for ConnectivityManager_NetworkCallback with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for ConnectivityManager_NetworkCallback with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend ConnectivityManager_NetworkCallback with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend ConnectivityManager_NetworkCallback with Eq::{equal, not_equal}

pub extend ConnectivityManager_NetworkCallback with Hash::{hash_combine, hash}

pub extend ConnectivityManager_NetworkCallback with Show::{output, to_string}

pub impl @debug.Debug for ConnectivityManager_NetworkCallback with to_repr(self) {
  @debug.Repr::opaque_("ConnectivityManager_NetworkCallback", @debug.Repr::literal(self.0.to_string()))
}

pub extend ConnectivityManager_NetworkCallback with @debug.Debug::{to_repr}

pub(open) trait IsConnectivityManager_NetworkCallback {
  as_connectivity_manager_network_callback(Self) -> ConnectivityManager_NetworkCallback
}

pub impl IsConnectivityManager_NetworkCallback for ConnectivityManager_NetworkCallback with as_connectivity_manager_network_callback(self) {
  self
}

pub extend ConnectivityManager_NetworkCallback with IsConnectivityManager_NetworkCallback::{as_connectivity_manager_network_callback}

pub impl @JavaLang.IsObject for ConnectivityManager_NetworkCallback with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend ConnectivityManager_NetworkCallback with @JavaLang.IsObject::{as_object}

/// Docs: <https://developer.android.com/reference/android/net/ConnectivityManager.NetworkCallback#FLAG_INCLUDE_LOCATION_INFO>
pub const ConnectivityManager_NetworkCallback_FLAG_INCLUDE_LOCATION_INFO : Int = 1

let m_connectivity_manager_network_callback__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/net/ConnectivityManager$NetworkCallback", b"<init>", b"()V", false)
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityManager.NetworkCallback#NetworkCallback()>
pub fn ConnectivityManager_NetworkCallback::new() -> ConnectivityManager_NetworkCallback {
  let made = m_connectivity_manager_network_callback__new.invoke_new_0()
  match made {
    Some(obj) => ConnectivityManager_NetworkCallback::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ConnectivityManager_NetworkCallback::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_connectivity_manager_network_callback__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/net/ConnectivityManager$NetworkCallback", b"<init>", b"(I)V", false)
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityManager.NetworkCallback#NetworkCallback(int)>
pub fn ConnectivityManager_NetworkCallback::new_int(flags : Int) -> ConnectivityManager_NetworkCallback raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let made = m_connectivity_manager_network_callback__new_int.invoke_new_i32(flags)
  match made {
    Some(obj) => ConnectivityManager_NetworkCallback::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ConnectivityManager_NetworkCallback::from_jobject(@JniRuntime.null_object())
    }
  }
}
pub fn ConnectivityManager_NetworkCallback::new_int_available() -> Bool {
  @JniRuntime.api_available(31)
}

let m_connectivity_manager_network_callback__on_available : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/net/ConnectivityManager$NetworkCallback", b"onAvailable", b"(Landroid/net/Network;)V", false)
/// Called when the framework connects and has declared a new network ready for use.
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityManager.NetworkCallback#onAvailable(android.net.Network)>
pub fn[T : IsNetwork] ConnectivityManager_NetworkCallback::on_available(self : ConnectivityManager_NetworkCallback, network : T) -> Unit {
  m_connectivity_manager_network_callback__on_available.invoke_void_obj(self.0, network.as_network().as_jobject())
}

let m_connectivity_manager_network_callback__on_blocked_status_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/net/ConnectivityManager$NetworkCallback", b"onBlockedStatusChanged", b"(Landroid/net/Network;Z)V", false)
/// Called when access to the specified network is blocked or unblocked.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityManager.NetworkCallback#onBlockedStatusChanged(android.net.Network,%20boolean)>
pub fn[T : IsNetwork] ConnectivityManager_NetworkCallback::on_blocked_status_changed(self : ConnectivityManager_NetworkCallback, network : T, blocked : Bool) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_connectivity_manager_network_callback__on_blocked_status_changed.borrow_args(2)
  let held0 = network.as_network().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, blocked)
  m_connectivity_manager_network_callback__on_blocked_status_changed.invoke_void(self.0, args)
  m_connectivity_manager_network_callback__on_blocked_status_changed.release_args()
  @JniRuntime.keepalive(held0)
}
pub fn ConnectivityManager_NetworkCallback::on_blocked_status_changed_available() -> Bool {
  @JniRuntime.api_available(29)
}

let m_connectivity_manager_network_callback__on_capabilities_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/net/ConnectivityManager$NetworkCallback", b"onCapabilitiesChanged", b"(Landroid/net/Network;Landroid/net/NetworkCapabilities;)V", false)
/// Called when the network corresponding to this request changes capabilities but still satisfies the requested criteria.
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityManager.NetworkCallback#onCapabilitiesChanged(android.net.Network,%20android.net.NetworkCapabilities)>
pub fn[T0 : IsNetwork, T1 : IsNetworkCapabilities] ConnectivityManager_NetworkCallback::on_capabilities_changed(self : ConnectivityManager_NetworkCallback, network : T0, network_capabilities : T1) -> Unit {
  let args = m_connectivity_manager_network_callback__on_capabilities_changed.borrow_args(2)
  let held0 = network.as_network().as_jobject()
  args.set_obj(0, held0)
  let held1 = network_capabilities.as_network_capabilities().as_jobject()
  args.set_obj(1, held1)
  m_connectivity_manager_network_callback__on_capabilities_changed.invoke_void(self.0, args)
  m_connectivity_manager_network_callback__on_capabilities_changed.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

let m_connectivity_manager_network_callback__on_link_properties_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/net/ConnectivityManager$NetworkCallback", b"onLinkPropertiesChanged", b"(Landroid/net/Network;Landroid/net/LinkProperties;)V", false)
/// Called when the network corresponding to this request changes `LinkProperties`.
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityManager.NetworkCallback#onLinkPropertiesChanged(android.net.Network,%20android.net.LinkProperties)>
pub fn[T0 : IsNetwork, T1 : IsLinkProperties] ConnectivityManager_NetworkCallback::on_link_properties_changed(self : ConnectivityManager_NetworkCallback, network : T0, link_properties : T1) -> Unit {
  let args = m_connectivity_manager_network_callback__on_link_properties_changed.borrow_args(2)
  let held0 = network.as_network().as_jobject()
  args.set_obj(0, held0)
  let held1 = link_properties.as_link_properties().as_jobject()
  args.set_obj(1, held1)
  m_connectivity_manager_network_callback__on_link_properties_changed.invoke_void(self.0, args)
  m_connectivity_manager_network_callback__on_link_properties_changed.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

let m_connectivity_manager_network_callback__on_losing : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/net/ConnectivityManager$NetworkCallback", b"onLosing", b"(Landroid/net/Network;I)V", false)
/// Called when the network is about to be lost, typically because there are no outstanding requests left for it.
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityManager.NetworkCallback#onLosing(android.net.Network,%20int)>
pub fn[T : IsNetwork] ConnectivityManager_NetworkCallback::on_losing(self : ConnectivityManager_NetworkCallback, network : T, max_ms_to_live : Int) -> Unit {
  let args = m_connectivity_manager_network_callback__on_losing.borrow_args(2)
  let held0 = network.as_network().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, max_ms_to_live)
  m_connectivity_manager_network_callback__on_losing.invoke_void(self.0, args)
  m_connectivity_manager_network_callback__on_losing.release_args()
  @JniRuntime.keepalive(held0)
}

let m_connectivity_manager_network_callback__on_lost : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/net/ConnectivityManager$NetworkCallback", b"onLost", b"(Landroid/net/Network;)V", false)
/// Called when a network disconnects or otherwise no longer satisfies this request or callback.
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityManager.NetworkCallback#onLost(android.net.Network)>
pub fn[T : IsNetwork] ConnectivityManager_NetworkCallback::on_lost(self : ConnectivityManager_NetworkCallback, network : T) -> Unit {
  m_connectivity_manager_network_callback__on_lost.invoke_void_obj(self.0, network.as_network().as_jobject())
}

let m_connectivity_manager_network_callback__on_unavailable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/net/ConnectivityManager$NetworkCallback", b"onUnavailable", b"()V", false)
/// Called if no network is found within the timeout time specified in `#requestNetwork(NetworkRequest, NetworkCallback, int)` call or if the requested network request cannot be fulfilled
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityManager.NetworkCallback#onUnavailable()>
pub fn ConnectivityManager_NetworkCallback::on_unavailable(self : ConnectivityManager_NetworkCallback) -> Unit {
  m_connectivity_manager_network_callback__on_unavailable.invoke_void_0(self.0)
}

pub fn[T : @JniRuntime.JavaObject] ConnectivityManager_NetworkCallback::cast(obj : T) -> ConnectivityManager_NetworkCallback? {
  @JniRuntime.cast(obj.as_jobject())
}

