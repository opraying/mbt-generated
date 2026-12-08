///|
/// java: androidx.wear.protolayout.proto.TimelineProto$Timeline
/// shell: name only
pub struct TimelineProto_Timeline(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TimelineProto_Timeline with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TimelineProto_Timeline with fn from_jobject(
  obj,
) {
  TimelineProto_Timeline(obj)
}

///|
pub impl @JniRuntime.JavaObject for TimelineProto_Timeline with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/TimelineProto$Timeline")
}

///|
pub impl Eq for TimelineProto_Timeline with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TimelineProto_Timeline with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TimelineProto_Timeline with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TimelineProto_Timeline with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TimelineProto_Timeline with Eq::{equal, not_equal}

///|
pub extend TimelineProto_Timeline with Hash::{hash_combine, hash}

///|
pub extend TimelineProto_Timeline with Show::{output, to_string}

///|
pub impl @debug.Debug for TimelineProto_Timeline with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TimelineProto_Timeline",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TimelineProto_Timeline with @debug.Debug::{to_repr}

///|
pub(open) trait IsTimelineProto_Timeline {
  fn as_timeline_proto_timeline(Self) -> TimelineProto_Timeline
}

///|
pub impl IsTimelineProto_Timeline for TimelineProto_Timeline with fn as_timeline_proto_timeline(
  self,
) {
  self
}

///|
pub extend TimelineProto_Timeline with IsTimelineProto_Timeline::{
  as_timeline_proto_timeline,
}

///|
pub impl IsTimelineProto_TimelineOrBuilder for TimelineProto_Timeline with fn as_timeline_proto_timeline_or_builder(
  self,
) {
  TimelineProto_TimelineOrBuilder::from_jobject(self.0)
}

///|
pub extend TimelineProto_Timeline with IsTimelineProto_TimelineOrBuilder::{
  as_timeline_proto_timeline_or_builder,
}
