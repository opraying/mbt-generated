///|
/// java: java.nio.channels.Channel
/// shell: name only
pub struct Channel(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Channel with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Channel with fn from_jobject(obj) {
  Channel(obj)
}

///|
pub impl @JniRuntime.JavaObject for Channel with fn static_class_name() {
  Some(b"java/nio/channels/Channel")
}

///|
pub impl Eq for Channel with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Channel with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Channel with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Channel with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Channel with Eq::{equal, not_equal}

///|
pub extend Channel with Hash::{hash_combine, hash}

///|
pub extend Channel with Show::{output, to_string}

///|
pub impl @debug.Debug for Channel with fn to_repr(self) {
  @debug.Repr::opaque_("Channel", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Channel with @debug.Debug::{to_repr}

///|
pub(open) trait IsChannel {
  fn as_channel(Self) -> Channel
}

///|
pub impl IsChannel for Channel with fn as_channel(self) {
  self
}

///|
pub extend Channel with IsChannel::{as_channel}
