///|
/// java: java.nio.channels.ReadableByteChannel
/// shell: name only
pub struct ReadableByteChannel(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ReadableByteChannel with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ReadableByteChannel with fn from_jobject(
  obj,
) {
  ReadableByteChannel(obj)
}

///|
pub impl @JniRuntime.JavaObject for ReadableByteChannel with fn static_class_name() {
  Some(b"java/nio/channels/ReadableByteChannel")
}

///|
pub impl Eq for ReadableByteChannel with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ReadableByteChannel with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ReadableByteChannel with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ReadableByteChannel with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ReadableByteChannel with Eq::{equal, not_equal}

///|
pub extend ReadableByteChannel with Hash::{hash_combine, hash}

///|
pub extend ReadableByteChannel with Show::{output, to_string}

///|
pub impl @debug.Debug for ReadableByteChannel with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ReadableByteChannel",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ReadableByteChannel with @debug.Debug::{to_repr}

///|
pub(open) trait IsReadableByteChannel {
  fn as_readable_byte_channel(Self) -> ReadableByteChannel
}

///|
pub impl IsReadableByteChannel for ReadableByteChannel with fn as_readable_byte_channel(
  self,
) {
  self
}

///|
pub extend ReadableByteChannel with IsReadableByteChannel::{
  as_readable_byte_channel,
}

///|
pub impl IsChannel for ReadableByteChannel with fn as_channel(self) {
  Channel::from_jobject(self.0)
}

///|
pub extend ReadableByteChannel with IsChannel::{as_channel}
