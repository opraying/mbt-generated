///|
/// Docs: <https://developer.android.com/reference/java/net/DatagramPacket>
/// java: java.net.DatagramPacket
pub struct DatagramPacket(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DatagramPacket with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DatagramPacket with fn from_jobject(obj) {
  DatagramPacket(obj)
}

///|
pub impl @JniRuntime.JavaObject for DatagramPacket with fn static_class_name() {
  Some(b"java/net/DatagramPacket")
}

///|
pub impl Eq for DatagramPacket with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DatagramPacket with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DatagramPacket with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DatagramPacket with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DatagramPacket with Eq::{equal, not_equal}

///|
pub extend DatagramPacket with Hash::{hash_combine, hash}

///|
pub extend DatagramPacket with Show::{output, to_string}

///|
pub impl @debug.Debug for DatagramPacket with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DatagramPacket",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DatagramPacket with @debug.Debug::{to_repr}

///|
pub(open) trait IsDatagramPacket {
  fn as_datagram_packet(Self) -> DatagramPacket
}

///|
pub impl IsDatagramPacket for DatagramPacket with fn as_datagram_packet(self) {
  self
}

///|
pub extend DatagramPacket with IsDatagramPacket::{as_datagram_packet}

///|
pub impl @JavaLang.IsObject for DatagramPacket with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DatagramPacket with @JavaLang.IsObject::{as_object}

///|
let m_datagram_packet__address : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/DatagramPacket", b"getAddress", b"()Ljava/net/InetAddress;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/DatagramPacket#getAddress()>
pub fn DatagramPacket::address(self : DatagramPacket) -> InetAddress? {
  let value = m_datagram_packet__address.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(InetAddress::from_jobject(obj))
  }
}

