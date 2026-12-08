///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothSocket>
/// java: android.bluetooth.BluetoothSocket
pub struct BluetoothSocket(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BluetoothSocket with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BluetoothSocket with fn from_jobject(obj) {
  BluetoothSocket(obj)
}

///|
pub impl @JniRuntime.JavaObject for BluetoothSocket with fn static_class_name() {
  Some(b"android/bluetooth/BluetoothSocket")
}

///|
pub impl Eq for BluetoothSocket with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BluetoothSocket with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BluetoothSocket with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BluetoothSocket with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BluetoothSocket with Eq::{equal, not_equal}

///|
pub extend BluetoothSocket with Hash::{hash_combine, hash}

///|
pub extend BluetoothSocket with Show::{output, to_string}

///|
pub impl @debug.Debug for BluetoothSocket with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BluetoothSocket",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BluetoothSocket with @debug.Debug::{to_repr}

///|
pub(open) trait IsBluetoothSocket {
  fn as_bluetooth_socket(Self) -> BluetoothSocket
}

///|
pub impl IsBluetoothSocket for BluetoothSocket with fn as_bluetooth_socket(self) {
  self
}

///|
pub extend BluetoothSocket with IsBluetoothSocket::{as_bluetooth_socket}

///|
pub impl @JavaIo.IsCloseable for BluetoothSocket with fn as_closeable(self) {
  @JavaIo.Closeable::from_jobject(self.0)
}

///|
pub extend BluetoothSocket with @JavaIo.IsCloseable::{as_closeable}

///|
pub impl @JavaLang.IsAutoCloseable for BluetoothSocket with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend BluetoothSocket with @JavaLang.IsAutoCloseable::{as_auto_closeable}

///|
pub impl @JavaLang.IsObject for BluetoothSocket with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BluetoothSocket with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothSocket#TYPE_L2CAP>
pub const BluetoothSocket_TYPE_L2CAP : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothSocket#TYPE_RFCOMM>
pub const BluetoothSocket_TYPE_RFCOMM : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothSocket#TYPE_SCO>
pub const BluetoothSocket_TYPE_SCO : Int32 = 2

///|
let m_bluetooth_socket__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothSocket", b"close", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothSocket#close()>
pub fn BluetoothSocket::close(
  self : BluetoothSocket,
) -> Unit raise @JniRuntime.JniError {
  m_bluetooth_socket__close.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_bluetooth_socket__connect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothSocket", b"connect", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothSocket#connect()>
pub fn BluetoothSocket::connect(
  self : BluetoothSocket,
) -> Unit raise @JniRuntime.JniError {
  m_bluetooth_socket__connect.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_bluetooth_socket__connection_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothSocket", b"getConnectionType", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothSocket#getConnectionType()>
pub fn BluetoothSocket::connection_type(self : BluetoothSocket) -> Int32 {
  let value = m_bluetooth_socket__connection_type.invoke_i32_0(self.0)
  value
}

///|
let m_bluetooth_socket__finalize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothSocket", b"finalize", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothSocket#finalize()>
pub fn BluetoothSocket::finalize(
  self : BluetoothSocket,
) -> Unit raise @JniRuntime.JniError {
  m_bluetooth_socket__finalize.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_bluetooth_socket__input_stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothSocket", b"getInputStream", b"()Ljava/io/InputStream;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothSocket#getInputStream()>
pub fn BluetoothSocket::input_stream(
  self : BluetoothSocket,
) -> @JavaIo.InputStream? raise @JniRuntime.JniError {
  let value = m_bluetooth_socket__input_stream.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaIo.InputStream::from_jobject(obj))
  }
}

///|
let m_bluetooth_socket__is_connected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothSocket", b"isConnected", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothSocket#isConnected()>
pub fn BluetoothSocket::is_connected(self : BluetoothSocket) -> Bool {
  let value = m_bluetooth_socket__is_connected.invoke_bool_0(self.0)
  value
}

///|
let m_bluetooth_socket__max_receive_packet_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothSocket", b"getMaxReceivePacketSize", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothSocket#getMaxReceivePacketSize()>
pub fn BluetoothSocket::max_receive_packet_size(
  self : BluetoothSocket,
) -> Int32 {
  let value = m_bluetooth_socket__max_receive_packet_size.invoke_i32_0(self.0)
  value
}

///|
let m_bluetooth_socket__max_transmit_packet_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothSocket", b"getMaxTransmitPacketSize", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothSocket#getMaxTransmitPacketSize()>
pub fn BluetoothSocket::max_transmit_packet_size(
  self : BluetoothSocket,
) -> Int32 {
  let value = m_bluetooth_socket__max_transmit_packet_size.invoke_i32_0(self.0)
  value
}

///|
let m_bluetooth_socket__output_stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothSocket", b"getOutputStream", b"()Ljava/io/OutputStream;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothSocket#getOutputStream()>
pub fn BluetoothSocket::output_stream(
  self : BluetoothSocket,
) -> @JavaIo.OutputStream? raise @JniRuntime.JniError {
  let value = m_bluetooth_socket__output_stream.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaIo.OutputStream::from_jobject(obj))
  }
}

///|
let m_bluetooth_socket__remote_device : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothSocket", b"getRemoteDevice", b"()Landroid/bluetooth/BluetoothDevice;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothSocket#getRemoteDevice()>
pub fn BluetoothSocket::remote_device(
  self : BluetoothSocket,
) -> BluetoothDevice? {
  let value = m_bluetooth_socket__remote_device.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(BluetoothDevice::from_jobject(obj))
  }
}

///|
let m_bluetooth_socket__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/bluetooth/BluetoothSocket", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothSocket#toString()>
pub fn BluetoothSocket::to_string_(self : BluetoothSocket) -> String? {
  let value = m_bluetooth_socket__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] BluetoothSocket::cast(
  obj : T,
) -> BluetoothSocket? {
  @JniRuntime.cast(obj.as_jobject())
}
