///|
/// java: java.nio.channels.InterruptibleChannel
/// shell: name only
pub struct InterruptibleChannel(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for InterruptibleChannel with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for InterruptibleChannel with fn from_jobject(
  obj,
) {
  InterruptibleChannel(obj)
}

///|
pub impl @JniRuntime.JavaObject for InterruptibleChannel with fn static_class_name() {
  Some(b"java/nio/channels/InterruptibleChannel")
}

///|
pub impl Eq for InterruptibleChannel with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for InterruptibleChannel with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for InterruptibleChannel with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend InterruptibleChannel with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend InterruptibleChannel with Eq::{equal, not_equal}

///|
pub extend InterruptibleChannel with Hash::{hash_combine, hash}

///|
pub extend InterruptibleChannel with Show::{output, to_string}

///|
pub impl @debug.Debug for InterruptibleChannel with fn to_repr(self) {
  @debug.Repr::opaque_(
    "InterruptibleChannel",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend InterruptibleChannel with @debug.Debug::{to_repr}

///|
pub(open) trait IsInterruptibleChannel {
  fn as_interruptible_channel(Self) -> InterruptibleChannel
}

///|
pub impl IsInterruptibleChannel for InterruptibleChannel with fn as_interruptible_channel(
  self,
) {
  self
}

///|
pub extend InterruptibleChannel with IsInterruptibleChannel::{
  as_interruptible_channel,
}

///|
pub impl IsChannel for InterruptibleChannel with fn as_channel(self) {
  Channel::from_jobject(self.0)
}

///|
pub extend InterruptibleChannel with IsChannel::{as_channel}
