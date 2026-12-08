///|
/// java: androidx.wear.watchface.control.IInteractiveWatchFace$Stub
/// shell: name only
pub struct IInteractiveWatchFace_Stub(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for IInteractiveWatchFace_Stub with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for IInteractiveWatchFace_Stub with fn from_jobject(
  obj,
) {
  IInteractiveWatchFace_Stub(obj)
}

///|
pub impl @JniRuntime.JavaObject for IInteractiveWatchFace_Stub with fn static_class_name() {
  Some(b"androidx/wear/watchface/control/IInteractiveWatchFace$Stub")
}

///|
pub impl Eq for IInteractiveWatchFace_Stub with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for IInteractiveWatchFace_Stub with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for IInteractiveWatchFace_Stub with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend IInteractiveWatchFace_Stub with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend IInteractiveWatchFace_Stub with Eq::{equal, not_equal}

///|
pub extend IInteractiveWatchFace_Stub with Hash::{hash_combine, hash}

///|
pub extend IInteractiveWatchFace_Stub with Show::{output, to_string}

///|
pub impl @debug.Debug for IInteractiveWatchFace_Stub with fn to_repr(self) {
  @debug.Repr::opaque_(
    "IInteractiveWatchFace_Stub",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend IInteractiveWatchFace_Stub with @debug.Debug::{to_repr}

///|
pub(open) trait IsIInteractiveWatchFace_Stub {
  fn as_i_interactive_watch_face_stub(Self) -> IInteractiveWatchFace_Stub
}

///|
pub impl IsIInteractiveWatchFace_Stub for IInteractiveWatchFace_Stub with fn as_i_interactive_watch_face_stub(
  self,
) {
  self
}

///|
pub extend IInteractiveWatchFace_Stub with IsIInteractiveWatchFace_Stub::{
  as_i_interactive_watch_face_stub,
}

///|
pub impl IsIInteractiveWatchFace for IInteractiveWatchFace_Stub with fn as_i_interactive_watch_face(
  self,
) {
  IInteractiveWatchFace::from_jobject(self.0)
}

///|
pub extend IInteractiveWatchFace_Stub with IsIInteractiveWatchFace::{
  as_i_interactive_watch_face,
}
