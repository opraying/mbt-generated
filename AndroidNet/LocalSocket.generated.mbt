///|
/// Creates a (non-server) socket in the UNIX-domain namespace.
/// Docs: <https://developer.android.com/reference/android/net/LocalSocket>
/// java: android.net.LocalSocket
pub struct LocalSocket(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LocalSocket with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LocalSocket with fn from_jobject(obj) {
  LocalSocket(obj)
}

///|
pub impl @JniRuntime.JavaObject for LocalSocket with fn static_class_name() {
  Some(b"android/net/LocalSocket")
}

///|
pub impl Eq for LocalSocket with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LocalSocket with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LocalSocket with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LocalSocket with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LocalSocket with Eq::{equal, not_equal}

///|
pub extend LocalSocket with Hash::{hash_combine, hash}

///|
pub extend LocalSocket with Show::{output, to_string}

///|
pub impl @debug.Debug for LocalSocket with fn to_repr(self) {
  @debug.Repr::opaque_("LocalSocket", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend LocalSocket with @debug.Debug::{to_repr}

///|
pub(open) trait IsLocalSocket {
  fn as_local_socket(Self) -> LocalSocket
}

///|
pub impl IsLocalSocket for LocalSocket with fn as_local_socket(self) {
  self
}

///|
pub extend LocalSocket with IsLocalSocket::{as_local_socket}

///|
pub impl @JavaIo.IsCloseable for LocalSocket with fn as_closeable(self) {
  @JavaIo.Closeable::from_jobject(self.0)
}

///|
pub extend LocalSocket with @JavaIo.IsCloseable::{as_closeable}

///|
pub impl @JavaLang.IsAutoCloseable for LocalSocket with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend LocalSocket with @JavaLang.IsAutoCloseable::{as_auto_closeable}

///|
pub impl @JavaLang.IsObject for LocalSocket with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LocalSocket with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/net/LocalSocket#SOCKET_DGRAM>
pub const LocalSocket_SOCKET_DGRAM : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/net/LocalSocket#SOCKET_SEQPACKET>
pub const LocalSocket_SOCKET_SEQPACKET : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/net/LocalSocket#SOCKET_STREAM>
pub const LocalSocket_SOCKET_STREAM : Int32 = 2

///|
let m_local_socket__ancillary_file_descriptors : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/LocalSocket", b"getAncillaryFileDescriptors", b"()[Ljava/io/FileDescriptor;",
  false,
)

///|
/// Retrieves a set of file descriptors that a peer has sent through an ancillary message.
/// Docs: <https://developer.android.com/reference/android/net/LocalSocket#getAncillaryFileDescriptors()>
pub fn LocalSocket::ancillary_file_descriptors(
  self : LocalSocket,
) -> @JniRuntime.JObjectArray[@JavaIo.FileDescriptor]? raise @JniRuntime.JniError {
  let value = m_local_socket__ancillary_file_descriptors.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_local_socket__bind : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/LocalSocket", b"bind", b"(Landroid/net/LocalSocketAddress;)V", false,
)

///|
/// Binds this socket to an endpoint name.
/// Docs: <https://developer.android.com/reference/android/net/LocalSocket#bind(android.net.LocalSocketAddress)>
pub fn[T : IsLocalSocketAddress] LocalSocket::bind(
  self : LocalSocket,
  bindpoint : T,
) -> Unit raise @JniRuntime.JniError {
  m_local_socket__bind.invoke_void_obj(
    self.0,
    bindpoint.as_local_socket_address().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_local_socket__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/LocalSocket", b"close", b"()V", false,
)

///|
/// Closes the socket.
/// Docs: <https://developer.android.com/reference/android/net/LocalSocket#close()>
pub fn LocalSocket::close(
  self : LocalSocket,
) -> Unit raise @JniRuntime.JniError {
  m_local_socket__close.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_local_socket__connect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/LocalSocket", b"connect", b"(Landroid/net/LocalSocketAddress;)V",
  false,
)

///|
/// Connects this socket to an endpoint.
/// Docs: <https://developer.android.com/reference/android/net/LocalSocket#connect(android.net.LocalSocketAddress)>
pub fn[T : IsLocalSocketAddress] LocalSocket::connect(
  self : LocalSocket,
  endpoint : T,
) -> Unit raise @JniRuntime.JniError {
  m_local_socket__connect.invoke_void_obj(
    self.0,
    endpoint.as_local_socket_address().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_local_socket__connect_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/LocalSocket", b"connect", b"(Landroid/net/LocalSocketAddress;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/LocalSocket#connect(android.net.LocalSocketAddress,%20int)>
pub fn[T : IsLocalSocketAddress] LocalSocket::connect_int(
  self : LocalSocket,
  endpoint : T,
  timeout : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_local_socket__connect_int.invoke_void_obj_i32(
    self.0,
    endpoint.as_local_socket_address().as_jobject(),
    timeout,
  )
  @JniRuntime.check_jni()
}

///|
let m_local_socket__file_descriptor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/LocalSocket", b"getFileDescriptor", b"()Ljava/io/FileDescriptor;",
  false,
)

///|
/// Returns file descriptor or null if not yet open/already closed
/// Docs: <https://developer.android.com/reference/android/net/LocalSocket#getFileDescriptor()>
pub fn LocalSocket::file_descriptor(
  self : LocalSocket,
) -> @JavaIo.FileDescriptor? {
  let value = m_local_socket__file_descriptor.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaIo.FileDescriptor::from_jobject(obj))
  }
}

///|
let m_local_socket__input_stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/LocalSocket", b"getInputStream", b"()Ljava/io/InputStream;", false,
)

///|
/// Retrieves the input stream for this instance.
/// Docs: <https://developer.android.com/reference/android/net/LocalSocket#getInputStream()>
pub fn LocalSocket::input_stream(
  self : LocalSocket,
) -> @JavaIo.InputStream? raise @JniRuntime.JniError {
  let value = m_local_socket__input_stream.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaIo.InputStream::from_jobject(obj))
  }
}

///|
let m_local_socket__is_bound : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/LocalSocket", b"isBound", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/LocalSocket#isBound()>
pub fn LocalSocket::is_bound(self : LocalSocket) -> Bool {
  let value = m_local_socket__is_bound.invoke_bool_0(self.0)
  value
}

///|
let m_local_socket__is_closed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/LocalSocket", b"isClosed", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/LocalSocket#isClosed()>
pub fn LocalSocket::is_closed(self : LocalSocket) -> Bool {
  let value = m_local_socket__is_closed.invoke_bool_0(self.0)
  value
}

///|
let m_local_socket__is_connected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/LocalSocket", b"isConnected", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/LocalSocket#isConnected()>
pub fn LocalSocket::is_connected(self : LocalSocket) -> Bool {
  let value = m_local_socket__is_connected.invoke_bool_0(self.0)
  value
}

///|
let m_local_socket__is_input_shutdown : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/LocalSocket", b"isInputShutdown", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/LocalSocket#isInputShutdown()>
pub fn LocalSocket::is_input_shutdown(self : LocalSocket) -> Bool {
  let value = m_local_socket__is_input_shutdown.invoke_bool_0(self.0)
  value
}

///|
let m_local_socket__is_output_shutdown : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/LocalSocket", b"isOutputShutdown", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/LocalSocket#isOutputShutdown()>
pub fn LocalSocket::is_output_shutdown(self : LocalSocket) -> Bool {
  let value = m_local_socket__is_output_shutdown.invoke_bool_0(self.0)
  value
}

///|
let m_local_socket__local_socket_address : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/LocalSocket", b"getLocalSocketAddress", b"()Landroid/net/LocalSocketAddress;",
  false,
)

