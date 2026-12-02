/// java: com.google.android.material.internal.NavigationMenuPresenter
/// shell: name only
pub struct NavigationMenuPresenter(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for NavigationMenuPresenter with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for NavigationMenuPresenter with from_jobject(obj) {
  NavigationMenuPresenter(obj)
}

pub impl @JniRuntime.JavaObject for NavigationMenuPresenter with static_class_name() {
  Some(b"com/google/android/material/internal/NavigationMenuPresenter")
}

pub impl Eq for NavigationMenuPresenter with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for NavigationMenuPresenter with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for NavigationMenuPresenter with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend NavigationMenuPresenter with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend NavigationMenuPresenter with Eq::{equal, not_equal}

pub extend NavigationMenuPresenter with Hash::{hash_combine, hash}

pub extend NavigationMenuPresenter with Show::{output, to_string}

pub impl @debug.Debug for NavigationMenuPresenter with to_repr(self) {
  @debug.Repr::opaque_("NavigationMenuPresenter", @debug.Repr::literal(self.0.to_string()))
}

pub extend NavigationMenuPresenter with @debug.Debug::{to_repr}

pub(open) trait IsNavigationMenuPresenter {
  as_navigation_menu_presenter(Self) -> NavigationMenuPresenter
}

pub impl IsNavigationMenuPresenter for NavigationMenuPresenter with as_navigation_menu_presenter(self) {
  self
}

pub extend NavigationMenuPresenter with IsNavigationMenuPresenter::{as_navigation_menu_presenter}

