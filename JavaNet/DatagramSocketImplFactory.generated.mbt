///|
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocketImplFactory>
/// java: java.net.DatagramSocketImplFactory
pub struct DatagramSocketImplFactory(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DatagramSocketImplFactory with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DatagramSocketImplFactory with fn from_jobject(
  obj,
) {
  DatagramSocketImplFactory(obj)
}

///|
pub impl @JniRuntime.JavaObject for DatagramSocketImplFactory with fn static_class_name() {
  Some(b"java/net/DatagramSocketImplFactory")
}

///|
pub impl Eq for DatagramSocketImplFactory with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DatagramSocketImplFactory with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DatagramSocketImplFactory with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DatagramSocketImplFactory with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DatagramSocketImplFactory with Eq::{equal, not_equal}

///|
pub extend DatagramSocketImplFactory with Hash::{hash_combine, hash}

///|
pub extend DatagramSocketImplFactory with Show::{output, to_string}

///|
pub impl @debug.Debug for DatagramSocketImplFactory with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DatagramSocketImplFactory",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DatagramSocketImplFactory with @debug.Debug::{to_repr}

///|
pub(open) trait IsDatagramSocketImplFactory {
  fn as_datagram_socket_impl_factory(Self) -> DatagramSocketImplFactory
}

///|
pub impl IsDatagramSocketImplFactory for DatagramSocketImplFactory with fn as_datagram_socket_impl_factory(
  self,
) {
  self
}

///|
pub extend DatagramSocketImplFactory with IsDatagramSocketImplFactory::{
  as_datagram_socket_impl_factory,
}

///|
pub impl @JavaLang.IsObject for DatagramSocketImplFactory with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DatagramSocketImplFactory with @JavaLang.IsObject::{as_object}

///|
let m_datagram_socket_impl_factory__create_datagram_socket_impl : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/DatagramSocketImplFactory", b"createDatagramSocketImpl", b"()Ljava/net/DatagramSocketImpl;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocketImplFactory#createDatagramSocketImpl()>
pub fn DatagramSocketImplFactory::create_datagram_socket_impl(
  self : DatagramSocketImplFactory,
) -> DatagramSocketImpl? {
  let value = m_datagram_socket_impl_factory__create_datagram_socket_impl.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(DatagramSocketImpl::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DatagramSocketImplFactory::cast(
  obj : T,
) -> DatagramSocketImplFactory? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `java.net.DatagramSocketImplFactory.createDatagramSocketImpl`.
pub fn DatagramSocketImplFactory::implement(
  create_datagram_socket_impl : () -> DatagramSocketImpl? raise?,
) -> DatagramSocketImplFactory raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"java/net/DatagramSocketImplFactory"],
    (__sig, _args) => {
      if __sig == "createDatagramSocketImpl()Ljava/net/DatagramSocketImpl;" {
        match create_datagram_socket_impl() {
          None => None
          Some(__v) => Some(__v.as_jobject())
        }
      } else {
        None
      }
    },
  )
  DatagramSocketImplFactory::from_jobject(__proxy)
}
