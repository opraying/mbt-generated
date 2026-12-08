///|
/// java: androidx.navigationevent.NavigationEventInfo
/// shell: name only
pub struct NavigationEventInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NavigationEventInfo with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NavigationEventInfo with fn from_jobject(
  obj,
) {
  NavigationEventInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for NavigationEventInfo with fn static_class_name() {
  Some(b"androidx/navigationevent/NavigationEventInfo")
}

///|
pub impl Eq for NavigationEventInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NavigationEventInfo with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NavigationEventInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NavigationEventInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NavigationEventInfo with Eq::{equal, not_equal}

///|
pub extend NavigationEventInfo with Hash::{hash_combine, hash}

///|
pub extend NavigationEventInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for NavigationEventInfo with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NavigationEventInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NavigationEventInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsNavigationEventInfo {
  fn as_navigation_event_info(Self) -> NavigationEventInfo
}

///|
pub impl IsNavigationEventInfo for NavigationEventInfo with fn as_navigation_event_info(
  self,
) {
  self
}

///|
pub extend NavigationEventInfo with IsNavigationEventInfo::{
  as_navigation_event_info,
}
