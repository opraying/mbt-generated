///|
/// java: androidx.wear.watchface.control.InteractiveWatchFaceImpl
/// shell: name only
pub struct InteractiveWatchFaceImpl(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for InteractiveWatchFaceImpl with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for InteractiveWatchFaceImpl with fn from_jobject(
  obj,
) {
  InteractiveWatchFaceImpl(obj)
}

///|
pub impl @JniRuntime.JavaObject for InteractiveWatchFaceImpl with fn static_class_name() {
  Some(b"androidx/wear/watchface/control/InteractiveWatchFaceImpl")
}

///|
pub impl Eq for InteractiveWatchFaceImpl with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for InteractiveWatchFaceImpl with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for InteractiveWatchFaceImpl with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend InteractiveWatchFaceImpl with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend InteractiveWatchFaceImpl with Eq::{equal, not_equal}

///|
pub extend InteractiveWatchFaceImpl with Hash::{hash_combine, hash}

///|
pub extend InteractiveWatchFaceImpl with Show::{output, to_string}

///|
pub impl @debug.Debug for InteractiveWatchFaceImpl with fn to_repr(self) {
  @debug.Repr::opaque_(
    "InteractiveWatchFaceImpl",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend InteractiveWatchFaceImpl with @debug.Debug::{to_repr}

///|
pub(open) trait IsInteractiveWatchFaceImpl {
  fn as_interactive_watch_face_impl(Self) -> InteractiveWatchFaceImpl
}

///|
pub impl IsInteractiveWatchFaceImpl for InteractiveWatchFaceImpl with fn as_interactive_watch_face_impl(
  self,
) {
  self
}

///|
pub extend InteractiveWatchFaceImpl with IsInteractiveWatchFaceImpl::{
  as_interactive_watch_face_impl,
}

///|
pub impl IsIInteractiveWatchFace for InteractiveWatchFaceImpl with fn as_i_interactive_watch_face(
  self,
) {
  IInteractiveWatchFace::from_jobject(self.0)
}

///|
pub extend InteractiveWatchFaceImpl with IsIInteractiveWatchFace::{
  as_i_interactive_watch_face,
}

///|
pub impl IsIInteractiveWatchFace_Stub for InteractiveWatchFaceImpl with fn as_i_interactive_watch_face_stub(
  self,
) {
  IInteractiveWatchFace_Stub::from_jobject(self.0)
}

///|
pub extend InteractiveWatchFaceImpl with IsIInteractiveWatchFace_Stub::{
  as_i_interactive_watch_face_stub,
}
