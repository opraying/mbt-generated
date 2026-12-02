/// java: androidx.core.graphics.drawable.IconCompat
/// shell: name only
pub struct IconCompat(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for IconCompat with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for IconCompat with from_jobject(obj) {
  IconCompat(obj)
}

pub impl @JniRuntime.JavaObject for IconCompat with static_class_name() {
  Some(b"androidx/core/graphics/drawable/IconCompat")
}

pub impl Eq for IconCompat with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for IconCompat with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for IconCompat with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend IconCompat with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend IconCompat with Eq::{equal, not_equal}

pub extend IconCompat with Hash::{hash_combine, hash}

pub extend IconCompat with Show::{output, to_string}

pub impl @debug.Debug for IconCompat with to_repr(self) {
  @debug.Repr::opaque_("IconCompat", @debug.Repr::literal(self.0.to_string()))
}

pub extend IconCompat with @debug.Debug::{to_repr}

pub(open) trait IsIconCompat {
  as_icon_compat(Self) -> IconCompat
}

pub impl IsIconCompat for IconCompat with as_icon_compat(self) {
  self
}

pub extend IconCompat with IsIconCompat::{as_icon_compat}

