///|
/// java: android.support.wearable.watchface.IWatchFaceService
/// shell: name only
pub struct IWatchFaceService(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for IWatchFaceService with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for IWatchFaceService with fn from_jobject(obj) {
  IWatchFaceService(obj)
}

///|
pub impl @JniRuntime.JavaObject for IWatchFaceService with fn static_class_name() {
  Some(b"android/support/wearable/watchface/IWatchFaceService")
}

///|
pub impl Eq for IWatchFaceService with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for IWatchFaceService with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for IWatchFaceService with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend IWatchFaceService with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend IWatchFaceService with Eq::{equal, not_equal}

///|
pub extend IWatchFaceService with Hash::{hash_combine, hash}

///|
pub extend IWatchFaceService with Show::{output, to_string}

///|
pub impl @debug.Debug for IWatchFaceService with fn to_repr(self) {
  @debug.Repr::opaque_(
    "IWatchFaceService",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend IWatchFaceService with @debug.Debug::{to_repr}

///|
pub(open) trait IsIWatchFaceService {
  fn as_i_watch_face_service(Self) -> IWatchFaceService
}

///|
pub impl IsIWatchFaceService for IWatchFaceService with fn as_i_watch_face_service(
  self,
) {
  self
}

///|
pub extend IWatchFaceService with IsIWatchFaceService::{as_i_watch_face_service}
