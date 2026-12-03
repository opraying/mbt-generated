/// java: androidx.wear.watchface.control.RemoteWatchFaceView
/// shell: name only
pub struct RemoteWatchFaceView(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for RemoteWatchFaceView with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for RemoteWatchFaceView with from_jobject(obj) {
  RemoteWatchFaceView(obj)
}

pub impl @JniRuntime.JavaObject for RemoteWatchFaceView with static_class_name() {
  Some(b"androidx/wear/watchface/control/RemoteWatchFaceView")
}

pub impl Eq for RemoteWatchFaceView with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for RemoteWatchFaceView with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for RemoteWatchFaceView with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend RemoteWatchFaceView with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend RemoteWatchFaceView with Eq::{equal, not_equal}

pub extend RemoteWatchFaceView with Hash::{hash_combine, hash}

pub extend RemoteWatchFaceView with Show::{output, to_string}

pub impl @debug.Debug for RemoteWatchFaceView with to_repr(self) {
  @debug.Repr::opaque_("RemoteWatchFaceView", @debug.Repr::literal(self.0.to_string()))
}

pub extend RemoteWatchFaceView with @debug.Debug::{to_repr}

pub(open) trait IsRemoteWatchFaceView {
  as_remote_watch_face_view(Self) -> RemoteWatchFaceView
}

pub impl IsRemoteWatchFaceView for RemoteWatchFaceView with as_remote_watch_face_view(self) {
  self
}

pub extend RemoteWatchFaceView with IsRemoteWatchFaceView::{as_remote_watch_face_view}

pub impl IsIRemoteWatchFaceView for RemoteWatchFaceView with as_i_remote_watch_face_view(self) {
  IRemoteWatchFaceView::from_jobject(self.0)
}

pub extend RemoteWatchFaceView with IsIRemoteWatchFaceView::{as_i_remote_watch_face_view}

pub impl IsIRemoteWatchFaceView_Stub for RemoteWatchFaceView with as_i_remote_watch_face_view_stub(self) {
  IRemoteWatchFaceView_Stub::from_jobject(self.0)
}

pub extend RemoteWatchFaceView with IsIRemoteWatchFaceView_Stub::{as_i_remote_watch_face_view_stub}

