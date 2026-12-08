///|
/// java: androidx.navigationevent.DirectNavigationEventInput
/// shell: name only
pub struct DirectNavigationEventInput(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DirectNavigationEventInput with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DirectNavigationEventInput with fn from_jobject(
  obj,
) {
  DirectNavigationEventInput(obj)
}

///|
pub impl @JniRuntime.JavaObject for DirectNavigationEventInput with fn static_class_name() {
  Some(b"androidx/navigationevent/DirectNavigationEventInput")
}

///|
pub impl Eq for DirectNavigationEventInput with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DirectNavigationEventInput with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DirectNavigationEventInput with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DirectNavigationEventInput with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DirectNavigationEventInput with Eq::{equal, not_equal}

///|
pub extend DirectNavigationEventInput with Hash::{hash_combine, hash}

///|
pub extend DirectNavigationEventInput with Show::{output, to_string}

///|
pub impl @debug.Debug for DirectNavigationEventInput with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DirectNavigationEventInput",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DirectNavigationEventInput with @debug.Debug::{to_repr}

///|
pub(open) trait IsDirectNavigationEventInput {
  fn as_direct_navigation_event_input(Self) -> DirectNavigationEventInput
}

///|
pub impl IsDirectNavigationEventInput for DirectNavigationEventInput with fn as_direct_navigation_event_input(
  self,
) {
  self
}

///|
pub extend DirectNavigationEventInput with IsDirectNavigationEventInput::{
  as_direct_navigation_event_input,
}

///|
pub impl IsNavigationEventInput for DirectNavigationEventInput with fn as_navigation_event_input(
  self,
) {
  NavigationEventInput::from_jobject(self.0)
}

///|
pub extend DirectNavigationEventInput with IsNavigationEventInput::{
  as_navigation_event_input,
}
