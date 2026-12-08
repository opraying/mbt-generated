///|
/// The callback which app can use to learn the status changes of `SocketKeepalive`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/SocketKeepalive.Callback>
/// java: android.net.SocketKeepalive$Callback
pub struct SocketKeepalive_Callback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SocketKeepalive_Callback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SocketKeepalive_Callback with fn from_jobject(
  obj,
) {
  SocketKeepalive_Callback(obj)
}

///|
pub impl @JniRuntime.JavaObject for SocketKeepalive_Callback with fn static_class_name() {
  Some(b"android/net/SocketKeepalive$Callback")
}

///|
pub impl Eq for SocketKeepalive_Callback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SocketKeepalive_Callback with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SocketKeepalive_Callback with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SocketKeepalive_Callback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SocketKeepalive_Callback with Eq::{equal, not_equal}

///|
pub extend SocketKeepalive_Callback with Hash::{hash_combine, hash}

///|
pub extend SocketKeepalive_Callback with Show::{output, to_string}

///|
pub impl @debug.Debug for SocketKeepalive_Callback with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SocketKeepalive_Callback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SocketKeepalive_Callback with @debug.Debug::{to_repr}

///|
pub(open) trait IsSocketKeepalive_Callback {
  fn as_socket_keepalive_callback(Self) -> SocketKeepalive_Callback
}

///|
pub impl IsSocketKeepalive_Callback for SocketKeepalive_Callback with fn as_socket_keepalive_callback(
  self,
) {
  self
}

///|
pub extend SocketKeepalive_Callback with IsSocketKeepalive_Callback::{
  as_socket_keepalive_callback,
}

///|
pub impl @JavaLang.IsObject for SocketKeepalive_Callback with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SocketKeepalive_Callback with @JavaLang.IsObject::{as_object}

///|
let m_socket_keepalive_callback__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/SocketKeepalive$Callback", b"<init>", b"()V", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/SocketKeepalive.Callback#Callback()>
pub fn SocketKeepalive_Callback::new() -> SocketKeepalive_Callback raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let made = m_socket_keepalive_callback__new.invoke_new_0()
  match made {
    Some(obj) => SocketKeepalive_Callback::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SocketKeepalive_Callback::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn SocketKeepalive_Callback::new_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_socket_keepalive_callback__on_data_received : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/SocketKeepalive$Callback", b"onDataReceived", b"()V", false,
)

///|
/// The keepalive on a TCP socket was stopped because the socket received data.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/SocketKeepalive.Callback#onDataReceived()>
pub fn SocketKeepalive_Callback::on_data_received(
  self : SocketKeepalive_Callback,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_socket_keepalive_callback__on_data_received.invoke_void_0(self.0)
}

///|
pub fn SocketKeepalive_Callback::on_data_received_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_socket_keepalive_callback__on_error : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/SocketKeepalive$Callback", b"onError", b"(I)V", false,
)

///|
/// An error occurred.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/SocketKeepalive.Callback#onError(int)>
pub fn SocketKeepalive_Callback::on_error(
  self : SocketKeepalive_Callback,
  error : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_socket_keepalive_callback__on_error.invoke_void_i32(self.0, error)
}

///|
pub fn SocketKeepalive_Callback::on_error_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_socket_keepalive_callback__on_started : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/SocketKeepalive$Callback", b"onStarted", b"()V", false,
)

///|
/// The requested keepalive was successfully started.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/SocketKeepalive.Callback#onStarted()>
pub fn SocketKeepalive_Callback::on_started(
  self : SocketKeepalive_Callback,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_socket_keepalive_callback__on_started.invoke_void_0(self.0)
}

///|
pub fn SocketKeepalive_Callback::on_started_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_socket_keepalive_callback__on_stopped : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/SocketKeepalive$Callback", b"onStopped", b"()V", false,
)

///|
/// The keepalive was successfully stopped.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/SocketKeepalive.Callback#onStopped()>
pub fn SocketKeepalive_Callback::on_stopped(
  self : SocketKeepalive_Callback,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_socket_keepalive_callback__on_stopped.invoke_void_0(self.0)
}

///|
pub fn SocketKeepalive_Callback::on_stopped_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] SocketKeepalive_Callback::cast(
  obj : T,
) -> SocketKeepalive_Callback? {
  @JniRuntime.cast(obj.as_jobject())
}
