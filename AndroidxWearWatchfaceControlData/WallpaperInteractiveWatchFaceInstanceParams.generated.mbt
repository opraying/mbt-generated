///|
/// java: androidx.wear.watchface.control.data.WallpaperInteractiveWatchFaceInstanceParams
/// shell: name only
pub struct WallpaperInteractiveWatchFaceInstanceParams(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WallpaperInteractiveWatchFaceInstanceParams with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WallpaperInteractiveWatchFaceInstanceParams with fn from_jobject(
  obj,
) {
  WallpaperInteractiveWatchFaceInstanceParams(obj)
}

///|
pub impl @JniRuntime.JavaObject for WallpaperInteractiveWatchFaceInstanceParams with fn static_class_name() {
  Some(
    b"androidx/wear/watchface/control/data/WallpaperInteractiveWatchFaceInstanceParams",
  )
}

///|
pub impl Eq for WallpaperInteractiveWatchFaceInstanceParams with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for WallpaperInteractiveWatchFaceInstanceParams with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WallpaperInteractiveWatchFaceInstanceParams with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WallpaperInteractiveWatchFaceInstanceParams with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WallpaperInteractiveWatchFaceInstanceParams with Eq::{
  equal,
  not_equal,
}

///|
pub extend WallpaperInteractiveWatchFaceInstanceParams with Hash::{
  hash_combine,
  hash,
}

///|
pub extend WallpaperInteractiveWatchFaceInstanceParams with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for WallpaperInteractiveWatchFaceInstanceParams with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "WallpaperInteractiveWatchFaceInstanceParams",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WallpaperInteractiveWatchFaceInstanceParams with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsWallpaperInteractiveWatchFaceInstanceParams {
  fn as_wallpaper_interactive_watch_face_instance_params(Self) -> WallpaperInteractiveWatchFaceInstanceParams
}

///|
pub impl IsWallpaperInteractiveWatchFaceInstanceParams for WallpaperInteractiveWatchFaceInstanceParams with fn as_wallpaper_interactive_watch_face_instance_params(
  self,
) {
  self
}

///|
pub extend WallpaperInteractiveWatchFaceInstanceParams with IsWallpaperInteractiveWatchFaceInstanceParams::{
  as_wallpaper_interactive_watch_face_instance_params,
}
