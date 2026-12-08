///|
/// A tagging interface that all event listener interfaces must extend.
/// Docs: <https://developer.android.com/reference/java/util/EventListener>
/// java: java.util.EventListener
pub struct EventListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for EventListener with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for EventListener with fn from_jobject(obj) {
  EventListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for EventListener with fn static_class_name() {
  Some(b"java/util/EventListener")
}

///|
pub impl Eq for EventListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for EventListener with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for EventListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend EventListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend EventListener with Eq::{equal, not_equal}

///|
pub extend EventListener with Hash::{hash_combine, hash}

///|
pub extend EventListener with Show::{output, to_string}

///|
pub impl @debug.Debug for EventListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "EventListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend EventListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsEventListener {
  fn as_event_listener(Self) -> EventListener
}

///|
pub impl IsEventListener for EventListener with fn as_event_listener(self) {
  self
}

///|
pub extend EventListener with IsEventListener::{as_event_listener}

///|
pub impl @JavaLang.IsObject for EventListener with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend EventListener with @JavaLang.IsObject::{as_object}

///|
pub fn[T : @JniRuntime.JavaObject] EventListener::cast(
  obj : T,
) -> EventListener? {
  @JniRuntime.cast(obj.as_jobject())
}
