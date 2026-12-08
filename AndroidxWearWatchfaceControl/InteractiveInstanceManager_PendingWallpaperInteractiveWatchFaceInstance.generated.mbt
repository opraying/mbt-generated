///|
/// java: androidx.wear.watchface.control.InteractiveInstanceManager$PendingWallpaperInteractiveWatchFaceInstance
/// shell: name only
pub struct InteractiveInstanceManager_PendingWallpaperInteractiveWatchFaceInstance(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for InteractiveInstanceManager_PendingWallpaperInteractiveWatchFaceInstance with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for InteractiveInstanceManager_PendingWallpaperInteractiveWatchFaceInstance with fn from_jobject(
  obj,
) {
  InteractiveInstanceManager_PendingWallpaperInteractiveWatchFaceInstance(obj)
}

///|
pub impl @JniRuntime.JavaObject for InteractiveInstanceManager_PendingWallpaperInteractiveWatchFaceInstance with fn static_class_name() {
  Some(
    b"androidx/wear/watchface/control/InteractiveInstanceManager$PendingWallpaperInteractiveWatchFaceInstance",
  )
}

///|
pub impl Eq for InteractiveInstanceManager_PendingWallpaperInteractiveWatchFaceInstance with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for InteractiveInstanceManager_PendingWallpaperInteractiveWatchFaceInstance with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for InteractiveInstanceManager_PendingWallpaperInteractiveWatchFaceInstance with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend InteractiveInstanceManager_PendingWallpaperInteractiveWatchFaceInstance with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend InteractiveInstanceManager_PendingWallpaperInteractiveWatchFaceInstance with Eq::{
  equal,
  not_equal,
}

///|
pub extend InteractiveInstanceManager_PendingWallpaperInteractiveWatchFaceInstance with Hash::{
  hash_combine,
  hash,
}

///|
pub extend InteractiveInstanceManager_PendingWallpaperInteractiveWatchFaceInstance with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for InteractiveInstanceManager_PendingWallpaperInteractiveWatchFaceInstance with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "InteractiveInstanceManager_PendingWallpaperInteractiveWatchFaceInstance",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend InteractiveInstanceManager_PendingWallpaperInteractiveWatchFaceInstance with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsInteractiveInstanceManager_PendingWallpaperInteractiveWatchFaceInstance {
  fn as_interactive_instance_manager_pending_wallpaper_interactive_watch_face_instance(
    Self,
  ) -> InteractiveInstanceManager_PendingWallpaperInteractiveWatchFaceInstance
}

///|
pub impl IsInteractiveInstanceManager_PendingWallpaperInteractiveWatchFaceInstance for InteractiveInstanceManager_PendingWallpaperInteractiveWatchFaceInstance with fn as_interactive_instance_manager_pending_wallpaper_interactive_watch_face_instance(
  self,
) {
  self
}

///|
pub extend InteractiveInstanceManager_PendingWallpaperInteractiveWatchFaceInstance with IsInteractiveInstanceManager_PendingWallpaperInteractiveWatchFaceInstance::{
  as_interactive_instance_manager_pending_wallpaper_interactive_watch_face_instance,
}
