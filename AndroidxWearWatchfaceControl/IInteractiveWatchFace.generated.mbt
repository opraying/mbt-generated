///|
/// java: androidx.wear.watchface.control.IInteractiveWatchFace
/// shell: name only
pub struct IInteractiveWatchFace(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for IInteractiveWatchFace with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for IInteractiveWatchFace with fn from_jobject(
  obj,
) {
  IInteractiveWatchFace(obj)
}

///|
pub impl @JniRuntime.JavaObject for IInteractiveWatchFace with fn static_class_name() {
  Some(b"androidx/wear/watchface/control/IInteractiveWatchFace")
}

///|
pub impl Eq for IInteractiveWatchFace with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for IInteractiveWatchFace with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for IInteractiveWatchFace with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend IInteractiveWatchFace with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend IInteractiveWatchFace with Eq::{equal, not_equal}

///|
pub extend IInteractiveWatchFace with Hash::{hash_combine, hash}

///|
pub extend IInteractiveWatchFace with Show::{output, to_string}

///|
pub impl @debug.Debug for IInteractiveWatchFace with fn to_repr(self) {
  @debug.Repr::opaque_(
    "IInteractiveWatchFace",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend IInteractiveWatchFace with @debug.Debug::{to_repr}

///|
pub(open) trait IsIInteractiveWatchFace {
  fn as_i_interactive_watch_face(Self) -> IInteractiveWatchFace
}

///|
pub impl IsIInteractiveWatchFace for IInteractiveWatchFace with fn as_i_interactive_watch_face(
  self,
) {
  self
}

///|
pub extend IInteractiveWatchFace with IsIInteractiveWatchFace::{
  as_i_interactive_watch_face,
}
