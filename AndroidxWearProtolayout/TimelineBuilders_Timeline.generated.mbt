///|
/// A collection of `TimelineEntry` items.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/TimelineBuilders.Timeline>
/// java: androidx.wear.protolayout.TimelineBuilders$Timeline
pub struct TimelineBuilders_Timeline(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TimelineBuilders_Timeline with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TimelineBuilders_Timeline with fn from_jobject(
  obj,
) {
  TimelineBuilders_Timeline(obj)
}

///|
pub impl @JniRuntime.JavaObject for TimelineBuilders_Timeline with fn static_class_name() {
  Some(b"androidx/wear/protolayout/TimelineBuilders$Timeline")
}

///|
pub impl Eq for TimelineBuilders_Timeline with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TimelineBuilders_Timeline with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TimelineBuilders_Timeline with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TimelineBuilders_Timeline with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TimelineBuilders_Timeline with Eq::{equal, not_equal}

///|
pub extend TimelineBuilders_Timeline with Hash::{hash_combine, hash}

///|
pub extend TimelineBuilders_Timeline with Show::{output, to_string}

///|
pub impl @debug.Debug for TimelineBuilders_Timeline with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TimelineBuilders_Timeline",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TimelineBuilders_Timeline with @debug.Debug::{to_repr}

///|
pub(open) trait IsTimelineBuilders_Timeline {
  fn as_timeline_builders_timeline(Self) -> TimelineBuilders_Timeline
}

///|
pub impl IsTimelineBuilders_Timeline for TimelineBuilders_Timeline with fn as_timeline_builders_timeline(
  self,
) {
  self
}

///|
pub extend TimelineBuilders_Timeline with IsTimelineBuilders_Timeline::{
  as_timeline_builders_timeline,
}

///|
pub impl @JavaLang.IsObject for TimelineBuilders_Timeline with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TimelineBuilders_Timeline with @JavaLang.IsObject::{as_object}

///|
let m_timeline_builders_timeline__from_layout_element : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/TimelineBuilders$Timeline", b"fromLayoutElement", b"(Landroidx/wear/protolayout/LayoutElementBuilders$LayoutElement;)Landroidx/wear/protolayout/TimelineBuilders$Timeline;",
  true,
)

///|
/// Returns the `Timeline` object containing the given layout element.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/TimelineBuilders.Timeline#fromLayoutElement(androidx.wear.protolayout.LayoutElementBuilders.LayoutElement)>
pub fn[T : IsLayoutElementBuilders_LayoutElement] TimelineBuilders_Timeline::from_layout_element(
  layout_element : T,
) -> TimelineBuilders_Timeline {
  let value = m_timeline_builders_timeline__from_layout_element.invoke_static_obj_obj(
    layout_element.as_layout_element_builders_layout_element().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TimelineBuilders_Timeline::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TimelineBuilders_Timeline::from_jobject(obj)
  }
}

///|
let m_timeline_builders_timeline__from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/TimelineBuilders$Timeline", b"fromProto", b"(Landroidx/wear/protolayout/proto/TimelineProto$Timeline;)Landroidx/wear/protolayout/TimelineBuilders$Timeline;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/TimelineBuilders.Timeline#fromProto(androidx.wear.protolayout.proto.TimelineProto.Timeline)>
pub fn[T : @AndroidxWearProtolayoutProto.IsTimelineProto_Timeline] TimelineBuilders_Timeline::from_proto(
  proto : T,
) -> TimelineBuilders_Timeline {
  let value = m_timeline_builders_timeline__from_proto.invoke_static_obj_obj(
    proto.as_timeline_proto_timeline().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TimelineBuilders_Timeline::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TimelineBuilders_Timeline::from_jobject(obj)
  }
}

///|
let m_timeline_builders_timeline__timeline_entries : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/TimelineBuilders$Timeline", b"getTimelineEntries",
  b"()Ljava/util/List;", false,
)

///|
/// Gets the entries in a timeline.
/// signature: ()Ljava/util/List<Landroidx/wear/protolayout/TimelineBuilders$TimelineEntry;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/TimelineBuilders.Timeline#getTimelineEntries()>
pub fn TimelineBuilders_Timeline::timeline_entries(
  self : TimelineBuilders_Timeline,
) -> @JavaUtil.List[TimelineBuilders_TimelineEntry] {
  let value = m_timeline_builders_timeline__timeline_entries.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_timeline_builders_timeline__to_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/TimelineBuilders$Timeline", b"toProto", b"()Landroidx/wear/protolayout/proto/TimelineProto$Timeline;",
  false,
)

///|
/// Returns the internal proto instance.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/TimelineBuilders.Timeline#toProto()>
pub fn TimelineBuilders_Timeline::to_proto(
  self : TimelineBuilders_Timeline,
) -> @AndroidxWearProtolayoutProto.TimelineProto_Timeline {
  let value = m_timeline_builders_timeline__to_proto.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutProto.TimelineProto_Timeline::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutProto.TimelineProto_Timeline::from_jobject(obj)
  }
}

///|
let m_timeline_builders_timeline__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/TimelineBuilders$Timeline", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/TimelineBuilders.Timeline#toString()>
pub fn TimelineBuilders_Timeline::to_string_(
  self : TimelineBuilders_Timeline,
) -> String {
  let value = m_timeline_builders_timeline__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TimelineBuilders_Timeline::cast(
  obj : T,
) -> TimelineBuilders_Timeline? {
  @JniRuntime.cast(obj.as_jobject())
}
