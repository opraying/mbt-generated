///|
/// java: java.nio.channels.WritableByteChannel
/// shell: name only
pub struct WritableByteChannel(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WritableByteChannel with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WritableByteChannel with fn from_jobject(
  obj,
) {
  WritableByteChannel(obj)
}

///|
pub impl @JniRuntime.JavaObject for WritableByteChannel with fn static_class_name() {
  Some(b"java/nio/channels/WritableByteChannel")
}

///|
pub impl Eq for WritableByteChannel with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WritableByteChannel with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WritableByteChannel with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WritableByteChannel with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WritableByteChannel with Eq::{equal, not_equal}

///|
pub extend WritableByteChannel with Hash::{hash_combine, hash}

///|
pub extend WritableByteChannel with Show::{output, to_string}

///|
pub impl @debug.Debug for WritableByteChannel with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WritableByteChannel",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WritableByteChannel with @debug.Debug::{to_repr}

///|
pub(open) trait IsWritableByteChannel {
  fn as_writable_byte_channel(Self) -> WritableByteChannel
}

///|
pub impl IsWritableByteChannel for WritableByteChannel with fn as_writable_byte_channel(
  self,
) {
  self
}

///|
pub extend WritableByteChannel with IsWritableByteChannel::{
  as_writable_byte_channel,
}

///|
pub impl IsChannel for WritableByteChannel with fn as_channel(self) {
  Channel::from_jobject(self.0)
}

///|
pub extend WritableByteChannel with IsChannel::{as_channel}
