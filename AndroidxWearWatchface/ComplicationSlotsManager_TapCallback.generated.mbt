///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlotsManager.TapCallback>
/// java: androidx.wear.watchface.ComplicationSlotsManager$TapCallback
pub struct ComplicationSlotsManager_TapCallback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ComplicationSlotsManager_TapCallback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ComplicationSlotsManager_TapCallback with fn from_jobject(
  obj,
) {
  ComplicationSlotsManager_TapCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for ComplicationSlotsManager_TapCallback with fn static_class_name() {
  Some(b"androidx/wear/watchface/ComplicationSlotsManager$TapCallback")
}

///|
pub impl Eq for ComplicationSlotsManager_TapCallback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ComplicationSlotsManager_TapCallback with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ComplicationSlotsManager_TapCallback with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ComplicationSlotsManager_TapCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ComplicationSlotsManager_TapCallback with Eq::{equal, not_equal}

///|
pub extend ComplicationSlotsManager_TapCallback with Hash::{hash_combine, hash}

///|
pub extend ComplicationSlotsManager_TapCallback with Show::{output, to_string}

///|
pub impl @debug.Debug for ComplicationSlotsManager_TapCallback with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ComplicationSlotsManager_TapCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ComplicationSlotsManager_TapCallback with @debug.Debug::{to_repr}

///|
pub(open) trait IsComplicationSlotsManager_TapCallback {
  fn as_complication_slots_manager_tap_callback(Self) -> ComplicationSlotsManager_TapCallback
}

///|
pub impl IsComplicationSlotsManager_TapCallback for ComplicationSlotsManager_TapCallback with fn as_complication_slots_manager_tap_callback(
  self,
) {
  self
}

///|
pub extend ComplicationSlotsManager_TapCallback with IsComplicationSlotsManager_TapCallback::{
  as_complication_slots_manager_tap_callback,
}

///|
pub impl @JavaLang.IsObject for ComplicationSlotsManager_TapCallback with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ComplicationSlotsManager_TapCallback with @JavaLang.IsObject::{
  as_object,
}

///|
let m_complication_slots_manager_tap_callback__on_complication_slot_tapped : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/ComplicationSlotsManager$TapCallback", b"onComplicationSlotTapped",
  b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlotsManager.TapCallback#onComplicationSlotTapped(int)>
pub fn ComplicationSlotsManager_TapCallback::on_complication_slot_tapped(
  self : ComplicationSlotsManager_TapCallback,
  complication_slot_id : Int32,
) -> Unit {
  m_complication_slots_manager_tap_callback__on_complication_slot_tapped.invoke_void_i32(
    self.0,
    complication_slot_id,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ComplicationSlotsManager_TapCallback::cast(
  obj : T,
) -> ComplicationSlotsManager_TapCallback? {
  @JniRuntime.cast(obj.as_jobject())
}
