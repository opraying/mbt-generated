///|
/// Listener passed to `PowerManager#addThermalStatusListener` and `PowerManager#removeThermalStatusListener` to notify caller of thermal status has changed.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/PowerManager.OnThermalStatusChangedListener>
/// java: android.os.PowerManager$OnThermalStatusChangedListener
pub struct PowerManager_OnThermalStatusChangedListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PowerManager_OnThermalStatusChangedListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PowerManager_OnThermalStatusChangedListener with fn from_jobject(
  obj,
) {
  PowerManager_OnThermalStatusChangedListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for PowerManager_OnThermalStatusChangedListener with fn static_class_name() {
  Some(b"android/os/PowerManager$OnThermalStatusChangedListener")
}

///|
pub impl Eq for PowerManager_OnThermalStatusChangedListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for PowerManager_OnThermalStatusChangedListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PowerManager_OnThermalStatusChangedListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PowerManager_OnThermalStatusChangedListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PowerManager_OnThermalStatusChangedListener with Eq::{
  equal,
  not_equal,
}

///|
pub extend PowerManager_OnThermalStatusChangedListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend PowerManager_OnThermalStatusChangedListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for PowerManager_OnThermalStatusChangedListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "PowerManager_OnThermalStatusChangedListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PowerManager_OnThermalStatusChangedListener with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsPowerManager_OnThermalStatusChangedListener {
  fn as_power_manager_on_thermal_status_changed_listener(Self) -> PowerManager_OnThermalStatusChangedListener
}

///|
pub impl IsPowerManager_OnThermalStatusChangedListener for PowerManager_OnThermalStatusChangedListener with fn as_power_manager_on_thermal_status_changed_listener(
  self,
) {
  self
}

///|
pub extend PowerManager_OnThermalStatusChangedListener with IsPowerManager_OnThermalStatusChangedListener::{
  as_power_manager_on_thermal_status_changed_listener,
}

///|
pub impl @JavaLang.IsObject for PowerManager_OnThermalStatusChangedListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PowerManager_OnThermalStatusChangedListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_power_manager_on_thermal_status_changed_listener__on_thermal_status_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/PowerManager$OnThermalStatusChangedListener", b"onThermalStatusChanged",
  b"(I)V", false,
)

///|
/// Called when overall thermal throttling status changed.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/PowerManager.OnThermalStatusChangedListener#onThermalStatusChanged(int)>
pub fn PowerManager_OnThermalStatusChangedListener::on_thermal_status_changed(
  self : PowerManager_OnThermalStatusChangedListener,
  status : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_power_manager_on_thermal_status_changed_listener__on_thermal_status_changed.invoke_void_i32(
    self.0,
    status,
  )
}

///|
pub fn PowerManager_OnThermalStatusChangedListener::on_thermal_status_changed_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] PowerManager_OnThermalStatusChangedListener::cast(
  obj : T,
) -> PowerManager_OnThermalStatusChangedListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.os.PowerManager$OnThermalStatusChangedListener.onThermalStatusChanged`.
pub fn PowerManager_OnThermalStatusChangedListener::implement(
  on_thermal_status_changed : (Int32) -> Unit raise?,
) -> PowerManager_OnThermalStatusChangedListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/os/PowerManager$OnThermalStatusChangedListener"],
    (__sig, __args) => {
      if __sig == "onThermalStatusChanged(I)V" && __args.length() >= 1 {
        let __a0 = @JniRuntime.unbox_int(__args[0])
        on_thermal_status_changed(__a0)
        None
      } else {
        None
      }
    },
  )
  PowerManager_OnThermalStatusChangedListener::from_jobject(__proxy)
}
