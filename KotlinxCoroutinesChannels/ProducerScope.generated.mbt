///|
/// java: kotlinx.coroutines.channels.ProducerScope
/// shell: name only
pub struct ProducerScope[E](@JniRuntime.JObject)

///|
pub impl[E] @JniRuntime.JavaObject for ProducerScope[E] with fn as_jobject(self) {
  self.0
}

///|
pub impl[E] @JniRuntime.JavaObject for ProducerScope[E] with fn from_jobject(
  obj,
) {
  ProducerScope(obj)
}

///|
pub impl[E] @JniRuntime.JavaObject for ProducerScope[E] with fn static_class_name() {
  Some(b"kotlinx/coroutines/channels/ProducerScope")
}

///|
pub impl[E] Eq for ProducerScope[E] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[E] Hash for ProducerScope[E] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[E] Show for ProducerScope[E] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ProducerScope with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ProducerScope with Eq::{equal, not_equal}

///|
pub extend ProducerScope with Hash::{hash_combine, hash}

///|
pub extend ProducerScope with Show::{output, to_string}

///|
pub impl[E] @debug.Debug for ProducerScope[E] with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ProducerScope",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ProducerScope with @debug.Debug::{to_repr}

///|
pub(open) trait IsProducerScope {
  fn as_producer_scope(Self) -> ProducerScope[@JniRuntime.JObject]
}

///|
pub impl[E] IsProducerScope for ProducerScope[E] with fn as_producer_scope(self) {
  ProducerScope::from_jobject(self.0)
}

///|
pub extend ProducerScope with IsProducerScope::{as_producer_scope}

///|
pub impl[E] IsSendChannel for ProducerScope[E] with fn as_send_channel(self) {
  SendChannel::from_jobject(self.0)
}

///|
pub extend ProducerScope with IsSendChannel::{as_send_channel}
