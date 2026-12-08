///|
/// Docs: <https://developer.android.com/reference/java/net/NetworkInterface>
/// java: java.net.NetworkInterface
pub struct NetworkInterface(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NetworkInterface with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NetworkInterface with fn from_jobject(obj) {
  NetworkInterface(obj)
}

///|
pub impl @JniRuntime.JavaObject for NetworkInterface with fn static_class_name() {
  Some(b"java/net/NetworkInterface")
}

///|
pub impl Eq for NetworkInterface with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NetworkInterface with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NetworkInterface with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NetworkInterface with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NetworkInterface with Eq::{equal, not_equal}

///|
pub extend NetworkInterface with Hash::{hash_combine, hash}

///|
pub extend NetworkInterface with Show::{output, to_string}

///|
pub impl @debug.Debug for NetworkInterface with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NetworkInterface",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NetworkInterface with @debug.Debug::{to_repr}

///|
pub(open) trait IsNetworkInterface {
  fn as_network_interface(Self) -> NetworkInterface
}

///|
pub impl IsNetworkInterface for NetworkInterface with fn as_network_interface(
  self,
) {
  self
}

///|
pub extend NetworkInterface with IsNetworkInterface::{as_network_interface}

///|
pub impl @JavaLang.IsObject for NetworkInterface with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NetworkInterface with @JavaLang.IsObject::{as_object}

///|
let m_network_interface__display_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/NetworkInterface", b"getDisplayName", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/NetworkInterface#getDisplayName()>
pub fn NetworkInterface::display_name(self : NetworkInterface) -> String? {
  let value = m_network_interface__display_name.invoke_string_0(self.0)
  value
}

///|
let m_network_interface__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/NetworkInterface", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/NetworkInterface#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] NetworkInterface::equals(
  self : NetworkInterface,
  obj : T,
) -> Bool {
  let value = m_network_interface__equals.invoke_bool_obj(
    self.0,
    obj.as_object().as_jobject(),
  )
  value
}

///|
let m_network_interface__get_by_index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/NetworkInterface", b"getByIndex", b"(I)Ljava/net/NetworkInterface;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/NetworkInterface#getByIndex(int)>
pub fn NetworkInterface::get_by_index(
  index : Int32,
) -> NetworkInterface? raise @JniRuntime.JniError {
  let value = m_network_interface__get_by_index.invoke_static_obj_i32(index)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(NetworkInterface::from_jobject(obj))
  }
}

///|
let m_network_interface__get_by_inet_address : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/NetworkInterface", b"getByInetAddress", b"(Ljava/net/InetAddress;)Ljava/net/NetworkInterface;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/NetworkInterface#getByInetAddress(java.net.InetAddress)>
pub fn[T : IsInetAddress] NetworkInterface::get_by_inet_address(
  addr : T,
) -> NetworkInterface? raise @JniRuntime.JniError {
  let value = m_network_interface__get_by_inet_address.invoke_static_obj_obj(
    addr.as_inet_address().as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(NetworkInterface::from_jobject(obj))
  }
}

///|
let m_network_interface__get_by_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/NetworkInterface", b"getByName", b"(Ljava/lang/String;)Ljava/net/NetworkInterface;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/NetworkInterface#getByName(java.lang.String)>
pub fn NetworkInterface::get_by_name(
  name : String,
) -> NetworkInterface? raise @JniRuntime.JniError {
  let args = m_network_interface__get_by_name.borrow_args(1)
  args.set_string(0, name)
  let value = m_network_interface__get_by_name.invoke_static_obj(args)
  args.drop_locals()
  m_network_interface__get_by_name.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(NetworkInterface::from_jobject(obj))
  }
}

///|
let m_network_interface__hardware_address : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/NetworkInterface", b"getHardwareAddress", b"()[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/NetworkInterface#getHardwareAddress()>
pub fn NetworkInterface::hardware_address(
  self : NetworkInterface,
) -> @JniRuntime.JByteArray? raise @JniRuntime.JniError {
  let value = m_network_interface__hardware_address.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_network_interface__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/NetworkInterface", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/NetworkInterface#hashCode()>
pub fn NetworkInterface::hash_code(self : NetworkInterface) -> Int32 {
  let value = m_network_interface__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_network_interface__index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/NetworkInterface", b"getIndex", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/NetworkInterface#getIndex()>
pub fn NetworkInterface::index(self : NetworkInterface) -> Int32 {
  let value = m_network_interface__index.invoke_i32_0(self.0)
  value
}

///|
let m_network_interface__inet_addresses : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/NetworkInterface", b"getInetAddresses", b"()Ljava/util/Enumeration;",
  false,
)

///|
/// signature: ()Ljava/util/Enumeration<Ljava/net/InetAddress;>;
/// Docs: <https://developer.android.com/reference/java/net/NetworkInterface#getInetAddresses()>
pub fn NetworkInterface::inet_addresses(
  self : NetworkInterface,
) -> @JavaUtil.Enumeration[InetAddress]? {
  let value = m_network_interface__inet_addresses.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Enumeration::from_jobject(obj))
  }
}

