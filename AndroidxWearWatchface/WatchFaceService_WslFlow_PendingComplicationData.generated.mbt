///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService.WslFlow.PendingComplicationData>
/// java: androidx.wear.watchface.WatchFaceService$WslFlow$PendingComplicationData
pub struct WatchFaceService_WslFlow_PendingComplicationData(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WatchFaceService_WslFlow_PendingComplicationData with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WatchFaceService_WslFlow_PendingComplicationData with fn from_jobject(
  obj,
) {
  WatchFaceService_WslFlow_PendingComplicationData(obj)
}

///|
pub impl @JniRuntime.JavaObject for WatchFaceService_WslFlow_PendingComplicationData with fn static_class_name() {
  Some(
    b"androidx/wear/watchface/WatchFaceService$WslFlow$PendingComplicationData",
  )
}

///|
pub impl Eq for WatchFaceService_WslFlow_PendingComplicationData with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for WatchFaceService_WslFlow_PendingComplicationData with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WatchFaceService_WslFlow_PendingComplicationData with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WatchFaceService_WslFlow_PendingComplicationData with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WatchFaceService_WslFlow_PendingComplicationData with Eq::{
  equal,
  not_equal,
}

///|
pub extend WatchFaceService_WslFlow_PendingComplicationData with Hash::{
  hash_combine,
  hash,
}

///|
pub extend WatchFaceService_WslFlow_PendingComplicationData with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for WatchFaceService_WslFlow_PendingComplicationData with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "WatchFaceService_WslFlow_PendingComplicationData",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WatchFaceService_WslFlow_PendingComplicationData with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsWatchFaceService_WslFlow_PendingComplicationData {
  fn as_watch_face_service_wsl_flow_pending_complication_data(Self) -> WatchFaceService_WslFlow_PendingComplicationData
}

///|
pub impl IsWatchFaceService_WslFlow_PendingComplicationData for WatchFaceService_WslFlow_PendingComplicationData with fn as_watch_face_service_wsl_flow_pending_complication_data(
  self,
) {
  self
}

///|
pub extend WatchFaceService_WslFlow_PendingComplicationData with IsWatchFaceService_WslFlow_PendingComplicationData::{
  as_watch_face_service_wsl_flow_pending_complication_data,
}

///|
pub impl @JavaLang.IsObject for WatchFaceService_WslFlow_PendingComplicationData with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WatchFaceService_WslFlow_PendingComplicationData with @JavaLang.IsObject::{
  as_object,
}

///|
let m_watch_face_service_wsl_flow_pending_complication_data__complication_slot_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceService$WslFlow$PendingComplicationData", b"getComplicationSlotId",
  b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService.WslFlow.PendingComplicationData#getComplicationSlotId()>
pub fn WatchFaceService_WslFlow_PendingComplicationData::complication_slot_id(
  self : WatchFaceService_WslFlow_PendingComplicationData,
) -> Int32 {
  let value = m_watch_face_service_wsl_flow_pending_complication_data__complication_slot_id.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_watch_face_service_wsl_flow_pending_complication_data__data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceService$WslFlow$PendingComplicationData", b"getData",
  b"()Landroidx/wear/watchface/complications/data/ComplicationData;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService.WslFlow.PendingComplicationData#getData()>
pub fn WatchFaceService_WslFlow_PendingComplicationData::data(
  self : WatchFaceService_WslFlow_PendingComplicationData,
) -> @AndroidxWearWatchfaceComplicationsData.ComplicationData {
  let value = m_watch_face_service_wsl_flow_pending_complication_data__data.invoke_obj_0(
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
let m_watch_face_service_wsl_flow_pending_complication_data__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceService$WslFlow$PendingComplicationData", b"<init>",
  b"(ILandroidx/wear/watchface/complications/data/ComplicationData;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService.WslFlow.PendingComplicationData#PendingComplicationData(int,%20androidx.wear.watchface.complications.data.ComplicationData)>
pub fn[T : @AndroidxWearWatchfaceComplicationsData.IsComplicationData] WatchFaceService_WslFlow_PendingComplicationData::new(
  complication_slot_id : Int32,
  data : T,
) -> WatchFaceService_WslFlow_PendingComplicationData {
  let args = m_watch_face_service_wsl_flow_pending_complication_data__new.borrow_args(
    2,
  )
  args.set_i32(0, complication_slot_id)
  let held1 = data.as_complication_data().as_jobject()
  args.set_obj(1, held1)
  let made = m_watch_face_service_wsl_flow_pending_complication_data__new.invoke_new(
    args,
  )
  m_watch_face_service_wsl_flow_pending_complication_data__new.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) =>
      WatchFaceService_WslFlow_PendingComplicationData::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WatchFaceService_WslFlow_PendingComplicationData::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] WatchFaceService_WslFlow_PendingComplicationData::cast(
  obj : T,
) -> WatchFaceService_WslFlow_PendingComplicationData? {
  @JniRuntime.cast(obj.as_jobject())
}
