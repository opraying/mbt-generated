///|
/// java: java.nio.channels.ScatteringByteChannel
/// shell: name only
pub struct ScatteringByteChannel(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ScatteringByteChannel with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ScatteringByteChannel with fn from_jobject(
  obj,
) {
  ScatteringByteChannel(obj)
}

///|
pub impl @JniRuntime.JavaObject for ScatteringByteChannel with fn static_class_name() {
  Some(b"java/nio/channels/ScatteringByteChannel")
}

///|
pub impl Eq for ScatteringByteChannel with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ScatteringByteChannel with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ScatteringByteChannel with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ScatteringByteChannel with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ScatteringByteChannel with Eq::{equal, not_equal}

///|
pub extend ScatteringByteChannel with Hash::{hash_combine, hash}

///|
pub extend ScatteringByteChannel with Show::{output, to_string}

///|
pub impl @debug.Debug for ScatteringByteChannel with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ScatteringByteChannel",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ScatteringByteChannel with @debug.Debug::{to_repr}

///|
pub(open) trait IsScatteringByteChannel {
  fn as_scattering_byte_channel(Self) -> ScatteringByteChannel
}

///|
pub impl IsScatteringByteChannel for ScatteringByteChannel with fn as_scattering_byte_channel(
  self,
) {
  self
}

///|
pub extend ScatteringByteChannel with IsScatteringByteChannel::{
  as_scattering_byte_channel,
}

///|
pub impl IsChannel for ScatteringByteChannel with fn as_channel(self) {
  Channel::from_jobject(self.0)
}

///|
pub extend ScatteringByteChannel with IsChannel::{as_channel}

///|
pub impl IsReadableByteChannel for ScatteringByteChannel with fn as_readable_byte_channel(
  self,
) {
  ReadableByteChannel::from_jobject(self.0)
}

///|
pub extend ScatteringByteChannel with IsReadableByteChannel::{
  as_readable_byte_channel,
}
