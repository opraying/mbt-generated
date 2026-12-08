///|
/// java: android.service.wallpaper.WallpaperService
/// shell: name only
pub struct WallpaperService(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WallpaperService with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WallpaperService with fn from_jobject(obj) {
  WallpaperService(obj)
}

///|
pub impl @JniRuntime.JavaObject for WallpaperService with fn static_class_name() {
  Some(b"android/service/wallpaper/WallpaperService")
}

///|
pub impl Eq for WallpaperService with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WallpaperService with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WallpaperService with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WallpaperService with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WallpaperService with Eq::{equal, not_equal}

///|
pub extend WallpaperService with Hash::{hash_combine, hash}

///|
pub extend WallpaperService with Show::{output, to_string}

///|
pub impl @debug.Debug for WallpaperService with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WallpaperService",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WallpaperService with @debug.Debug::{to_repr}

///|
pub(open) trait IsWallpaperService {
  fn as_wallpaper_service(Self) -> WallpaperService
}

///|
pub impl IsWallpaperService for WallpaperService with fn as_wallpaper_service(
  self,
) {
  self
}

///|
pub extend WallpaperService with IsWallpaperService::{as_wallpaper_service}
