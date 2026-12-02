/// Docs: <https://developer.android.com/reference/java/net/DatagramSocketImpl>
/// java: java.net.DatagramSocketImpl
pub struct DatagramSocketImpl(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for DatagramSocketImpl with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for DatagramSocketImpl with from_jobject(obj) {
  DatagramSocketImpl(obj)
}

pub impl @JniRuntime.JavaObject for DatagramSocketImpl with static_class_name() {
  Some(b"java/net/DatagramSocketImpl")
}

pub impl Eq for DatagramSocketImpl with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for DatagramSocketImpl with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for DatagramSocketImpl with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend DatagramSocketImpl with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend DatagramSocketImpl with Eq::{equal, not_equal}

pub extend DatagramSocketImpl with Hash::{hash_combine, hash}

pub extend DatagramSocketImpl with Show::{output, to_string}

pub impl @debug.Debug for DatagramSocketImpl with to_repr(self) {
  @debug.Repr::opaque_("DatagramSocketImpl", @debug.Repr::literal(self.0.to_string()))
}

pub extend DatagramSocketImpl with @debug.Debug::{to_repr}

pub(open) trait IsDatagramSocketImpl {
  as_datagram_socket_impl(Self) -> DatagramSocketImpl
}

pub impl IsDatagramSocketImpl for DatagramSocketImpl with as_datagram_socket_impl(self) {
  self
}

pub extend DatagramSocketImpl with IsDatagramSocketImpl::{as_datagram_socket_impl}

pub impl @JavaLang.IsObject for DatagramSocketImpl with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend DatagramSocketImpl with @JavaLang.IsObject::{as_object}

pub impl IsSocketOptions for DatagramSocketImpl with as_socket_options(self) {
  SocketOptions::from_jobject(self.0)
}

pub extend DatagramSocketImpl with IsSocketOptions::{as_socket_options}

let f_datagram_socket_impl__fd : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(b"java/net/DatagramSocketImpl", b"fd", b"Ljava/io/FileDescriptor;", false)
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocketImpl#fd>
pub fn DatagramSocketImpl::get_fd(self : DatagramSocketImpl) -> @JavaIo.FileDescriptor? {
  match f_datagram_socket_impl__fd.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JavaIo.FileDescriptor::from_jobject(obj))
  }
}

pub fn DatagramSocketImpl::set_fd(self : DatagramSocketImpl, value : @JavaIo.FileDescriptor) -> Unit {
  f_datagram_socket_impl__fd.set_obj(self.0, Some(value.as_jobject()))
}

let f_datagram_socket_impl__local_port : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(b"java/net/DatagramSocketImpl", b"localPort", b"I", false)
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocketImpl#localPort>
pub fn DatagramSocketImpl::get_local_port(self : DatagramSocketImpl) -> Int {
  f_datagram_socket_impl__local_port.get_i32(self.0)
}

pub fn DatagramSocketImpl::set_local_port(self : DatagramSocketImpl, value : Int) -> Unit {
  f_datagram_socket_impl__local_port.set_i32(self.0, value)
}

let m_datagram_socket_impl__bind : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/net/DatagramSocketImpl", b"bind", b"(ILjava/net/InetAddress;)V", false)
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocketImpl#bind(int,%20java.net.InetAddress)>
pub fn[T : IsInetAddress] DatagramSocketImpl::bind(self : DatagramSocketImpl, arg0 : Int, arg1 : T) -> Unit raise @JniRuntime.JniError {
  let args = m_datagram_socket_impl__bind.borrow_args(2)
  args.set_i32(0, arg0)
  let held1 = arg1.as_inet_address().as_jobject()
  args.set_obj(1, held1)
  m_datagram_socket_impl__bind.invoke_void(self.0, args)
  m_datagram_socket_impl__bind.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
}

let m_datagram_socket_impl__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/net/DatagramSocketImpl", b"close", b"()V", false)
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocketImpl#close()>
pub fn DatagramSocketImpl::close(self : DatagramSocketImpl) -> Unit {
  m_datagram_socket_impl__close.invoke_void_0(self.0)
}

