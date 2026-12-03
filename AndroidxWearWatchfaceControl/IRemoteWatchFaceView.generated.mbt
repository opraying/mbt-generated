/// java: androidx.wear.watchface.control.IRemoteWatchFaceView
/// shell: name only
pub struct IRemoteWatchFaceView(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for IRemoteWatchFaceView with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for IRemoteWatchFaceView with from_jobject(obj) {
  IRemoteWatchFaceView(obj)
}

pub impl @JniRuntime.JavaObject for IRemoteWatchFaceView with static_class_name() {
  Some(b"androidx/wear/watchface/control/IRemoteWatchFaceView")
}

pub impl Eq for IRemoteWatchFaceView with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for IRemoteWatchFaceView with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for IRemoteWatchFaceView with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend IRemoteWatchFaceView with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend IRemoteWatchFaceView with Eq::{equal, not_equal}

pub extend IRemoteWatchFaceView with Hash::{hash_combine, hash}

pub extend IRemoteWatchFaceView with Show::{output, to_string}

pub impl @debug.Debug for IRemoteWatchFaceView with to_repr(self) {
  @debug.Repr::opaque_("IRemoteWatchFaceView", @debug.Repr::literal(self.0.to_string()))
}

pub extend IRemoteWatchFaceView with @debug.Debug::{to_repr}

pub(open) trait IsIRemoteWatchFaceView {
  as_i_remote_watch_face_view(Self) -> IRemoteWatchFaceView
}

pub impl IsIRemoteWatchFaceView for IRemoteWatchFaceView with as_i_remote_watch_face_view(self) {
  self
}

pub extend IRemoteWatchFaceView with IsIRemoteWatchFaceView::{as_i_remote_watch_face_view}

