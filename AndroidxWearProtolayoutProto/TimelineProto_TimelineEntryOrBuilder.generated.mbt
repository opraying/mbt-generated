/// java: androidx.wear.protolayout.proto.TimelineProto$TimelineEntryOrBuilder
/// shell: name only
pub struct TimelineProto_TimelineEntryOrBuilder(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for TimelineProto_TimelineEntryOrBuilder with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for TimelineProto_TimelineEntryOrBuilder with from_jobject(obj) {
  TimelineProto_TimelineEntryOrBuilder(obj)
}

pub impl @JniRuntime.JavaObject for TimelineProto_TimelineEntryOrBuilder with static_class_name() {
  Some(b"androidx/wear/protolayout/proto/TimelineProto$TimelineEntryOrBuilder")
}

pub impl Eq for TimelineProto_TimelineEntryOrBuilder with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for TimelineProto_TimelineEntryOrBuilder with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for TimelineProto_TimelineEntryOrBuilder with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend TimelineProto_TimelineEntryOrBuilder with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend TimelineProto_TimelineEntryOrBuilder with Eq::{equal, not_equal}

pub extend TimelineProto_TimelineEntryOrBuilder with Hash::{hash_combine, hash}

pub extend TimelineProto_TimelineEntryOrBuilder with Show::{output, to_string}

pub impl @debug.Debug for TimelineProto_TimelineEntryOrBuilder with to_repr(self) {
  @debug.Repr::opaque_("TimelineProto_TimelineEntryOrBuilder", @debug.Repr::literal(self.0.to_string()))
}

pub extend TimelineProto_TimelineEntryOrBuilder with @debug.Debug::{to_repr}

pub(open) trait IsTimelineProto_TimelineEntryOrBuilder {
  as_timeline_proto_timeline_entry_or_builder(Self) -> TimelineProto_TimelineEntryOrBuilder
}

pub impl IsTimelineProto_TimelineEntryOrBuilder for TimelineProto_TimelineEntryOrBuilder with as_timeline_proto_timeline_entry_or_builder(self) {
  self
}

pub extend TimelineProto_TimelineEntryOrBuilder with IsTimelineProto_TimelineEntryOrBuilder::{as_timeline_proto_timeline_entry_or_builder}

