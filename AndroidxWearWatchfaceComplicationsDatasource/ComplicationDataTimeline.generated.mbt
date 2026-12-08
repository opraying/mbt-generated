///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/datasource/ComplicationDataTimeline>
/// java: androidx.wear.watchface.complications.datasource.ComplicationDataTimeline
pub struct ComplicationDataTimeline(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ComplicationDataTimeline with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ComplicationDataTimeline with fn from_jobject(
  obj,
) {
  ComplicationDataTimeline(obj)
}

///|
pub impl @JniRuntime.JavaObject for ComplicationDataTimeline with fn static_class_name() {
  Some(
    b"androidx/wear/watchface/complications/datasource/ComplicationDataTimeline",
  )
}

///|
pub impl Eq for ComplicationDataTimeline with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ComplicationDataTimeline with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ComplicationDataTimeline with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ComplicationDataTimeline with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ComplicationDataTimeline with Eq::{equal, not_equal}

///|
pub extend ComplicationDataTimeline with Hash::{hash_combine, hash}

///|
pub extend ComplicationDataTimeline with Show::{output, to_string}

///|
pub impl @debug.Debug for ComplicationDataTimeline with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ComplicationDataTimeline",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ComplicationDataTimeline with @debug.Debug::{to_repr}

///|
pub(open) trait IsComplicationDataTimeline {
  fn as_complication_data_timeline(Self) -> ComplicationDataTimeline
}

///|
pub impl IsComplicationDataTimeline for ComplicationDataTimeline with fn as_complication_data_timeline(
  self,
) {
  self
}

///|
pub extend ComplicationDataTimeline with IsComplicationDataTimeline::{
  as_complication_data_timeline,
}

///|
pub impl @JavaLang.IsObject for ComplicationDataTimeline with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ComplicationDataTimeline with @JavaLang.IsObject::{as_object}

///|
let m_complication_data_timeline__default_complication_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/datasource/ComplicationDataTimeline", b"getDefaultComplicationData",
  b"()Landroidx/wear/watchface/complications/data/ComplicationData;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/datasource/ComplicationDataTimeline#getDefaultComplicationData()>
pub fn ComplicationDataTimeline::default_complication_data(
  self : ComplicationDataTimeline,
) -> @AndroidxWearWatchfaceComplicationsData.ComplicationData {
  let value = m_complication_data_timeline__default_complication_data.invoke_obj_0(
    self.0,
  )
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
let m_complication_data_timeline__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/datasource/ComplicationDataTimeline", b"equals",
  b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/datasource/ComplicationDataTimeline#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] ComplicationDataTimeline::equals(
  self : ComplicationDataTimeline,
  other : T?,
) -> Bool {
  let held0 = match other {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_complication_data_timeline__equals.invoke_bool_obj(
    self.0,
    held0,
  )
  value
}

///|
let m_complication_data_timeline__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/datasource/ComplicationDataTimeline", b"hashCode",
  b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/datasource/ComplicationDataTimeline#hashCode()>
pub fn ComplicationDataTimeline::hash_code(
  self : ComplicationDataTimeline,
) -> Int32 {
  let value = m_complication_data_timeline__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_complication_data_timeline__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/datasource/ComplicationDataTimeline", b"<init>",
  b"(Landroidx/wear/watchface/complications/data/ComplicationData;Ljava/util/Collection;)V",
  false,
)

///|
/// signature: (Landroidx/wear/watchface/complications/data/ComplicationData;Ljava/util/Collection<Landroidx/wear/watchface/complications/datasource/TimelineEntry;>;)V
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/datasource/ComplicationDataTimeline#ComplicationDataTimeline(androidx.wear.watchface.complications.data.ComplicationData,%20java.util.Collection)>
pub fn[
  T0 : @AndroidxWearWatchfaceComplicationsData.IsComplicationData,
  T1 : @JavaUtil.IsCollection,
] ComplicationDataTimeline::new(
  default_complication_data : T0,
  timeline_entries : T1,
) -> ComplicationDataTimeline {
  let args = m_complication_data_timeline__new.borrow_args(2)
  let held0 = default_complication_data.as_complication_data().as_jobject()
  args.set_obj(0, held0)
  let held1 = timeline_entries.as_collection().as_jobject()
  args.set_obj(1, held1)
  let made = m_complication_data_timeline__new.invoke_new(args)
  m_complication_data_timeline__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => ComplicationDataTimeline::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ComplicationDataTimeline::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_complication_data_timeline__timeline_entries : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/datasource/ComplicationDataTimeline", b"getTimelineEntries",
  b"()Ljava/util/Collection;", false,
)

///|
/// signature: ()Ljava/util/Collection<Landroidx/wear/watchface/complications/datasource/TimelineEntry;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/datasource/ComplicationDataTimeline#getTimelineEntries()>
pub fn ComplicationDataTimeline::timeline_entries(
  self : ComplicationDataTimeline,
) -> @JavaUtil.Collection[TimelineEntry] {
  let value = m_complication_data_timeline__timeline_entries.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Collection::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Collection::from_jobject(obj)
  }
}

///|
let m_complication_data_timeline__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/datasource/ComplicationDataTimeline", b"toString",
  b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/datasource/ComplicationDataTimeline#toString()>
pub fn ComplicationDataTimeline::to_string_(
  self : ComplicationDataTimeline,
) -> String {
  let value = m_complication_data_timeline__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ComplicationDataTimeline::cast(
  obj : T,
) -> ComplicationDataTimeline? {
  @JniRuntime.cast(obj.as_jobject())
}
