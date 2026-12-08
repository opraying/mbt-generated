///|
/// Callback for use with `ConnectivityManager#addDefaultNetworkActiveListener` to find out when the system default network has gone in to a high power state.
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityManager.OnNetworkActiveListener>
/// java: android.net.ConnectivityManager$OnNetworkActiveListener
pub struct ConnectivityManager_OnNetworkActiveListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ConnectivityManager_OnNetworkActiveListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ConnectivityManager_OnNetworkActiveListener with fn from_jobject(
  obj,
) {
  ConnectivityManager_OnNetworkActiveListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for ConnectivityManager_OnNetworkActiveListener with fn static_class_name() {
  Some(b"android/net/ConnectivityManager$OnNetworkActiveListener")
}

///|
pub impl Eq for ConnectivityManager_OnNetworkActiveListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ConnectivityManager_OnNetworkActiveListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ConnectivityManager_OnNetworkActiveListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ConnectivityManager_OnNetworkActiveListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ConnectivityManager_OnNetworkActiveListener with Eq::{
  equal,
  not_equal,
}

///|
pub extend ConnectivityManager_OnNetworkActiveListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ConnectivityManager_OnNetworkActiveListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ConnectivityManager_OnNetworkActiveListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ConnectivityManager_OnNetworkActiveListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ConnectivityManager_OnNetworkActiveListener with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsConnectivityManager_OnNetworkActiveListener {
  fn as_connectivity_manager_on_network_active_listener(Self) -> ConnectivityManager_OnNetworkActiveListener
}

///|
pub impl IsConnectivityManager_OnNetworkActiveListener for ConnectivityManager_OnNetworkActiveListener with fn as_connectivity_manager_on_network_active_listener(
  self,
) {
  self
}

///|
pub extend ConnectivityManager_OnNetworkActiveListener with IsConnectivityManager_OnNetworkActiveListener::{
  as_connectivity_manager_on_network_active_listener,
}

///|
pub impl @JavaLang.IsObject for ConnectivityManager_OnNetworkActiveListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ConnectivityManager_OnNetworkActiveListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_connectivity_manager_on_network_active_listener__on_network_active : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/ConnectivityManager$OnNetworkActiveListener", b"onNetworkActive",
  b"()V", false,
)

///|
/// Called on the main thread of the process to report that the current data network has become active, and it is now a good time to perform any pending network operations.
/// Docs: <https://developer.android.com/reference/android/net/ConnectivityManager.OnNetworkActiveListener#onNetworkActive()>
pub fn ConnectivityManager_OnNetworkActiveListener::on_network_active(
  self : ConnectivityManager_OnNetworkActiveListener,
) -> Unit {
  m_connectivity_manager_on_network_active_listener__on_network_active.invoke_void_0(
    self.0,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ConnectivityManager_OnNetworkActiveListener::cast(
  obj : T,
) -> ConnectivityManager_OnNetworkActiveListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.net.ConnectivityManager$OnNetworkActiveListener.onNetworkActive`.
pub fn ConnectivityManager_OnNetworkActiveListener::implement(
  on_network_active : () -> Unit raise?,
) -> ConnectivityManager_OnNetworkActiveListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/net/ConnectivityManager$OnNetworkActiveListener"],
    (__sig, _args) => {
      if __sig == "onNetworkActive()V" {
        on_network_active()
        None
      } else {
        None
      }
    },
  )
  ConnectivityManager_OnNetworkActiveListener::from_jobject(__proxy)
}
