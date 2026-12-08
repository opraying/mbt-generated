///|
/// java: androidx.wear.protolayout.proto.TimelineProto$TimeInterval$Builder
/// shell: name only
pub struct TimelineProto_TimeInterval_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TimelineProto_TimeInterval_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TimelineProto_TimeInterval_Builder with fn from_jobject(
  obj,
) {
  TimelineProto_TimeInterval_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for TimelineProto_TimeInterval_Builder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/TimelineProto$TimeInterval$Builder")
}

///|
pub impl Eq for TimelineProto_TimeInterval_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TimelineProto_TimeInterval_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TimelineProto_TimeInterval_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TimelineProto_TimeInterval_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TimelineProto_TimeInterval_Builder with Eq::{equal, not_equal}

///|
pub extend TimelineProto_TimeInterval_Builder with Hash::{hash_combine, hash}

///|
pub extend TimelineProto_TimeInterval_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for TimelineProto_TimeInterval_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "TimelineProto_TimeInterval_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TimelineProto_TimeInterval_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsTimelineProto_TimeInterval_Builder {
  fn as_timeline_proto_time_interval_builder(Self) -> TimelineProto_TimeInterval_Builder
}

///|
pub impl IsTimelineProto_TimeInterval_Builder for TimelineProto_TimeInterval_Builder with fn as_timeline_proto_time_interval_builder(
  self,
) {
  self
}

///|
pub extend TimelineProto_TimeInterval_Builder with IsTimelineProto_TimeInterval_Builder::{
  as_timeline_proto_time_interval_builder,
}

///|
pub impl IsTimelineProto_TimeIntervalOrBuilder for TimelineProto_TimeInterval_Builder with fn as_timeline_proto_time_interval_or_builder(
  self,
) {
  TimelineProto_TimeIntervalOrBuilder::from_jobject(self.0)
}

///|
pub extend TimelineProto_TimeInterval_Builder with IsTimelineProto_TimeIntervalOrBuilder::{
  as_timeline_proto_time_interval_or_builder,
}
