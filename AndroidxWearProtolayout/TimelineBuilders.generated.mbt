///|
/// Builders for a timeline with entries representing content that should be displayed within given time intervals.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/TimelineBuilders>
/// java: androidx.wear.protolayout.TimelineBuilders
pub struct TimelineBuilders(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TimelineBuilders with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TimelineBuilders with fn from_jobject(obj) {
  TimelineBuilders(obj)
}

///|
pub impl @JniRuntime.JavaObject for TimelineBuilders with fn static_class_name() {
  Some(b"androidx/wear/protolayout/TimelineBuilders")
}

///|
pub impl Eq for TimelineBuilders with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TimelineBuilders with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TimelineBuilders with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TimelineBuilders with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TimelineBuilders with Eq::{equal, not_equal}

///|
pub extend TimelineBuilders with Hash::{hash_combine, hash}

///|
pub extend TimelineBuilders with Show::{output, to_string}

///|
pub impl @debug.Debug for TimelineBuilders with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TimelineBuilders",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TimelineBuilders with @debug.Debug::{to_repr}

///|
pub(open) trait IsTimelineBuilders {
  fn as_timeline_builders(Self) -> TimelineBuilders
}

///|
pub impl IsTimelineBuilders for TimelineBuilders with fn as_timeline_builders(
  self,
) {
  self
}

///|
pub extend TimelineBuilders with IsTimelineBuilders::{as_timeline_builders}

///|
pub impl @JavaLang.IsObject for TimelineBuilders with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TimelineBuilders with @JavaLang.IsObject::{as_object}

///|
pub fn[T : @JniRuntime.JavaObject] TimelineBuilders::cast(
  obj : T,
) -> TimelineBuilders? {
  @JniRuntime.cast(obj.as_jobject())
}