let m_datagram_socket_impl__connect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/net/DatagramSocketImpl", b"connect", b"(Ljava/net/InetAddress;I)V", false)
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocketImpl#connect(java.net.InetAddress,%20int)>
pub fn[T : IsInetAddress] DatagramSocketImpl::connect(self : DatagramSocketImpl, address : T, port : Int) -> Unit raise @JniRuntime.JniError {
  let args = m_datagram_socket_impl__connect.borrow_args(2)
  let held0 = address.as_inet_address().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, port)
  m_datagram_socket_impl__connect.invoke_void(self.0, args)
  m_datagram_socket_impl__connect.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
}

let m_datagram_socket_impl__create : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/net/DatagramSocketImpl", b"create", b"()V", false)
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocketImpl#create()>
pub fn DatagramSocketImpl::create(self : DatagramSocketImpl) -> Unit raise @JniRuntime.JniError {
  m_datagram_socket_impl__create.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

let m_datagram_socket_impl__disconnect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/net/DatagramSocketImpl", b"disconnect", b"()V", false)
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocketImpl#disconnect()>
pub fn DatagramSocketImpl::disconnect(self : DatagramSocketImpl) -> Unit {
  m_datagram_socket_impl__disconnect.invoke_void_0(self.0)
}

let m_datagram_socket_impl__file_descriptor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/net/DatagramSocketImpl", b"getFileDescriptor", b"()Ljava/io/FileDescriptor;", false)
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocketImpl#getFileDescriptor()>
pub fn DatagramSocketImpl::file_descriptor(self : DatagramSocketImpl) -> @JavaIo.FileDescriptor? {
  let value = m_datagram_socket_impl__file_descriptor.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaIo.FileDescriptor::from_jobject(obj))
  }
}

let m_datagram_socket_impl__get_option_socket_option : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/net/DatagramSocketImpl", b"getOption", b"(Ljava/net/SocketOption;)Ljava/lang/Object;", false)
/// signature: <T:Ljava/lang/Object;>(Ljava/net/SocketOption<TT;>;)TT;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocketImpl#getOption(java.net.SocketOption)>
pub fn[T : @JniRuntime.JavaObject] DatagramSocketImpl::get_option_socket_option(self : DatagramSocketImpl, name : SocketOption[T]) -> T? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_datagram_socket_impl__get_option_socket_option.invoke_obj_obj(self.0, name.as_jobject())
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(T::from_jobject(obj))
  }
}
pub fn DatagramSocketImpl::get_option_socket_option_available() -> Bool {
  @JniRuntime.api_available(33)
}

let m_datagram_socket_impl__join : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/net/DatagramSocketImpl", b"join", b"(Ljava/net/InetAddress;)V", false)
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocketImpl#join(java.net.InetAddress)>
pub fn[T : IsInetAddress] DatagramSocketImpl::join(self : DatagramSocketImpl, arg0 : T) -> Unit raise @JniRuntime.JniError {
  m_datagram_socket_impl__join.invoke_void_obj(self.0, arg0.as_inet_address().as_jobject())
  @JniRuntime.check_jni()
}

let m_datagram_socket_impl__join_group : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/net/DatagramSocketImpl", b"joinGroup", b"(Ljava/net/SocketAddress;Ljava/net/NetworkInterface;)V", false)
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocketImpl#joinGroup(java.net.SocketAddress,%20java.net.NetworkInterface)>
pub fn[T0 : IsSocketAddress, T1 : IsNetworkInterface] DatagramSocketImpl::join_group(self : DatagramSocketImpl, arg0 : T0, arg1 : T1) -> Unit raise @JniRuntime.JniError {
  let args = m_datagram_socket_impl__join_group.borrow_args(2)
  let held0 = arg0.as_socket_address().as_jobject()
  args.set_obj(0, held0)
  let held1 = arg1.as_network_interface().as_jobject()
  args.set_obj(1, held1)
  m_datagram_socket_impl__join_group.invoke_void(self.0, args)
  m_datagram_socket_impl__join_group.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
}

let m_datagram_socket_impl__leave : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/net/DatagramSocketImpl", b"leave", b"(Ljava/net/InetAddress;)V", false)
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocketImpl#leave(java.net.InetAddress)>
pub fn[T : IsInetAddress] DatagramSocketImpl::leave(self : DatagramSocketImpl, arg0 : T) -> Unit raise @JniRuntime.JniError {
  m_datagram_socket_impl__leave.invoke_void_obj(self.0, arg0.as_inet_address().as_jobject())
  @JniRuntime.check_jni()
}

