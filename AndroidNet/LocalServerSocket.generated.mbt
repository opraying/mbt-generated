///|
/// Non-standard class for creating an inbound UNIX-domain socket in the Linux abstract namespace.
/// Docs: <https://developer.android.com/reference/android/net/LocalServerSocket>
/// java: android.net.LocalServerSocket
pub struct LocalServerSocket(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LocalServerSocket with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LocalServerSocket with fn from_jobject(obj) {
  LocalServerSocket(obj)
}

///|
pub impl @JniRuntime.JavaObject for LocalServerSocket with fn static_class_name() {
  Some(b"android/net/LocalServerSocket")
}

///|
pub impl Eq for LocalServerSocket with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LocalServerSocket with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LocalServerSocket with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LocalServerSocket with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LocalServerSocket with Eq::{equal, not_equal}

///|
pub extend LocalServerSocket with Hash::{hash_combine, hash}

///|
pub extend LocalServerSocket with Show::{output, to_string}

///|
pub impl @debug.Debug for LocalServerSocket with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LocalServerSocket",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LocalServerSocket with @debug.Debug::{to_repr}

///|
pub(open) trait IsLocalServerSocket {
  fn as_local_server_socket(Self) -> LocalServerSocket
}

///|
pub impl IsLocalServerSocket for LocalServerSocket with fn as_local_server_socket(
  self,
) {
  self
}

///|
pub extend LocalServerSocket with IsLocalServerSocket::{as_local_server_socket}

///|
pub impl @JavaIo.IsCloseable for LocalServerSocket with fn as_closeable(self) {
  @JavaIo.Closeable::from_jobject(self.0)
}

///|
pub extend LocalServerSocket with @JavaIo.IsCloseable::{as_closeable}

///|
pub impl @JavaLang.IsAutoCloseable for LocalServerSocket with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend LocalServerSocket with @JavaLang.IsAutoCloseable::{as_auto_closeable}

///|
pub impl @JavaLang.IsObject for LocalServerSocket with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LocalServerSocket with @JavaLang.IsObject::{as_object}

///|
let m_local_server_socket__accept : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/LocalServerSocket", b"accept", b"()Landroid/net/LocalSocket;", false,
)

///|
/// Accepts a new connection to the socket.
/// Docs: <https://developer.android.com/reference/android/net/LocalServerSocket#accept()>
pub fn LocalServerSocket::accept(
  self : LocalServerSocket,
) -> LocalSocket? raise @JniRuntime.JniError {
  let value = m_local_server_socket__accept.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(LocalSocket::from_jobject(obj))
  }
}

///|
let m_local_server_socket__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/LocalServerSocket", b"close", b"()V", false,
)

///|
/// Closes server socket.
/// Docs: <https://developer.android.com/reference/android/net/LocalServerSocket#close()>
pub fn LocalServerSocket::close(
  self : LocalServerSocket,
) -> Unit raise @JniRuntime.JniError {
  m_local_server_socket__close.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_local_server_socket__file_descriptor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/LocalServerSocket", b"getFileDescriptor", b"()Ljava/io/FileDescriptor;",
  false,
)

///|
/// Returns file descriptor or null if not yet open/already closed
/// Docs: <https://developer.android.com/reference/android/net/LocalServerSocket#getFileDescriptor()>
pub fn LocalServerSocket::file_descriptor(
  self : LocalServerSocket,
) -> @JavaIo.FileDescriptor? {
  let value = m_local_server_socket__file_descriptor.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaIo.FileDescriptor::from_jobject(obj))
  }
}

///|
let m_local_server_socket__local_socket_address : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/LocalServerSocket", b"getLocalSocketAddress", b"()Landroid/net/LocalSocketAddress;",
  false,
)

///|
/// Obtains the socket's local address
/// Docs: <https://developer.android.com/reference/android/net/LocalServerSocket#getLocalSocketAddress()>
pub fn LocalServerSocket::local_socket_address(
  self : LocalServerSocket,
) -> LocalSocketAddress? {
  let value = m_local_server_socket__local_socket_address.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(LocalSocketAddress::from_jobject(obj))
  }
}

///|
let m_local_server_socket__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/LocalServerSocket", b"<init>", b"(Ljava/io/FileDescriptor;)V", false,
)

///|
/// Create a LocalServerSocket from a file descriptor that's already been created and bound.
/// Docs: <https://developer.android.com/reference/android/net/LocalServerSocket#LocalServerSocket(java.io.FileDescriptor)>
pub fn[T : @JavaIo.IsFileDescriptor] LocalServerSocket::new(
  fd : T,
) -> LocalServerSocket raise @JniRuntime.JniError {
  let made = m_local_server_socket__new.invoke_new_obj(
    fd.as_file_descriptor().as_jobject(),
  )
  match made {
    Some(obj) => LocalServerSocket::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_local_server_socket__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/LocalServerSocket", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Creates a new server socket listening at specified name.
/// Docs: <https://developer.android.com/reference/android/net/LocalServerSocket#LocalServerSocket(java.lang.String)>
pub fn LocalServerSocket::new_string(
  name : String,
) -> LocalServerSocket raise @JniRuntime.JniError {
  let args = m_local_server_socket__new_string.borrow_args(1)
  args.set_string(0, name)
  let made = m_local_server_socket__new_string.invoke_new(args)
  args.drop_locals()
  m_local_server_socket__new_string.release_args()
  match made {
    Some(obj) => LocalServerSocket::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] LocalServerSocket::cast(
  obj : T,
) -> LocalServerSocket? {
  @JniRuntime.cast(obj.as_jobject())
}
