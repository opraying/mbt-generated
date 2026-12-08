///|
/// java: androidx.navigationevent.NavigationEventDispatcherOwner
/// shell: name only
pub struct NavigationEventDispatcherOwner(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NavigationEventDispatcherOwner with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NavigationEventDispatcherOwner with fn from_jobject(
  obj,
) {
  NavigationEventDispatcherOwner(obj)
}

///|
pub impl @JniRuntime.JavaObject for NavigationEventDispatcherOwner with fn static_class_name() {
  Some(b"androidx/navigationevent/NavigationEventDispatcherOwner")
}

///|
pub impl Eq for NavigationEventDispatcherOwner with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NavigationEventDispatcherOwner with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NavigationEventDispatcherOwner with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NavigationEventDispatcherOwner with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NavigationEventDispatcherOwner with Eq::{equal, not_equal}

///|
pub extend NavigationEventDispatcherOwner with Hash::{hash_combine, hash}

///|
pub extend NavigationEventDispatcherOwner with Show::{output, to_string}

///|
pub impl @debug.Debug for NavigationEventDispatcherOwner with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NavigationEventDispatcherOwner",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NavigationEventDispatcherOwner with @debug.Debug::{to_repr}

///|
pub(open) trait IsNavigationEventDispatcherOwner {
  fn as_navigation_event_dispatcher_owner(Self) -> NavigationEventDispatcherOwner
}

///|
pub impl IsNavigationEventDispatcherOwner for NavigationEventDispatcherOwner with fn as_navigation_event_dispatcher_owner(
  self,
) {
  self
}

///|
pub extend NavigationEventDispatcherOwner with IsNavigationEventDispatcherOwner::{
  as_navigation_event_dispatcher_owner,
}