let m_datagram_socket_impl__leave_group : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/net/DatagramSocketImpl", b"leaveGroup", b"(Ljava/net/SocketAddress;Ljava/net/NetworkInterface;)V", false)
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocketImpl#leaveGroup(java.net.SocketAddress,%20java.net.NetworkInterface)>
pub fn[T0 : IsSocketAddress, T1 : IsNetworkInterface] DatagramSocketImpl::leave_group(self : DatagramSocketImpl, arg0 : T0, arg1 : T1) -> Unit raise @JniRuntime.JniError {
  let args = m_datagram_socket_impl__leave_group.borrow_args(2)
  let held0 = arg0.as_socket_address().as_jobject()
  args.set_obj(0, held0)
  let held1 = arg1.as_network_interface().as_jobject()
  args.set_obj(1, held1)
  m_datagram_socket_impl__leave_group.invoke_void(self.0, args)
  m_datagram_socket_impl__leave_group.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
}

let m_datagram_socket_impl__local_port : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/net/DatagramSocketImpl", b"getLocalPort", b"()I", false)
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocketImpl#getLocalPort()>
pub fn DatagramSocketImpl::local_port(self : DatagramSocketImpl) -> Int {
  let value = m_datagram_socket_impl__local_port.invoke_i32_0(self.0)
  value
}

let m_datagram_socket_impl__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/net/DatagramSocketImpl", b"<init>", b"()V", false)
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocketImpl#DatagramSocketImpl()>
pub fn DatagramSocketImpl::new() -> DatagramSocketImpl {
  let made = m_datagram_socket_impl__new.invoke_new_0()
  match made {
    Some(obj) => DatagramSocketImpl::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DatagramSocketImpl::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_datagram_socket_impl__peek : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/net/DatagramSocketImpl", b"peek", b"(Ljava/net/InetAddress;)I", false)
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocketImpl#peek(java.net.InetAddress)>
pub fn[T : IsInetAddress] DatagramSocketImpl::peek(self : DatagramSocketImpl, arg0 : T) -> Int raise @JniRuntime.JniError {
  let value = m_datagram_socket_impl__peek.invoke_i32_obj(self.0, arg0.as_inet_address().as_jobject())
  @JniRuntime.check_jni()
  value
}

let m_datagram_socket_impl__peek_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/net/DatagramSocketImpl", b"peekData", b"(Ljava/net/DatagramPacket;)I", false)
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocketImpl#peekData(java.net.DatagramPacket)>
pub fn[T : IsDatagramPacket] DatagramSocketImpl::peek_data(self : DatagramSocketImpl, arg0 : T) -> Int raise @JniRuntime.JniError {
  let value = m_datagram_socket_impl__peek_data.invoke_i32_obj(self.0, arg0.as_datagram_packet().as_jobject())
  @JniRuntime.check_jni()
  value
}

let m_datagram_socket_impl__receive : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/net/DatagramSocketImpl", b"receive", b"(Ljava/net/DatagramPacket;)V", false)
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocketImpl#receive(java.net.DatagramPacket)>
pub fn[T : IsDatagramPacket] DatagramSocketImpl::receive(self : DatagramSocketImpl, arg0 : T) -> Unit raise @JniRuntime.JniError {
  m_datagram_socket_impl__receive.invoke_void_obj(self.0, arg0.as_datagram_packet().as_jobject())
  @JniRuntime.check_jni()
}

let m_datagram_socket_impl__send : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/net/DatagramSocketImpl", b"send", b"(Ljava/net/DatagramPacket;)V", false)
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocketImpl#send(java.net.DatagramPacket)>
pub fn[T : IsDatagramPacket] DatagramSocketImpl::send(self : DatagramSocketImpl, arg0 : T) -> Unit raise @JniRuntime.JniError {
  m_datagram_socket_impl__send.invoke_void_obj(self.0, arg0.as_datagram_packet().as_jobject())
  @JniRuntime.check_jni()
}

let m_datagram_socket_impl__set_option_socket_option_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/net/DatagramSocketImpl", b"setOption", b"(Ljava/net/SocketOption;Ljava/lang/Object;)V", false)
/// signature: <T:Ljava/lang/Object;>(Ljava/net/SocketOption<TT;>;TT;)V
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocketImpl#setOption(java.net.SocketOption,%20java.lang.Object)>
pub fn[T : @JniRuntime.JavaObject, W : IsSocketOption] DatagramSocketImpl::set_option_socket_option_object(self : DatagramSocketImpl, name : W, value : T) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_datagram_socket_impl__set_option_socket_option_object.borrow_args(2)
  let held0 = name.as_socket_option().as_jobject()
  args.set_obj(0, held0)
  let held1 = value.as_jobject()
  args.set_obj(1, held1)
  m_datagram_socket_impl__set_option_socket_option_object.invoke_void(self.0, args)
  m_datagram_socket_impl__set_option_socket_option_object.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
}
pub fn DatagramSocketImpl::set_option_socket_option_object_available() -> Bool {
  @JniRuntime.api_available(33)
}

let m_datagram_socket_impl__set_time_to_live : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/net/DatagramSocketImpl", b"setTimeToLive", b"(I)V", false)
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocketImpl#setTimeToLive(int)>
pub fn DatagramSocketImpl::set_time_to_live(self : DatagramSocketImpl, arg0 : Int) -> Unit raise @JniRuntime.JniError {
  m_datagram_socket_impl__set_time_to_live.invoke_void_i32(self.0, arg0)
  @JniRuntime.check_jni()
}

let m_datagram_socket_impl__set_ttl : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/net/DatagramSocketImpl", b"setTTL", b"(B)V", false)
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocketImpl#setTTL(byte)>
pub fn DatagramSocketImpl::set_ttl(self : DatagramSocketImpl, arg0 : Byte) -> Unit raise @JniRuntime.JniError {
  let args = m_datagram_socket_impl__set_ttl.borrow_args(1)
  args.set_byte(0, arg0)
  m_datagram_socket_impl__set_ttl.invoke_void(self.0, args)
  m_datagram_socket_impl__set_ttl.release_args()
  @JniRuntime.check_jni()
}

let m_datagram_socket_impl__supported_options : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/net/DatagramSocketImpl", b"supportedOptions", b"()Ljava/util/Set;", false)
/// signature: ()Ljava/util/Set<Ljava/net/SocketOption<*>;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocketImpl#supportedOptions()>
pub fn DatagramSocketImpl::supported_options(self : DatagramSocketImpl) -> @JavaUtil.Set[SocketOption[@JniRuntime.JObject]]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_datagram_socket_impl__supported_options.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Set::from_jobject(obj))
  }
}
pub fn DatagramSocketImpl::supported_options_available() -> Bool {
  @JniRuntime.api_available(33)
}

