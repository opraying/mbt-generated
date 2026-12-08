///|
/// java: java.nio.channels.MulticastChannel
/// shell: name only
pub struct MulticastChannel(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MulticastChannel with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MulticastChannel with fn from_jobject(obj) {
  MulticastChannel(obj)
}

///|
pub impl @JniRuntime.JavaObject for MulticastChannel with fn static_class_name() {
  Some(b"java/nio/channels/MulticastChannel")
}

///|
pub impl Eq for MulticastChannel with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MulticastChannel with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MulticastChannel with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MulticastChannel with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MulticastChannel with Eq::{equal, not_equal}

///|
pub extend MulticastChannel with Hash::{hash_combine, hash}

///|
pub extend MulticastChannel with Show::{output, to_string}

///|
pub impl @debug.Debug for MulticastChannel with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MulticastChannel",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MulticastChannel with @debug.Debug::{to_repr}

///|
pub(open) trait IsMulticastChannel {
  fn as_multicast_channel(Self) -> MulticastChannel
}

///|
pub impl IsMulticastChannel for MulticastChannel with fn as_multicast_channel(
  self,
) {
  self
}

///|
pub extend MulticastChannel with IsMulticastChannel::{as_multicast_channel}

///|
pub impl IsChannel for MulticastChannel with fn as_channel(self) {
  Channel::from_jobject(self.0)
}

///|
pub extend MulticastChannel with IsChannel::{as_channel}

///|
pub impl IsNetworkChannel for MulticastChannel with fn as_network_channel(self) {
  NetworkChannel::from_jobject(self.0)
}

///|
pub extend MulticastChannel with IsNetworkChannel::{as_network_channel}
