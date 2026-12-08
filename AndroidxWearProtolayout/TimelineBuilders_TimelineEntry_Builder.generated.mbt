///|
/// Builder for `TimelineEntry`
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/TimelineBuilders.TimelineEntry.Builder>
/// java: androidx.wear.protolayout.TimelineBuilders$TimelineEntry$Builder
pub struct TimelineBuilders_TimelineEntry_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TimelineBuilders_TimelineEntry_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TimelineBuilders_TimelineEntry_Builder with fn from_jobject(
  obj,
) {
  TimelineBuilders_TimelineEntry_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for TimelineBuilders_TimelineEntry_Builder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/TimelineBuilders$TimelineEntry$Builder")
}

///|
pub impl Eq for TimelineBuilders_TimelineEntry_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for TimelineBuilders_TimelineEntry_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TimelineBuilders_TimelineEntry_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TimelineBuilders_TimelineEntry_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TimelineBuilders_TimelineEntry_Builder with Eq::{equal, not_equal}

///|
pub extend TimelineBuilders_TimelineEntry_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend TimelineBuilders_TimelineEntry_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for TimelineBuilders_TimelineEntry_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "TimelineBuilders_TimelineEntry_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TimelineBuilders_TimelineEntry_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsTimelineBuilders_TimelineEntry_Builder {
  fn as_timeline_builders_timeline_entry_builder(Self) -> TimelineBuilders_TimelineEntry_Builder
}

///|
pub impl IsTimelineBuilders_TimelineEntry_Builder for TimelineBuilders_TimelineEntry_Builder with fn as_timeline_builders_timeline_entry_builder(
  self,
) {
  self
}

///|
pub extend TimelineBuilders_TimelineEntry_Builder with IsTimelineBuilders_TimelineEntry_Builder::{
  as_timeline_builders_timeline_entry_builder,
}

///|
pub impl @JavaLang.IsObject for TimelineBuilders_TimelineEntry_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TimelineBuilders_TimelineEntry_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_timeline_builders_timeline_entry_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/TimelineBuilders$TimelineEntry$Builder", b"build",
  b"()Landroidx/wear/protolayout/TimelineBuilders$TimelineEntry;", false,
)

///|
/// Builds an instance from accumulated values.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/TimelineBuilders.TimelineEntry.Builder#build()>
pub fn TimelineBuilders_TimelineEntry_Builder::build(
  self : TimelineBuilders_TimelineEntry_Builder,
) -> TimelineBuilders_TimelineEntry {
  let value = m_timeline_builders_timeline_entry_builder__build.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TimelineBuilders_TimelineEntry::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TimelineBuilders_TimelineEntry::from_jobject(obj)
  }
}

///|
let m_timeline_builders_timeline_entry_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/TimelineBuilders$TimelineEntry$Builder", b"<init>",
  b"()V", false,
)

///|
/// Creates an instance of `Builder`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/TimelineBuilders.TimelineEntry.Builder#Builder()>
pub fn TimelineBuilders_TimelineEntry_Builder::new() -> TimelineBuilders_TimelineEntry_Builder {
  let made = m_timeline_builders_timeline_entry_builder__new.invoke_new_0()
  match made {
    Some(obj) => TimelineBuilders_TimelineEntry_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TimelineBuilders_TimelineEntry_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_timeline_builders_timeline_entry_builder__set_layout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/TimelineBuilders$TimelineEntry$Builder", b"setLayout",
  b"(Landroidx/wear/protolayout/LayoutElementBuilders$Layout;)Landroidx/wear/protolayout/TimelineBuilders$TimelineEntry$Builder;",
  false,
)

///|
/// Sets the contents of this timeline entry.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/TimelineBuilders.TimelineEntry.Builder#setLayout(androidx.wear.protolayout.LayoutElementBuilders.Layout)>
pub fn[T : IsLayoutElementBuilders_Layout] TimelineBuilders_TimelineEntry_Builder::set_layout(
  self : TimelineBuilders_TimelineEntry_Builder,
  layout : T,
) -> TimelineBuilders_TimelineEntry_Builder {
  let value = m_timeline_builders_timeline_entry_builder__set_layout.invoke_obj_obj(
    self.0,
    layout.as_layout_element_builders_layout().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TimelineBuilders_TimelineEntry_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => TimelineBuilders_TimelineEntry_Builder::from_jobject(obj)
  }
}

///|
let m_timeline_builders_timeline_entry_builder__set_validity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/TimelineBuilders$TimelineEntry$Builder", b"setValidity",
  b"(Landroidx/wear/protolayout/TimelineBuilders$TimeInterval;)Landroidx/wear/protolayout/TimelineBuilders$TimelineEntry$Builder;",
  false,
)

///|
/// Sets the validity period for this timeline entry.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/TimelineBuilders.TimelineEntry.Builder#setValidity(androidx.wear.protolayout.TimelineBuilders.TimeInterval)>
pub fn[T : IsTimelineBuilders_TimeInterval] TimelineBuilders_TimelineEntry_Builder::set_validity(
  self : TimelineBuilders_TimelineEntry_Builder,
  validity : T,
) -> TimelineBuilders_TimelineEntry_Builder {
  let value = m_timeline_builders_timeline_entry_builder__set_validity.invoke_obj_obj(
    self.0,
    validity.as_timeline_builders_time_interval().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TimelineBuilders_TimelineEntry_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => TimelineBuilders_TimelineEntry_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TimelineBuilders_TimelineEntry_Builder::cast(
  obj : T,
) -> TimelineBuilders_TimelineEntry_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
