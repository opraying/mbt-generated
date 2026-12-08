///|
/// One piece of renderable content along with the time that it is valid for.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/TimelineBuilders.TimelineEntry>
/// java: androidx.wear.protolayout.TimelineBuilders$TimelineEntry
pub struct TimelineBuilders_TimelineEntry(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TimelineBuilders_TimelineEntry with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TimelineBuilders_TimelineEntry with fn from_jobject(
  obj,
) {
  TimelineBuilders_TimelineEntry(obj)
}

///|
pub impl @JniRuntime.JavaObject for TimelineBuilders_TimelineEntry with fn static_class_name() {
  Some(b"androidx/wear/protolayout/TimelineBuilders$TimelineEntry")
}

///|
pub impl Eq for TimelineBuilders_TimelineEntry with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TimelineBuilders_TimelineEntry with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TimelineBuilders_TimelineEntry with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TimelineBuilders_TimelineEntry with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TimelineBuilders_TimelineEntry with Eq::{equal, not_equal}

///|
pub extend TimelineBuilders_TimelineEntry with Hash::{hash_combine, hash}

///|
pub extend TimelineBuilders_TimelineEntry with Show::{output, to_string}

///|
pub impl @debug.Debug for TimelineBuilders_TimelineEntry with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TimelineBuilders_TimelineEntry",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TimelineBuilders_TimelineEntry with @debug.Debug::{to_repr}

///|
pub(open) trait IsTimelineBuilders_TimelineEntry {
  fn as_timeline_builders_timeline_entry(Self) -> TimelineBuilders_TimelineEntry
}

///|
pub impl IsTimelineBuilders_TimelineEntry for TimelineBuilders_TimelineEntry with fn as_timeline_builders_timeline_entry(
  self,
) {
  self
}

///|
pub extend TimelineBuilders_TimelineEntry with IsTimelineBuilders_TimelineEntry::{
  as_timeline_builders_timeline_entry,
}

///|
pub impl @JavaLang.IsObject for TimelineBuilders_TimelineEntry with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TimelineBuilders_TimelineEntry with @JavaLang.IsObject::{as_object}

///|
let m_timeline_builders_timeline_entry__from_layout_element : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/TimelineBuilders$TimelineEntry", b"fromLayoutElement",
  b"(Landroidx/wear/protolayout/LayoutElementBuilders$LayoutElement;)Landroidx/wear/protolayout/TimelineBuilders$TimelineEntry;",
  true,
)

///|
/// Returns the `TimelineEntry` object containing the given layout element.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/TimelineBuilders.TimelineEntry#fromLayoutElement(androidx.wear.protolayout.LayoutElementBuilders.LayoutElement)>
pub fn[T : IsLayoutElementBuilders_LayoutElement] TimelineBuilders_TimelineEntry::from_layout_element(
  layout_element : T,
) -> TimelineBuilders_TimelineEntry {
  let value = m_timeline_builders_timeline_entry__from_layout_element.invoke_static_obj_obj(
    layout_element.as_layout_element_builders_layout_element().as_jobject(),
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
let m_timeline_builders_timeline_entry__from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/TimelineBuilders$TimelineEntry", b"fromProto", b"(Landroidx/wear/protolayout/proto/TimelineProto$TimelineEntry;)Landroidx/wear/protolayout/TimelineBuilders$TimelineEntry;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/TimelineBuilders.TimelineEntry#fromProto(androidx.wear.protolayout.proto.TimelineProto.TimelineEntry)>
pub fn[T : @AndroidxWearProtolayoutProto.IsTimelineProto_TimelineEntry] TimelineBuilders_TimelineEntry::from_proto(
  proto : T,
) -> TimelineBuilders_TimelineEntry {
  let value = m_timeline_builders_timeline_entry__from_proto.invoke_static_obj_obj(
    proto.as_timeline_proto_timeline_entry().as_jobject(),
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
let m_timeline_builders_timeline_entry__layout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/TimelineBuilders$TimelineEntry", b"getLayout", b"()Landroidx/wear/protolayout/LayoutElementBuilders$Layout;",
  false,
)

///|
/// Gets the contents of this timeline entry.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/TimelineBuilders.TimelineEntry#getLayout()>
pub fn TimelineBuilders_TimelineEntry::layout(
  self : TimelineBuilders_TimelineEntry,
) -> LayoutElementBuilders_Layout? {
  let value = m_timeline_builders_timeline_entry__layout.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(LayoutElementBuilders_Layout::from_jobject(obj))
  }
}

///|
let m_timeline_builders_timeline_entry__to_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/TimelineBuilders$TimelineEntry", b"toProto", b"()Landroidx/wear/protolayout/proto/TimelineProto$TimelineEntry;",
  false,
)

///|
/// Returns the internal proto instance.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/TimelineBuilders.TimelineEntry#toProto()>
pub fn TimelineBuilders_TimelineEntry::to_proto(
  self : TimelineBuilders_TimelineEntry,
) -> @AndroidxWearProtolayoutProto.TimelineProto_TimelineEntry {
  let value = m_timeline_builders_timeline_entry__to_proto.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutProto.TimelineProto_TimelineEntry::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutProto.TimelineProto_TimelineEntry::from_jobject(
        obj,
      )
  }
}

///|
let m_timeline_builders_timeline_entry__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/TimelineBuilders$TimelineEntry", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/TimelineBuilders.TimelineEntry#toString()>
pub fn TimelineBuilders_TimelineEntry::to_string_(
  self : TimelineBuilders_TimelineEntry,
) -> String {
  let value = m_timeline_builders_timeline_entry__to_string_.invoke_string_0(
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
let m_timeline_builders_timeline_entry__validity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/TimelineBuilders$TimelineEntry", b"getValidity", b"()Landroidx/wear/protolayout/TimelineBuilders$TimeInterval;",
  false,
)

///|
/// Gets the validity period for this timeline entry.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/TimelineBuilders.TimelineEntry#getValidity()>
pub fn TimelineBuilders_TimelineEntry::validity(
  self : TimelineBuilders_TimelineEntry,
) -> TimelineBuilders_TimeInterval? {
  let value = m_timeline_builders_timeline_entry__validity.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(TimelineBuilders_TimeInterval::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TimelineBuilders_TimelineEntry::cast(
  obj : T,
) -> TimelineBuilders_TimelineEntry? {
  @JniRuntime.cast(obj.as_jobject())
}
