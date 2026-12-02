/// java: java.nio.channels.SelectableChannel
/// shell: name only
pub struct SelectableChannel(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for SelectableChannel with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for SelectableChannel with from_jobject(obj) {
  SelectableChannel(obj)
}

pub impl @JniRuntime.JavaObject for SelectableChannel with static_class_name() {
  Some(b"java/nio/channels/SelectableChannel")
}

pub impl Eq for SelectableChannel with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for SelectableChannel with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for SelectableChannel with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend SelectableChannel with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend SelectableChannel with Eq::{equal, not_equal}

pub extend SelectableChannel with Hash::{hash_combine, hash}

pub extend SelectableChannel with Show::{output, to_string}

pub impl @debug.Debug for SelectableChannel with to_repr(self) {
  @debug.Repr::opaque_("SelectableChannel", @debug.Repr::literal(self.0.to_string()))
}

pub extend SelectableChannel with @debug.Debug::{to_repr}

pub(open) trait IsSelectableChannel {
  as_selectable_channel(Self) -> SelectableChannel
}

pub impl IsSelectableChannel for SelectableChannel with as_selectable_channel(self) {
  self
}

pub extend SelectableChannel with IsSelectableChannel::{as_selectable_channel}

pub impl IsChannel for SelectableChannel with as_channel(self) {
  Channel::from_jobject(self.0)
}

pub extend SelectableChannel with IsChannel::{as_channel}

pub impl IsInterruptibleChannel for SelectableChannel with as_interruptible_channel(self) {
  InterruptibleChannel::from_jobject(self.0)
}

pub extend SelectableChannel with IsInterruptibleChannel::{as_interruptible_channel}

