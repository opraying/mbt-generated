/// java: kotlinx.coroutines.channels.SendChannel
/// shell: name only
pub struct SendChannel[E](@JniRuntime.JObject)

pub impl[E] @JniRuntime.JavaObject for SendChannel[E] with as_jobject(self) {
  self.0
}

pub impl[E] @JniRuntime.JavaObject for SendChannel[E] with from_jobject(obj) {
  SendChannel(obj)
}

pub impl[E] @JniRuntime.JavaObject for SendChannel[E] with static_class_name() {
  Some(b"kotlinx/coroutines/channels/SendChannel")
}

pub impl[E] Eq for SendChannel[E] with equal(self, other) {
  self.0 == other.0
}

pub impl[E] Hash for SendChannel[E] with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl[E] Show for SendChannel[E] with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend SendChannel with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend SendChannel with Eq::{equal, not_equal}

pub extend SendChannel with Hash::{hash_combine, hash}

pub extend SendChannel with Show::{output, to_string}

pub impl[E] @debug.Debug for SendChannel[E] with to_repr(self) {
  @debug.Repr::opaque_("SendChannel", @debug.Repr::literal(self.0.to_string()))
}

pub extend SendChannel with @debug.Debug::{to_repr}

pub(open) trait IsSendChannel {
  as_send_channel(Self) -> SendChannel[@JniRuntime.JObject]
}

pub impl[E] IsSendChannel for SendChannel[E] with as_send_channel(self) {
  SendChannel::from_jobject(self.0)
}

pub extend SendChannel with IsSendChannel::{as_send_channel}

