///|
/// java: androidx.navigationevent.NavigationEvent
/// shell: name only
pub struct NavigationEvent(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NavigationEvent with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NavigationEvent with fn from_jobject(obj) {
  NavigationEvent(obj)
}

///|
pub impl @JniRuntime.JavaObject for NavigationEvent with fn static_class_name() {
  Some(b"androidx/navigationevent/NavigationEvent")
}

///|
pub impl Eq for NavigationEvent with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NavigationEvent with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NavigationEvent with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NavigationEvent with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NavigationEvent with Eq::{equal, not_equal}

///|
pub extend NavigationEvent with Hash::{hash_combine, hash}

///|
pub extend NavigationEvent with Show::{output, to_string}

///|
pub impl @debug.Debug for NavigationEvent with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NavigationEvent",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NavigationEvent with @debug.Debug::{to_repr}

///|
pub(open) trait IsNavigationEvent {
  fn as_navigation_event(Self) -> NavigationEvent
}

///|
pub impl IsNavigationEvent for NavigationEvent with fn as_navigation_event(self) {
  self
}

///|
pub extend NavigationEvent with IsNavigationEvent::{as_navigation_event}
