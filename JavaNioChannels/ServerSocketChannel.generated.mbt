/// java: java.nio.channels.ServerSocketChannel
/// shell: name only
pub struct ServerSocketChannel(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for ServerSocketChannel with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for ServerSocketChannel with from_jobject(obj) {
  ServerSocketChannel(obj)
}

pub impl @JniRuntime.JavaObject for ServerSocketChannel with static_class_name() {
  Some(b"java/nio/channels/ServerSocketChannel")
}

pub impl Eq for ServerSocketChannel with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for ServerSocketChannel with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for ServerSocketChannel with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend ServerSocketChannel with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend ServerSocketChannel with Eq::{equal, not_equal}

pub extend ServerSocketChannel with Hash::{hash_combine, hash}

pub extend ServerSocketChannel with Show::{output, to_string}

pub impl @debug.Debug for ServerSocketChannel with to_repr(self) {
  @debug.Repr::opaque_("ServerSocketChannel", @debug.Repr::literal(self.0.to_string()))
}

pub extend ServerSocketChannel with @debug.Debug::{to_repr}

pub(open) trait IsServerSocketChannel {
  as_server_socket_channel(Self) -> ServerSocketChannel
}

pub impl IsServerSocketChannel for ServerSocketChannel with as_server_socket_channel(self) {
  self
}

pub extend ServerSocketChannel with IsServerSocketChannel::{as_server_socket_channel}

pub impl IsChannel for ServerSocketChannel with as_channel(self) {
  Channel::from_jobject(self.0)
}

pub extend ServerSocketChannel with IsChannel::{as_channel}

pub impl IsInterruptibleChannel for ServerSocketChannel with as_interruptible_channel(self) {
  InterruptibleChannel::from_jobject(self.0)
}

pub extend ServerSocketChannel with IsInterruptibleChannel::{as_interruptible_channel}

pub impl IsNetworkChannel for ServerSocketChannel with as_network_channel(self) {
  NetworkChannel::from_jobject(self.0)
}

pub extend ServerSocketChannel with IsNetworkChannel::{as_network_channel}

pub impl IsSelectableChannel for ServerSocketChannel with as_selectable_channel(self) {
  SelectableChannel::from_jobject(self.0)
}

pub extend ServerSocketChannel with IsSelectableChannel::{as_selectable_channel}

