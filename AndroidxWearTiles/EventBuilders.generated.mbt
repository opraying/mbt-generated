///|
/// Builders for messages used when events happen in the Tiles system.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/EventBuilders>
/// java: androidx.wear.tiles.EventBuilders
pub struct EventBuilders(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for EventBuilders with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for EventBuilders with fn from_jobject(obj) {
  EventBuilders(obj)
}

///|
pub impl @JniRuntime.JavaObject for EventBuilders with fn static_class_name() {
  Some(b"androidx/wear/tiles/EventBuilders")
}

///|
pub impl Eq for EventBuilders with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for EventBuilders with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for EventBuilders with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend EventBuilders with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend EventBuilders with Eq::{equal, not_equal}

///|
pub extend EventBuilders with Hash::{hash_combine, hash}

///|
pub extend EventBuilders with Show::{output, to_string}

///|
pub impl @debug.Debug for EventBuilders with fn to_repr(self) {
  @debug.Repr::opaque_(
    "EventBuilders",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend EventBuilders with @debug.Debug::{to_repr}

///|
pub(open) trait IsEventBuilders {
  fn as_event_builders(Self) -> EventBuilders
}

///|
pub impl IsEventBuilders for EventBuilders with fn as_event_builders(self) {
  self
}

///|
pub extend EventBuilders with IsEventBuilders::{as_event_builders}

///|
pub impl @JavaLang.IsObject for EventBuilders with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend EventBuilders with @JavaLang.IsObject::{as_object}

///|
pub fn[T : @JniRuntime.JavaObject] EventBuilders::cast(
  obj : T,
) -> EventBuilders? {
  @JniRuntime.cast(obj.as_jobject())
}
