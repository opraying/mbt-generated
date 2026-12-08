///|
/// java: android.hardware.SyncFence
/// shell: name only
pub struct SyncFence(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SyncFence with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SyncFence with fn from_jobject(obj) {
  SyncFence(obj)
}

///|
pub impl @JniRuntime.JavaObject for SyncFence with fn static_class_name() {
  Some(b"android/hardware/SyncFence")
}

///|
pub impl Eq for SyncFence with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SyncFence with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SyncFence with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SyncFence with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SyncFence with Eq::{equal, not_equal}

///|
pub extend SyncFence with Hash::{hash_combine, hash}

///|
pub extend SyncFence with Show::{output, to_string}

///|
pub impl @debug.Debug for SyncFence with fn to_repr(self) {
  @debug.Repr::opaque_("SyncFence", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend SyncFence with @debug.Debug::{to_repr}

///|
pub(open) trait IsSyncFence {
  fn as_sync_fence(Self) -> SyncFence
}

///|
pub impl IsSyncFence for SyncFence with fn as_sync_fence(self) {
  self
}

///|
pub extend SyncFence with IsSyncFence::{as_sync_fence}
