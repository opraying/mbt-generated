///|
/// java: androidx.wear.protolayout.proto.TimelineProto$TimelineOrBuilder
/// shell: name only
pub struct TimelineProto_TimelineOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TimelineProto_TimelineOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TimelineProto_TimelineOrBuilder with fn from_jobject(
  obj,
) {
  TimelineProto_TimelineOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for TimelineProto_TimelineOrBuilder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/TimelineProto$TimelineOrBuilder")
}

///|
pub impl Eq for TimelineProto_TimelineOrBuilder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TimelineProto_TimelineOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TimelineProto_TimelineOrBuilder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TimelineProto_TimelineOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TimelineProto_TimelineOrBuilder with Eq::{equal, not_equal}

///|
pub extend TimelineProto_TimelineOrBuilder with Hash::{hash_combine, hash}

///|
pub extend TimelineProto_TimelineOrBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for TimelineProto_TimelineOrBuilder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TimelineProto_TimelineOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TimelineProto_TimelineOrBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsTimelineProto_TimelineOrBuilder {
  fn as_timeline_proto_timeline_or_builder(Self) -> TimelineProto_TimelineOrBuilder
}

///|
pub impl IsTimelineProto_TimelineOrBuilder for TimelineProto_TimelineOrBuilder with fn as_timeline_proto_timeline_or_builder(
  self,
) {
  self
}

///|
pub extend TimelineProto_TimelineOrBuilder with IsTimelineProto_TimelineOrBuilder::{
  as_timeline_proto_timeline_or_builder,
}
