///|
/// Docs: <https://developer.android.com/reference/java/net/SocketImplFactory>
/// java: java.net.SocketImplFactory
pub struct SocketImplFactory(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SocketImplFactory with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SocketImplFactory with fn from_jobject(obj) {
  SocketImplFactory(obj)
}

///|
pub impl @JniRuntime.JavaObject for SocketImplFactory with fn static_class_name() {
  Some(b"java/net/SocketImplFactory")
}

///|
pub impl Eq for SocketImplFactory with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SocketImplFactory with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SocketImplFactory with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SocketImplFactory with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SocketImplFactory with Eq::{equal, not_equal}

///|
pub extend SocketImplFactory with Hash::{hash_combine, hash}

///|
pub extend SocketImplFactory with Show::{output, to_string}

///|
pub impl @debug.Debug for SocketImplFactory with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SocketImplFactory",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SocketImplFactory with @debug.Debug::{to_repr}

///|
pub(open) trait IsSocketImplFactory {
  fn as_socket_impl_factory(Self) -> SocketImplFactory
}

///|
pub impl IsSocketImplFactory for SocketImplFactory with fn as_socket_impl_factory(
  self,
) {
  self
}

///|
pub extend SocketImplFactory with IsSocketImplFactory::{as_socket_impl_factory}

///|
pub impl @JavaLang.IsObject for SocketImplFactory with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SocketImplFactory with @JavaLang.IsObject::{as_object}

///|
let m_socket_impl_factory__create_socket_impl : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/SocketImplFactory", b"createSocketImpl", b"()Ljava/net/SocketImpl;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/SocketImplFactory#createSocketImpl()>
pub fn SocketImplFactory::create_socket_impl(
  self : SocketImplFactory,
) -> SocketImpl? {
  let value = m_socket_impl_factory__create_socket_impl.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(SocketImpl::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] SocketImplFactory::cast(
  obj : T,
) -> SocketImplFactory? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `java.net.SocketImplFactory.createSocketImpl`.
pub fn SocketImplFactory::implement(
  create_socket_impl : () -> SocketImpl? raise?,
) -> SocketImplFactory raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"java/net/SocketImplFactory"], (
    __sig,
    _args,
  ) => {
    if __sig == "createSocketImpl()Ljava/net/SocketImpl;" {
      match create_socket_impl() {
        None => None
        Some(__v) => Some(__v.as_jobject())
      }
    } else {
      None
    }
  })
  SocketImplFactory::from_jobject(__proxy)
}
