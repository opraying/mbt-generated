///|
/// java: java.nio.channels.ByteChannel
/// shell: name only
pub struct ByteChannel(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ByteChannel with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ByteChannel with fn from_jobject(obj) {
  ByteChannel(obj)
}

///|
pub impl @JniRuntime.JavaObject for ByteChannel with fn static_class_name() {
  Some(b"java/nio/channels/ByteChannel")
}

///|
pub impl Eq for ByteChannel with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ByteChannel with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ByteChannel with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ByteChannel with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ByteChannel with Eq::{equal, not_equal}

///|
pub extend ByteChannel with Hash::{hash_combine, hash}

///|
pub extend ByteChannel with Show::{output, to_string}

///|
pub impl @debug.Debug for ByteChannel with fn to_repr(self) {
  @debug.Repr::opaque_("ByteChannel", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend ByteChannel with @debug.Debug::{to_repr}

///|
pub(open) trait IsByteChannel {
  fn as_byte_channel(Self) -> ByteChannel
}

///|
pub impl IsByteChannel for ByteChannel with fn as_byte_channel(self) {
  self
}

///|
pub extend ByteChannel with IsByteChannel::{as_byte_channel}

///|
pub impl IsChannel for ByteChannel with fn as_channel(self) {
  Channel::from_jobject(self.0)
}

///|
pub extend ByteChannel with IsChannel::{as_channel}

///|
pub impl IsReadableByteChannel for ByteChannel with fn as_readable_byte_channel(
  self,
) {
  ReadableByteChannel::from_jobject(self.0)
}

///|
pub extend ByteChannel with IsReadableByteChannel::{as_readable_byte_channel}

///|
pub impl IsWritableByteChannel for ByteChannel with fn as_writable_byte_channel(
  self,
) {
  WritableByteChannel::from_jobject(self.0)
}

///|
pub extend ByteChannel with IsWritableByteChannel::{as_writable_byte_channel}
