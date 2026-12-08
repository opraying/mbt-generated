///|
/// java: androidx.wear.protolayout.proto.TimelineProto$TimelineEntry$Builder
/// shell: name only
pub struct TimelineProto_TimelineEntry_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TimelineProto_TimelineEntry_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TimelineProto_TimelineEntry_Builder with fn from_jobject(
  obj,
) {
  TimelineProto_TimelineEntry_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for TimelineProto_TimelineEntry_Builder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/TimelineProto$TimelineEntry$Builder")
}

///|
pub impl Eq for TimelineProto_TimelineEntry_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TimelineProto_TimelineEntry_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TimelineProto_TimelineEntry_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TimelineProto_TimelineEntry_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TimelineProto_TimelineEntry_Builder with Eq::{equal, not_equal}

///|
pub extend TimelineProto_TimelineEntry_Builder with Hash::{hash_combine, hash}

///|
pub extend TimelineProto_TimelineEntry_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for TimelineProto_TimelineEntry_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "TimelineProto_TimelineEntry_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TimelineProto_TimelineEntry_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsTimelineProto_TimelineEntry_Builder {
  fn as_timeline_proto_timeline_entry_builder(Self) -> TimelineProto_TimelineEntry_Builder
}

///|
pub impl IsTimelineProto_TimelineEntry_Builder for TimelineProto_TimelineEntry_Builder with fn as_timeline_proto_timeline_entry_builder(
  self,
) {
  self
}

///|
pub extend TimelineProto_TimelineEntry_Builder with IsTimelineProto_TimelineEntry_Builder::{
  as_timeline_proto_timeline_entry_builder,
}

///|
pub impl IsTimelineProto_TimelineEntryOrBuilder for TimelineProto_TimelineEntry_Builder with fn as_timeline_proto_timeline_entry_or_builder(
  self,
) {
  TimelineProto_TimelineEntryOrBuilder::from_jobject(self.0)
}

///|
pub extend TimelineProto_TimelineEntry_Builder with IsTimelineProto_TimelineEntryOrBuilder::{
  as_timeline_proto_timeline_entry_or_builder,
}
