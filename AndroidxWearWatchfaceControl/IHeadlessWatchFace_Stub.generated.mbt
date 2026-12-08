///|
/// java: androidx.wear.watchface.control.IHeadlessWatchFace$Stub
/// shell: name only
pub struct IHeadlessWatchFace_Stub(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for IHeadlessWatchFace_Stub with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for IHeadlessWatchFace_Stub with fn from_jobject(
  obj,
) {
  IHeadlessWatchFace_Stub(obj)
}

///|
pub impl @JniRuntime.JavaObject for IHeadlessWatchFace_Stub with fn static_class_name() {
  Some(b"androidx/wear/watchface/control/IHeadlessWatchFace$Stub")
}

///|
pub impl Eq for IHeadlessWatchFace_Stub with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for IHeadlessWatchFace_Stub with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for IHeadlessWatchFace_Stub with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend IHeadlessWatchFace_Stub with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend IHeadlessWatchFace_Stub with Eq::{equal, not_equal}

///|
pub extend IHeadlessWatchFace_Stub with Hash::{hash_combine, hash}

///|
pub extend IHeadlessWatchFace_Stub with Show::{output, to_string}

///|
pub impl @debug.Debug for IHeadlessWatchFace_Stub with fn to_repr(self) {
  @debug.Repr::opaque_(
    "IHeadlessWatchFace_Stub",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend IHeadlessWatchFace_Stub with @debug.Debug::{to_repr}

///|
pub(open) trait IsIHeadlessWatchFace_Stub {
  fn as_i_headless_watch_face_stub(Self) -> IHeadlessWatchFace_Stub
}

///|
pub impl IsIHeadlessWatchFace_Stub for IHeadlessWatchFace_Stub with fn as_i_headless_watch_face_stub(
  self,
) {
  self
}

///|
pub extend IHeadlessWatchFace_Stub with IsIHeadlessWatchFace_Stub::{
  as_i_headless_watch_face_stub,
}

///|
pub impl IsIHeadlessWatchFace for IHeadlessWatchFace_Stub with fn as_i_headless_watch_face(
  self,
) {
  IHeadlessWatchFace::from_jobject(self.0)
}

///|
pub extend IHeadlessWatchFace_Stub with IsIHeadlessWatchFace::{
  as_i_headless_watch_face,
}