let m_datagram_socket_impl__time_to_live : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/net/DatagramSocketImpl", b"getTimeToLive", b"()I", false)
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocketImpl#getTimeToLive()>
pub fn DatagramSocketImpl::time_to_live(self : DatagramSocketImpl) -> Int raise @JniRuntime.JniError {
  let value = m_datagram_socket_impl__time_to_live.invoke_i32_0(self.0)
  @JniRuntime.check_jni()
  value
}

let m_datagram_socket_impl__ttl : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/net/DatagramSocketImpl", b"getTTL", b"()B", false)
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocketImpl#getTTL()>
pub fn DatagramSocketImpl::ttl(self : DatagramSocketImpl) -> Byte raise @JniRuntime.JniError {
  let value = m_datagram_socket_impl__ttl.invoke_byte_0(self.0)
  @JniRuntime.check_jni()
  value
}

pub fn[T : @JniRuntime.JavaObject] DatagramSocketImpl::cast(obj : T) -> DatagramSocketImpl? {
  @JniRuntime.cast(obj.as_jobject())
}

/// Docs: <https://developer.android.com/reference/java/net/SocketOptions#setOption(int,%20java.lang.Object)>
pub fn[T : @JavaLang.IsObject] DatagramSocketImpl::set_option(self : DatagramSocketImpl, arg0 : Int, arg1 : T) -> Unit raise @JniRuntime.JniError {
  self.as_socket_options().set_option(arg0, arg1)
}

/// Docs: <https://developer.android.com/reference/java/net/SocketOptions#getOption(int)>
pub fn DatagramSocketImpl::get_option(self : DatagramSocketImpl, arg0 : Int) -> @JavaLang.Object? raise @JniRuntime.JniError {
  self.as_socket_options().get_option(arg0)
}

