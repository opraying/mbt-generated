///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/datasource/TimelineEntry>
/// java: androidx.wear.watchface.complications.datasource.TimelineEntry
pub struct TimelineEntry(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TimelineEntry with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TimelineEntry with fn from_jobject(obj) {
  TimelineEntry(obj)
}

///|
pub impl @JniRuntime.JavaObject for TimelineEntry with fn static_class_name() {
  Some(b"androidx/wear/watchface/complications/datasource/TimelineEntry")
}

///|
pub impl Eq for TimelineEntry with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TimelineEntry with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TimelineEntry with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TimelineEntry with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TimelineEntry with Eq::{equal, not_equal}

///|
pub extend TimelineEntry with Hash::{hash_combine, hash}

///|
pub extend TimelineEntry with Show::{output, to_string}

///|
pub impl @debug.Debug for TimelineEntry with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TimelineEntry",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TimelineEntry with @debug.Debug::{to_repr}

///|
pub(open) trait IsTimelineEntry {
  fn as_timeline_entry(Self) -> TimelineEntry
}

///|
pub impl IsTimelineEntry for TimelineEntry with fn as_timeline_entry(self) {
  self
}

///|
pub extend TimelineEntry with IsTimelineEntry::{as_timeline_entry}

///|
pub impl @JavaLang.IsObject for TimelineEntry with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TimelineEntry with @JavaLang.IsObject::{as_object}

///|
let m_timeline_entry__complication_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/datasource/TimelineEntry", b"getComplicationData",
  b"()Landroidx/wear/watchface/complications/data/ComplicationData;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/datasource/TimelineEntry#getComplicationData()>
pub fn TimelineEntry::complication_data(
  self : TimelineEntry,
) -> @AndroidxWearWatchfaceComplicationsData.ComplicationData {
  let value = m_timeline_entry__complication_data.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearWatchfaceComplicationsData.ComplicationData::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearWatchfaceComplicationsData.ComplicationData::from_jobject(
        obj,
      )
  }
}

///|
let m_timeline_entry__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/datasource/TimelineEntry", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/datasource/TimelineEntry#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] TimelineEntry::equals(
  self : TimelineEntry,
  other : T?,
) -> Bool {
  let held0 = match other {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_timeline_entry__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_timeline_entry__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/datasource/TimelineEntry", b"hashCode",
  b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/datasource/TimelineEntry#hashCode()>
pub fn TimelineEntry::hash_code(self : TimelineEntry) -> Int32 {
  let value = m_timeline_entry__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_timeline_entry__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/datasource/TimelineEntry", b"<init>", b"(Landroidx/wear/watchface/complications/datasource/TimeInterval;Landroidx/wear/watchface/complications/data/ComplicationData;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/datasource/TimelineEntry#TimelineEntry(androidx.wear.watchface.complications.datasource.TimeInterval,%20androidx.wear.watchface.complications.data.ComplicationData)>
pub fn[
  T0 : IsTimeInterval,
  T1 : @AndroidxWearWatchfaceComplicationsData.IsComplicationData,
] TimelineEntry::new(
  validity : T0,
  complication_data : T1,
) -> TimelineEntry {
  let args = m_timeline_entry__new.borrow_args(2)
  let held0 = validity.as_time_interval().as_jobject()
  args.set_obj(0, held0)
  let held1 = complication_data.as_complication_data().as_jobject()
  args.set_obj(1, held1)
  let made = m_timeline_entry__new.invoke_new(args)
  m_timeline_entry__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => TimelineEntry::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TimelineEntry::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_timeline_entry__set_complication_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/datasource/TimelineEntry", b"setComplicationData",
  b"(Landroidx/wear/watchface/complications/data/ComplicationData;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/datasource/TimelineEntry#setComplicationData(androidx.wear.watchface.complications.data.ComplicationData)>
pub fn[T : @AndroidxWearWatchfaceComplicationsData.IsComplicationData] TimelineEntry::set_complication_data(
  self : TimelineEntry,
  arg0 : T,
) -> Unit {
  m_timeline_entry__set_complication_data.invoke_void_obj(
    self.0,
    arg0.as_complication_data().as_jobject(),
  )
}

///|
let m_timeline_entry__set_validity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/datasource/TimelineEntry", b"setValidity",
  b"(Landroidx/wear/watchface/complications/datasource/TimeInterval;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/datasource/TimelineEntry#setValidity(androidx.wear.watchface.complications.datasource.TimeInterval)>
pub fn[T : IsTimeInterval] TimelineEntry::set_validity(
  self : TimelineEntry,
  arg0 : T,
) -> Unit {
  m_timeline_entry__set_validity.invoke_void_obj(
    self.0,
    arg0.as_time_interval().as_jobject(),
  )
}

///|
let m_timeline_entry__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/datasource/TimelineEntry", b"toString",
  b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/datasource/TimelineEntry#toString()>
pub fn TimelineEntry::to_string_(self : TimelineEntry) -> String {
  let value = m_timeline_entry__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_timeline_entry__validity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/datasource/TimelineEntry", b"getValidity",
  b"()Landroidx/wear/watchface/complications/datasource/TimeInterval;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/datasource/TimelineEntry#getValidity()>
pub fn TimelineEntry::validity(self : TimelineEntry) -> TimeInterval {
  let value = m_timeline_entry__validity.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      TimeInterval::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TimeInterval::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TimelineEntry::cast(
  obj : T,
) -> TimelineEntry? {
  @JniRuntime.cast(obj.as_jobject())
}
