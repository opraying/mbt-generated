///|
/// Builder for `TimeInterval`
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/TimelineBuilders.TimeInterval.Builder>
/// java: androidx.wear.protolayout.TimelineBuilders$TimeInterval$Builder
pub struct TimelineBuilders_TimeInterval_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TimelineBuilders_TimeInterval_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TimelineBuilders_TimeInterval_Builder with fn from_jobject(
  obj,
) {
  TimelineBuilders_TimeInterval_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for TimelineBuilders_TimeInterval_Builder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/TimelineBuilders$TimeInterval$Builder")
}

///|
pub impl Eq for TimelineBuilders_TimeInterval_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TimelineBuilders_TimeInterval_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TimelineBuilders_TimeInterval_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TimelineBuilders_TimeInterval_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TimelineBuilders_TimeInterval_Builder with Eq::{equal, not_equal}

///|
pub extend TimelineBuilders_TimeInterval_Builder with Hash::{hash_combine, hash}

///|
pub extend TimelineBuilders_TimeInterval_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for TimelineBuilders_TimeInterval_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "TimelineBuilders_TimeInterval_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TimelineBuilders_TimeInterval_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsTimelineBuilders_TimeInterval_Builder {
  fn as_timeline_builders_time_interval_builder(Self) -> TimelineBuilders_TimeInterval_Builder
}

///|
pub impl IsTimelineBuilders_TimeInterval_Builder for TimelineBuilders_TimeInterval_Builder with fn as_timeline_builders_time_interval_builder(
  self,
) {
  self
}

///|
pub extend TimelineBuilders_TimeInterval_Builder with IsTimelineBuilders_TimeInterval_Builder::{
  as_timeline_builders_time_interval_builder,
}

///|
pub impl @JavaLang.IsObject for TimelineBuilders_TimeInterval_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TimelineBuilders_TimeInterval_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_timeline_builders_time_interval_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/TimelineBuilders$TimeInterval$Builder", b"build", b"()Landroidx/wear/protolayout/TimelineBuilders$TimeInterval;",
  false,
)

///|
/// Builds an instance from accumulated values.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/TimelineBuilders.TimeInterval.Builder#build()>
pub fn TimelineBuilders_TimeInterval_Builder::build(
  self : TimelineBuilders_TimeInterval_Builder,
) -> TimelineBuilders_TimeInterval {
  let value = m_timeline_builders_time_interval_builder__build.invoke_obj_0(
    self.0,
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
let m_timeline_builders_time_interval_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/TimelineBuilders$TimeInterval$Builder", b"<init>",
  b"()V", false,
)

///|
/// Creates an instance of `Builder`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/TimelineBuilders.TimeInterval.Builder#Builder()>
pub fn TimelineBuilders_TimeInterval_Builder::new() -> TimelineBuilders_TimeInterval_Builder {
  let made = m_timeline_builders_time_interval_builder__new.invoke_new_0()
  match made {
    Some(obj) => TimelineBuilders_TimeInterval_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TimelineBuilders_TimeInterval_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_timeline_builders_time_interval_builder__set_end_millis : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/TimelineBuilders$TimeInterval$Builder", b"setEndMillis",
  b"(J)Landroidx/wear/protolayout/TimelineBuilders$TimeInterval$Builder;", false,
)

///|
/// Sets end point of the time interval, in milliseconds since the Unix epoch.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/TimelineBuilders.TimeInterval.Builder#setEndMillis(long)>
pub fn TimelineBuilders_TimeInterval_Builder::set_end_millis(
  self : TimelineBuilders_TimeInterval_Builder,
  end_millis : Int64,
) -> TimelineBuilders_TimeInterval_Builder {
  let value = m_timeline_builders_time_interval_builder__set_end_millis.invoke_obj_i64(
    self.0,
    end_millis,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TimelineBuilders_TimeInterval_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => TimelineBuilders_TimeInterval_Builder::from_jobject(obj)
  }
}

///|
let m_timeline_builders_time_interval_builder__set_start_millis : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/TimelineBuilders$TimeInterval$Builder", b"setStartMillis",
  b"(J)Landroidx/wear/protolayout/TimelineBuilders$TimeInterval$Builder;", false,
)

///|
/// Sets starting point of the time interval, in milliseconds since the Unix epoch.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/TimelineBuilders.TimeInterval.Builder#setStartMillis(long)>
pub fn TimelineBuilders_TimeInterval_Builder::set_start_millis(
  self : TimelineBuilders_TimeInterval_Builder,
  start_millis : Int64,
) -> TimelineBuilders_TimeInterval_Builder {
  let value = m_timeline_builders_time_interval_builder__set_start_millis.invoke_obj_i64(
    self.0,
    start_millis,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TimelineBuilders_TimeInterval_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => TimelineBuilders_TimeInterval_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TimelineBuilders_TimeInterval_Builder::cast(
  obj : T,
) -> TimelineBuilders_TimeInterval_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
