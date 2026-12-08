///|
/// java: java.nio.channels.NetworkChannel
/// shell: name only
pub struct NetworkChannel(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NetworkChannel with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NetworkChannel with fn from_jobject(obj) {
  NetworkChannel(obj)
}

///|
pub impl @JniRuntime.JavaObject for NetworkChannel with fn static_class_name() {
  Some(b"java/nio/channels/NetworkChannel")
}

///|
pub impl Eq for NetworkChannel with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NetworkChannel with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NetworkChannel with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NetworkChannel with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NetworkChannel with Eq::{equal, not_equal}

///|
pub extend NetworkChannel with Hash::{hash_combine, hash}

///|
pub extend NetworkChannel with Show::{output, to_string}

///|
pub impl @debug.Debug for NetworkChannel with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NetworkChannel",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NetworkChannel with @debug.Debug::{to_repr}

///|
pub(open) trait IsNetworkChannel {
  fn as_network_channel(Self) -> NetworkChannel
}

///|
pub impl IsNetworkChannel for NetworkChannel with fn as_network_channel(self) {
  self
}

///|
pub extend NetworkChannel with IsNetworkChannel::{as_network_channel}

///|
pub impl IsChannel for NetworkChannel with fn as_channel(self) {
  Channel::from_jobject(self.0)
}

///|
pub extend NetworkChannel with IsChannel::{as_channel}
