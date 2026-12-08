///|
/// VpnService is a base class for applications to extend and build their own VPN solutions.
/// Docs: <https://developer.android.com/reference/android/net/VpnService>
/// java: android.net.VpnService
pub struct VpnService(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for VpnService with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for VpnService with fn from_jobject(obj) {
  VpnService(obj)
}

///|
pub impl @JniRuntime.JavaObject for VpnService with fn static_class_name() {
  Some(b"android/net/VpnService")
}

///|
pub impl Eq for VpnService with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for VpnService with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for VpnService with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend VpnService with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend VpnService with Eq::{equal, not_equal}

///|
pub extend VpnService with Hash::{hash_combine, hash}

///|
pub extend VpnService with Show::{output, to_string}

///|
pub impl @debug.Debug for VpnService with fn to_repr(self) {
  @debug.Repr::opaque_("VpnService", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend VpnService with @debug.Debug::{to_repr}

///|
pub(open) trait IsVpnService {
  fn as_vpn_service(Self) -> VpnService
}

///|
pub impl IsVpnService for VpnService with fn as_vpn_service(self) {
  self
}

///|
pub extend VpnService with IsVpnService::{as_vpn_service}

///|
pub fn VpnService::as_service(self : VpnService) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn VpnService::as_component_callbacks(
  self : VpnService,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn VpnService::as_component_callbacks2(
  self : VpnService,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn VpnService::as_context(self : VpnService) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn VpnService::as_context_wrapper(self : VpnService) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl @JavaLang.IsObject for VpnService with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend VpnService with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/net/VpnService#SERVICE_INTERFACE>
pub const VpnService_SERVICE_INTERFACE : String = "android.net.VpnService"

///|
/// Docs: <https://developer.android.com/reference/android/net/VpnService#SERVICE_META_DATA_SUPPORTS_ALWAYS_ON>
pub const VpnService_SERVICE_META_DATA_SUPPORTS_ALWAYS_ON : String = "android.net.VpnService.SUPPORTS_ALWAYS_ON"

///|
let m_vpn_service__is_always_on : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/VpnService", b"isAlwaysOn", b"()Z", false,
)

///|
/// Returns whether the service is running in always-on VPN mode.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/VpnService#isAlwaysOn()>
pub fn VpnService::is_always_on(
  self : VpnService,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_vpn_service__is_always_on.invoke_bool_0(self.0)
  value
}

///|
pub fn VpnService::is_always_on_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_vpn_service__is_lockdown_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/VpnService", b"isLockdownEnabled", b"()Z", false,
)

///|
/// Returns whether the service is running in always-on VPN lockdown mode.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/VpnService#isLockdownEnabled()>
pub fn VpnService::is_lockdown_enabled(
  self : VpnService,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_vpn_service__is_lockdown_enabled.invoke_bool_0(self.0)
  value
}

///|
pub fn VpnService::is_lockdown_enabled_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_vpn_service__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/VpnService", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/VpnService#VpnService()>
pub fn VpnService::new() -> VpnService {
  let made = m_vpn_service__new.invoke_new_0()
  match made {
    Some(obj) => VpnService::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      VpnService::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_vpn_service__on_bind : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/VpnService", b"onBind", b"(Landroid/content/Intent;)Landroid/os/IBinder;",
  false,
)

///|
/// Return the communication interface to the service.
/// Docs: <https://developer.android.com/reference/android/net/VpnService#onBind(android.content.Intent)>
pub fn VpnService::on_bind(
  self : VpnService,
  intent : @JniRuntime.JObject,
) -> @AndroidOs.IBinder? {
  let value = m_vpn_service__on_bind.invoke_obj_obj(self.0, intent.as_jobject())
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.IBinder::from_jobject(obj))
  }
}

///|
let m_vpn_service__on_revoke : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/VpnService", b"onRevoke", b"()V", false,
)

///|
/// Invoked when the application is revoked.
/// Docs: <https://developer.android.com/reference/android/net/VpnService#onRevoke()>
pub fn VpnService::on_revoke(self : VpnService) -> Unit {
  m_vpn_service__on_revoke.invoke_void_0(self.0)
}

///|
let m_vpn_service__prepare : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/VpnService", b"prepare", b"(Landroid/content/Context;)Landroid/content/Intent;",
  true,
)

///|
/// Prepare to establish a VPN connection.
/// Docs: <https://developer.android.com/reference/android/net/VpnService#prepare(android.content.Context)>
pub fn VpnService::prepare(
  context : @JniRuntime.JObject,
) -> @JniRuntime.JObject? {
  let value = m_vpn_service__prepare.invoke_static_obj_obj(context.as_jobject())
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
let m_vpn_service__protect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/VpnService", b"protect", b"(Ljava/net/DatagramSocket;)Z", false,
)

///|
/// Convenience method to protect a `DatagramSocket` from VPN connections.
/// Docs: <https://developer.android.com/reference/android/net/VpnService#protect(java.net.DatagramSocket)>
pub fn[T : @JavaNet.IsDatagramSocket] VpnService::protect(
  self : VpnService,
  socket : T,
) -> Bool {
  let value = m_vpn_service__protect.invoke_bool_obj(
    self.0,
    socket.as_datagram_socket().as_jobject(),
  )
  value
}

///|
let m_vpn_service__protect_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/VpnService", b"protect", b"(I)Z", false,
)

///|
/// Protect a socket from VPN connections.
/// Docs: <https://developer.android.com/reference/android/net/VpnService#protect(int)>
pub fn VpnService::protect_int(self : VpnService, socket : Int32) -> Bool {
  let value = m_vpn_service__protect_int.invoke_bool_i32(self.0, socket)
  value
}

///|
let m_vpn_service__protect_socket : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/VpnService", b"protect", b"(Ljava/net/Socket;)Z", false,
)

///|
/// Convenience method to protect a `Socket` from VPN connections.
/// Docs: <https://developer.android.com/reference/android/net/VpnService#protect(java.net.Socket)>
pub fn[T : @JavaNet.IsSocket] VpnService::protect_socket(
  self : VpnService,
  socket : T,
) -> Bool {
  let value = m_vpn_service__protect_socket.invoke_bool_obj(
    self.0,
    socket.as_socket().as_jobject(),
  )
  value
}

///|
let m_vpn_service__set_underlying_networks : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/VpnService", b"setUnderlyingNetworks", b"([Landroid/net/Network;)Z",
  false,
)

///|
/// Sets the underlying networks used by the VPN for its upstream connections.
/// Docs: <https://developer.android.com/reference/android/net/VpnService#setUnderlyingNetworks(android.net.Network[])>
pub fn VpnService::set_underlying_networks(
  self : VpnService,
  networks : @JniRuntime.JObjectArray[Network],
) -> Bool {
  let value = m_vpn_service__set_underlying_networks.invoke_bool_obj(
    self.0,
    networks.as_jobject(),
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] VpnService::cast(obj : T) -> VpnService? {
  @JniRuntime.cast(obj.as_jobject())
}
