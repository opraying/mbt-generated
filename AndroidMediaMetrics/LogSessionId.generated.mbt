///|
/// java: android.media.metrics.LogSessionId
/// shell: name only
pub struct LogSessionId(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LogSessionId with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LogSessionId with fn from_jobject(obj) {
  LogSessionId(obj)
}

///|
pub impl @JniRuntime.JavaObject for LogSessionId with fn static_class_name() {
  Some(b"android/media/metrics/LogSessionId")
}

///|
pub impl Eq for LogSessionId with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LogSessionId with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LogSessionId with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LogSessionId with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LogSessionId with Eq::{equal, not_equal}

///|
pub extend LogSessionId with Hash::{hash_combine, hash}

///|
pub extend LogSessionId with Show::{output, to_string}

///|
pub impl @debug.Debug for LogSessionId with fn to_repr(self) {
  @debug.Repr::opaque_("LogSessionId", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend LogSessionId with @debug.Debug::{to_repr}

///|
pub(open) trait IsLogSessionId {
  fn as_log_session_id(Self) -> LogSessionId
}

///|
pub impl IsLogSessionId for LogSessionId with fn as_log_session_id(self) {
  self
}

///|
pub extend LogSessionId with IsLogSessionId::{as_log_session_id}
