///|
/// java: androidx.navigationevent.NavigationEventInput
/// shell: name only
pub struct NavigationEventInput(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NavigationEventInput with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NavigationEventInput with fn from_jobject(
  obj,
) {
  NavigationEventInput(obj)
}

///|
pub impl @JniRuntime.JavaObject for NavigationEventInput with fn static_class_name() {
  Some(b"androidx/navigationevent/NavigationEventInput")
}

///|
pub impl Eq for NavigationEventInput with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NavigationEventInput with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NavigationEventInput with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NavigationEventInput with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NavigationEventInput with Eq::{equal, not_equal}

///|
pub extend NavigationEventInput with Hash::{hash_combine, hash}

///|
pub extend NavigationEventInput with Show::{output, to_string}

///|
pub impl @debug.Debug for NavigationEventInput with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NavigationEventInput",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NavigationEventInput with @debug.Debug::{to_repr}

///|
pub(open) trait IsNavigationEventInput {
  fn as_navigation_event_input(Self) -> NavigationEventInput
}

///|
pub impl IsNavigationEventInput for NavigationEventInput with fn as_navigation_event_input(
  self,
) {
  self
}

///|
pub extend NavigationEventInput with IsNavigationEventInput::{
  as_navigation_event_input,
}
