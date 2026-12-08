///|
/// java: com.google.android.material.elevation.ElevationOverlayProvider
/// shell: name only
pub struct ElevationOverlayProvider(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ElevationOverlayProvider with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ElevationOverlayProvider with fn from_jobject(
  obj,
) {
  ElevationOverlayProvider(obj)
}

///|
pub impl @JniRuntime.JavaObject for ElevationOverlayProvider with fn static_class_name() {
  Some(b"com/google/android/material/elevation/ElevationOverlayProvider")
}

///|
pub impl Eq for ElevationOverlayProvider with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ElevationOverlayProvider with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ElevationOverlayProvider with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ElevationOverlayProvider with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ElevationOverlayProvider with Eq::{equal, not_equal}

///|
pub extend ElevationOverlayProvider with Hash::{hash_combine, hash}

///|
pub extend ElevationOverlayProvider with Show::{output, to_string}

///|
pub impl @debug.Debug for ElevationOverlayProvider with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ElevationOverlayProvider",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ElevationOverlayProvider with @debug.Debug::{to_repr}

///|
pub(open) trait IsElevationOverlayProvider {
  fn as_elevation_overlay_provider(Self) -> ElevationOverlayProvider
}

///|
pub impl IsElevationOverlayProvider for ElevationOverlayProvider with fn as_elevation_overlay_provider(
  self,
) {
  self
}

///|
pub extend ElevationOverlayProvider with IsElevationOverlayProvider::{
  as_elevation_overlay_provider,
}
