///|
/// Provides access to all vibrators from the device, as well as the ability to run them in a synchronized fashion.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/VibratorManager>
/// java: android.os.VibratorManager
pub struct VibratorManager(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for VibratorManager with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for VibratorManager with fn from_jobject(obj) {
  VibratorManager(obj)
}

///|
pub impl @JniRuntime.JavaObject for VibratorManager with fn static_class_name() {
  Some(b"android/os/VibratorManager")
}

///|
pub impl Eq for VibratorManager with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for VibratorManager with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for VibratorManager with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend VibratorManager with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend VibratorManager with Eq::{equal, not_equal}

///|
pub extend VibratorManager with Hash::{hash_combine, hash}

///|
pub extend VibratorManager with Show::{output, to_string}

///|
pub impl @debug.Debug for VibratorManager with fn to_repr(self) {
  @debug.Repr::opaque_(
    "VibratorManager",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend VibratorManager with @debug.Debug::{to_repr}

///|
pub(open) trait IsVibratorManager {
  fn as_vibrator_manager(Self) -> VibratorManager
}

///|
pub impl IsVibratorManager for VibratorManager with fn as_vibrator_manager(self) {
  self
}

///|
pub extend VibratorManager with IsVibratorManager::{as_vibrator_manager}

///|
pub impl @JavaLang.IsObject for VibratorManager with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend VibratorManager with @JavaLang.IsObject::{as_object}

///|
let m_vibrator_manager__cancel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/VibratorManager", b"cancel", b"()V", false,
)

///|
/// Turn all the vibrators off.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/VibratorManager#cancel()>
pub fn VibratorManager::cancel(
  self : VibratorManager,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_vibrator_manager__cancel.invoke_void_0(self.0)
}

///|
pub fn VibratorManager::cancel_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_vibrator_manager__default_vibrator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/VibratorManager", b"getDefaultVibrator", b"()Landroid/os/Vibrator;",
  false,
)

///|
/// Returns the default Vibrator for the device.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/VibratorManager#getDefaultVibrator()>
pub fn VibratorManager::default_vibrator(
  self : VibratorManager,
) -> Vibrator raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_vibrator_manager__default_vibrator.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Vibrator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Vibrator::from_jobject(obj)
  }
}

///|
pub fn VibratorManager::default_vibrator_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_vibrator_manager__get_vibrator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/VibratorManager", b"getVibrator", b"(I)Landroid/os/Vibrator;", false,
)

///|
/// Retrieve a single vibrator by id.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/VibratorManager#getVibrator(int)>
pub fn VibratorManager::get_vibrator(
  self : VibratorManager,
  vibrator_id : Int32,
) -> Vibrator raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_vibrator_manager__get_vibrator.invoke_obj_i32(
    self.0,
    vibrator_id,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Vibrator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Vibrator::from_jobject(obj)
  }
}

///|
pub fn VibratorManager::get_vibrator_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_vibrator_manager__vibrate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/VibratorManager", b"vibrate", b"(Landroid/os/CombinedVibration;)V",
  false,
)

///|
/// Vibrate with a given combination of effects.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/VibratorManager#vibrate(android.os.CombinedVibration)>
pub fn[T : IsCombinedVibration] VibratorManager::vibrate(
  self : VibratorManager,
  effect : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_vibrator_manager__vibrate.invoke_void_obj(
    self.0,
    effect.as_combined_vibration().as_jobject(),
  )
}

///|
pub fn VibratorManager::vibrate_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_vibrator_manager__vibrate_vibration_attributes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/VibratorManager", b"vibrate", b"(Landroid/os/CombinedVibration;Landroid/os/VibrationAttributes;)V",
  false,
)

///|
/// Vibrate with a given combination of effects.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/VibratorManager#vibrate(android.os.CombinedVibration,%20android.os.VibrationAttributes)>
pub fn[T0 : IsCombinedVibration, T1 : IsVibrationAttributes] VibratorManager::vibrate_vibration_attributes(
  self : VibratorManager,
  effect : T0,
  attributes : T1?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let held1 = match attributes {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_vibration_attributes().as_jobject()
  }
  m_vibrator_manager__vibrate_vibration_attributes.invoke_void_obj_obj(
    self.0,
    effect.as_combined_vibration().as_jobject(),
    held1,
  )
}

///|
pub fn VibratorManager::vibrate_vibration_attributes_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_vibrator_manager__vibrator_ids : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/VibratorManager", b"getVibratorIds", b"()[I", false,
)

///|
/// List all available vibrator ids, returning a possible empty list.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/VibratorManager#getVibratorIds()>
pub fn VibratorManager::vibrator_ids(
  self : VibratorManager,
) -> @JniRuntime.JIntArray raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_vibrator_manager__vibrator_ids.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JIntArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JIntArray::from_jobject(obj)
  }
}

///|
pub fn VibratorManager::vibrator_ids_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
pub fn[T : @JniRuntime.JavaObject] VibratorManager::cast(
  obj : T,
) -> VibratorManager? {
  @JniRuntime.cast(obj.as_jobject())
}
