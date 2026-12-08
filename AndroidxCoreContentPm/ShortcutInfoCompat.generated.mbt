///|
/// java: androidx.core.content.pm.ShortcutInfoCompat
/// shell: name only
pub struct ShortcutInfoCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ShortcutInfoCompat with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ShortcutInfoCompat with fn from_jobject(obj) {
  ShortcutInfoCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for ShortcutInfoCompat with fn static_class_name() {
  Some(b"androidx/core/content/pm/ShortcutInfoCompat")
}

///|
pub impl Eq for ShortcutInfoCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ShortcutInfoCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ShortcutInfoCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ShortcutInfoCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ShortcutInfoCompat with Eq::{equal, not_equal}

///|
pub extend ShortcutInfoCompat with Hash::{hash_combine, hash}

///|
pub extend ShortcutInfoCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for ShortcutInfoCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ShortcutInfoCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ShortcutInfoCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsShortcutInfoCompat {
  fn as_shortcut_info_compat(Self) -> ShortcutInfoCompat
}

///|
pub impl IsShortcutInfoCompat for ShortcutInfoCompat with fn as_shortcut_info_compat(
  self,
) {
  self
}

///|
pub extend ShortcutInfoCompat with IsShortcutInfoCompat::{
  as_shortcut_info_compat,
}
