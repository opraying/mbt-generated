///|
/// java: java.nio.channels.GatheringByteChannel
/// shell: name only
pub struct GatheringByteChannel(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for GatheringByteChannel with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for GatheringByteChannel with fn from_jobject(
  obj,
) {
  GatheringByteChannel(obj)
}

///|
pub impl @JniRuntime.JavaObject for GatheringByteChannel with fn static_class_name() {
  Some(b"java/nio/channels/GatheringByteChannel")
}

///|
pub impl Eq for GatheringByteChannel with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for GatheringByteChannel with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for GatheringByteChannel with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend GatheringByteChannel with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend GatheringByteChannel with Eq::{equal, not_equal}

///|
pub extend GatheringByteChannel with Hash::{hash_combine, hash}

///|
pub extend GatheringByteChannel with Show::{output, to_string}

///|
pub impl @debug.Debug for GatheringByteChannel with fn to_repr(self) {
  @debug.Repr::opaque_(
    "GatheringByteChannel",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend GatheringByteChannel with @debug.Debug::{to_repr}

///|
pub(open) trait IsGatheringByteChannel {
  fn as_gathering_byte_channel(Self) -> GatheringByteChannel
}

///|
pub impl IsGatheringByteChannel for GatheringByteChannel with fn as_gathering_byte_channel(
  self,
) {
  self
}

///|
pub extend GatheringByteChannel with IsGatheringByteChannel::{
  as_gathering_byte_channel,
}

///|
pub impl IsChannel for GatheringByteChannel with fn as_channel(self) {
  Channel::from_jobject(self.0)
}

///|
pub extend GatheringByteChannel with IsChannel::{as_channel}

///|
pub impl IsWritableByteChannel for GatheringByteChannel with fn as_writable_byte_channel(
  self,
) {
  WritableByteChannel::from_jobject(self.0)
}

///|
pub extend GatheringByteChannel with IsWritableByteChannel::{
  as_writable_byte_channel,
}
