///|
/// java: java.nio.channels.SocketChannel
/// shell: name only
pub struct SocketChannel(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SocketChannel with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SocketChannel with fn from_jobject(obj) {
  SocketChannel(obj)
}

///|
pub impl @JniRuntime.JavaObject for SocketChannel with fn static_class_name() {
  Some(b"java/nio/channels/SocketChannel")
}

///|
pub impl Eq for SocketChannel with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SocketChannel with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SocketChannel with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SocketChannel with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SocketChannel with Eq::{equal, not_equal}

///|
pub extend SocketChannel with Hash::{hash_combine, hash}

///|
pub extend SocketChannel with Show::{output, to_string}

///|
pub impl @debug.Debug for SocketChannel with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SocketChannel",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SocketChannel with @debug.Debug::{to_repr}

///|
pub(open) trait IsSocketChannel {
  fn as_socket_channel(Self) -> SocketChannel
}

///|
pub impl IsSocketChannel for SocketChannel with fn as_socket_channel(self) {
  self
}

///|
pub extend SocketChannel with IsSocketChannel::{as_socket_channel}

///|
pub impl IsByteChannel for SocketChannel with fn as_byte_channel(self) {
  ByteChannel::from_jobject(self.0)
}

///|
pub extend SocketChannel with IsByteChannel::{as_byte_channel}

///|
pub impl IsChannel for SocketChannel with fn as_channel(self) {
  Channel::from_jobject(self.0)
}

///|
pub extend SocketChannel with IsChannel::{as_channel}

///|
pub impl IsGatheringByteChannel for SocketChannel with fn as_gathering_byte_channel(
  self,
) {
  GatheringByteChannel::from_jobject(self.0)
}

///|
pub extend SocketChannel with IsGatheringByteChannel::{
  as_gathering_byte_channel,
}

///|
pub impl IsInterruptibleChannel for SocketChannel with fn as_interruptible_channel(
  self,
) {
  InterruptibleChannel::from_jobject(self.0)
}

///|
pub extend SocketChannel with IsInterruptibleChannel::{as_interruptible_channel}

///|
pub impl IsNetworkChannel for SocketChannel with fn as_network_channel(self) {
  NetworkChannel::from_jobject(self.0)
}

///|
pub extend SocketChannel with IsNetworkChannel::{as_network_channel}

///|
pub impl IsReadableByteChannel for SocketChannel with fn as_readable_byte_channel(
  self,
) {
  ReadableByteChannel::from_jobject(self.0)
}

///|
pub extend SocketChannel with IsReadableByteChannel::{as_readable_byte_channel}

///|
pub impl IsScatteringByteChannel for SocketChannel with fn as_scattering_byte_channel(
  self,
) {
  ScatteringByteChannel::from_jobject(self.0)
}

///|
pub extend SocketChannel with IsScatteringByteChannel::{
  as_scattering_byte_channel,
}

///|
pub impl IsSelectableChannel for SocketChannel with fn as_selectable_channel(
  self,
) {
  SelectableChannel::from_jobject(self.0)
}

///|
pub extend SocketChannel with IsSelectableChannel::{as_selectable_channel}

///|
pub impl IsWritableByteChannel for SocketChannel with fn as_writable_byte_channel(
  self,
) {
  WritableByteChannel::from_jobject(self.0)
}

///|
pub extend SocketChannel with IsWritableByteChannel::{as_writable_byte_channel}
