///|
/// java: java.nio.channels.FileChannel
/// shell: name only
pub struct FileChannel(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FileChannel with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FileChannel with fn from_jobject(obj) {
  FileChannel(obj)
}

///|
pub impl @JniRuntime.JavaObject for FileChannel with fn static_class_name() {
  Some(b"java/nio/channels/FileChannel")
}

///|
pub impl Eq for FileChannel with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FileChannel with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FileChannel with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FileChannel with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FileChannel with Eq::{equal, not_equal}

///|
pub extend FileChannel with Hash::{hash_combine, hash}

///|
pub extend FileChannel with Show::{output, to_string}

///|
pub impl @debug.Debug for FileChannel with fn to_repr(self) {
  @debug.Repr::opaque_("FileChannel", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend FileChannel with @debug.Debug::{to_repr}

///|
pub(open) trait IsFileChannel {
  fn as_file_channel(Self) -> FileChannel
}

///|
pub impl IsFileChannel for FileChannel with fn as_file_channel(self) {
  self
}

///|
pub extend FileChannel with IsFileChannel::{as_file_channel}

///|
pub impl IsByteChannel for FileChannel with fn as_byte_channel(self) {
  ByteChannel::from_jobject(self.0)
}

///|
pub extend FileChannel with IsByteChannel::{as_byte_channel}

///|
pub impl IsChannel for FileChannel with fn as_channel(self) {
  Channel::from_jobject(self.0)
}

///|
pub extend FileChannel with IsChannel::{as_channel}

///|
pub impl IsGatheringByteChannel for FileChannel with fn as_gathering_byte_channel(
  self,
) {
  GatheringByteChannel::from_jobject(self.0)
}

///|
pub extend FileChannel with IsGatheringByteChannel::{as_gathering_byte_channel}

///|
pub impl IsInterruptibleChannel for FileChannel with fn as_interruptible_channel(
  self,
) {
  InterruptibleChannel::from_jobject(self.0)
}

///|
pub extend FileChannel with IsInterruptibleChannel::{as_interruptible_channel}

///|
pub impl IsReadableByteChannel for FileChannel with fn as_readable_byte_channel(
  self,
) {
  ReadableByteChannel::from_jobject(self.0)
}

///|
pub extend FileChannel with IsReadableByteChannel::{as_readable_byte_channel}

///|
pub impl IsScatteringByteChannel for FileChannel with fn as_scattering_byte_channel(
  self,
) {
  ScatteringByteChannel::from_jobject(self.0)
}

///|
pub extend FileChannel with IsScatteringByteChannel::{
  as_scattering_byte_channel,
}

///|
pub impl IsSeekableByteChannel for FileChannel with fn as_seekable_byte_channel(
  self,
) {
  SeekableByteChannel::from_jobject(self.0)
}

///|
pub extend FileChannel with IsSeekableByteChannel::{as_seekable_byte_channel}

///|
pub impl IsWritableByteChannel for FileChannel with fn as_writable_byte_channel(
  self,
) {
  WritableByteChannel::from_jobject(self.0)
}

///|
pub extend FileChannel with IsWritableByteChannel::{as_writable_byte_channel}
