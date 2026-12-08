///|
/// Docs: <https://developer.android.com/reference/java/net/Socket>
/// java: java.net.Socket
pub struct Socket(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Socket with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Socket with fn from_jobject(obj) {
  Socket(obj)
}

///|
pub impl @JniRuntime.JavaObject for Socket with fn static_class_name() {
  Some(b"java/net/Socket")
}

///|
pub impl Eq for Socket with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Socket with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Socket with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Socket with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Socket with Eq::{equal, not_equal}

///|
pub extend Socket with Hash::{hash_combine, hash}

///|
pub extend Socket with Show::{output, to_string}

///|
pub impl @debug.Debug for Socket with fn to_repr(self) {
  @debug.Repr::opaque_("Socket", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Socket with @debug.Debug::{to_repr}

///|
pub(open) trait IsSocket {
  fn as_socket(Self) -> Socket
}

///|
pub impl IsSocket for Socket with fn as_socket(self) {
  self
}

///|
pub extend Socket with IsSocket::{as_socket}

///|
pub impl @JavaIo.IsCloseable for Socket with fn as_closeable(self) {
  @JavaIo.Closeable::from_jobject(self.0)
}

///|
pub extend Socket with @JavaIo.IsCloseable::{as_closeable}

///|
pub impl @JavaLang.IsAutoCloseable for Socket with fn as_auto_closeable(self) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend Socket with @JavaLang.IsAutoCloseable::{as_auto_closeable}

///|
pub impl @JavaLang.IsObject for Socket with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Socket with @JavaLang.IsObject::{as_object}

///|
let m_socket__bind : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Socket", b"bind", b"(Ljava/net/SocketAddress;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Socket#bind(java.net.SocketAddress)>
pub fn[T : IsSocketAddress] Socket::bind(
  self : Socket,
  bindpoint : T,
) -> Unit raise @JniRuntime.JniError {
  m_socket__bind.invoke_void_obj(
    self.0,
    bindpoint.as_socket_address().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_socket__channel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Socket", b"getChannel", b"()Ljava/nio/channels/SocketChannel;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Socket#getChannel()>
pub fn Socket::channel(self : Socket) -> @JavaNioChannels.SocketChannel? {
  let value = m_socket__channel.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaNioChannels.SocketChannel::from_jobject(obj))
  }
}

///|
let m_socket__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Socket", b"close", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Socket#close()>
pub fn Socket::close(self : Socket) -> Unit raise @JniRuntime.JniError {
  m_socket__close.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_socket__connect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Socket", b"connect", b"(Ljava/net/SocketAddress;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Socket#connect(java.net.SocketAddress)>
pub fn[T : IsSocketAddress] Socket::connect(
  self : Socket,
  endpoint : T,
) -> Unit raise @JniRuntime.JniError {
  m_socket__connect.invoke_void_obj(
    self.0,
    endpoint.as_socket_address().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_socket__connect_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Socket", b"connect", b"(Ljava/net/SocketAddress;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Socket#connect(java.net.SocketAddress,%20int)>
pub fn[T : IsSocketAddress] Socket::connect_int(
  self : Socket,
  endpoint : T,
  timeout : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_socket__connect_int.invoke_void_obj_i32(
    self.0,
    endpoint.as_socket_address().as_jobject(),
    timeout,
  )
  @JniRuntime.check_jni()
}

///|
let m_socket__get_option : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Socket", b"getOption", b"(Ljava/net/SocketOption;)Ljava/lang/Object;",
  false,
)

///|
/// signature: <T:Ljava/lang/Object;>(Ljava/net/SocketOption<TT;>;)TT;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/net/Socket#getOption(java.net.SocketOption)>
pub fn[T : @JniRuntime.JavaObject] Socket::get_option(
  self : Socket,
  name : SocketOption[T],
) -> T? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_socket__get_option.invoke_obj_obj(self.0, name.as_jobject())
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(T::from_jobject(obj))
  }
}

///|
pub fn Socket::get_option_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_socket__inet_address : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Socket", b"getInetAddress", b"()Ljava/net/InetAddress;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Socket#getInetAddress()>
pub fn Socket::inet_address(self : Socket) -> InetAddress? {
  let value = m_socket__inet_address.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(InetAddress::from_jobject(obj))
  }
}

///|
let m_socket__input_stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Socket", b"getInputStream", b"()Ljava/io/InputStream;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Socket#getInputStream()>
pub fn Socket::input_stream(
  self : Socket,
) -> @JavaIo.InputStream? raise @JniRuntime.JniError {
  let value = m_socket__input_stream.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaIo.InputStream::from_jobject(obj))
  }
}

///|
let m_socket__is_bound : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Socket", b"isBound", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Socket#isBound()>
pub fn Socket::is_bound(self : Socket) -> Bool {
  let value = m_socket__is_bound.invoke_bool_0(self.0)
  value
}

///|
let m_socket__is_closed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Socket", b"isClosed", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Socket#isClosed()>
pub fn Socket::is_closed(self : Socket) -> Bool {
  let value = m_socket__is_closed.invoke_bool_0(self.0)
  value
}

///|
let m_socket__is_connected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Socket", b"isConnected", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Socket#isConnected()>
pub fn Socket::is_connected(self : Socket) -> Bool {
  let value = m_socket__is_connected.invoke_bool_0(self.0)
  value
}

///|
let m_socket__is_input_shutdown : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Socket", b"isInputShutdown", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Socket#isInputShutdown()>
pub fn Socket::is_input_shutdown(self : Socket) -> Bool {
  let value = m_socket__is_input_shutdown.invoke_bool_0(self.0)
  value
}

///|
let m_socket__is_output_shutdown : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Socket", b"isOutputShutdown", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Socket#isOutputShutdown()>
pub fn Socket::is_output_shutdown(self : Socket) -> Bool {
  let value = m_socket__is_output_shutdown.invoke_bool_0(self.0)
  value
}

///|
let m_socket__keep_alive : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Socket", b"getKeepAlive", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Socket#getKeepAlive()>
pub fn Socket::keep_alive(self : Socket) -> Bool raise @JniRuntime.JniError {
  let value = m_socket__keep_alive.invoke_bool_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_socket__local_address : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Socket", b"getLocalAddress", b"()Ljava/net/InetAddress;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Socket#getLocalAddress()>
pub fn Socket::local_address(self : Socket) -> InetAddress? {
  let value = m_socket__local_address.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(InetAddress::from_jobject(obj))
  }
}

///|
let m_socket__local_port : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Socket", b"getLocalPort", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Socket#getLocalPort()>
pub fn Socket::local_port(self : Socket) -> Int32 {
  let value = m_socket__local_port.invoke_i32_0(self.0)
  value
}

///|
let m_socket__local_socket_address : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Socket", b"getLocalSocketAddress", b"()Ljava/net/SocketAddress;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Socket#getLocalSocketAddress()>
pub fn Socket::local_socket_address(self : Socket) -> SocketAddress? {
  let value = m_socket__local_socket_address.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(SocketAddress::from_jobject(obj))
  }
}

///|
let m_socket__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Socket", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Socket#Socket()>
pub fn Socket::new() -> Socket {
  let made = m_socket__new.invoke_new_0()
  match made {
    Some(obj) => Socket::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Socket::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_socket__new_inet_address_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Socket", b"<init>", b"(Ljava/net/InetAddress;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Socket#Socket(java.net.InetAddress,%20int)>
pub fn[T : IsInetAddress] Socket::new_inet_address_int(
  address : T,
  port : Int32,
) -> Socket raise @JniRuntime.JniError {
  let args = m_socket__new_inet_address_int.borrow_args(2)
  let held0 = address.as_inet_address().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, port)
  let made = m_socket__new_inet_address_int.invoke_new(args)
  m_socket__new_inet_address_int.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => Socket::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_socket__new_inet_address_int_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Socket", b"<init>", b"(Ljava/net/InetAddress;IZ)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Socket#Socket(java.net.InetAddress,%20int,%20boolean)>
pub fn[T : IsInetAddress] Socket::new_inet_address_int_bool(
  host : T,
  port : Int32,
  stream : Bool,
) -> Socket raise @JniRuntime.JniError {
  let args = m_socket__new_inet_address_int_bool.borrow_args(3)
  let held0 = host.as_inet_address().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, port)
  args.set_bool(2, stream)
  let made = m_socket__new_inet_address_int_bool.invoke_new(args)
  m_socket__new_inet_address_int_bool.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => Socket::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_socket__new_inet_address_int_inet_address_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Socket", b"<init>", b"(Ljava/net/InetAddress;ILjava/net/InetAddress;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Socket#Socket(java.net.InetAddress,%20int,%20java.net.InetAddress,%20int)>
pub fn[T0 : IsInetAddress, T2 : IsInetAddress] Socket::new_inet_address_int_inet_address_int(
  address : T0,
  port : Int32,
  local_addr : T2,
  local_port : Int32,
) -> Socket raise @JniRuntime.JniError {
  let args = m_socket__new_inet_address_int_inet_address_int.borrow_args(4)
  let held0 = address.as_inet_address().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, port)
  let held2 = local_addr.as_inet_address().as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, local_port)
  let made = m_socket__new_inet_address_int_inet_address_int.invoke_new(args)
  m_socket__new_inet_address_int_inet_address_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => Socket::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_socket__new_proxy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Socket", b"<init>", b"(Ljava/net/Proxy;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Socket#Socket(java.net.Proxy)>
pub fn[T : IsProxy] Socket::new_proxy(proxy : T) -> Socket {
  let made = m_socket__new_proxy.invoke_new_obj(proxy.as_proxy().as_jobject())
  match made {
    Some(obj) => Socket::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Socket::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_socket__new_socket_impl : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Socket", b"<init>", b"(Ljava/net/SocketImpl;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Socket#Socket(java.net.SocketImpl)>
pub fn[T : IsSocketImpl] Socket::new_socket_impl(
  impl_ : T,
) -> Socket raise @JniRuntime.JniError {
  let made = m_socket__new_socket_impl.invoke_new_obj(
    impl_.as_socket_impl().as_jobject(),
  )
  match made {
    Some(obj) => Socket::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_socket__new_string_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Socket", b"<init>", b"(Ljava/lang/String;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Socket#Socket(java.lang.String,%20int)>
pub fn Socket::new_string_int(
  host : String,
  port : Int32,
) -> Socket raise @JniRuntime.JniError {
  let args = m_socket__new_string_int.borrow_args(2)
  args.set_string(0, host)
  args.set_i32(1, port)
  let made = m_socket__new_string_int.invoke_new(args)
  args.drop_locals()
  m_socket__new_string_int.release_args()
  match made {
    Some(obj) => Socket::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_socket__new_string_int_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Socket", b"<init>", b"(Ljava/lang/String;IZ)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Socket#Socket(java.lang.String,%20int,%20boolean)>
pub fn Socket::new_string_int_bool(
  host : String,
  port : Int32,
  stream : Bool,
) -> Socket raise @JniRuntime.JniError {
  let args = m_socket__new_string_int_bool.borrow_args(3)
  args.set_string(0, host)
  args.set_i32(1, port)
  args.set_bool(2, stream)
  let made = m_socket__new_string_int_bool.invoke_new(args)
  args.drop_locals()
  m_socket__new_string_int_bool.release_args()
  match made {
    Some(obj) => Socket::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_socket__new_string_int_inet_address_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Socket", b"<init>", b"(Ljava/lang/String;ILjava/net/InetAddress;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Socket#Socket(java.lang.String,%20int,%20java.net.InetAddress,%20int)>
pub fn[T : IsInetAddress] Socket::new_string_int_inet_address_int(
  host : String,
  port : Int32,
  local_addr : T,
  local_port : Int32,
) -> Socket raise @JniRuntime.JniError {
  let args = m_socket__new_string_int_inet_address_int.borrow_args(4)
  args.set_string(0, host)
  args.set_i32(1, port)
  let held2 = local_addr.as_inet_address().as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, local_port)
  let made = m_socket__new_string_int_inet_address_int.invoke_new(args)
  args.drop_locals()
  m_socket__new_string_int_inet_address_int.release_args()
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => Socket::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_socket__oob_inline : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Socket", b"getOOBInline", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Socket#getOOBInline()>
pub fn Socket::oob_inline(self : Socket) -> Bool raise @JniRuntime.JniError {
  let value = m_socket__oob_inline.invoke_bool_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_socket__output_stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Socket", b"getOutputStream", b"()Ljava/io/OutputStream;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Socket#getOutputStream()>
pub fn Socket::output_stream(
  self : Socket,
) -> @JavaIo.OutputStream? raise @JniRuntime.JniError {
  let value = m_socket__output_stream.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaIo.OutputStream::from_jobject(obj))
  }
}

///|
let m_socket__port : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Socket", b"getPort", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Socket#getPort()>
pub fn Socket::port(self : Socket) -> Int32 {
  let value = m_socket__port.invoke_i32_0(self.0)
  value
}

///|
let m_socket__receive_buffer_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Socket", b"getReceiveBufferSize", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Socket#getReceiveBufferSize()>
pub fn Socket::receive_buffer_size(
  self : Socket,
) -> Int32 raise @JniRuntime.JniError {
  let value = m_socket__receive_buffer_size.invoke_i32_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_socket__remote_socket_address : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Socket", b"getRemoteSocketAddress", b"()Ljava/net/SocketAddress;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Socket#getRemoteSocketAddress()>
pub fn Socket::remote_socket_address(self : Socket) -> SocketAddress? {
  let value = m_socket__remote_socket_address.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(SocketAddress::from_jobject(obj))
  }
}

///|
let m_socket__reuse_address : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Socket", b"getReuseAddress", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Socket#getReuseAddress()>
pub fn Socket::reuse_address(self : Socket) -> Bool raise @JniRuntime.JniError {
  let value = m_socket__reuse_address.invoke_bool_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_socket__send_buffer_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Socket", b"getSendBufferSize", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Socket#getSendBufferSize()>
pub fn Socket::send_buffer_size(
  self : Socket,
) -> Int32 raise @JniRuntime.JniError {
  let value = m_socket__send_buffer_size.invoke_i32_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_socket__send_urgent_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Socket", b"sendUrgentData", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Socket#sendUrgentData(int)>
pub fn Socket::send_urgent_data(
  self : Socket,
  data : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_socket__send_urgent_data.invoke_void_i32(self.0, data)
  @JniRuntime.check_jni()
}

///|
let m_socket__set_keep_alive : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Socket", b"setKeepAlive", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Socket#setKeepAlive(boolean)>
pub fn Socket::set_keep_alive(
  self : Socket,
  on : Bool,
) -> Unit raise @JniRuntime.JniError {
  m_socket__set_keep_alive.invoke_void_bool(self.0, on)
  @JniRuntime.check_jni()
}

///|
let m_socket__set_oob_inline : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Socket", b"setOOBInline", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Socket#setOOBInline(boolean)>
pub fn Socket::set_oob_inline(
  self : Socket,
  on : Bool,
) -> Unit raise @JniRuntime.JniError {
  m_socket__set_oob_inline.invoke_void_bool(self.0, on)
  @JniRuntime.check_jni()
}

///|
let m_socket__set_option : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Socket", b"setOption", b"(Ljava/net/SocketOption;Ljava/lang/Object;)Ljava/net/Socket;",
  false,
)

///|
/// signature: <T:Ljava/lang/Object;>(Ljava/net/SocketOption<TT;>;TT;)Ljava/net/Socket;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/net/Socket#setOption(java.net.SocketOption,%20java.lang.Object)>
pub fn[T : @JniRuntime.JavaObject, W : IsSocketOption] Socket::set_option(
  self : Socket,
  name : W,
  value : T,
) -> Socket? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_socket__set_option.invoke_obj_obj_obj(
    self.0,
    name.as_socket_option().as_jobject(),
    value.as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(Socket::from_jobject(obj))
  }
}

///|
pub fn Socket::set_option_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_socket__set_performance_preferences : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Socket", b"setPerformancePreferences", b"(III)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Socket#setPerformancePreferences(int,%20int,%20int)>
pub fn Socket::set_performance_preferences(
  self : Socket,
  connection_time : Int32,
  latency : Int32,
  bandwidth : Int32,
) -> Unit {
  let args = m_socket__set_performance_preferences.borrow_args(3)
  args.set_i32(0, connection_time)
  args.set_i32(1, latency)
  args.set_i32(2, bandwidth)
  m_socket__set_performance_preferences.invoke_void(self.0, args)
  m_socket__set_performance_preferences.release_args()
}

///|
let m_socket__set_receive_buffer_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Socket", b"setReceiveBufferSize", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Socket#setReceiveBufferSize(int)>
pub fn Socket::set_receive_buffer_size(
  self : Socket,
  size : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_socket__set_receive_buffer_size.invoke_void_i32(self.0, size)
  @JniRuntime.check_jni()
}

///|
let m_socket__set_reuse_address : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Socket", b"setReuseAddress", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Socket#setReuseAddress(boolean)>
pub fn Socket::set_reuse_address(
  self : Socket,
  on : Bool,
) -> Unit raise @JniRuntime.JniError {
  m_socket__set_reuse_address.invoke_void_bool(self.0, on)
  @JniRuntime.check_jni()
}

///|
let m_socket__set_send_buffer_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Socket", b"setSendBufferSize", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Socket#setSendBufferSize(int)>
pub fn Socket::set_send_buffer_size(
  self : Socket,
  size : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_socket__set_send_buffer_size.invoke_void_i32(self.0, size)
  @JniRuntime.check_jni()
}

///|
let m_socket__set_so_linger : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Socket", b"setSoLinger", b"(ZI)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Socket#setSoLinger(boolean,%20int)>
pub fn Socket::set_so_linger(
  self : Socket,
  on : Bool,
  linger : Int32,
) -> Unit raise @JniRuntime.JniError {
  let args = m_socket__set_so_linger.borrow_args(2)
  args.set_bool(0, on)
  args.set_i32(1, linger)
  m_socket__set_so_linger.invoke_void(self.0, args)
  m_socket__set_so_linger.release_args()
  @JniRuntime.check_jni()
}

///|
let m_socket__set_so_timeout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Socket", b"setSoTimeout", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Socket#setSoTimeout(int)>
pub fn Socket::set_so_timeout(
  self : Socket,
  timeout : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_socket__set_so_timeout.invoke_void_i32(self.0, timeout)
  @JniRuntime.check_jni()
}

///|
let m_socket__set_socket_impl_factory : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Socket", b"setSocketImplFactory", b"(Ljava/net/SocketImplFactory;)V",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Socket#setSocketImplFactory(java.net.SocketImplFactory)>
pub fn[T : IsSocketImplFactory] Socket::set_socket_impl_factory(
  fac : T,
) -> Unit raise @JniRuntime.JniError {
  m_socket__set_socket_impl_factory.invoke_static_void_obj(
    fac.as_socket_impl_factory().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_socket__set_tcp_no_delay : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Socket", b"setTcpNoDelay", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Socket#setTcpNoDelay(boolean)>
pub fn Socket::set_tcp_no_delay(
  self : Socket,
  on : Bool,
) -> Unit raise @JniRuntime.JniError {
  m_socket__set_tcp_no_delay.invoke_void_bool(self.0, on)
  @JniRuntime.check_jni()
}

///|
let m_socket__set_traffic_class : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Socket", b"setTrafficClass", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Socket#setTrafficClass(int)>
pub fn Socket::set_traffic_class(
  self : Socket,
  tc : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_socket__set_traffic_class.invoke_void_i32(self.0, tc)
  @JniRuntime.check_jni()
}

///|
let m_socket__shutdown_input : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Socket", b"shutdownInput", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Socket#shutdownInput()>
pub fn Socket::shutdown_input(self : Socket) -> Unit raise @JniRuntime.JniError {
  m_socket__shutdown_input.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_socket__shutdown_output : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Socket", b"shutdownOutput", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Socket#shutdownOutput()>
pub fn Socket::shutdown_output(
  self : Socket,
) -> Unit raise @JniRuntime.JniError {
  m_socket__shutdown_output.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_socket__so_linger : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Socket", b"getSoLinger", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Socket#getSoLinger()>
pub fn Socket::so_linger(self : Socket) -> Int32 raise @JniRuntime.JniError {
  let value = m_socket__so_linger.invoke_i32_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_socket__so_timeout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Socket", b"getSoTimeout", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Socket#getSoTimeout()>
pub fn Socket::so_timeout(self : Socket) -> Int32 raise @JniRuntime.JniError {
  let value = m_socket__so_timeout.invoke_i32_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_socket__supported_options : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Socket", b"supportedOptions", b"()Ljava/util/Set;", false,
)

///|
/// signature: ()Ljava/util/Set<Ljava/net/SocketOption<*>;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/net/Socket#supportedOptions()>
pub fn Socket::supported_options(
  self : Socket,
) -> @JavaUtil.Set[SocketOption[@JniRuntime.JObject]]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_socket__supported_options.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Set::from_jobject(obj))
  }
}

///|
pub fn Socket::supported_options_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_socket__tcp_no_delay : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Socket", b"getTcpNoDelay", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Socket#getTcpNoDelay()>
pub fn Socket::tcp_no_delay(self : Socket) -> Bool raise @JniRuntime.JniError {
  let value = m_socket__tcp_no_delay.invoke_bool_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_socket__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Socket", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Socket#toString()>
pub fn Socket::to_string_(self : Socket) -> String? {
  let value = m_socket__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_socket__traffic_class : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Socket", b"getTrafficClass", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Socket#getTrafficClass()>
pub fn Socket::traffic_class(self : Socket) -> Int32 raise @JniRuntime.JniError {
  let value = m_socket__traffic_class.invoke_i32_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] Socket::cast(obj : T) -> Socket? {
  @JniRuntime.cast(obj.as_jobject())
}
