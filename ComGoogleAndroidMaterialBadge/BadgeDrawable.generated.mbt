///|
/// java: com.google.android.material.badge.BadgeDrawable
/// shell: name only
pub struct BadgeDrawable(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BadgeDrawable with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BadgeDrawable with fn from_jobject(obj) {
  BadgeDrawable(obj)
}

///|
pub impl @JniRuntime.JavaObject for BadgeDrawable with fn static_class_name() {
  Some(b"com/google/android/material/badge/BadgeDrawable")
}

///|
pub impl Eq for BadgeDrawable with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BadgeDrawable with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BadgeDrawable with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BadgeDrawable with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BadgeDrawable with Eq::{equal, not_equal}

///|
pub extend BadgeDrawable with Hash::{hash_combine, hash}

///|
pub extend BadgeDrawable with Show::{output, to_string}

///|
pub impl @debug.Debug for BadgeDrawable with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BadgeDrawable",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BadgeDrawable with @debug.Debug::{to_repr}

///|
pub(open) trait IsBadgeDrawable {
  fn as_badge_drawable(Self) -> BadgeDrawable
}

///|
pub impl IsBadgeDrawable for BadgeDrawable with fn as_badge_drawable(self) {
  self
}

///|
pub extend BadgeDrawable with IsBadgeDrawable::{as_badge_drawable}
