/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService.Companion>
/// java: androidx.wear.watchface.WatchFaceService$Companion
pub struct WatchFaceService_Companion(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for WatchFaceService_Companion with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for WatchFaceService_Companion with from_jobject(obj) {
  WatchFaceService_Companion(obj)
}

pub impl @JniRuntime.JavaObject for WatchFaceService_Companion with static_class_name() {
  Some(b"androidx/wear/watchface/WatchFaceService$Companion")
}

pub impl Eq for WatchFaceService_Companion with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for WatchFaceService_Companion with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for WatchFaceService_Companion with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend WatchFaceService_Companion with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend WatchFaceService_Companion with Eq::{equal, not_equal}

pub extend WatchFaceService_Companion with Hash::{hash_combine, hash}

pub extend WatchFaceService_Companion with Show::{output, to_string}

pub impl @debug.Debug for WatchFaceService_Companion with to_repr(self) {
  @debug.Repr::opaque_("WatchFaceService_Companion", @debug.Repr::literal(self.0.to_string()))
}

pub extend WatchFaceService_Companion with @debug.Debug::{to_repr}

pub(open) trait IsWatchFaceService_Companion {
  as_watch_face_service_companion(Self) -> WatchFaceService_Companion
}

pub impl IsWatchFaceService_Companion for WatchFaceService_Companion with as_watch_face_service_companion(self) {
  self
}

pub extend WatchFaceService_Companion with IsWatchFaceService_Companion::{as_watch_face_service_companion}

pub impl @JavaLang.IsObject for WatchFaceService_Companion with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend WatchFaceService_Companion with @JavaLang.IsObject::{as_object}

pub fn[T : @JniRuntime.JavaObject] WatchFaceService_Companion::cast(obj : T) -> WatchFaceService_Companion? {
  @JniRuntime.cast(obj.as_jobject())
}

