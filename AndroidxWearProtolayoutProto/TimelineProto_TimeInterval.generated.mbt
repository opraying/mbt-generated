///|
/// java: androidx.wear.protolayout.proto.TimelineProto$TimeInterval
/// shell: name only
pub struct TimelineProto_TimeInterval(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TimelineProto_TimeInterval with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TimelineProto_TimeInterval with fn from_jobject(
  obj,
) {
  TimelineProto_TimeInterval(obj)
}

///|
pub impl @JniRuntime.JavaObject for TimelineProto_TimeInterval with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/TimelineProto$TimeInterval")
}

///|
pub impl Eq for TimelineProto_TimeInterval with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TimelineProto_TimeInterval with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TimelineProto_TimeInterval with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TimelineProto_TimeInterval with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TimelineProto_TimeInterval with Eq::{equal, not_equal}

///|
pub extend TimelineProto_TimeInterval with Hash::{hash_combine, hash}

///|
pub extend TimelineProto_TimeInterval with Show::{output, to_string}

///|
pub impl @debug.Debug for TimelineProto_TimeInterval with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TimelineProto_TimeInterval",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TimelineProto_TimeInterval with @debug.Debug::{to_repr}

///|
pub(open) trait IsTimelineProto_TimeInterval {
  fn as_timeline_proto_time_interval(Self) -> TimelineProto_TimeInterval
}

///|
pub impl IsTimelineProto_TimeInterval for TimelineProto_TimeInterval with fn as_timeline_proto_time_interval(
  self,
) {
  self
}

///|
pub extend TimelineProto_TimeInterval with IsTimelineProto_TimeInterval::{
  as_timeline_proto_time_interval,
}

///|
pub impl IsTimelineProto_TimeIntervalOrBuilder for TimelineProto_TimeInterval with fn as_timeline_proto_time_interval_or_builder(
  self,
) {
  TimelineProto_TimeIntervalOrBuilder::from_jobject(self.0)
}

///|
pub extend TimelineProto_TimeInterval with IsTimelineProto_TimeIntervalOrBuilder::{
  as_timeline_proto_time_interval_or_builder,
}
