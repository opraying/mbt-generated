///|
/// java: java.nio.channels.SeekableByteChannel
/// shell: name only
pub struct SeekableByteChannel(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SeekableByteChannel with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SeekableByteChannel with fn from_jobject(
  obj,
) {
  SeekableByteChannel(obj)
}

///|
pub impl @JniRuntime.JavaObject for SeekableByteChannel with fn static_class_name() {
  Some(b"java/nio/channels/SeekableByteChannel")
}

///|
pub impl Eq for SeekableByteChannel with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SeekableByteChannel with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SeekableByteChannel with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SeekableByteChannel with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SeekableByteChannel with Eq::{equal, not_equal}

///|
pub extend SeekableByteChannel with Hash::{hash_combine, hash}

///|
pub extend SeekableByteChannel with Show::{output, to_string}

///|
pub impl @debug.Debug for SeekableByteChannel with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SeekableByteChannel",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SeekableByteChannel with @debug.Debug::{to_repr}

///|
pub(open) trait IsSeekableByteChannel {
  fn as_seekable_byte_channel(Self) -> SeekableByteChannel
}

///|
pub impl IsSeekableByteChannel for SeekableByteChannel with fn as_seekable_byte_channel(
  self,
) {
  self
}

///|
pub extend SeekableByteChannel with IsSeekableByteChannel::{
  as_seekable_byte_channel,
}

///|
pub impl IsByteChannel for SeekableByteChannel with fn as_byte_channel(self) {
  ByteChannel::from_jobject(self.0)
}

///|
pub extend SeekableByteChannel with IsByteChannel::{as_byte_channel}

///|
pub impl IsChannel for SeekableByteChannel with fn as_channel(self) {
  Channel::from_jobject(self.0)
}

///|
pub extend SeekableByteChannel with IsChannel::{as_channel}

///|
pub impl IsReadableByteChannel for SeekableByteChannel with fn as_readable_byte_channel(
  self,
) {
  ReadableByteChannel::from_jobject(self.0)
}

///|
pub extend SeekableByteChannel with IsReadableByteChannel::{
  as_readable_byte_channel,
}

///|
pub impl IsWritableByteChannel for SeekableByteChannel with fn as_writable_byte_channel(
  self,
) {
  WritableByteChannel::from_jobject(self.0)
}

///|
pub extend SeekableByteChannel with IsWritableByteChannel::{
  as_writable_byte_channel,
}