///|
/// Retrieves the name that this socket is bound to, if any.
/// Docs: <https://developer.android.com/reference/android/net/LocalSocket#getLocalSocketAddress()>
pub fn LocalSocket::local_socket_address(
  self : LocalSocket,
) -> LocalSocketAddress? {
  let value = m_local_socket__local_socket_address.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(LocalSocketAddress::from_jobject(obj))
  }
}

///|
let m_local_socket__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/LocalSocket", b"<init>", b"()V", false,
)

///|
/// Creates a AF_LOCAL/UNIX domain stream socket.
/// Docs: <https://developer.android.com/reference/android/net/LocalSocket#LocalSocket()>
pub fn LocalSocket::new() -> LocalSocket {
  let made = m_local_socket__new.invoke_new_0()
  match made {
    Some(obj) => LocalSocket::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LocalSocket::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_local_socket__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/LocalSocket", b"<init>", b"(I)V", false,
)

///|
/// Creates a AF_LOCAL/UNIX domain stream socket with given socket type
/// Docs: <https://developer.android.com/reference/android/net/LocalSocket#LocalSocket(int)>
pub fn LocalSocket::new_int(sock_type : Int32) -> LocalSocket {
  let made = m_local_socket__new_int.invoke_new_i32(sock_type)
  match made {
    Some(obj) => LocalSocket::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LocalSocket::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_local_socket__output_stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/LocalSocket", b"getOutputStream", b"()Ljava/io/OutputStream;", false,
)

///|
/// Retrieves the output stream for this instance.
/// Docs: <https://developer.android.com/reference/android/net/LocalSocket#getOutputStream()>
pub fn LocalSocket::output_stream(
  self : LocalSocket,
) -> @JavaIo.OutputStream? raise @JniRuntime.JniError {
  let value = m_local_socket__output_stream.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaIo.OutputStream::from_jobject(obj))
  }
}

///|
let m_local_socket__peer_credentials : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/LocalSocket", b"getPeerCredentials", b"()Landroid/net/Credentials;",
  false,
)

