///|
/// java: androidx.navigationevent.NavigationEventHandler
/// shell: name only
pub struct NavigationEventHandler[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for NavigationEventHandler[T] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for NavigationEventHandler[T] with fn from_jobject(
  obj,
) {
  NavigationEventHandler(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for NavigationEventHandler[T] with fn static_class_name() {
  Some(b"androidx/navigationevent/NavigationEventHandler")
}

///|
pub impl[T] Eq for NavigationEventHandler[T] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T] Hash for NavigationEventHandler[T] with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for NavigationEventHandler[T] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NavigationEventHandler with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NavigationEventHandler with Eq::{equal, not_equal}

///|
pub extend NavigationEventHandler with Hash::{hash_combine, hash}

///|
pub extend NavigationEventHandler with Show::{output, to_string}

///|
pub impl[T] @debug.Debug for NavigationEventHandler[T] with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NavigationEventHandler",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NavigationEventHandler with @debug.Debug::{to_repr}

///|
pub(open) trait IsNavigationEventHandler {
  fn as_navigation_event_handler(Self) -> NavigationEventHandler[
    @JniRuntime.JObject,
  ]
}

///|
pub impl[T] IsNavigationEventHandler for NavigationEventHandler[T] with fn as_navigation_event_handler(
  self,
) {
  NavigationEventHandler::from_jobject(self.0)
}

///|
pub extend NavigationEventHandler with IsNavigationEventHandler::{
  as_navigation_event_handler,
}
