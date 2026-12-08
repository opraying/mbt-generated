///|
/// Builder for `Timeline`
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/TimelineBuilders.Timeline.Builder>
/// java: androidx.wear.protolayout.TimelineBuilders$Timeline$Builder
pub struct TimelineBuilders_Timeline_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TimelineBuilders_Timeline_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TimelineBuilders_Timeline_Builder with fn from_jobject(
  obj,
) {
  TimelineBuilders_Timeline_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for TimelineBuilders_Timeline_Builder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/TimelineBuilders$Timeline$Builder")
}

///|
pub impl Eq for TimelineBuilders_Timeline_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TimelineBuilders_Timeline_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TimelineBuilders_Timeline_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TimelineBuilders_Timeline_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TimelineBuilders_Timeline_Builder with Eq::{equal, not_equal}

///|
pub extend TimelineBuilders_Timeline_Builder with Hash::{hash_combine, hash}

///|
pub extend TimelineBuilders_Timeline_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for TimelineBuilders_Timeline_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "TimelineBuilders_Timeline_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TimelineBuilders_Timeline_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsTimelineBuilders_Timeline_Builder {
  fn as_timeline_builders_timeline_builder(Self) -> TimelineBuilders_Timeline_Builder
}

///|
pub impl IsTimelineBuilders_Timeline_Builder for TimelineBuilders_Timeline_Builder with fn as_timeline_builders_timeline_builder(
  self,
) {
  self
}

///|
pub extend TimelineBuilders_Timeline_Builder with IsTimelineBuilders_Timeline_Builder::{
  as_timeline_builders_timeline_builder,
}

///|
pub impl @JavaLang.IsObject for TimelineBuilders_Timeline_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TimelineBuilders_Timeline_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_timeline_builders_timeline_builder__add_timeline_entry : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/TimelineBuilders$Timeline$Builder", b"addTimelineEntry",
  b"(Landroidx/wear/protolayout/TimelineBuilders$TimelineEntry;)Landroidx/wear/protolayout/TimelineBuilders$Timeline$Builder;",
  false,
)

///|
/// Adds one item to the entries in a timeline.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/TimelineBuilders.Timeline.Builder#addTimelineEntry(androidx.wear.protolayout.TimelineBuilders.TimelineEntry)>
pub fn[T : IsTimelineBuilders_TimelineEntry] TimelineBuilders_Timeline_Builder::add_timeline_entry(
  self : TimelineBuilders_Timeline_Builder,
  timeline_entry : T,
) -> TimelineBuilders_Timeline_Builder {
  let value = m_timeline_builders_timeline_builder__add_timeline_entry.invoke_obj_obj(
    self.0,
    timeline_entry.as_timeline_builders_timeline_entry().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TimelineBuilders_Timeline_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TimelineBuilders_Timeline_Builder::from_jobject(obj)
  }
}

///|
let m_timeline_builders_timeline_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/TimelineBuilders$Timeline$Builder", b"build", b"()Landroidx/wear/protolayout/TimelineBuilders$Timeline;",
  false,
)

///|
/// Builds an instance from accumulated values.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/TimelineBuilders.Timeline.Builder#build()>
pub fn TimelineBuilders_Timeline_Builder::build(
  self : TimelineBuilders_Timeline_Builder,
) -> TimelineBuilders_Timeline {
  let value = m_timeline_builders_timeline_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      TimelineBuilders_Timeline::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TimelineBuilders_Timeline::from_jobject(obj)
  }
}

///|
let m_timeline_builders_timeline_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/TimelineBuilders$Timeline$Builder", b"<init>", b"()V",
  false,
)

///|
/// Creates an instance of `Builder`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/TimelineBuilders.Timeline.Builder#Builder()>
pub fn TimelineBuilders_Timeline_Builder::new() -> TimelineBuilders_Timeline_Builder {
  let made = m_timeline_builders_timeline_builder__new.invoke_new_0()
  match made {
    Some(obj) => TimelineBuilders_Timeline_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TimelineBuilders_Timeline_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TimelineBuilders_Timeline_Builder::cast(
  obj : T,
) -> TimelineBuilders_Timeline_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
