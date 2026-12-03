/// java: android.service.wallpaper.WallpaperService$Engine
/// shell: name only
pub struct WallpaperService_Engine(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for WallpaperService_Engine with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for WallpaperService_Engine with from_jobject(obj) {
  WallpaperService_Engine(obj)
}

pub impl @JniRuntime.JavaObject for WallpaperService_Engine with static_class_name() {
  Some(b"android/service/wallpaper/WallpaperService$Engine")
}

pub impl Eq for WallpaperService_Engine with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for WallpaperService_Engine with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for WallpaperService_Engine with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend WallpaperService_Engine with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend WallpaperService_Engine with Eq::{equal, not_equal}

pub extend WallpaperService_Engine with Hash::{hash_combine, hash}

pub extend WallpaperService_Engine with Show::{output, to_string}

pub impl @debug.Debug for WallpaperService_Engine with to_repr(self) {
  @debug.Repr::opaque_("WallpaperService_Engine", @debug.Repr::literal(self.0.to_string()))
}

pub extend WallpaperService_Engine with @debug.Debug::{to_repr}

pub(open) trait IsWallpaperService_Engine {
  as_wallpaper_service_engine(Self) -> WallpaperService_Engine
}

pub impl IsWallpaperService_Engine for WallpaperService_Engine with as_wallpaper_service_engine(self) {
  self
}

pub extend WallpaperService_Engine with IsWallpaperService_Engine::{as_wallpaper_service_engine}

