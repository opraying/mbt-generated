///|
/// Docs: <https://developer.android.com/reference/java/net/InetSocketAddress>
/// java: java.net.InetSocketAddress
pub struct InetSocketAddress(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for InetSocketAddress with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for InetSocketAddress with fn from_jobject(obj) {
  InetSocketAddress(obj)
}

///|
pub impl @JniRuntime.JavaObject for InetSocketAddress with fn static_class_name() {
  Some(b"java/net/InetSocketAddress")
}

///|
pub impl Eq for InetSocketAddress with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for InetSocketAddress with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for InetSocketAddress with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend InetSocketAddress with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend InetSocketAddress with Eq::{equal, not_equal}

///|
pub extend InetSocketAddress with Hash::{hash_combine, hash}

///|
pub extend InetSocketAddress with Show::{output, to_string}

///|
pub impl @debug.Debug for InetSocketAddress with fn to_repr(self) {
  @debug.Repr::opaque_(
    "InetSocketAddress",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend InetSocketAddress with @debug.Debug::{to_repr}

///|
pub(open) trait IsInetSocketAddress {
  fn as_inet_socket_address(Self) -> InetSocketAddress
}

///|
pub impl IsInetSocketAddress for InetSocketAddress with fn as_inet_socket_address(
  self,
) {
  self
}

///|
pub extend InetSocketAddress with IsInetSocketAddress::{as_inet_socket_address}

///|
pub impl @JavaIo.IsSerializable for InetSocketAddress with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend InetSocketAddress with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsObject for InetSocketAddress with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend InetSocketAddress with @JavaLang.IsObject::{as_object}

///|
pub impl IsSocketAddress for InetSocketAddress with fn as_socket_address(self) {
  SocketAddress::from_jobject(self.0)
}

///|
pub extend InetSocketAddress with IsSocketAddress::{as_socket_address}

///|
let m_inet_socket_address__address : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/InetSocketAddress", b"getAddress", b"()Ljava/net/InetAddress;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/InetSocketAddress#getAddress()>
pub fn InetSocketAddress::address(self : InetSocketAddress) -> InetAddress? {
  let value = m_inet_socket_address__address.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(InetAddress::from_jobject(obj))
  }
}

///|
let m_inet_socket_address__create_unresolved : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/InetSocketAddress", b"createUnresolved", b"(Ljava/lang/String;I)Ljava/net/InetSocketAddress;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/InetSocketAddress#createUnresolved(java.lang.String,%20int)>
pub fn InetSocketAddress::create_unresolved(
  host : String,
  port : Int32,
) -> InetSocketAddress? {
  let args = m_inet_socket_address__create_unresolved.borrow_args(2)
  args.set_string(0, host)
  args.set_i32(1, port)
  let value = m_inet_socket_address__create_unresolved.invoke_static_obj(args)
  args.drop_locals()
  m_inet_socket_address__create_unresolved.release_args()
  match value {
    None => None
    Some(obj) => Some(InetSocketAddress::from_jobject(obj))
  }
}

///|
let m_inet_socket_address__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/InetSocketAddress", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/InetSocketAddress#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] InetSocketAddress::equals(
  self : InetSocketAddress,
  obj : T,
) -> Bool {
  let value = m_inet_socket_address__equals.invoke_bool_obj(
    self.0,
    obj.as_object().as_jobject(),
  )
  value
}

///|
let m_inet_socket_address__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/InetSocketAddress", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/InetSocketAddress#hashCode()>
pub fn InetSocketAddress::hash_code(self : InetSocketAddress) -> Int32 {
  let value = m_inet_socket_address__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_inet_socket_address__host_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/InetSocketAddress", b"getHostName", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/InetSocketAddress#getHostName()>
pub fn InetSocketAddress::host_name(self : InetSocketAddress) -> String? {
  let value = m_inet_socket_address__host_name.invoke_string_0(self.0)
  value
}

///|
let m_inet_socket_address__host_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/InetSocketAddress", b"getHostString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/InetSocketAddress#getHostString()>
pub fn InetSocketAddress::host_string(self : InetSocketAddress) -> String? {
  let value = m_inet_socket_address__host_string.invoke_string_0(self.0)
  value
}

///|
let m_inet_socket_address__is_unresolved : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/InetSocketAddress", b"isUnresolved", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/InetSocketAddress#isUnresolved()>
pub fn InetSocketAddress::is_unresolved(self : InetSocketAddress) -> Bool {
  let value = m_inet_socket_address__is_unresolved.invoke_bool_0(self.0)
  value
}

///|
let m_inet_socket_address__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/InetSocketAddress", b"<init>", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/InetSocketAddress#InetSocketAddress(int)>
pub fn InetSocketAddress::new(port : Int32) -> InetSocketAddress {
  let made = m_inet_socket_address__new.invoke_new_i32(port)
  match made {
    Some(obj) => InetSocketAddress::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      InetSocketAddress::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_inet_socket_address__new_inet_address_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/InetSocketAddress", b"<init>", b"(Ljava/net/InetAddress;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/InetSocketAddress#InetSocketAddress(java.net.InetAddress,%20int)>
pub fn[T : IsInetAddress] InetSocketAddress::new_inet_address_int(
  addr : T,
  port : Int32,
) -> InetSocketAddress {
  let args = m_inet_socket_address__new_inet_address_int.borrow_args(2)
  let held0 = addr.as_inet_address().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, port)
  let made = m_inet_socket_address__new_inet_address_int.invoke_new(args)
  m_inet_socket_address__new_inet_address_int.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => InetSocketAddress::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      InetSocketAddress::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_inet_socket_address__new_string_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/InetSocketAddress", b"<init>", b"(Ljava/lang/String;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/InetSocketAddress#InetSocketAddress(java.lang.String,%20int)>
pub fn InetSocketAddress::new_string_int(
  hostname : String,
  port : Int32,
) -> InetSocketAddress {
  let args = m_inet_socket_address__new_string_int.borrow_args(2)
  args.set_string(0, hostname)
  args.set_i32(1, port)
  let made = m_inet_socket_address__new_string_int.invoke_new(args)
  args.drop_locals()
  m_inet_socket_address__new_string_int.release_args()
  match made {
    Some(obj) => InetSocketAddress::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      InetSocketAddress::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_inet_socket_address__port : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/InetSocketAddress", b"getPort", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/InetSocketAddress#getPort()>
pub fn InetSocketAddress::port(self : InetSocketAddress) -> Int32 {
  let value = m_inet_socket_address__port.invoke_i32_0(self.0)
  value
}

///|
let m_inet_socket_address__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/InetSocketAddress", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/InetSocketAddress#toString()>
pub fn InetSocketAddress::to_string_(self : InetSocketAddress) -> String? {
  let value = m_inet_socket_address__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] InetSocketAddress::cast(
  obj : T,
) -> InetSocketAddress? {
  @JniRuntime.cast(obj.as_jobject())
}
