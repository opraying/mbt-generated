/// java: javax.net.ServerSocketFactory
/// shell: name only
pub struct ServerSocketFactory(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for ServerSocketFactory with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for ServerSocketFactory with from_jobject(obj) {
  ServerSocketFactory(obj)
}

pub impl @JniRuntime.JavaObject for ServerSocketFactory with static_class_name() {
  Some(b"javax/net/ServerSocketFactory")
}

pub impl Eq for ServerSocketFactory with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for ServerSocketFactory with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for ServerSocketFactory with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend ServerSocketFactory with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend ServerSocketFactory with Eq::{equal, not_equal}

pub extend ServerSocketFactory with Hash::{hash_combine, hash}

pub extend ServerSocketFactory with Show::{output, to_string}

pub impl @debug.Debug for ServerSocketFactory with to_repr(self) {
  @debug.Repr::opaque_("ServerSocketFactory", @debug.Repr::literal(self.0.to_string()))
}

pub extend ServerSocketFactory with @debug.Debug::{to_repr}

pub(open) trait IsServerSocketFactory {
  as_server_socket_factory(Self) -> ServerSocketFactory
}

pub impl IsServerSocketFactory for ServerSocketFactory with as_server_socket_factory(self) {
  self
}

pub extend ServerSocketFactory with IsServerSocketFactory::{as_server_socket_factory}

