///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFace.ComplicationSlotConfigExtrasChangeCallback>
/// java: androidx.wear.watchface.WatchFace$ComplicationSlotConfigExtrasChangeCallback
pub struct WatchFace_ComplicationSlotConfigExtrasChangeCallback(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for WatchFace_ComplicationSlotConfigExtrasChangeCallback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WatchFace_ComplicationSlotConfigExtrasChangeCallback with fn from_jobject(
  obj,
) {
  WatchFace_ComplicationSlotConfigExtrasChangeCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for WatchFace_ComplicationSlotConfigExtrasChangeCallback with fn static_class_name() {
  Some(
    b"androidx/wear/watchface/WatchFace$ComplicationSlotConfigExtrasChangeCallback",
  )
}

///|
pub impl Eq for WatchFace_ComplicationSlotConfigExtrasChangeCallback with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for WatchFace_ComplicationSlotConfigExtrasChangeCallback with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WatchFace_ComplicationSlotConfigExtrasChangeCallback with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WatchFace_ComplicationSlotConfigExtrasChangeCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WatchFace_ComplicationSlotConfigExtrasChangeCallback with Eq::{
  equal,
  not_equal,
}

///|
pub extend WatchFace_ComplicationSlotConfigExtrasChangeCallback with Hash::{
  hash_combine,
  hash,
}

///|
pub extend WatchFace_ComplicationSlotConfigExtrasChangeCallback with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for WatchFace_ComplicationSlotConfigExtrasChangeCallback with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "WatchFace_ComplicationSlotConfigExtrasChangeCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WatchFace_ComplicationSlotConfigExtrasChangeCallback with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsWatchFace_ComplicationSlotConfigExtrasChangeCallback {
  fn as_watch_face_complication_slot_config_extras_change_callback(Self) -> WatchFace_ComplicationSlotConfigExtrasChangeCallback
}

///|
pub impl IsWatchFace_ComplicationSlotConfigExtrasChangeCallback for WatchFace_ComplicationSlotConfigExtrasChangeCallback with fn as_watch_face_complication_slot_config_extras_change_callback(
  self,
) {
  self
}

///|
pub extend WatchFace_ComplicationSlotConfigExtrasChangeCallback with IsWatchFace_ComplicationSlotConfigExtrasChangeCallback::{
  as_watch_face_complication_slot_config_extras_change_callback,
}

///|
pub impl @JavaLang.IsObject for WatchFace_ComplicationSlotConfigExtrasChangeCallback with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WatchFace_ComplicationSlotConfigExtrasChangeCallback with @JavaLang.IsObject::{
  as_object,
}

///|
let m_watch_face_complication_slot_config_extras_change_callback__on_complication_slot_config_extras_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFace$ComplicationSlotConfigExtrasChangeCallback",
  b"onComplicationSlotConfigExtrasChanged", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFace.ComplicationSlotConfigExtrasChangeCallback#onComplicationSlotConfigExtrasChanged()>
pub fn WatchFace_ComplicationSlotConfigExtrasChangeCallback::on_complication_slot_config_extras_changed(
  self : WatchFace_ComplicationSlotConfigExtrasChangeCallback,
) -> Unit {
  m_watch_face_complication_slot_config_extras_change_callback__on_complication_slot_config_extras_changed.invoke_void_0(
    self.0,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] WatchFace_ComplicationSlotConfigExtrasChangeCallback::cast(
  obj : T,
) -> WatchFace_ComplicationSlotConfigExtrasChangeCallback? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.wear.watchface.WatchFace$ComplicationSlotConfigExtrasChangeCallback.onComplicationSlotConfigExtrasChanged`.
pub fn WatchFace_ComplicationSlotConfigExtrasChangeCallback::implement(
  on_complication_slot_config_extras_changed : () -> Unit raise?,
) -> WatchFace_ComplicationSlotConfigExtrasChangeCallback raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [
      b"androidx/wear/watchface/WatchFace$ComplicationSlotConfigExtrasChangeCallback",
    ],
    (__sig, _args) => {
      if __sig == "onComplicationSlotConfigExtrasChanged()V" {
        on_complication_slot_config_extras_changed()
        None
      } else {
        None
      }
    },
  )
  WatchFace_ComplicationSlotConfigExtrasChangeCallback::from_jobject(__proxy)
}
