///|
/// java: com.google.android.material.internal.NavigationMenu
/// shell: name only
pub struct NavigationMenu(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NavigationMenu with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NavigationMenu with fn from_jobject(obj) {
  NavigationMenu(obj)
}

///|
pub impl @JniRuntime.JavaObject for NavigationMenu with fn static_class_name() {
  Some(b"com/google/android/material/internal/NavigationMenu")
}

///|
pub impl Eq for NavigationMenu with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NavigationMenu with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NavigationMenu with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NavigationMenu with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NavigationMenu with Eq::{equal, not_equal}

///|
pub extend NavigationMenu with Hash::{hash_combine, hash}

///|
pub extend NavigationMenu with Show::{output, to_string}

///|
pub impl @debug.Debug for NavigationMenu with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NavigationMenu",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NavigationMenu with @debug.Debug::{to_repr}

///|
pub(open) trait IsNavigationMenu {
  fn as_navigation_menu(Self) -> NavigationMenu
}

///|
pub impl IsNavigationMenu for NavigationMenu with fn as_navigation_menu(self) {
  self
}

///|
pub extend NavigationMenu with IsNavigationMenu::{as_navigation_menu}
