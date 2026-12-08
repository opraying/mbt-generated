///|
/// Allows applications to request that the system periodically send specific packets on their behalf, using hardware offload to save battery power.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/SocketKeepalive>
/// java: android.net.SocketKeepalive
pub struct SocketKeepalive(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SocketKeepalive with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SocketKeepalive with fn from_jobject(obj) {
  SocketKeepalive(obj)
}

///|
pub impl @JniRuntime.JavaObject for SocketKeepalive with fn static_class_name() {
  Some(b"android/net/SocketKeepalive")
}

///|
pub impl Eq for SocketKeepalive with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SocketKeepalive with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SocketKeepalive with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SocketKeepalive with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SocketKeepalive with Eq::{equal, not_equal}

///|
pub extend SocketKeepalive with Hash::{hash_combine, hash}

///|
pub extend SocketKeepalive with Show::{output, to_string}

///|
pub impl @debug.Debug for SocketKeepalive with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SocketKeepalive",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SocketKeepalive with @debug.Debug::{to_repr}

///|
pub(open) trait IsSocketKeepalive {
  fn as_socket_keepalive(Self) -> SocketKeepalive
}

///|
pub impl IsSocketKeepalive for SocketKeepalive with fn as_socket_keepalive(self) {
  self
}

///|
pub extend SocketKeepalive with IsSocketKeepalive::{as_socket_keepalive}

///|
pub impl @JavaLang.IsAutoCloseable for SocketKeepalive with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend SocketKeepalive with @JavaLang.IsAutoCloseable::{as_auto_closeable}

///|
pub impl @JavaLang.IsObject for SocketKeepalive with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SocketKeepalive with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/net/SocketKeepalive#ERROR_HARDWARE_ERROR>
pub const SocketKeepalive_ERROR_HARDWARE_ERROR : Int32 = -31

///|
/// Docs: <https://developer.android.com/reference/android/net/SocketKeepalive#ERROR_INSUFFICIENT_RESOURCES>
pub const SocketKeepalive_ERROR_INSUFFICIENT_RESOURCES : Int32 = -32

///|
/// Docs: <https://developer.android.com/reference/android/net/SocketKeepalive#ERROR_INVALID_INTERVAL>
pub const SocketKeepalive_ERROR_INVALID_INTERVAL : Int32 = -24

///|
/// Docs: <https://developer.android.com/reference/android/net/SocketKeepalive#ERROR_INVALID_IP_ADDRESS>
pub const SocketKeepalive_ERROR_INVALID_IP_ADDRESS : Int32 = -21

///|
/// Docs: <https://developer.android.com/reference/android/net/SocketKeepalive#ERROR_INVALID_LENGTH>
pub const SocketKeepalive_ERROR_INVALID_LENGTH : Int32 = -23

///|
/// Docs: <https://developer.android.com/reference/android/net/SocketKeepalive#ERROR_INVALID_NETWORK>
pub const SocketKeepalive_ERROR_INVALID_NETWORK : Int32 = -20

///|
/// Docs: <https://developer.android.com/reference/android/net/SocketKeepalive#ERROR_INVALID_PORT>
pub const SocketKeepalive_ERROR_INVALID_PORT : Int32 = -22

///|
/// Docs: <https://developer.android.com/reference/android/net/SocketKeepalive#ERROR_INVALID_SOCKET>
pub const SocketKeepalive_ERROR_INVALID_SOCKET : Int32 = -25

///|
/// Docs: <https://developer.android.com/reference/android/net/SocketKeepalive#ERROR_SOCKET_NOT_IDLE>
pub const SocketKeepalive_ERROR_SOCKET_NOT_IDLE : Int32 = -26

///|
/// Docs: <https://developer.android.com/reference/android/net/SocketKeepalive#ERROR_UNSUPPORTED>
pub const SocketKeepalive_ERROR_UNSUPPORTED : Int32 = -30

///|
let m_socket_keepalive__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/SocketKeepalive", b"close", b"()V", false,
)

///|
/// Deactivate this `SocketKeepalive` and free allocated resources.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/SocketKeepalive#close()>
pub fn SocketKeepalive::close(
  self : SocketKeepalive,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_socket_keepalive__close.invoke_void_0(self.0)
}

///|
pub fn SocketKeepalive::close_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_socket_keepalive__start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/SocketKeepalive", b"start", b"(I)V", false,
)

///|
/// Request that keepalive be started with the given `intervalSec`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/SocketKeepalive#start(int)>
pub fn SocketKeepalive::start(
  self : SocketKeepalive,
  interval_sec : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_socket_keepalive__start.invoke_void_i32(self.0, interval_sec)
}

///|
pub fn SocketKeepalive::start_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_socket_keepalive__stop : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/SocketKeepalive", b"stop", b"()V", false,
)

///|
/// Requests that keepalive be stopped.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/SocketKeepalive#stop()>
pub fn SocketKeepalive::stop(
  self : SocketKeepalive,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_socket_keepalive__stop.invoke_void_0(self.0)
}

///|
pub fn SocketKeepalive::stop_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] SocketKeepalive::cast(
  obj : T,
) -> SocketKeepalive? {
  @JniRuntime.cast(obj.as_jobject())
}
