///|
/// java: androidx.wear.watchface.control.HeadlessWatchFaceImpl
/// shell: name only
pub struct HeadlessWatchFaceImpl(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for HeadlessWatchFaceImpl with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for HeadlessWatchFaceImpl with fn from_jobject(
  obj,
) {
  HeadlessWatchFaceImpl(obj)
}

///|
pub impl @JniRuntime.JavaObject for HeadlessWatchFaceImpl with fn static_class_name() {
  Some(b"androidx/wear/watchface/control/HeadlessWatchFaceImpl")
}

///|
pub impl Eq for HeadlessWatchFaceImpl with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for HeadlessWatchFaceImpl with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for HeadlessWatchFaceImpl with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend HeadlessWatchFaceImpl with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend HeadlessWatchFaceImpl with Eq::{equal, not_equal}

///|
pub extend HeadlessWatchFaceImpl with Hash::{hash_combine, hash}

///|
pub extend HeadlessWatchFaceImpl with Show::{output, to_string}

///|
pub impl @debug.Debug for HeadlessWatchFaceImpl with fn to_repr(self) {
  @debug.Repr::opaque_(
    "HeadlessWatchFaceImpl",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend HeadlessWatchFaceImpl with @debug.Debug::{to_repr}

///|
pub(open) trait IsHeadlessWatchFaceImpl {
  fn as_headless_watch_face_impl(Self) -> HeadlessWatchFaceImpl
}

///|
pub impl IsHeadlessWatchFaceImpl for HeadlessWatchFaceImpl with fn as_headless_watch_face_impl(
  self,
) {
  self
}

///|
pub extend HeadlessWatchFaceImpl with IsHeadlessWatchFaceImpl::{
  as_headless_watch_face_impl,
}

///|
pub impl IsIHeadlessWatchFace for HeadlessWatchFaceImpl with fn as_i_headless_watch_face(
  self,
) {
  IHeadlessWatchFace::from_jobject(self.0)
}

///|
pub extend HeadlessWatchFaceImpl with IsIHeadlessWatchFace::{
  as_i_headless_watch_face,
}

///|
pub impl IsIHeadlessWatchFace_Stub for HeadlessWatchFaceImpl with fn as_i_headless_watch_face_stub(
  self,
) {
  IHeadlessWatchFace_Stub::from_jobject(self.0)
}

///|
pub extend HeadlessWatchFaceImpl with IsIHeadlessWatchFace_Stub::{
  as_i_headless_watch_face_stub,
}
