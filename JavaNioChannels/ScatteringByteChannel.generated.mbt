/// java: java.nio.channels.ScatteringByteChannel
/// shell: name only
pub struct ScatteringByteChannel(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for ScatteringByteChannel with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for ScatteringByteChannel with from_jobject(obj) {
  ScatteringByteChannel(obj)
}

pub impl @JniRuntime.JavaObject for ScatteringByteChannel with static_class_name() {
  Some(b"java/nio/channels/ScatteringByteChannel")
}

pub impl Eq for ScatteringByteChannel with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for ScatteringByteChannel with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for ScatteringByteChannel with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend ScatteringByteChannel with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend ScatteringByteChannel with Eq::{equal, not_equal}

pub extend ScatteringByteChannel with Hash::{hash_combine, hash}

pub extend ScatteringByteChannel with Show::{output, to_string}

pub impl @debug.Debug for ScatteringByteChannel with to_repr(self) {
  @debug.Repr::opaque_("ScatteringByteChannel", @debug.Repr::literal(self.0.to_string()))
}

pub extend ScatteringByteChannel with @debug.Debug::{to_repr}

pub(open) trait IsScatteringByteChannel {
  as_scattering_byte_channel(Self) -> ScatteringByteChannel
}

pub impl IsScatteringByteChannel for ScatteringByteChannel with as_scattering_byte_channel(self) {
  self
}

pub extend ScatteringByteChannel with IsScatteringByteChannel::{as_scattering_byte_channel}

pub impl IsChannel for ScatteringByteChannel with as_channel(self) {
  Channel::from_jobject(self.0)
}

pub extend ScatteringByteChannel with IsChannel::{as_channel}

pub impl IsReadableByteChannel for ScatteringByteChannel with as_readable_byte_channel(self) {
  ReadableByteChannel::from_jobject(self.0)
}

pub extend ScatteringByteChannel with IsReadableByteChannel::{as_readable_byte_channel}