///|
let m_datagram_packet__data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/DatagramPacket", b"getData", b"()[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/DatagramPacket#getData()>
pub fn DatagramPacket::data(self : DatagramPacket) -> @JniRuntime.JByteArray? {
  let value = m_datagram_packet__data.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_datagram_packet__length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/DatagramPacket", b"getLength", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/DatagramPacket#getLength()>
pub fn DatagramPacket::length(self : DatagramPacket) -> Int32 {
  let value = m_datagram_packet__length.invoke_i32_0(self.0)
  value
}

///|
let m_datagram_packet__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/DatagramPacket", b"<init>", b"([BI)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/DatagramPacket#DatagramPacket(byte[],%20int)>
pub fn DatagramPacket::new(
  buf : @JniRuntime.JByteArray,
  length : Int32,
) -> DatagramPacket {
  let args = m_datagram_packet__new.borrow_args(2)
  let held0 = buf.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, length)
  let made = m_datagram_packet__new.invoke_new(args)
  m_datagram_packet__new.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => DatagramPacket::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DatagramPacket::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_datagram_packet__new_inet_address_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/DatagramPacket", b"<init>", b"([BILjava/net/InetAddress;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/DatagramPacket#DatagramPacket(byte[],%20int,%20java.net.InetAddress,%20int)>
pub fn[T : IsInetAddress] DatagramPacket::new_inet_address_int(
  buf : @JniRuntime.JByteArray,
  length : Int32,
  address : T,
  port : Int32,
) -> DatagramPacket {
  let args = m_datagram_packet__new_inet_address_int.borrow_args(4)
  let held0 = buf.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, length)
  let held2 = address.as_inet_address().as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, port)
  let made = m_datagram_packet__new_inet_address_int.invoke_new(args)
  m_datagram_packet__new_inet_address_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => DatagramPacket::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DatagramPacket::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_datagram_packet__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/DatagramPacket", b"<init>", b"([BII)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/DatagramPacket#DatagramPacket(byte[],%20int,%20int)>
pub fn DatagramPacket::new_int(
  buf : @JniRuntime.JByteArray,
  offset : Int32,
  length : Int32,
) -> DatagramPacket {
  let args = m_datagram_packet__new_int.borrow_args(3)
  let held0 = buf.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  args.set_i32(2, length)
  let made = m_datagram_packet__new_int.invoke_new(args)
  m_datagram_packet__new_int.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => DatagramPacket::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DatagramPacket::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_datagram_packet__new_int_inet_address_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/DatagramPacket", b"<init>", b"([BIILjava/net/InetAddress;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/DatagramPacket#DatagramPacket(byte[],%20int,%20int,%20java.net.InetAddress,%20int)>
pub fn[T : IsInetAddress] DatagramPacket::new_int_inet_address_int(
  buf : @JniRuntime.JByteArray,
  offset : Int32,
  length : Int32,
  address : T,
  port : Int32,
) -> DatagramPacket {
  let args = m_datagram_packet__new_int_inet_address_int.borrow_args(5)
  let held0 = buf.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  args.set_i32(2, length)
  let held3 = address.as_inet_address().as_jobject()
  args.set_obj(3, held3)
  args.set_i32(4, port)
  let made = m_datagram_packet__new_int_inet_address_int.invoke_new(args)
  m_datagram_packet__new_int_inet_address_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  match made {
    Some(obj) => DatagramPacket::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DatagramPacket::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_datagram_packet__new_int_socket_address : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/DatagramPacket", b"<init>", b"([BIILjava/net/SocketAddress;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/DatagramPacket#DatagramPacket(byte[],%20int,%20int,%20java.net.SocketAddress)>
pub fn[T : IsSocketAddress] DatagramPacket::new_int_socket_address(
  buf : @JniRuntime.JByteArray,
  offset : Int32,
  length : Int32,
  address : T,
) -> DatagramPacket {
  let args = m_datagram_packet__new_int_socket_address.borrow_args(4)
  let held0 = buf.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  args.set_i32(2, length)
  let held3 = address.as_socket_address().as_jobject()
  args.set_obj(3, held3)
  let made = m_datagram_packet__new_int_socket_address.invoke_new(args)
  m_datagram_packet__new_int_socket_address.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  match made {
    Some(obj) => DatagramPacket::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DatagramPacket::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_datagram_packet__new_socket_address : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/DatagramPacket", b"<init>", b"([BILjava/net/SocketAddress;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/DatagramPacket#DatagramPacket(byte[],%20int,%20java.net.SocketAddress)>
pub fn[T : IsSocketAddress] DatagramPacket::new_socket_address(
  buf : @JniRuntime.JByteArray,
  length : Int32,
  address : T,
) -> DatagramPacket {
  let args = m_datagram_packet__new_socket_address.borrow_args(3)
  let held0 = buf.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, length)
  let held2 = address.as_socket_address().as_jobject()
  args.set_obj(2, held2)
  let made = m_datagram_packet__new_socket_address.invoke_new(args)
  m_datagram_packet__new_socket_address.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => DatagramPacket::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DatagramPacket::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_datagram_packet__offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/DatagramPacket", b"getOffset", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/DatagramPacket#getOffset()>
pub fn DatagramPacket::offset(self : DatagramPacket) -> Int32 {
  let value = m_datagram_packet__offset.invoke_i32_0(self.0)
  value
}

///|
let m_datagram_packet__port : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/DatagramPacket", b"getPort", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/DatagramPacket#getPort()>
pub fn DatagramPacket::port(self : DatagramPacket) -> Int32 {
  let value = m_datagram_packet__port.invoke_i32_0(self.0)
  value
}

///|
let m_datagram_packet__set_address : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/DatagramPacket", b"setAddress", b"(Ljava/net/InetAddress;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/DatagramPacket#setAddress(java.net.InetAddress)>
pub fn[T : IsInetAddress] DatagramPacket::set_address(
  self : DatagramPacket,
  iaddr : T,
) -> Unit {
  m_datagram_packet__set_address.invoke_void_obj(
    self.0,
    iaddr.as_inet_address().as_jobject(),
  )
}

///|
let m_datagram_packet__set_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/DatagramPacket", b"setData", b"([B)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/DatagramPacket#setData(byte[])>
pub fn DatagramPacket::set_data(
  self : DatagramPacket,
  buf : @JniRuntime.JByteArray,
) -> Unit {
  m_datagram_packet__set_data.invoke_void_obj(self.0, buf.as_jobject())
}

///|
let m_datagram_packet__set_data_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/DatagramPacket", b"setData", b"([BII)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/DatagramPacket#setData(byte[],%20int,%20int)>
pub fn DatagramPacket::set_data_int_int(
  self : DatagramPacket,
  buf : @JniRuntime.JByteArray,
  offset : Int32,
  length : Int32,
) -> Unit {
  m_datagram_packet__set_data_int_int.invoke_void_obj_i32_i32(
    self.0,
    buf.as_jobject(),
    offset,
    length,
  )
}

///|
let m_datagram_packet__set_length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/DatagramPacket", b"setLength", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/DatagramPacket#setLength(int)>
pub fn DatagramPacket::set_length(
  self : DatagramPacket,
  length : Int32,
) -> Unit {
  m_datagram_packet__set_length.invoke_void_i32(self.0, length)
}

///|
let m_datagram_packet__set_port : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/DatagramPacket", b"setPort", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/DatagramPacket#setPort(int)>
pub fn DatagramPacket::set_port(self : DatagramPacket, iport : Int32) -> Unit {
  m_datagram_packet__set_port.invoke_void_i32(self.0, iport)
}

///|
let m_datagram_packet__set_socket_address : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/DatagramPacket", b"setSocketAddress", b"(Ljava/net/SocketAddress;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/DatagramPacket#setSocketAddress(java.net.SocketAddress)>
pub fn[T : IsSocketAddress] DatagramPacket::set_socket_address(
  self : DatagramPacket,
  address : T,
) -> Unit {
  m_datagram_packet__set_socket_address.invoke_void_obj(
    self.0,
    address.as_socket_address().as_jobject(),
  )
}

///|
let m_datagram_packet__socket_address : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/DatagramPacket", b"getSocketAddress", b"()Ljava/net/SocketAddress;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/DatagramPacket#getSocketAddress()>
pub fn DatagramPacket::socket_address(self : DatagramPacket) -> SocketAddress? {
  let value = m_datagram_packet__socket_address.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(SocketAddress::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DatagramPacket::cast(
  obj : T,
) -> DatagramPacket? {
  @JniRuntime.cast(obj.as_jobject())
}
