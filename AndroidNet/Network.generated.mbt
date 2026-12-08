///|
/// Identifies a `Network`.
/// Docs: <https://developer.android.com/reference/android/net/Network>
/// java: android.net.Network
pub struct Network(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Network with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Network with fn from_jobject(obj) {
  Network(obj)
}

///|
pub impl @JniRuntime.JavaObject for Network with fn static_class_name() {
  Some(b"android/net/Network")
}

///|
pub impl Eq for Network with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Network with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Network with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Network with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Network with Eq::{equal, not_equal}

///|
pub extend Network with Hash::{hash_combine, hash}

///|
pub extend Network with Show::{output, to_string}

///|
pub impl @debug.Debug for Network with fn to_repr(self) {
  @debug.Repr::opaque_("Network", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Network with @debug.Debug::{to_repr}

///|
pub(open) trait IsNetwork {
  fn as_network(Self) -> Network
}

///|
pub impl IsNetwork for Network with fn as_network(self) {
  self
}

///|
pub extend Network with IsNetwork::{as_network}

///|
pub impl @AndroidOs.IsParcelable for Network with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend Network with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for Network with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Network with @JavaLang.IsObject::{as_object}

///|
let f_network__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/net/Network", b"CREATOR", b"Landroid/os/Parcelable$Creator;", true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/net/Network;>;
/// Docs: <https://developer.android.com/reference/android/net/Network#CREATOR>
pub fn Network::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_network__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
let m_network__bind_socket : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Network", b"bindSocket", b"(Ljava/net/Socket;)V", false,
)

///|
/// Binds the specified `Socket` to this `Network`.
/// Docs: <https://developer.android.com/reference/android/net/Network#bindSocket(java.net.Socket)>
pub fn[T : @JavaNet.IsSocket] Network::bind_socket(
  self : Network,
  socket : T,
) -> Unit raise @JniRuntime.JniError {
  m_network__bind_socket.invoke_void_obj(
    self.0,
    socket.as_socket().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_network__bind_socket_datagram_socket : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Network", b"bindSocket", b"(Ljava/net/DatagramSocket;)V", false,
)

///|
/// Binds the specified `DatagramSocket` to this `Network`.
/// Docs: <https://developer.android.com/reference/android/net/Network#bindSocket(java.net.DatagramSocket)>
pub fn[T : @JavaNet.IsDatagramSocket] Network::bind_socket_datagram_socket(
  self : Network,
  socket : T,
) -> Unit raise @JniRuntime.JniError {
  m_network__bind_socket_datagram_socket.invoke_void_obj(
    self.0,
    socket.as_datagram_socket().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_network__bind_socket_file_descriptor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Network", b"bindSocket", b"(Ljava/io/FileDescriptor;)V", false,
)

///|
/// Binds the specified `FileDescriptor` to this `Network`.
/// Docs: <https://developer.android.com/reference/android/net/Network#bindSocket(java.io.FileDescriptor)>
pub fn[T : @JavaIo.IsFileDescriptor] Network::bind_socket_file_descriptor(
  self : Network,
  fd : T,
) -> Unit raise @JniRuntime.JniError {
  m_network__bind_socket_file_descriptor.invoke_void_obj(
    self.0,
    fd.as_file_descriptor().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_network__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Network", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/Network#describeContents()>
pub fn Network::describe_contents(self : Network) -> Int32 {
  let value = m_network__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_network__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Network", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/Network#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Network::equals(
  self : Network,
  obj : T?,
) -> Bool {
  let held0 = match obj {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_network__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_network__from_network_handle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Network", b"fromNetworkHandle", b"(J)Landroid/net/Network;", true,
)

///|
/// Returns a `Network` object given a handle returned from `#getNetworkHandle`.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/Network#fromNetworkHandle(long)>
pub fn Network::from_network_handle(
  network_handle : Int64,
) -> Network? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_network__from_network_handle.borrow_args(1)
  args.set_i64(0, network_handle)
  let value = m_network__from_network_handle.invoke_static_obj(args)
  m_network__from_network_handle.release_args()
  match value {
    None => None
    Some(obj) => Some(Network::from_jobject(obj))
  }
}

///|
pub fn Network::from_network_handle_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_network__get_all_by_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Network", b"getAllByName", b"(Ljava/lang/String;)[Ljava/net/InetAddress;",
  false,
)

///|
/// Operates the same as `InetAddress.getAllByName` except that host resolution is done on this network.
/// Docs: <https://developer.android.com/reference/android/net/Network#getAllByName(java.lang.String)>
pub fn Network::get_all_by_name(
  self : Network,
  host : String,
) -> @JniRuntime.JObjectArray[@JavaNet.InetAddress]? raise @JniRuntime.JniError {
  let args = m_network__get_all_by_name.borrow_args(1)
  args.set_string(0, host)
  let value = m_network__get_all_by_name.invoke_obj(self.0, args)
  args.drop_locals()
  m_network__get_all_by_name.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_network__get_by_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Network", b"getByName", b"(Ljava/lang/String;)Ljava/net/InetAddress;",
  false,
)

///|
/// Operates the same as `InetAddress.getByName` except that host resolution is done on this network.
/// Docs: <https://developer.android.com/reference/android/net/Network#getByName(java.lang.String)>
pub fn Network::get_by_name(
  self : Network,
  host : String,
) -> @JavaNet.InetAddress? raise @JniRuntime.JniError {
  let args = m_network__get_by_name.borrow_args(1)
  args.set_string(0, host)
  let value = m_network__get_by_name.invoke_obj(self.0, args)
  args.drop_locals()
  m_network__get_by_name.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaNet.InetAddress::from_jobject(obj))
  }
}

///|
let m_network__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Network", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/Network#hashCode()>
pub fn Network::hash_code(self : Network) -> Int32 {
  let value = m_network__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_network__network_handle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Network", b"getNetworkHandle", b"()J", false,
)

///|
/// Returns a handle representing this `Network`, for use with the NDK API.
/// Docs: <https://developer.android.com/reference/android/net/Network#getNetworkHandle()>
pub fn Network::network_handle(self : Network) -> Int64 {
  let value = m_network__network_handle.invoke_i64_0(self.0)
  value
}

///|
let m_network__open_connection : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Network", b"openConnection", b"(Ljava/net/URL;)Ljava/net/URLConnection;",
  false,
)

///|
/// Opens the specified `URL` on this `Network`, such that all traffic will be sent on this Network.
/// Docs: <https://developer.android.com/reference/android/net/Network#openConnection(java.net.URL)>
pub fn[T : @JavaNet.IsURL] Network::open_connection(
  self : Network,
  url : T,
) -> @JavaNet.URLConnection? raise @JniRuntime.JniError {
  let value = m_network__open_connection.invoke_obj_obj(
    self.0,
    url.as_url().as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaNet.URLConnection::from_jobject(obj))
  }
}

///|
let m_network__open_connection_proxy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Network", b"openConnection", b"(Ljava/net/URL;Ljava/net/Proxy;)Ljava/net/URLConnection;",
  false,
)

///|
/// Opens the specified `URL` on this `Network`, such that all traffic will be sent on this Network.
/// Docs: <https://developer.android.com/reference/android/net/Network#openConnection(java.net.URL,%20java.net.Proxy)>
pub fn[T0 : @JavaNet.IsURL, T1 : @JavaNet.IsProxy] Network::open_connection_proxy(
  self : Network,
  url : T0,
  proxy : T1,
) -> @JavaNet.URLConnection? raise @JniRuntime.JniError {
  let value = m_network__open_connection_proxy.invoke_obj_obj_obj(
    self.0,
    url.as_url().as_jobject(),
    proxy.as_proxy().as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaNet.URLConnection::from_jobject(obj))
  }
}

///|
let m_network__socket_factory : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Network", b"getSocketFactory", b"()Ljavax/net/SocketFactory;", false,
)

///|
/// Returns a `SocketFactory` bound to this network.
/// Docs: <https://developer.android.com/reference/android/net/Network#getSocketFactory()>
pub fn Network::socket_factory(self : Network) -> @JavaxNet.SocketFactory? {
  let value = m_network__socket_factory.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaxNet.SocketFactory::from_jobject(obj))
  }
}

///|
let m_network__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Network", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/Network#toString()>
pub fn Network::to_string_(self : Network) -> String? {
  let value = m_network__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_network__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Network", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/Network#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] Network::write_to_parcel(
  self : Network,
  dest : T,
  flags : Int32,
) -> Unit {
  m_network__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] Network::cast(obj : T) -> Network? {
  @JniRuntime.cast(obj.as_jobject())
}
