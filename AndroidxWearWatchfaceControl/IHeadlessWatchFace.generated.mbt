/// java: androidx.wear.watchface.control.IHeadlessWatchFace
/// shell: name only
pub struct IHeadlessWatchFace(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for IHeadlessWatchFace with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for IHeadlessWatchFace with from_jobject(obj) {
  IHeadlessWatchFace(obj)
}

pub impl @JniRuntime.JavaObject for IHeadlessWatchFace with static_class_name() {
  Some(b"androidx/wear/watchface/control/IHeadlessWatchFace")
}

pub impl Eq for IHeadlessWatchFace with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for IHeadlessWatchFace with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for IHeadlessWatchFace with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend IHeadlessWatchFace with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend IHeadlessWatchFace with Eq::{equal, not_equal}

pub extend IHeadlessWatchFace with Hash::{hash_combine, hash}

pub extend IHeadlessWatchFace with Show::{output, to_string}

pub impl @debug.Debug for IHeadlessWatchFace with to_repr(self) {
  @debug.Repr::opaque_("IHeadlessWatchFace", @debug.Repr::literal(self.0.to_string()))
}

pub extend IHeadlessWatchFace with @debug.Debug::{to_repr}

pub(open) trait IsIHeadlessWatchFace {
  as_i_headless_watch_face(Self) -> IHeadlessWatchFace
}

pub impl IsIHeadlessWatchFace for IHeadlessWatchFace with as_i_headless_watch_face(self) {
  self
}

pub extend IHeadlessWatchFace with IsIHeadlessWatchFace::{as_i_headless_watch_face}

