///|
/// java: java.nio.channels.DatagramChannel
/// shell: name only
pub struct DatagramChannel(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DatagramChannel with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DatagramChannel with fn from_jobject(obj) {
  DatagramChannel(obj)
}

///|
pub impl @JniRuntime.JavaObject for DatagramChannel with fn static_class_name() {
  Some(b"java/nio/channels/DatagramChannel")
}

///|
pub impl Eq for DatagramChannel with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DatagramChannel with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DatagramChannel with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DatagramChannel with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DatagramChannel with Eq::{equal, not_equal}

///|
pub extend DatagramChannel with Hash::{hash_combine, hash}

///|
pub extend DatagramChannel with Show::{output, to_string}

///|
pub impl @debug.Debug for DatagramChannel with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DatagramChannel",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DatagramChannel with @debug.Debug::{to_repr}

///|
pub(open) trait IsDatagramChannel {
  fn as_datagram_channel(Self) -> DatagramChannel
}

///|
pub impl IsDatagramChannel for DatagramChannel with fn as_datagram_channel(self) {
  self
}

///|
pub extend DatagramChannel with IsDatagramChannel::{as_datagram_channel}

///|
pub impl IsByteChannel for DatagramChannel with fn as_byte_channel(self) {
  ByteChannel::from_jobject(self.0)
}

///|
pub extend DatagramChannel with IsByteChannel::{as_byte_channel}

///|
pub impl IsChannel for DatagramChannel with fn as_channel(self) {
  Channel::from_jobject(self.0)
}

///|
pub extend DatagramChannel with IsChannel::{as_channel}

///|
pub impl IsGatheringByteChannel for DatagramChannel with fn as_gathering_byte_channel(
  self,
) {
  GatheringByteChannel::from_jobject(self.0)
}

///|
pub extend DatagramChannel with IsGatheringByteChannel::{
  as_gathering_byte_channel,
}

///|
pub impl IsInterruptibleChannel for DatagramChannel with fn as_interruptible_channel(
  self,
) {
  InterruptibleChannel::from_jobject(self.0)
}

///|
pub extend DatagramChannel with IsInterruptibleChannel::{
  as_interruptible_channel,
}

///|
pub impl IsMulticastChannel for DatagramChannel with fn as_multicast_channel(
  self,
) {
  MulticastChannel::from_jobject(self.0)
}

///|
pub extend DatagramChannel with IsMulticastChannel::{as_multicast_channel}

///|
pub impl IsNetworkChannel for DatagramChannel with fn as_network_channel(self) {
  NetworkChannel::from_jobject(self.0)
}

///|
pub extend DatagramChannel with IsNetworkChannel::{as_network_channel}

///|
pub impl IsReadableByteChannel for DatagramChannel with fn as_readable_byte_channel(
  self,
) {
  ReadableByteChannel::from_jobject(self.0)
}

///|
pub extend DatagramChannel with IsReadableByteChannel::{
  as_readable_byte_channel,
}

///|
pub impl IsScatteringByteChannel for DatagramChannel with fn as_scattering_byte_channel(
  self,
) {
  ScatteringByteChannel::from_jobject(self.0)
}

///|
pub extend DatagramChannel with IsScatteringByteChannel::{
  as_scattering_byte_channel,
}

///|
pub impl IsSelectableChannel for DatagramChannel with fn as_selectable_channel(
  self,
) {
  SelectableChannel::from_jobject(self.0)
}

///|
pub extend DatagramChannel with IsSelectableChannel::{as_selectable_channel}

///|
pub impl IsWritableByteChannel for DatagramChannel with fn as_writable_byte_channel(
  self,
) {
  WritableByteChannel::from_jobject(self.0)
}

///|
pub extend DatagramChannel with IsWritableByteChannel::{
  as_writable_byte_channel,
}
