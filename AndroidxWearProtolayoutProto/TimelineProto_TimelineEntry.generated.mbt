///|
/// java: androidx.wear.protolayout.proto.TimelineProto$TimelineEntry
/// shell: name only
pub struct TimelineProto_TimelineEntry(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TimelineProto_TimelineEntry with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TimelineProto_TimelineEntry with fn from_jobject(
  obj,
) {
  TimelineProto_TimelineEntry(obj)
}

///|
pub impl @JniRuntime.JavaObject for TimelineProto_TimelineEntry with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/TimelineProto$TimelineEntry")
}

///|
pub impl Eq for TimelineProto_TimelineEntry with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TimelineProto_TimelineEntry with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TimelineProto_TimelineEntry with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TimelineProto_TimelineEntry with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TimelineProto_TimelineEntry with Eq::{equal, not_equal}

///|
pub extend TimelineProto_TimelineEntry with Hash::{hash_combine, hash}

///|
pub extend TimelineProto_TimelineEntry with Show::{output, to_string}

///|
pub impl @debug.Debug for TimelineProto_TimelineEntry with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TimelineProto_TimelineEntry",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TimelineProto_TimelineEntry with @debug.Debug::{to_repr}

///|
pub(open) trait IsTimelineProto_TimelineEntry {
  fn as_timeline_proto_timeline_entry(Self) -> TimelineProto_TimelineEntry
}

///|
pub impl IsTimelineProto_TimelineEntry for TimelineProto_TimelineEntry with fn as_timeline_proto_timeline_entry(
  self,
) {
  self
}

///|
pub extend TimelineProto_TimelineEntry with IsTimelineProto_TimelineEntry::{
  as_timeline_proto_timeline_entry,
}

///|
pub impl IsTimelineProto_TimelineEntryOrBuilder for TimelineProto_TimelineEntry with fn as_timeline_proto_timeline_entry_or_builder(
  self,
) {
  TimelineProto_TimelineEntryOrBuilder::from_jobject(self.0)
}

///|
pub extend TimelineProto_TimelineEntry with IsTimelineProto_TimelineEntryOrBuilder::{
  as_timeline_proto_timeline_entry_or_builder,
}
