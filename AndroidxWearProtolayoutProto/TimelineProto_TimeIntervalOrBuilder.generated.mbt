///|
/// java: androidx.wear.protolayout.proto.TimelineProto$TimeIntervalOrBuilder
/// shell: name only
pub struct TimelineProto_TimeIntervalOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TimelineProto_TimeIntervalOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TimelineProto_TimeIntervalOrBuilder with fn from_jobject(
  obj,
) {
  TimelineProto_TimeIntervalOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for TimelineProto_TimeIntervalOrBuilder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/TimelineProto$TimeIntervalOrBuilder")
}

///|
pub impl Eq for TimelineProto_TimeIntervalOrBuilder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TimelineProto_TimeIntervalOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TimelineProto_TimeIntervalOrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TimelineProto_TimeIntervalOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TimelineProto_TimeIntervalOrBuilder with Eq::{equal, not_equal}

///|
pub extend TimelineProto_TimeIntervalOrBuilder with Hash::{hash_combine, hash}

///|
pub extend TimelineProto_TimeIntervalOrBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for TimelineProto_TimeIntervalOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "TimelineProto_TimeIntervalOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TimelineProto_TimeIntervalOrBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsTimelineProto_TimeIntervalOrBuilder {
  fn as_timeline_proto_time_interval_or_builder(Self) -> TimelineProto_TimeIntervalOrBuilder
}

///|
pub impl IsTimelineProto_TimeIntervalOrBuilder for TimelineProto_TimeIntervalOrBuilder with fn as_timeline_proto_time_interval_or_builder(
  self,
) {
  self
}

///|
pub extend TimelineProto_TimeIntervalOrBuilder with IsTimelineProto_TimeIntervalOrBuilder::{
  as_timeline_proto_time_interval_or_builder,
}
