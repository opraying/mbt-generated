///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothServerSocket>
/// java: android.bluetooth.BluetoothServerSocket
pub struct BluetoothServerSocket(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BluetoothServerSocket with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BluetoothServerSocket with fn from_jobject(
  obj,
) {
  BluetoothServerSocket(obj)
}

///|
pub impl @JniRuntime.JavaObject for BluetoothServerSocket with fn static_class_name() {
  Some(b"android/bluetooth/BluetoothServerSocket")
}

///|
pub impl Eq for BluetoothServerSocket with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BluetoothServerSocket with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BluetoothServerSocket with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BluetoothServerSocket with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BluetoothServerSocket with Eq::{equal, not_equal}

///|
pub extend BluetoothServerSocket with Hash::{hash_combine, hash}

///|
pub extend BluetoothServerSocket with Show::{output, to_string}

///|
pub impl @debug.Debug for BluetoothServerSocket with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BluetoothServerSocket",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BluetoothServerSocket with @debug.Debug::{to_repr}

///|
pub(open) trait IsBluetoothServerSocket {
  fn as_bluetooth_server_socket(Self) -> BluetoothServerSocket
}

///|
pub impl IsBluetoothServerSocket for BluetoothServerSocket with fn as_bluetooth_server_socket(
  self,
) {
  self
}

///|
pub extend BluetoothServerSocket with IsBluetoothServerSocket::{
  as_bluetooth_server_socket,
}

///|
pub impl @JavaIo.IsCloseable for BluetoothServerSocket with fn as_closeable(
  self,
) {
  @JavaIo.Closeable::from_jobject(self.0)
}

///|
pub extend BluetoothServerSocket with @JavaIo.IsCloseable::{as_closeable}

///|
pub impl @JavaLang.IsAutoCloseable for BluetoothServerSocket with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend BluetoothServerSocket with @JavaLang.IsAutoCloseable::{
  as_auto_closeable,
}

///|
pub impl @JavaLang.IsObject for BluetoothServerSocket with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BluetoothServerSocket with @JavaLang.IsObject::{as_object}

///|
let m_bluetooth_server_socket__accept : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothServerSocket", b"accept", b"()Landroid/bluetooth/BluetoothSocket;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothServerSocket#accept()>
pub fn BluetoothServerSocket::accept(
  self : BluetoothServerSocket,
) -> BluetoothSocket? raise @JniRuntime.JniError {
  let value = m_bluetooth_server_socket__accept.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(BluetoothSocket::from_jobject(obj))
  }
}

///|
let m_bluetooth_server_socket__accept_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothServerSocket", b"accept", b"(I)Landroid/bluetooth/BluetoothSocket;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothServerSocket#accept(int)>
pub fn BluetoothServerSocket::accept_int(
  self : BluetoothServerSocket,
  timeout : Int32,
) -> BluetoothSocket? raise @JniRuntime.JniError {
  let value = m_bluetooth_server_socket__accept_int.invoke_obj_i32(
    self.0,
    timeout,
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(BluetoothSocket::from_jobject(obj))
  }
}

///|
let m_bluetooth_server_socket__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothServerSocket", b"close", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothServerSocket#close()>
pub fn BluetoothServerSocket::close(
  self : BluetoothServerSocket,
) -> Unit raise @JniRuntime.JniError {
  m_bluetooth_server_socket__close.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_bluetooth_server_socket__psm : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothServerSocket", b"getPsm", b"()I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothServerSocket#getPsm()>
pub fn BluetoothServerSocket::psm(
  self : BluetoothServerSocket,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_bluetooth_server_socket__psm.invoke_i32_0(self.0)
  value
}

///|
pub fn BluetoothServerSocket::psm_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_bluetooth_server_socket__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothServerSocket", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothServerSocket#toString()>
pub fn BluetoothServerSocket::to_string_(
  self : BluetoothServerSocket,
) -> String? {
  let value = m_bluetooth_server_socket__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] BluetoothServerSocket::cast(
  obj : T,
) -> BluetoothServerSocket? {
  @JniRuntime.cast(obj.as_jobject())
}