///|
let m_network_interface__interface_addresses : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/NetworkInterface", b"getInterfaceAddresses", b"()Ljava/util/List;",
  false,
)

///|
/// signature: ()Ljava/util/List<Ljava/net/InterfaceAddress;>;
/// Docs: <https://developer.android.com/reference/java/net/NetworkInterface#getInterfaceAddresses()>
pub fn NetworkInterface::interface_addresses(
  self : NetworkInterface,
) -> @JavaUtil.List[InterfaceAddress]? {
  let value = m_network_interface__interface_addresses.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
let m_network_interface__is_loopback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/NetworkInterface", b"isLoopback", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/NetworkInterface#isLoopback()>
pub fn NetworkInterface::is_loopback(
  self : NetworkInterface,
) -> Bool raise @JniRuntime.JniError {
  let value = m_network_interface__is_loopback.invoke_bool_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_network_interface__is_point_to_point : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/NetworkInterface", b"isPointToPoint", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/NetworkInterface#isPointToPoint()>
pub fn NetworkInterface::is_point_to_point(
  self : NetworkInterface,
) -> Bool raise @JniRuntime.JniError {
  let value = m_network_interface__is_point_to_point.invoke_bool_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_network_interface__is_up : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/NetworkInterface", b"isUp", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/NetworkInterface#isUp()>
pub fn NetworkInterface::is_up(
  self : NetworkInterface,
) -> Bool raise @JniRuntime.JniError {
  let value = m_network_interface__is_up.invoke_bool_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_network_interface__is_virtual : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/NetworkInterface", b"isVirtual", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/NetworkInterface#isVirtual()>
pub fn NetworkInterface::is_virtual(self : NetworkInterface) -> Bool {
  let value = m_network_interface__is_virtual.invoke_bool_0(self.0)
  value
}

///|
let m_network_interface__mtu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/NetworkInterface", b"getMTU", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/NetworkInterface#getMTU()>
pub fn NetworkInterface::mtu(
  self : NetworkInterface,
) -> Int32 raise @JniRuntime.JniError {
  let value = m_network_interface__mtu.invoke_i32_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_network_interface__name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/NetworkInterface", b"getName", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/NetworkInterface#getName()>
pub fn NetworkInterface::name(self : NetworkInterface) -> String? {
  let value = m_network_interface__name.invoke_string_0(self.0)
  value
}

///|
let m_network_interface__network_interfaces : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/NetworkInterface", b"getNetworkInterfaces", b"()Ljava/util/Enumeration;",
  true,
)

///|
/// signature: ()Ljava/util/Enumeration<Ljava/net/NetworkInterface;>;
/// Docs: <https://developer.android.com/reference/java/net/NetworkInterface#getNetworkInterfaces()>
pub fn NetworkInterface::network_interfaces() -> @JavaUtil.Enumeration[
  NetworkInterface,
]? raise @JniRuntime.JniError {
  let value = m_network_interface__network_interfaces.invoke_static_obj_0()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Enumeration::from_jobject(obj))
  }
}

///|
let m_network_interface__parent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/NetworkInterface", b"getParent", b"()Ljava/net/NetworkInterface;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/NetworkInterface#getParent()>
pub fn NetworkInterface::parent(self : NetworkInterface) -> NetworkInterface? {
  let value = m_network_interface__parent.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(NetworkInterface::from_jobject(obj))
  }
}

///|
let m_network_interface__sub_interfaces : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/NetworkInterface", b"getSubInterfaces", b"()Ljava/util/Enumeration;",
  false,
)

///|
/// signature: ()Ljava/util/Enumeration<Ljava/net/NetworkInterface;>;
/// Docs: <https://developer.android.com/reference/java/net/NetworkInterface#getSubInterfaces()>
pub fn NetworkInterface::sub_interfaces(
  self : NetworkInterface,
) -> @JavaUtil.Enumeration[NetworkInterface]? {
  let value = m_network_interface__sub_interfaces.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Enumeration::from_jobject(obj))
  }
}

///|
let m_network_interface__supports_multicast : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/NetworkInterface", b"supportsMulticast", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/NetworkInterface#supportsMulticast()>
pub fn NetworkInterface::supports_multicast(
  self : NetworkInterface,
) -> Bool raise @JniRuntime.JniError {
  let value = m_network_interface__supports_multicast.invoke_bool_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_network_interface__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/NetworkInterface", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/NetworkInterface#toString()>
pub fn NetworkInterface::to_string_(self : NetworkInterface) -> String? {
  let value = m_network_interface__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] NetworkInterface::cast(
  obj : T,
) -> NetworkInterface? {
  @JniRuntime.cast(obj.as_jobject())
}