///|
/// Retrieves the credentials of this socket's peer.
/// Docs: <https://developer.android.com/reference/android/net/LocalSocket#getPeerCredentials()>
pub fn LocalSocket::peer_credentials(
  self : LocalSocket,
) -> Credentials? raise @JniRuntime.JniError {
  let value = m_local_socket__peer_credentials.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(Credentials::from_jobject(obj))
  }
}

///|
let m_local_socket__receive_buffer_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/LocalSocket", b"getReceiveBufferSize", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/LocalSocket#getReceiveBufferSize()>
pub fn LocalSocket::receive_buffer_size(
  self : LocalSocket,
) -> Int32 raise @JniRuntime.JniError {
  let value = m_local_socket__receive_buffer_size.invoke_i32_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_local_socket__remote_socket_address : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/LocalSocket", b"getRemoteSocketAddress", b"()Landroid/net/LocalSocketAddress;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/LocalSocket#getRemoteSocketAddress()>
pub fn LocalSocket::remote_socket_address(
  self : LocalSocket,
) -> LocalSocketAddress? {
  let value = m_local_socket__remote_socket_address.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(LocalSocketAddress::from_jobject(obj))
  }
}

///|
let m_local_socket__send_buffer_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/LocalSocket", b"getSendBufferSize", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/LocalSocket#getSendBufferSize()>
pub fn LocalSocket::send_buffer_size(
  self : LocalSocket,
) -> Int32 raise @JniRuntime.JniError {
  let value = m_local_socket__send_buffer_size.invoke_i32_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_local_socket__set_file_descriptors_for_send : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/LocalSocket", b"setFileDescriptorsForSend", b"([Ljava/io/FileDescriptor;)V",
  false,
)

///|
/// Enqueues a set of file descriptors to send to the peer.
/// Docs: <https://developer.android.com/reference/android/net/LocalSocket#setFileDescriptorsForSend(java.io.FileDescriptor[])>
pub fn LocalSocket::set_file_descriptors_for_send(
  self : LocalSocket,
  fds : @JniRuntime.JObjectArray[@JavaIo.FileDescriptor],
) -> Unit {
  m_local_socket__set_file_descriptors_for_send.invoke_void_obj(
    self.0,
    fds.as_jobject(),
  )
}

///|
let m_local_socket__set_receive_buffer_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/LocalSocket", b"setReceiveBufferSize", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/LocalSocket#setReceiveBufferSize(int)>
pub fn LocalSocket::set_receive_buffer_size(
  self : LocalSocket,
  size : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_local_socket__set_receive_buffer_size.invoke_void_i32(self.0, size)
  @JniRuntime.check_jni()
}

///|
let m_local_socket__set_send_buffer_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/LocalSocket", b"setSendBufferSize", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/LocalSocket#setSendBufferSize(int)>
pub fn LocalSocket::set_send_buffer_size(
  self : LocalSocket,
  n : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_local_socket__set_send_buffer_size.invoke_void_i32(self.0, n)
  @JniRuntime.check_jni()
}

///|
let m_local_socket__set_so_timeout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/LocalSocket", b"setSoTimeout", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/LocalSocket#setSoTimeout(int)>
pub fn LocalSocket::set_so_timeout(
  self : LocalSocket,
  n : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_local_socket__set_so_timeout.invoke_void_i32(self.0, n)
  @JniRuntime.check_jni()
}

///|
let m_local_socket__shutdown_input : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/LocalSocket", b"shutdownInput", b"()V", false,
)

///|
/// Shuts down the input side of the socket.
/// Docs: <https://developer.android.com/reference/android/net/LocalSocket#shutdownInput()>
pub fn LocalSocket::shutdown_input(
  self : LocalSocket,
) -> Unit raise @JniRuntime.JniError {
  m_local_socket__shutdown_input.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_local_socket__shutdown_output : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/LocalSocket", b"shutdownOutput", b"()V", false,
)

///|
/// Shuts down the output side of the socket.
/// Docs: <https://developer.android.com/reference/android/net/LocalSocket#shutdownOutput()>
pub fn LocalSocket::shutdown_output(
  self : LocalSocket,
) -> Unit raise @JniRuntime.JniError {
  m_local_socket__shutdown_output.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_local_socket__so_timeout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/LocalSocket", b"getSoTimeout", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/LocalSocket#getSoTimeout()>
pub fn LocalSocket::so_timeout(
  self : LocalSocket,
) -> Int32 raise @JniRuntime.JniError {
  let value = m_local_socket__so_timeout.invoke_i32_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_local_socket__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/LocalSocket", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/LocalSocket#toString()>
pub fn LocalSocket::to_string_(self : LocalSocket) -> String? {
  let value = m_local_socket__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] LocalSocket::cast(obj : T) -> LocalSocket? {
  @JniRuntime.cast(obj.as_jobject())
}
