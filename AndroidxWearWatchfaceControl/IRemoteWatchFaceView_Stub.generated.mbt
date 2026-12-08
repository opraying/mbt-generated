///|
/// java: androidx.wear.watchface.control.IRemoteWatchFaceView$Stub
/// shell: name only
pub struct IRemoteWatchFaceView_Stub(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for IRemoteWatchFaceView_Stub with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for IRemoteWatchFaceView_Stub with fn from_jobject(
  obj,
) {
  IRemoteWatchFaceView_Stub(obj)
}

///|
pub impl @JniRuntime.JavaObject for IRemoteWatchFaceView_Stub with fn static_class_name() {
  Some(b"androidx/wear/watchface/control/IRemoteWatchFaceView$Stub")
}

///|
pub impl Eq for IRemoteWatchFaceView_Stub with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for IRemoteWatchFaceView_Stub with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for IRemoteWatchFaceView_Stub with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend IRemoteWatchFaceView_Stub with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend IRemoteWatchFaceView_Stub with Eq::{equal, not_equal}

///|
pub extend IRemoteWatchFaceView_Stub with Hash::{hash_combine, hash}

///|
pub extend IRemoteWatchFaceView_Stub with Show::{output, to_string}

///|
pub impl @debug.Debug for IRemoteWatchFaceView_Stub with fn to_repr(self) {
  @debug.Repr::opaque_(
    "IRemoteWatchFaceView_Stub",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend IRemoteWatchFaceView_Stub with @debug.Debug::{to_repr}

///|
pub(open) trait IsIRemoteWatchFaceView_Stub {
  fn as_i_remote_watch_face_view_stub(Self) -> IRemoteWatchFaceView_Stub
}

///|
pub impl IsIRemoteWatchFaceView_Stub for IRemoteWatchFaceView_Stub with fn as_i_remote_watch_face_view_stub(
  self,
) {
  self
}

///|
pub extend IRemoteWatchFaceView_Stub with IsIRemoteWatchFaceView_Stub::{
  as_i_remote_watch_face_view_stub,
}

///|
pub impl IsIRemoteWatchFaceView for IRemoteWatchFaceView_Stub with fn as_i_remote_watch_face_view(
  self,
) {
  IRemoteWatchFaceView::from_jobject(self.0)
}

///|
pub extend IRemoteWatchFaceView_Stub with IsIRemoteWatchFaceView::{
  as_i_remote_watch_face_view,
}
