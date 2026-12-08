///|
/// A time interval, typically used to describe the validity period of a `TimelineEntry`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/TimelineBuilders.TimeInterval>
/// java: androidx.wear.protolayout.TimelineBuilders$TimeInterval
pub struct TimelineBuilders_TimeInterval(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TimelineBuilders_TimeInterval with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TimelineBuilders_TimeInterval with fn from_jobject(
  obj,
) {
  TimelineBuilders_TimeInterval(obj)
}

///|
pub impl @JniRuntime.JavaObject for TimelineBuilders_TimeInterval with fn static_class_name() {
  Some(b"androidx/wear/protolayout/TimelineBuilders$TimeInterval")
}

///|
pub impl Eq for TimelineBuilders_TimeInterval with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TimelineBuilders_TimeInterval with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TimelineBuilders_TimeInterval with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TimelineBuilders_TimeInterval with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TimelineBuilders_TimeInterval with Eq::{equal, not_equal}

///|
pub extend TimelineBuilders_TimeInterval with Hash::{hash_combine, hash}

///|
pub extend TimelineBuilders_TimeInterval with Show::{output, to_string}

///|
pub impl @debug.Debug for TimelineBuilders_TimeInterval with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TimelineBuilders_TimeInterval",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TimelineBuilders_TimeInterval with @debug.Debug::{to_repr}

///|
pub(open) trait IsTimelineBuilders_TimeInterval {
  fn as_timeline_builders_time_interval(Self) -> TimelineBuilders_TimeInterval
}

///|
pub impl IsTimelineBuilders_TimeInterval for TimelineBuilders_TimeInterval with fn as_timeline_builders_time_interval(
  self,
) {
  self
}

///|
pub extend TimelineBuilders_TimeInterval with IsTimelineBuilders_TimeInterval::{
  as_timeline_builders_time_interval,
}

///|
pub impl @JavaLang.IsObject for TimelineBuilders_TimeInterval with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TimelineBuilders_TimeInterval with @JavaLang.IsObject::{as_object}

///|
let m_timeline_builders_time_interval__end_millis : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/TimelineBuilders$TimeInterval", b"getEndMillis", b"()J",
  false,
)

///|
/// Gets end point of the time interval, in milliseconds since the Unix epoch.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/TimelineBuilders.TimeInterval#getEndMillis()>
pub fn TimelineBuilders_TimeInterval::end_millis(
  self : TimelineBuilders_TimeInterval,
) -> Int64 {
  let value = m_timeline_builders_time_interval__end_millis.invoke_i64_0(self.0)
  value
}

///|
let m_timeline_builders_time_interval__from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/TimelineBuilders$TimeInterval", b"fromProto", b"(Landroidx/wear/protolayout/proto/TimelineProto$TimeInterval;)Landroidx/wear/protolayout/TimelineBuilders$TimeInterval;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/TimelineBuilders.TimeInterval#fromProto(androidx.wear.protolayout.proto.TimelineProto.TimeInterval)>
pub fn[T : @AndroidxWearProtolayoutProto.IsTimelineProto_TimeInterval] TimelineBuilders_TimeInterval::from_proto(
  proto : T,
) -> TimelineBuilders_TimeInterval {
  let value = m_timeline_builders_time_interval__from_proto.invoke_static_obj_obj(
    proto.as_timeline_proto_time_interval().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TimelineBuilders_TimeInterval::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TimelineBuilders_TimeInterval::from_jobject(obj)
  }
}

///|
let m_timeline_builders_time_interval__start_millis : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/TimelineBuilders$TimeInterval", b"getStartMillis",
  b"()J", false,
)

///|
/// Gets starting point of the time interval, in milliseconds since the Unix epoch.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/TimelineBuilders.TimeInterval#getStartMillis()>
pub fn TimelineBuilders_TimeInterval::start_millis(
  self : TimelineBuilders_TimeInterval,
) -> Int64 {
  let value = m_timeline_builders_time_interval__start_millis.invoke_i64_0(
    self.0,
  )
  value
}

///|
let m_timeline_builders_time_interval__to_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/TimelineBuilders$TimeInterval", b"toProto", b"()Landroidx/wear/protolayout/proto/TimelineProto$TimeInterval;",
  false,
)

///|
/// Returns the internal proto instance.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/TimelineBuilders.TimeInterval#toProto()>
pub fn TimelineBuilders_TimeInterval::to_proto(
  self : TimelineBuilders_TimeInterval,
) -> @AndroidxWearProtolayoutProto.TimelineProto_TimeInterval {
  let value = m_timeline_builders_time_interval__to_proto.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutProto.TimelineProto_TimeInterval::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutProto.TimelineProto_TimeInterval::from_jobject(
        obj,
      )
  }
}

///|
let m_timeline_builders_time_interval__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/TimelineBuilders$TimeInterval", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/TimelineBuilders.TimeInterval#toString()>
pub fn TimelineBuilders_TimeInterval::to_string_(
  self : TimelineBuilders_TimeInterval,
) -> String {
  let value = m_timeline_builders_time_interval__to_string_.invoke_string_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TimelineBuilders_TimeInterval::cast(
  obj : T,
) -> TimelineBuilders_TimeInterval? {
  @JniRuntime.cast(obj.as_jobject())
}
