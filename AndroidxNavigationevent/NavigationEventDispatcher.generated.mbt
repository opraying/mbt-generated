///|
/// java: androidx.navigationevent.NavigationEventDispatcher
/// shell: name only
pub struct NavigationEventDispatcher(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NavigationEventDispatcher with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NavigationEventDispatcher with fn from_jobject(
  obj,
) {
  NavigationEventDispatcher(obj)
}

///|
pub impl @JniRuntime.JavaObject for NavigationEventDispatcher with fn static_class_name() {
  Some(b"androidx/navigationevent/NavigationEventDispatcher")
}

///|
pub impl Eq for NavigationEventDispatcher with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NavigationEventDispatcher with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NavigationEventDispatcher with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NavigationEventDispatcher with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NavigationEventDispatcher with Eq::{equal, not_equal}

///|
pub extend NavigationEventDispatcher with Hash::{hash_combine, hash}

///|
pub extend NavigationEventDispatcher with Show::{output, to_string}

///|
pub impl @debug.Debug for NavigationEventDispatcher with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NavigationEventDispatcher",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NavigationEventDispatcher with @debug.Debug::{to_repr}

///|
pub(open) trait IsNavigationEventDispatcher {
  fn as_navigation_event_dispatcher(Self) -> NavigationEventDispatcher
}

///|
pub impl IsNavigationEventDispatcher for NavigationEventDispatcher with fn as_navigation_event_dispatcher(
  self,
) {
  self
}

///|
pub extend NavigationEventDispatcher with IsNavigationEventDispatcher::{
  as_navigation_event_dispatcher,
}
