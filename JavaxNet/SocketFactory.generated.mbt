///|
/// java: javax.net.SocketFactory
/// shell: name only
pub struct SocketFactory(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SocketFactory with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SocketFactory with fn from_jobject(obj) {
  SocketFactory(obj)
}

///|
pub impl @JniRuntime.JavaObject for SocketFactory with fn static_class_name() {
  Some(b"javax/net/SocketFactory")
}

///|
pub impl Eq for SocketFactory with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SocketFactory with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SocketFactory with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SocketFactory with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SocketFactory with Eq::{equal, not_equal}

///|
pub extend SocketFactory with Hash::{hash_combine, hash}

///|
pub extend SocketFactory with Show::{output, to_string}

///|
pub impl @debug.Debug for SocketFactory with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SocketFactory",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SocketFactory with @debug.Debug::{to_repr}

///|
pub(open) trait IsSocketFactory {
  fn as_socket_factory(Self) -> SocketFactory
}

///|
pub impl IsSocketFactory for SocketFactory with fn as_socket_factory(self) {
  self
}

///|
pub extend SocketFactory with IsSocketFactory::{as_socket_factory}
