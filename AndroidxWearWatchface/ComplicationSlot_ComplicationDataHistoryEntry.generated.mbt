///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlot.ComplicationDataHistoryEntry>
/// java: androidx.wear.watchface.ComplicationSlot$ComplicationDataHistoryEntry
pub struct ComplicationSlot_ComplicationDataHistoryEntry(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ComplicationSlot_ComplicationDataHistoryEntry with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ComplicationSlot_ComplicationDataHistoryEntry with fn from_jobject(
  obj,
) {
  ComplicationSlot_ComplicationDataHistoryEntry(obj)
}

///|
pub impl @JniRuntime.JavaObject for ComplicationSlot_ComplicationDataHistoryEntry with fn static_class_name() {
  Some(b"androidx/wear/watchface/ComplicationSlot$ComplicationDataHistoryEntry")
}

///|
pub impl Eq for ComplicationSlot_ComplicationDataHistoryEntry with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ComplicationSlot_ComplicationDataHistoryEntry with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ComplicationSlot_ComplicationDataHistoryEntry with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ComplicationSlot_ComplicationDataHistoryEntry with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ComplicationSlot_ComplicationDataHistoryEntry with Eq::{
  equal,
  not_equal,
}

///|
pub extend ComplicationSlot_ComplicationDataHistoryEntry with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ComplicationSlot_ComplicationDataHistoryEntry with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ComplicationSlot_ComplicationDataHistoryEntry with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ComplicationSlot_ComplicationDataHistoryEntry",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ComplicationSlot_ComplicationDataHistoryEntry with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsComplicationSlot_ComplicationDataHistoryEntry {
  fn as_complication_slot_complication_data_history_entry(Self) -> ComplicationSlot_ComplicationDataHistoryEntry
}

///|
pub impl IsComplicationSlot_ComplicationDataHistoryEntry for ComplicationSlot_ComplicationDataHistoryEntry with fn as_complication_slot_complication_data_history_entry(
  self,
) {
  self
}

///|
pub extend ComplicationSlot_ComplicationDataHistoryEntry with IsComplicationSlot_ComplicationDataHistoryEntry::{
  as_complication_slot_complication_data_history_entry,
}

///|
pub impl @JavaLang.IsObject for ComplicationSlot_ComplicationDataHistoryEntry with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ComplicationSlot_ComplicationDataHistoryEntry with @JavaLang.IsObject::{
  as_object,
}

///|
let m_complication_slot_complication_data_history_entry__complication_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/ComplicationSlot$ComplicationDataHistoryEntry", b"getComplicationData",
  b"()Landroidx/wear/watchface/complications/data/ComplicationData;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlot.ComplicationDataHistoryEntry#getComplicationData()>
pub fn ComplicationSlot_ComplicationDataHistoryEntry::complication_data(
  self : ComplicationSlot_ComplicationDataHistoryEntry,
) -> @AndroidxWearWatchfaceComplicationsData.ComplicationData {
  let value = m_complication_slot_complication_data_history_entry__complication_data.invoke_obj_0(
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
let m_complication_slot_complication_data_history_entry__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/ComplicationSlot$ComplicationDataHistoryEntry", b"<init>",
  b"(Landroidx/wear/watchface/complications/data/ComplicationData;Ljava/time/Instant;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlot.ComplicationDataHistoryEntry#ComplicationDataHistoryEntry(androidx.wear.watchface.complications.data.ComplicationData,%20java.time.Instant)>
pub fn[
  T0 : @AndroidxWearWatchfaceComplicationsData.IsComplicationData,
  T1 : @JavaTime.IsInstant,
] ComplicationSlot_ComplicationDataHistoryEntry::new(
  complication_data : T0,
  time : T1,
) -> ComplicationSlot_ComplicationDataHistoryEntry {
  let args = m_complication_slot_complication_data_history_entry__new.borrow_args(
    2,
  )
  let held0 = complication_data.as_complication_data().as_jobject()
  args.set_obj(0, held0)
  let held1 = time.as_instant().as_jobject()
  args.set_obj(1, held1)
  let made = m_complication_slot_complication_data_history_entry__new.invoke_new(
    args,
  )
  m_complication_slot_complication_data_history_entry__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) =>
      ComplicationSlot_ComplicationDataHistoryEntry::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ComplicationSlot_ComplicationDataHistoryEntry::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_complication_slot_complication_data_history_entry__time : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/ComplicationSlot$ComplicationDataHistoryEntry", b"getTime",
  b"()Ljava/time/Instant;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlot.ComplicationDataHistoryEntry#getTime()>
pub fn ComplicationSlot_ComplicationDataHistoryEntry::time(
  self : ComplicationSlot_ComplicationDataHistoryEntry,
) -> @JavaTime.Instant {
  let value = m_complication_slot_complication_data_history_entry__time.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaTime.Instant::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaTime.Instant::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ComplicationSlot_ComplicationDataHistoryEntry::cast(
  obj : T,
) -> ComplicationSlot_ComplicationDataHistoryEntry? {
  @JniRuntime.cast(obj.as_jobject())
}
