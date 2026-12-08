///|
/// signature: Landroid/hardware/camera2/CameraMetadata<Landroid/hardware/camera2/CameraCharacteristics$Key<*>;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics>
/// java: android.hardware.camera2.CameraCharacteristics
pub struct CameraCharacteristics(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CameraCharacteristics with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CameraCharacteristics with fn from_jobject(
  obj,
) {
  CameraCharacteristics(obj)
}

///|
pub impl @JniRuntime.JavaObject for CameraCharacteristics with fn static_class_name() {
  Some(b"android/hardware/camera2/CameraCharacteristics")
}

///|
pub impl Eq for CameraCharacteristics with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CameraCharacteristics with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CameraCharacteristics with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CameraCharacteristics with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CameraCharacteristics with Eq::{equal, not_equal}

///|
pub extend CameraCharacteristics with Hash::{hash_combine, hash}

///|
pub extend CameraCharacteristics with Show::{output, to_string}

///|
pub impl @debug.Debug for CameraCharacteristics with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CameraCharacteristics",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CameraCharacteristics with @debug.Debug::{to_repr}

///|
pub(open) trait IsCameraCharacteristics {
  fn as_camera_characteristics(Self) -> CameraCharacteristics
}

///|
pub impl IsCameraCharacteristics for CameraCharacteristics with fn as_camera_characteristics(
  self,
) {
  self
}

///|
pub extend CameraCharacteristics with IsCameraCharacteristics::{
  as_camera_characteristics,
}

///|
pub impl IsCameraMetadata for CameraCharacteristics with fn as_camera_metadata(
  self,
) {
  CameraMetadata::from_jobject(self.0)
}

///|
pub extend CameraCharacteristics with IsCameraMetadata::{as_camera_metadata}

///|
pub impl @JavaLang.IsObject for CameraCharacteristics with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CameraCharacteristics with @JavaLang.IsObject::{as_object}

///|
let f_camera_characteristics__automotive_lens_facing : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"AUTOMOTIVE_LENS_FACING", b"Landroid/hardware/camera2/CameraCharacteristics$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<[I>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#AUTOMOTIVE_LENS_FACING>
pub fn CameraCharacteristics::get_automotive_lens_facing() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  match f_camera_characteristics__automotive_lens_facing.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
pub fn CameraCharacteristics::automotive_lens_facing_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let f_camera_characteristics__automotive_location : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"AUTOMOTIVE_LOCATION", b"Landroid/hardware/camera2/CameraCharacteristics$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<Ljava/lang/Integer;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#AUTOMOTIVE_LOCATION>
pub fn CameraCharacteristics::get_automotive_location() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  match f_camera_characteristics__automotive_location.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
pub fn CameraCharacteristics::automotive_location_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let f_camera_characteristics__color_correction_available_aberration_modes : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"COLOR_CORRECTION_AVAILABLE_ABERRATION_MODES",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<[I>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#COLOR_CORRECTION_AVAILABLE_ABERRATION_MODES>
pub fn CameraCharacteristics::get_color_correction_available_aberration_modes() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] {
  match
    f_camera_characteristics__color_correction_available_aberration_modes.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
let f_camera_characteristics__control_ae_available_antibanding_modes : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"CONTROL_AE_AVAILABLE_ANTIBANDING_MODES",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<[I>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#CONTROL_AE_AVAILABLE_ANTIBANDING_MODES>
pub fn CameraCharacteristics::get_control_ae_available_antibanding_modes() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] {
  match
    f_camera_characteristics__control_ae_available_antibanding_modes.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
let f_camera_characteristics__control_ae_available_modes : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"CONTROL_AE_AVAILABLE_MODES",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<[I>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#CONTROL_AE_AVAILABLE_MODES>
pub fn CameraCharacteristics::get_control_ae_available_modes() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] {
  match f_camera_characteristics__control_ae_available_modes.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
let f_camera_characteristics__control_ae_available_target_fps_ranges : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"CONTROL_AE_AVAILABLE_TARGET_FPS_RANGES",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<[Landroid/util/Range<Ljava/lang/Integer;>;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#CONTROL_AE_AVAILABLE_TARGET_FPS_RANGES>
pub fn CameraCharacteristics::get_control_ae_available_target_fps_ranges() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] {
  match
    f_camera_characteristics__control_ae_available_target_fps_ranges.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
let f_camera_characteristics__control_ae_compensation_range : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"CONTROL_AE_COMPENSATION_RANGE",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<Landroid/util/Range<Ljava/lang/Integer;>;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#CONTROL_AE_COMPENSATION_RANGE>
pub fn CameraCharacteristics::get_control_ae_compensation_range() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] {
  match
    f_camera_characteristics__control_ae_compensation_range.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
let f_camera_characteristics__control_ae_compensation_step : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"CONTROL_AE_COMPENSATION_STEP",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<Landroid/util/Rational;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#CONTROL_AE_COMPENSATION_STEP>
pub fn CameraCharacteristics::get_control_ae_compensation_step() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] {
  match
    f_camera_characteristics__control_ae_compensation_step.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
let f_camera_characteristics__control_ae_lock_available : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"CONTROL_AE_LOCK_AVAILABLE",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<Ljava/lang/Boolean;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#CONTROL_AE_LOCK_AVAILABLE>
pub fn CameraCharacteristics::get_control_ae_lock_available() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] {
  match f_camera_characteristics__control_ae_lock_available.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
let f_camera_characteristics__control_af_available_modes : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"CONTROL_AF_AVAILABLE_MODES",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<[I>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#CONTROL_AF_AVAILABLE_MODES>
pub fn CameraCharacteristics::get_control_af_available_modes() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] {
  match f_camera_characteristics__control_af_available_modes.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
let f_camera_characteristics__control_autoframing_available : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"CONTROL_AUTOFRAMING_AVAILABLE",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<Ljava/lang/Boolean;>;
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#CONTROL_AUTOFRAMING_AVAILABLE>
pub fn CameraCharacteristics::get_control_autoframing_available() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match
    f_camera_characteristics__control_autoframing_available.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
pub fn CameraCharacteristics::control_autoframing_available_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_camera_characteristics__control_available_effects : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"CONTROL_AVAILABLE_EFFECTS",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<[I>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#CONTROL_AVAILABLE_EFFECTS>
pub fn CameraCharacteristics::get_control_available_effects() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] {
  match f_camera_characteristics__control_available_effects.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
let f_camera_characteristics__control_available_extended_scene_mode_capabilities : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"CONTROL_AVAILABLE_EXTENDED_SCENE_MODE_CAPABILITIES",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<[Landroid/hardware/camera2/params/Capability;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#CONTROL_AVAILABLE_EXTENDED_SCENE_MODE_CAPABILITIES>
pub fn CameraCharacteristics::get_control_available_extended_scene_mode_capabilities() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  match
    f_camera_characteristics__control_available_extended_scene_mode_capabilities.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
pub fn CameraCharacteristics::control_available_extended_scene_mode_capabilities_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let f_camera_characteristics__control_available_modes : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"CONTROL_AVAILABLE_MODES",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<[I>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#CONTROL_AVAILABLE_MODES>
pub fn CameraCharacteristics::get_control_available_modes() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] {
  match f_camera_characteristics__control_available_modes.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
let f_camera_characteristics__control_available_scene_modes : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"CONTROL_AVAILABLE_SCENE_MODES",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<[I>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#CONTROL_AVAILABLE_SCENE_MODES>
pub fn CameraCharacteristics::get_control_available_scene_modes() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] {
  match
    f_camera_characteristics__control_available_scene_modes.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
let f_camera_characteristics__control_available_settings_overrides : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"CONTROL_AVAILABLE_SETTINGS_OVERRIDES",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<[I>;
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#CONTROL_AVAILABLE_SETTINGS_OVERRIDES>
pub fn CameraCharacteristics::get_control_available_settings_overrides() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match
    f_camera_characteristics__control_available_settings_overrides.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
pub fn CameraCharacteristics::control_available_settings_overrides_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_camera_characteristics__control_available_video_stabilization_modes : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"CONTROL_AVAILABLE_VIDEO_STABILIZATION_MODES",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<[I>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#CONTROL_AVAILABLE_VIDEO_STABILIZATION_MODES>
pub fn CameraCharacteristics::get_control_available_video_stabilization_modes() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] {
  match
    f_camera_characteristics__control_available_video_stabilization_modes.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
let f_camera_characteristics__control_awb_available_modes : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"CONTROL_AWB_AVAILABLE_MODES",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<[I>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#CONTROL_AWB_AVAILABLE_MODES>
pub fn CameraCharacteristics::get_control_awb_available_modes() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] {
  match f_camera_characteristics__control_awb_available_modes.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
let f_camera_characteristics__control_awb_lock_available : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"CONTROL_AWB_LOCK_AVAILABLE",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<Ljava/lang/Boolean;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#CONTROL_AWB_LOCK_AVAILABLE>
pub fn CameraCharacteristics::get_control_awb_lock_available() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] {
  match f_camera_characteristics__control_awb_lock_available.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
let f_camera_characteristics__control_low_light_boost_info_luminance_range : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"CONTROL_LOW_LIGHT_BOOST_INFO_LUMINANCE_RANGE",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<Landroid/util/Range<Ljava/lang/Float;>;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#CONTROL_LOW_LIGHT_BOOST_INFO_LUMINANCE_RANGE>
pub fn CameraCharacteristics::get_control_low_light_boost_info_luminance_range() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  match
    f_camera_characteristics__control_low_light_boost_info_luminance_range.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
pub fn CameraCharacteristics::control_low_light_boost_info_luminance_range_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let f_camera_characteristics__control_max_regions_ae : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"CONTROL_MAX_REGIONS_AE", b"Landroid/hardware/camera2/CameraCharacteristics$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#CONTROL_MAX_REGIONS_AE>
pub fn CameraCharacteristics::get_control_max_regions_ae() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] {
  match f_camera_characteristics__control_max_regions_ae.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
let f_camera_characteristics__control_max_regions_af : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"CONTROL_MAX_REGIONS_AF", b"Landroid/hardware/camera2/CameraCharacteristics$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#CONTROL_MAX_REGIONS_AF>
pub fn CameraCharacteristics::get_control_max_regions_af() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] {
  match f_camera_characteristics__control_max_regions_af.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
let f_camera_characteristics__control_max_regions_awb : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"CONTROL_MAX_REGIONS_AWB",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#CONTROL_MAX_REGIONS_AWB>
pub fn CameraCharacteristics::get_control_max_regions_awb() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] {
  match f_camera_characteristics__control_max_regions_awb.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
let f_camera_characteristics__control_post_raw_sensitivity_boost_range : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"CONTROL_POST_RAW_SENSITIVITY_BOOST_RANGE",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<Landroid/util/Range<Ljava/lang/Integer;>;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#CONTROL_POST_RAW_SENSITIVITY_BOOST_RANGE>
pub fn CameraCharacteristics::get_control_post_raw_sensitivity_boost_range() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] {
  match
    f_camera_characteristics__control_post_raw_sensitivity_boost_range.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
let f_camera_characteristics__control_zoom_ratio_range : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"CONTROL_ZOOM_RATIO_RANGE",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<Landroid/util/Range<Ljava/lang/Float;>;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#CONTROL_ZOOM_RATIO_RANGE>
pub fn CameraCharacteristics::get_control_zoom_ratio_range() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  match f_camera_characteristics__control_zoom_ratio_range.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
pub fn CameraCharacteristics::control_zoom_ratio_range_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let f_camera_characteristics__depth_depth_is_exclusive : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"DEPTH_DEPTH_IS_EXCLUSIVE",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<Ljava/lang/Boolean;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#DEPTH_DEPTH_IS_EXCLUSIVE>
pub fn CameraCharacteristics::get_depth_depth_is_exclusive() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] {
  match f_camera_characteristics__depth_depth_is_exclusive.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
let f_camera_characteristics__distortion_correction_available_modes : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"DISTORTION_CORRECTION_AVAILABLE_MODES",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<[I>;
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#DISTORTION_CORRECTION_AVAILABLE_MODES>
pub fn CameraCharacteristics::get_distortion_correction_available_modes() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  match
    f_camera_characteristics__distortion_correction_available_modes.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
pub fn CameraCharacteristics::distortion_correction_available_modes_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let f_camera_characteristics__edge_available_edge_modes : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"EDGE_AVAILABLE_EDGE_MODES",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<[I>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#EDGE_AVAILABLE_EDGE_MODES>
pub fn CameraCharacteristics::get_edge_available_edge_modes() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] {
  match f_camera_characteristics__edge_available_edge_modes.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
let f_camera_characteristics__flash_info_available : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"FLASH_INFO_AVAILABLE", b"Landroid/hardware/camera2/CameraCharacteristics$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<Ljava/lang/Boolean;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#FLASH_INFO_AVAILABLE>
pub fn CameraCharacteristics::get_flash_info_available() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] {
  match f_camera_characteristics__flash_info_available.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
let f_camera_characteristics__flash_info_strength_default_level : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"FLASH_INFO_STRENGTH_DEFAULT_LEVEL",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<Ljava/lang/Integer;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#FLASH_INFO_STRENGTH_DEFAULT_LEVEL>
pub fn CameraCharacteristics::get_flash_info_strength_default_level() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  match
    f_camera_characteristics__flash_info_strength_default_level.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
pub fn CameraCharacteristics::flash_info_strength_default_level_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let f_camera_characteristics__flash_info_strength_maximum_level : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"FLASH_INFO_STRENGTH_MAXIMUM_LEVEL",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<Ljava/lang/Integer;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#FLASH_INFO_STRENGTH_MAXIMUM_LEVEL>
pub fn CameraCharacteristics::get_flash_info_strength_maximum_level() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  match
    f_camera_characteristics__flash_info_strength_maximum_level.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
pub fn CameraCharacteristics::flash_info_strength_maximum_level_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let f_camera_characteristics__flash_single_strength_default_level : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"FLASH_SINGLE_STRENGTH_DEFAULT_LEVEL",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<Ljava/lang/Integer;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#FLASH_SINGLE_STRENGTH_DEFAULT_LEVEL>
pub fn CameraCharacteristics::get_flash_single_strength_default_level() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  match
    f_camera_characteristics__flash_single_strength_default_level.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
pub fn CameraCharacteristics::flash_single_strength_default_level_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let f_camera_characteristics__flash_single_strength_max_level : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"FLASH_SINGLE_STRENGTH_MAX_LEVEL",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<Ljava/lang/Integer;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#FLASH_SINGLE_STRENGTH_MAX_LEVEL>
pub fn CameraCharacteristics::get_flash_single_strength_max_level() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  match
    f_camera_characteristics__flash_single_strength_max_level.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
pub fn CameraCharacteristics::flash_single_strength_max_level_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let f_camera_characteristics__flash_torch_strength_default_level : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"FLASH_TORCH_STRENGTH_DEFAULT_LEVEL",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<Ljava/lang/Integer;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#FLASH_TORCH_STRENGTH_DEFAULT_LEVEL>
pub fn CameraCharacteristics::get_flash_torch_strength_default_level() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  match
    f_camera_characteristics__flash_torch_strength_default_level.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
pub fn CameraCharacteristics::flash_torch_strength_default_level_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let f_camera_characteristics__flash_torch_strength_max_level : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"FLASH_TORCH_STRENGTH_MAX_LEVEL",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<Ljava/lang/Integer;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#FLASH_TORCH_STRENGTH_MAX_LEVEL>
pub fn CameraCharacteristics::get_flash_torch_strength_max_level() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  match
    f_camera_characteristics__flash_torch_strength_max_level.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
pub fn CameraCharacteristics::flash_torch_strength_max_level_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let f_camera_characteristics__hot_pixel_available_hot_pixel_modes : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"HOT_PIXEL_AVAILABLE_HOT_PIXEL_MODES",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<[I>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#HOT_PIXEL_AVAILABLE_HOT_PIXEL_MODES>
pub fn CameraCharacteristics::get_hot_pixel_available_hot_pixel_modes() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] {
  match
    f_camera_characteristics__hot_pixel_available_hot_pixel_modes.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
let f_camera_characteristics__info_device_state_sensor_orientation_map : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"INFO_DEVICE_STATE_SENSOR_ORIENTATION_MAP",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<Landroid/hardware/camera2/params/DeviceStateSensorOrientationMap;>;
/// Since: Android 32 (API 32) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#INFO_DEVICE_STATE_SENSOR_ORIENTATION_MAP>
pub fn CameraCharacteristics::get_info_device_state_sensor_orientation_map() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(32)
  match
    f_camera_characteristics__info_device_state_sensor_orientation_map.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
pub fn CameraCharacteristics::info_device_state_sensor_orientation_map_available() -> Bool {
  @JniRuntime.api_available(32)
}

///|
let f_camera_characteristics__info_session_configuration_query_version : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"INFO_SESSION_CONFIGURATION_QUERY_VERSION",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<Ljava/lang/Integer;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#INFO_SESSION_CONFIGURATION_QUERY_VERSION>
pub fn CameraCharacteristics::get_info_session_configuration_query_version() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  match
    f_camera_characteristics__info_session_configuration_query_version.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
pub fn CameraCharacteristics::info_session_configuration_query_version_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let f_camera_characteristics__info_supported_hardware_level : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"INFO_SUPPORTED_HARDWARE_LEVEL",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#INFO_SUPPORTED_HARDWARE_LEVEL>
pub fn CameraCharacteristics::get_info_supported_hardware_level() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] {
  match
    f_camera_characteristics__info_supported_hardware_level.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
let f_camera_characteristics__info_version : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"INFO_VERSION", b"Landroid/hardware/camera2/CameraCharacteristics$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<Ljava/lang/String;>;
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#INFO_VERSION>
pub fn CameraCharacteristics::get_info_version() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  match f_camera_characteristics__info_version.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
pub fn CameraCharacteristics::info_version_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let f_camera_characteristics__jpeg_available_thumbnail_sizes : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"JPEG_AVAILABLE_THUMBNAIL_SIZES",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<[Landroid/util/Size;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#JPEG_AVAILABLE_THUMBNAIL_SIZES>
pub fn CameraCharacteristics::get_jpeg_available_thumbnail_sizes() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] {
  match
    f_camera_characteristics__jpeg_available_thumbnail_sizes.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
let f_camera_characteristics__lens_distortion : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"LENS_DISTORTION", b"Landroid/hardware/camera2/CameraCharacteristics$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<[F>;
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#LENS_DISTORTION>
pub fn CameraCharacteristics::get_lens_distortion() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  match f_camera_characteristics__lens_distortion.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
pub fn CameraCharacteristics::lens_distortion_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let f_camera_characteristics__lens_distortion_maximum_resolution : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"LENS_DISTORTION_MAXIMUM_RESOLUTION",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<[F>;
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#LENS_DISTORTION_MAXIMUM_RESOLUTION>
pub fn CameraCharacteristics::get_lens_distortion_maximum_resolution() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  match
    f_camera_characteristics__lens_distortion_maximum_resolution.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
pub fn CameraCharacteristics::lens_distortion_maximum_resolution_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let f_camera_characteristics__lens_facing : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"LENS_FACING", b"Landroid/hardware/camera2/CameraCharacteristics$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#LENS_FACING>
pub fn CameraCharacteristics::get_lens_facing() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] {
  match f_camera_characteristics__lens_facing.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
let f_camera_characteristics__lens_info_available_apertures : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"LENS_INFO_AVAILABLE_APERTURES",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<[F>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#LENS_INFO_AVAILABLE_APERTURES>
pub fn CameraCharacteristics::get_lens_info_available_apertures() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] {
  match
    f_camera_characteristics__lens_info_available_apertures.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
let f_camera_characteristics__lens_info_available_filter_densities : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"LENS_INFO_AVAILABLE_FILTER_DENSITIES",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<[F>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#LENS_INFO_AVAILABLE_FILTER_DENSITIES>
pub fn CameraCharacteristics::get_lens_info_available_filter_densities() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] {
  match
    f_camera_characteristics__lens_info_available_filter_densities.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
let f_camera_characteristics__lens_info_available_focal_lengths : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"LENS_INFO_AVAILABLE_FOCAL_LENGTHS",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<[F>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#LENS_INFO_AVAILABLE_FOCAL_LENGTHS>
pub fn CameraCharacteristics::get_lens_info_available_focal_lengths() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] {
  match
    f_camera_characteristics__lens_info_available_focal_lengths.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
let f_camera_characteristics__lens_info_available_optical_stabilization : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"LENS_INFO_AVAILABLE_OPTICAL_STABILIZATION",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<[I>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#LENS_INFO_AVAILABLE_OPTICAL_STABILIZATION>
pub fn CameraCharacteristics::get_lens_info_available_optical_stabilization() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] {
  match
    f_camera_characteristics__lens_info_available_optical_stabilization.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
let f_camera_characteristics__lens_info_focus_distance_calibration : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"LENS_INFO_FOCUS_DISTANCE_CALIBRATION",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#LENS_INFO_FOCUS_DISTANCE_CALIBRATION>
pub fn CameraCharacteristics::get_lens_info_focus_distance_calibration() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] {
  match
    f_camera_characteristics__lens_info_focus_distance_calibration.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
let f_camera_characteristics__lens_info_hyperfocal_distance : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"LENS_INFO_HYPERFOCAL_DISTANCE",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<Ljava/lang/Float;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#LENS_INFO_HYPERFOCAL_DISTANCE>
pub fn CameraCharacteristics::get_lens_info_hyperfocal_distance() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] {
  match
    f_camera_characteristics__lens_info_hyperfocal_distance.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
let f_camera_characteristics__lens_info_minimum_focus_distance : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"LENS_INFO_MINIMUM_FOCUS_DISTANCE",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<Ljava/lang/Float;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#LENS_INFO_MINIMUM_FOCUS_DISTANCE>
pub fn CameraCharacteristics::get_lens_info_minimum_focus_distance() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] {
  match
    f_camera_characteristics__lens_info_minimum_focus_distance.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
let f_camera_characteristics__lens_intrinsic_calibration : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"LENS_INTRINSIC_CALIBRATION",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<[F>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#LENS_INTRINSIC_CALIBRATION>
pub fn CameraCharacteristics::get_lens_intrinsic_calibration() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] {
  match f_camera_characteristics__lens_intrinsic_calibration.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
let f_camera_characteristics__lens_intrinsic_calibration_maximum_resolution : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"LENS_INTRINSIC_CALIBRATION_MAXIMUM_RESOLUTION",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<[F>;
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#LENS_INTRINSIC_CALIBRATION_MAXIMUM_RESOLUTION>
pub fn CameraCharacteristics::get_lens_intrinsic_calibration_maximum_resolution() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  match
    f_camera_characteristics__lens_intrinsic_calibration_maximum_resolution.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
pub fn CameraCharacteristics::lens_intrinsic_calibration_maximum_resolution_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let f_camera_characteristics__lens_pose_reference : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"LENS_POSE_REFERENCE", b"Landroid/hardware/camera2/CameraCharacteristics$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<Ljava/lang/Integer;>;
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#LENS_POSE_REFERENCE>
pub fn CameraCharacteristics::get_lens_pose_reference() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  match f_camera_characteristics__lens_pose_reference.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
pub fn CameraCharacteristics::lens_pose_reference_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let f_camera_characteristics__lens_pose_rotation : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"LENS_POSE_ROTATION", b"Landroid/hardware/camera2/CameraCharacteristics$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<[F>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#LENS_POSE_ROTATION>
pub fn CameraCharacteristics::get_lens_pose_rotation() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] {
  match f_camera_characteristics__lens_pose_rotation.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
let f_camera_characteristics__lens_pose_translation : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"LENS_POSE_TRANSLATION", b"Landroid/hardware/camera2/CameraCharacteristics$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<[F>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#LENS_POSE_TRANSLATION>
pub fn CameraCharacteristics::get_lens_pose_translation() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] {
  match f_camera_characteristics__lens_pose_translation.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
let f_camera_characteristics__lens_radial_distortion : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"LENS_RADIAL_DISTORTION", b"Landroid/hardware/camera2/CameraCharacteristics$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<[F>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#LENS_RADIAL_DISTORTION>
pub fn CameraCharacteristics::get_lens_radial_distortion() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] {
  match f_camera_characteristics__lens_radial_distortion.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
let f_camera_characteristics__logical_multi_camera_sensor_sync_type : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"LOGICAL_MULTI_CAMERA_SENSOR_SYNC_TYPE",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<Ljava/lang/Integer;>;
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#LOGICAL_MULTI_CAMERA_SENSOR_SYNC_TYPE>
pub fn CameraCharacteristics::get_logical_multi_camera_sensor_sync_type() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  match
    f_camera_characteristics__logical_multi_camera_sensor_sync_type.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
pub fn CameraCharacteristics::logical_multi_camera_sensor_sync_type_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let f_camera_characteristics__noise_reduction_available_noise_reduction_modes : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"NOISE_REDUCTION_AVAILABLE_NOISE_REDUCTION_MODES",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<[I>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#NOISE_REDUCTION_AVAILABLE_NOISE_REDUCTION_MODES>
pub fn CameraCharacteristics::get_noise_reduction_available_noise_reduction_modes() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] {
  match
    f_camera_characteristics__noise_reduction_available_noise_reduction_modes.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
let f_camera_characteristics__reprocess_max_capture_stall : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"REPROCESS_MAX_CAPTURE_STALL",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#REPROCESS_MAX_CAPTURE_STALL>
pub fn CameraCharacteristics::get_reprocess_max_capture_stall() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] {
  match f_camera_characteristics__reprocess_max_capture_stall.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
let f_camera_characteristics__request_available_capabilities : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"REQUEST_AVAILABLE_CAPABILITIES",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<[I>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#REQUEST_AVAILABLE_CAPABILITIES>
pub fn CameraCharacteristics::get_request_available_capabilities() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] {
  match
    f_camera_characteristics__request_available_capabilities.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
let f_camera_characteristics__request_available_color_space_profiles : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"REQUEST_AVAILABLE_COLOR_SPACE_PROFILES",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<Landroid/hardware/camera2/params/ColorSpaceProfiles;>;
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#REQUEST_AVAILABLE_COLOR_SPACE_PROFILES>
pub fn CameraCharacteristics::get_request_available_color_space_profiles() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match
    f_camera_characteristics__request_available_color_space_profiles.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
pub fn CameraCharacteristics::request_available_color_space_profiles_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_camera_characteristics__request_available_dynamic_range_profiles : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"REQUEST_AVAILABLE_DYNAMIC_RANGE_PROFILES",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<Landroid/hardware/camera2/params/DynamicRangeProfiles;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#REQUEST_AVAILABLE_DYNAMIC_RANGE_PROFILES>
pub fn CameraCharacteristics::get_request_available_dynamic_range_profiles() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  match
    f_camera_characteristics__request_available_dynamic_range_profiles.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
pub fn CameraCharacteristics::request_available_dynamic_range_profiles_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let f_camera_characteristics__request_max_num_input_streams : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"REQUEST_MAX_NUM_INPUT_STREAMS",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#REQUEST_MAX_NUM_INPUT_STREAMS>
pub fn CameraCharacteristics::get_request_max_num_input_streams() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] {
  match
    f_camera_characteristics__request_max_num_input_streams.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
let f_camera_characteristics__request_max_num_output_proc : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"REQUEST_MAX_NUM_OUTPUT_PROC",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#REQUEST_MAX_NUM_OUTPUT_PROC>
pub fn CameraCharacteristics::get_request_max_num_output_proc() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] {
  match f_camera_characteristics__request_max_num_output_proc.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
let f_camera_characteristics__request_max_num_output_proc_stalling : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"REQUEST_MAX_NUM_OUTPUT_PROC_STALLING",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#REQUEST_MAX_NUM_OUTPUT_PROC_STALLING>
pub fn CameraCharacteristics::get_request_max_num_output_proc_stalling() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] {
  match
    f_camera_characteristics__request_max_num_output_proc_stalling.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
let f_camera_characteristics__request_max_num_output_raw : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"REQUEST_MAX_NUM_OUTPUT_RAW",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#REQUEST_MAX_NUM_OUTPUT_RAW>
pub fn CameraCharacteristics::get_request_max_num_output_raw() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] {
  match f_camera_characteristics__request_max_num_output_raw.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
let f_camera_characteristics__request_partial_result_count : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"REQUEST_PARTIAL_RESULT_COUNT",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#REQUEST_PARTIAL_RESULT_COUNT>
pub fn CameraCharacteristics::get_request_partial_result_count() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] {
  match
    f_camera_characteristics__request_partial_result_count.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
let f_camera_characteristics__request_pipeline_max_depth : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"REQUEST_PIPELINE_MAX_DEPTH",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<Ljava/lang/Byte;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#REQUEST_PIPELINE_MAX_DEPTH>
pub fn CameraCharacteristics::get_request_pipeline_max_depth() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] {
  match f_camera_characteristics__request_pipeline_max_depth.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
let f_camera_characteristics__request_recommended_ten_bit_dynamic_range_profile : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"REQUEST_RECOMMENDED_TEN_BIT_DYNAMIC_RANGE_PROFILE",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<Ljava/lang/Long;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#REQUEST_RECOMMENDED_TEN_BIT_DYNAMIC_RANGE_PROFILE>
pub fn CameraCharacteristics::get_request_recommended_ten_bit_dynamic_range_profile() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  match
    f_camera_characteristics__request_recommended_ten_bit_dynamic_range_profile.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
pub fn CameraCharacteristics::request_recommended_ten_bit_dynamic_range_profile_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let f_camera_characteristics__scaler_available_max_digital_zoom : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"SCALER_AVAILABLE_MAX_DIGITAL_ZOOM",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<Ljava/lang/Float;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#SCALER_AVAILABLE_MAX_DIGITAL_ZOOM>
pub fn CameraCharacteristics::get_scaler_available_max_digital_zoom() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] {
  match
    f_camera_characteristics__scaler_available_max_digital_zoom.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
let f_camera_characteristics__scaler_available_rotate_and_crop_modes : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"SCALER_AVAILABLE_ROTATE_AND_CROP_MODES",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<[I>;
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#SCALER_AVAILABLE_ROTATE_AND_CROP_MODES>
pub fn CameraCharacteristics::get_scaler_available_rotate_and_crop_modes() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  match
    f_camera_characteristics__scaler_available_rotate_and_crop_modes.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
pub fn CameraCharacteristics::scaler_available_rotate_and_crop_modes_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let f_camera_characteristics__scaler_available_stream_use_cases : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"SCALER_AVAILABLE_STREAM_USE_CASES",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<[J>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#SCALER_AVAILABLE_STREAM_USE_CASES>
pub fn CameraCharacteristics::get_scaler_available_stream_use_cases() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  match
    f_camera_characteristics__scaler_available_stream_use_cases.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
pub fn CameraCharacteristics::scaler_available_stream_use_cases_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let f_camera_characteristics__scaler_cropping_type : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"SCALER_CROPPING_TYPE", b"Landroid/hardware/camera2/CameraCharacteristics$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#SCALER_CROPPING_TYPE>
pub fn CameraCharacteristics::get_scaler_cropping_type() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] {
  match f_camera_characteristics__scaler_cropping_type.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
let f_camera_characteristics__scaler_default_secure_image_size : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"SCALER_DEFAULT_SECURE_IMAGE_SIZE",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<Landroid/util/Size;>;
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#SCALER_DEFAULT_SECURE_IMAGE_SIZE>
pub fn CameraCharacteristics::get_scaler_default_secure_image_size() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  match
    f_camera_characteristics__scaler_default_secure_image_size.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
pub fn CameraCharacteristics::scaler_default_secure_image_size_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let f_camera_characteristics__scaler_mandatory_concurrent_stream_combinations : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"SCALER_MANDATORY_CONCURRENT_STREAM_COMBINATIONS",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<[Landroid/hardware/camera2/params/MandatoryStreamCombination;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#SCALER_MANDATORY_CONCURRENT_STREAM_COMBINATIONS>
pub fn CameraCharacteristics::get_scaler_mandatory_concurrent_stream_combinations() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  match
    f_camera_characteristics__scaler_mandatory_concurrent_stream_combinations.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
pub fn CameraCharacteristics::scaler_mandatory_concurrent_stream_combinations_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let f_camera_characteristics__scaler_mandatory_maximum_resolution_stream_combinations : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"SCALER_MANDATORY_MAXIMUM_RESOLUTION_STREAM_COMBINATIONS",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<[Landroid/hardware/camera2/params/MandatoryStreamCombination;>;
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#SCALER_MANDATORY_MAXIMUM_RESOLUTION_STREAM_COMBINATIONS>
pub fn CameraCharacteristics::get_scaler_mandatory_maximum_resolution_stream_combinations() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  match
    f_camera_characteristics__scaler_mandatory_maximum_resolution_stream_combinations.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
pub fn CameraCharacteristics::scaler_mandatory_maximum_resolution_stream_combinations_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let f_camera_characteristics__scaler_mandatory_preview_stabilization_output_stream_combinations : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"SCALER_MANDATORY_PREVIEW_STABILIZATION_OUTPUT_STREAM_COMBINATIONS",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<[Landroid/hardware/camera2/params/MandatoryStreamCombination;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#SCALER_MANDATORY_PREVIEW_STABILIZATION_OUTPUT_STREAM_COMBINATIONS>
pub fn CameraCharacteristics::get_scaler_mandatory_preview_stabilization_output_stream_combinations() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  match
    f_camera_characteristics__scaler_mandatory_preview_stabilization_output_stream_combinations.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
pub fn CameraCharacteristics::scaler_mandatory_preview_stabilization_output_stream_combinations_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let f_camera_characteristics__scaler_mandatory_stream_combinations : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"SCALER_MANDATORY_STREAM_COMBINATIONS",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<[Landroid/hardware/camera2/params/MandatoryStreamCombination;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#SCALER_MANDATORY_STREAM_COMBINATIONS>
pub fn CameraCharacteristics::get_scaler_mandatory_stream_combinations() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match
    f_camera_characteristics__scaler_mandatory_stream_combinations.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
pub fn CameraCharacteristics::scaler_mandatory_stream_combinations_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let f_camera_characteristics__scaler_mandatory_ten_bit_output_stream_combinations : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"SCALER_MANDATORY_TEN_BIT_OUTPUT_STREAM_COMBINATIONS",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<[Landroid/hardware/camera2/params/MandatoryStreamCombination;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#SCALER_MANDATORY_TEN_BIT_OUTPUT_STREAM_COMBINATIONS>
pub fn CameraCharacteristics::get_scaler_mandatory_ten_bit_output_stream_combinations() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  match
    f_camera_characteristics__scaler_mandatory_ten_bit_output_stream_combinations.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
pub fn CameraCharacteristics::scaler_mandatory_ten_bit_output_stream_combinations_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let f_camera_characteristics__scaler_mandatory_use_case_stream_combinations : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"SCALER_MANDATORY_USE_CASE_STREAM_COMBINATIONS",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<[Landroid/hardware/camera2/params/MandatoryStreamCombination;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#SCALER_MANDATORY_USE_CASE_STREAM_COMBINATIONS>
pub fn CameraCharacteristics::get_scaler_mandatory_use_case_stream_combinations() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  match
    f_camera_characteristics__scaler_mandatory_use_case_stream_combinations.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
pub fn CameraCharacteristics::scaler_mandatory_use_case_stream_combinations_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let f_camera_characteristics__scaler_multi_resolution_stream_configuration_map : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"SCALER_MULTI_RESOLUTION_STREAM_CONFIGURATION_MAP",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<Landroid/hardware/camera2/params/MultiResolutionStreamConfigurationMap;>;
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#SCALER_MULTI_RESOLUTION_STREAM_CONFIGURATION_MAP>
pub fn CameraCharacteristics::get_scaler_multi_resolution_stream_configuration_map() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  match
    f_camera_characteristics__scaler_multi_resolution_stream_configuration_map.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
pub fn CameraCharacteristics::scaler_multi_resolution_stream_configuration_map_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let f_camera_characteristics__scaler_stream_configuration_map : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"SCALER_STREAM_CONFIGURATION_MAP",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<Landroid/hardware/camera2/params/StreamConfigurationMap;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#SCALER_STREAM_CONFIGURATION_MAP>
pub fn CameraCharacteristics::get_scaler_stream_configuration_map() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] {
  match
    f_camera_characteristics__scaler_stream_configuration_map.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
let f_camera_characteristics__scaler_stream_configuration_map_maximum_resolution : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"SCALER_STREAM_CONFIGURATION_MAP_MAXIMUM_RESOLUTION",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<Landroid/hardware/camera2/params/StreamConfigurationMap;>;
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#SCALER_STREAM_CONFIGURATION_MAP_MAXIMUM_RESOLUTION>
pub fn CameraCharacteristics::get_scaler_stream_configuration_map_maximum_resolution() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  match
    f_camera_characteristics__scaler_stream_configuration_map_maximum_resolution.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
pub fn CameraCharacteristics::scaler_stream_configuration_map_maximum_resolution_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let f_camera_characteristics__sensor_available_test_pattern_modes : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"SENSOR_AVAILABLE_TEST_PATTERN_MODES",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<[I>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#SENSOR_AVAILABLE_TEST_PATTERN_MODES>
pub fn CameraCharacteristics::get_sensor_available_test_pattern_modes() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] {
  match
    f_camera_characteristics__sensor_available_test_pattern_modes.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
let f_camera_characteristics__sensor_black_level_pattern : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"SENSOR_BLACK_LEVEL_PATTERN",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<Landroid/hardware/camera2/params/BlackLevelPattern;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#SENSOR_BLACK_LEVEL_PATTERN>
pub fn CameraCharacteristics::get_sensor_black_level_pattern() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] {
  match f_camera_characteristics__sensor_black_level_pattern.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
let f_camera_characteristics__sensor_calibration_transform1 : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"SENSOR_CALIBRATION_TRANSFORM1",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<Landroid/hardware/camera2/params/ColorSpaceTransform;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#SENSOR_CALIBRATION_TRANSFORM1>
pub fn CameraCharacteristics::get_sensor_calibration_transform1() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] {
  match
    f_camera_characteristics__sensor_calibration_transform1.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
let f_camera_characteristics__sensor_calibration_transform2 : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"SENSOR_CALIBRATION_TRANSFORM2",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<Landroid/hardware/camera2/params/ColorSpaceTransform;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#SENSOR_CALIBRATION_TRANSFORM2>
pub fn CameraCharacteristics::get_sensor_calibration_transform2() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] {
  match
    f_camera_characteristics__sensor_calibration_transform2.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
let f_camera_characteristics__sensor_color_transform1 : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"SENSOR_COLOR_TRANSFORM1",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<Landroid/hardware/camera2/params/ColorSpaceTransform;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#SENSOR_COLOR_TRANSFORM1>
pub fn CameraCharacteristics::get_sensor_color_transform1() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] {
  match f_camera_characteristics__sensor_color_transform1.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
let f_camera_characteristics__sensor_color_transform2 : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"SENSOR_COLOR_TRANSFORM2",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<Landroid/hardware/camera2/params/ColorSpaceTransform;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#SENSOR_COLOR_TRANSFORM2>
pub fn CameraCharacteristics::get_sensor_color_transform2() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] {
  match f_camera_characteristics__sensor_color_transform2.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
let f_camera_characteristics__sensor_forward_matrix1 : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"SENSOR_FORWARD_MATRIX1", b"Landroid/hardware/camera2/CameraCharacteristics$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<Landroid/hardware/camera2/params/ColorSpaceTransform;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#SENSOR_FORWARD_MATRIX1>
pub fn CameraCharacteristics::get_sensor_forward_matrix1() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] {
  match f_camera_characteristics__sensor_forward_matrix1.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
let f_camera_characteristics__sensor_forward_matrix2 : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"SENSOR_FORWARD_MATRIX2", b"Landroid/hardware/camera2/CameraCharacteristics$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<Landroid/hardware/camera2/params/ColorSpaceTransform;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#SENSOR_FORWARD_MATRIX2>
pub fn CameraCharacteristics::get_sensor_forward_matrix2() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] {
  match f_camera_characteristics__sensor_forward_matrix2.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
let f_camera_characteristics__sensor_info_active_array_size : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"SENSOR_INFO_ACTIVE_ARRAY_SIZE",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<Landroid/graphics/Rect;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#SENSOR_INFO_ACTIVE_ARRAY_SIZE>
pub fn CameraCharacteristics::get_sensor_info_active_array_size() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] {
  match
    f_camera_characteristics__sensor_info_active_array_size.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
let f_camera_characteristics__sensor_info_active_array_size_maximum_resolution : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"SENSOR_INFO_ACTIVE_ARRAY_SIZE_MAXIMUM_RESOLUTION",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<Landroid/graphics/Rect;>;
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#SENSOR_INFO_ACTIVE_ARRAY_SIZE_MAXIMUM_RESOLUTION>
pub fn CameraCharacteristics::get_sensor_info_active_array_size_maximum_resolution() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  match
    f_camera_characteristics__sensor_info_active_array_size_maximum_resolution.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
pub fn CameraCharacteristics::sensor_info_active_array_size_maximum_resolution_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let f_camera_characteristics__sensor_info_binning_factor : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"SENSOR_INFO_BINNING_FACTOR",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<Landroid/util/Size;>;
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#SENSOR_INFO_BINNING_FACTOR>
pub fn CameraCharacteristics::get_sensor_info_binning_factor() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  match f_camera_characteristics__sensor_info_binning_factor.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
pub fn CameraCharacteristics::sensor_info_binning_factor_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let f_camera_characteristics__sensor_info_color_filter_arrangement : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"SENSOR_INFO_COLOR_FILTER_ARRANGEMENT",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#SENSOR_INFO_COLOR_FILTER_ARRANGEMENT>
pub fn CameraCharacteristics::get_sensor_info_color_filter_arrangement() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] {
  match
    f_camera_characteristics__sensor_info_color_filter_arrangement.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
let f_camera_characteristics__sensor_info_exposure_time_range : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"SENSOR_INFO_EXPOSURE_TIME_RANGE",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<Landroid/util/Range<Ljava/lang/Long;>;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#SENSOR_INFO_EXPOSURE_TIME_RANGE>
pub fn CameraCharacteristics::get_sensor_info_exposure_time_range() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] {
  match
    f_camera_characteristics__sensor_info_exposure_time_range.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
let f_camera_characteristics__sensor_info_lens_shading_applied : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"SENSOR_INFO_LENS_SHADING_APPLIED",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<Ljava/lang/Boolean;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#SENSOR_INFO_LENS_SHADING_APPLIED>
pub fn CameraCharacteristics::get_sensor_info_lens_shading_applied() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] {
  match
    f_camera_characteristics__sensor_info_lens_shading_applied.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
let f_camera_characteristics__sensor_info_max_frame_duration : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"SENSOR_INFO_MAX_FRAME_DURATION",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<Ljava/lang/Long;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#SENSOR_INFO_MAX_FRAME_DURATION>
pub fn CameraCharacteristics::get_sensor_info_max_frame_duration() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] {
  match
    f_camera_characteristics__sensor_info_max_frame_duration.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
let f_camera_characteristics__sensor_info_physical_size : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"SENSOR_INFO_PHYSICAL_SIZE",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<Landroid/util/SizeF;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#SENSOR_INFO_PHYSICAL_SIZE>
pub fn CameraCharacteristics::get_sensor_info_physical_size() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] {
  match f_camera_characteristics__sensor_info_physical_size.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
let f_camera_characteristics__sensor_info_pixel_array_size : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"SENSOR_INFO_PIXEL_ARRAY_SIZE",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<Landroid/util/Size;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#SENSOR_INFO_PIXEL_ARRAY_SIZE>
pub fn CameraCharacteristics::get_sensor_info_pixel_array_size() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] {
  match
    f_camera_characteristics__sensor_info_pixel_array_size.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
let f_camera_characteristics__sensor_info_pixel_array_size_maximum_resolution : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"SENSOR_INFO_PIXEL_ARRAY_SIZE_MAXIMUM_RESOLUTION",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<Landroid/util/Size;>;
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#SENSOR_INFO_PIXEL_ARRAY_SIZE_MAXIMUM_RESOLUTION>
pub fn CameraCharacteristics::get_sensor_info_pixel_array_size_maximum_resolution() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  match
    f_camera_characteristics__sensor_info_pixel_array_size_maximum_resolution.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
pub fn CameraCharacteristics::sensor_info_pixel_array_size_maximum_resolution_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let f_camera_characteristics__sensor_info_pre_correction_active_array_size : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"SENSOR_INFO_PRE_CORRECTION_ACTIVE_ARRAY_SIZE",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<Landroid/graphics/Rect;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#SENSOR_INFO_PRE_CORRECTION_ACTIVE_ARRAY_SIZE>
pub fn CameraCharacteristics::get_sensor_info_pre_correction_active_array_size() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] {
  match
    f_camera_characteristics__sensor_info_pre_correction_active_array_size.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
let f_camera_characteristics__sensor_info_pre_correction_active_array_size_maximum_resolution : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"SENSOR_INFO_PRE_CORRECTION_ACTIVE_ARRAY_SIZE_MAXIMUM_RESOLUTION",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<Landroid/graphics/Rect;>;
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#SENSOR_INFO_PRE_CORRECTION_ACTIVE_ARRAY_SIZE_MAXIMUM_RESOLUTION>
pub fn CameraCharacteristics::get_sensor_info_pre_correction_active_array_size_maximum_resolution() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  match
    f_camera_characteristics__sensor_info_pre_correction_active_array_size_maximum_resolution.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
pub fn CameraCharacteristics::sensor_info_pre_correction_active_array_size_maximum_resolution_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let f_camera_characteristics__sensor_info_sensitivity_range : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"SENSOR_INFO_SENSITIVITY_RANGE",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<Landroid/util/Range<Ljava/lang/Integer;>;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#SENSOR_INFO_SENSITIVITY_RANGE>
pub fn CameraCharacteristics::get_sensor_info_sensitivity_range() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] {
  match
    f_camera_characteristics__sensor_info_sensitivity_range.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
let f_camera_characteristics__sensor_info_timestamp_source : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"SENSOR_INFO_TIMESTAMP_SOURCE",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#SENSOR_INFO_TIMESTAMP_SOURCE>
pub fn CameraCharacteristics::get_sensor_info_timestamp_source() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] {
  match
    f_camera_characteristics__sensor_info_timestamp_source.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
let f_camera_characteristics__sensor_info_white_level : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"SENSOR_INFO_WHITE_LEVEL",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#SENSOR_INFO_WHITE_LEVEL>
pub fn CameraCharacteristics::get_sensor_info_white_level() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] {
  match f_camera_characteristics__sensor_info_white_level.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
let f_camera_characteristics__sensor_max_analog_sensitivity : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"SENSOR_MAX_ANALOG_SENSITIVITY",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#SENSOR_MAX_ANALOG_SENSITIVITY>
pub fn CameraCharacteristics::get_sensor_max_analog_sensitivity() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] {
  match
    f_camera_characteristics__sensor_max_analog_sensitivity.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
let f_camera_characteristics__sensor_optical_black_regions : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"SENSOR_OPTICAL_BLACK_REGIONS",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<[Landroid/graphics/Rect;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#SENSOR_OPTICAL_BLACK_REGIONS>
pub fn CameraCharacteristics::get_sensor_optical_black_regions() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] {
  match
    f_camera_characteristics__sensor_optical_black_regions.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
let f_camera_characteristics__sensor_orientation : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"SENSOR_ORIENTATION", b"Landroid/hardware/camera2/CameraCharacteristics$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#SENSOR_ORIENTATION>
pub fn CameraCharacteristics::get_sensor_orientation() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] {
  match f_camera_characteristics__sensor_orientation.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
let f_camera_characteristics__sensor_readout_timestamp : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"SENSOR_READOUT_TIMESTAMP",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<Ljava/lang/Integer;>;
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#SENSOR_READOUT_TIMESTAMP>
pub fn CameraCharacteristics::get_sensor_readout_timestamp() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_camera_characteristics__sensor_readout_timestamp.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
pub fn CameraCharacteristics::sensor_readout_timestamp_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_camera_characteristics__sensor_reference_illuminant1 : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"SENSOR_REFERENCE_ILLUMINANT1",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#SENSOR_REFERENCE_ILLUMINANT1>
pub fn CameraCharacteristics::get_sensor_reference_illuminant1() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] {
  match
    f_camera_characteristics__sensor_reference_illuminant1.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
let f_camera_characteristics__sensor_reference_illuminant2 : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"SENSOR_REFERENCE_ILLUMINANT2",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<Ljava/lang/Byte;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#SENSOR_REFERENCE_ILLUMINANT2>
pub fn CameraCharacteristics::get_sensor_reference_illuminant2() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] {
  match
    f_camera_characteristics__sensor_reference_illuminant2.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
let f_camera_characteristics__shading_available_modes : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"SHADING_AVAILABLE_MODES",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<[I>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#SHADING_AVAILABLE_MODES>
pub fn CameraCharacteristics::get_shading_available_modes() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] {
  match f_camera_characteristics__shading_available_modes.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
let f_camera_characteristics__statistics_info_available_face_detect_modes : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"STATISTICS_INFO_AVAILABLE_FACE_DETECT_MODES",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<[I>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#STATISTICS_INFO_AVAILABLE_FACE_DETECT_MODES>
pub fn CameraCharacteristics::get_statistics_info_available_face_detect_modes() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] {
  match
    f_camera_characteristics__statistics_info_available_face_detect_modes.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
let f_camera_characteristics__statistics_info_available_hot_pixel_map_modes : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"STATISTICS_INFO_AVAILABLE_HOT_PIXEL_MAP_MODES",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<[Z>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#STATISTICS_INFO_AVAILABLE_HOT_PIXEL_MAP_MODES>
pub fn CameraCharacteristics::get_statistics_info_available_hot_pixel_map_modes() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] {
  match
    f_camera_characteristics__statistics_info_available_hot_pixel_map_modes.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
let f_camera_characteristics__statistics_info_available_lens_shading_map_modes : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"STATISTICS_INFO_AVAILABLE_LENS_SHADING_MAP_MODES",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<[I>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#STATISTICS_INFO_AVAILABLE_LENS_SHADING_MAP_MODES>
pub fn CameraCharacteristics::get_statistics_info_available_lens_shading_map_modes() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] {
  match
    f_camera_characteristics__statistics_info_available_lens_shading_map_modes.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
let f_camera_characteristics__statistics_info_available_ois_data_modes : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"STATISTICS_INFO_AVAILABLE_OIS_DATA_MODES",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<[I>;
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#STATISTICS_INFO_AVAILABLE_OIS_DATA_MODES>
pub fn CameraCharacteristics::get_statistics_info_available_ois_data_modes() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  match
    f_camera_characteristics__statistics_info_available_ois_data_modes.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
pub fn CameraCharacteristics::statistics_info_available_ois_data_modes_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let f_camera_characteristics__statistics_info_max_face_count : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"STATISTICS_INFO_MAX_FACE_COUNT",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#STATISTICS_INFO_MAX_FACE_COUNT>
pub fn CameraCharacteristics::get_statistics_info_max_face_count() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] {
  match
    f_camera_characteristics__statistics_info_max_face_count.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
let f_camera_characteristics__sync_max_latency : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"SYNC_MAX_LATENCY", b"Landroid/hardware/camera2/CameraCharacteristics$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#SYNC_MAX_LATENCY>
pub fn CameraCharacteristics::get_sync_max_latency() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] {
  match f_camera_characteristics__sync_max_latency.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
let f_camera_characteristics__tonemap_available_tone_map_modes : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"TONEMAP_AVAILABLE_TONE_MAP_MODES",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<[I>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#TONEMAP_AVAILABLE_TONE_MAP_MODES>
pub fn CameraCharacteristics::get_tonemap_available_tone_map_modes() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] {
  match
    f_camera_characteristics__tonemap_available_tone_map_modes.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
let f_camera_characteristics__tonemap_max_curve_points : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"TONEMAP_MAX_CURVE_POINTS",
  b"Landroid/hardware/camera2/CameraCharacteristics$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CameraCharacteristics$Key<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#TONEMAP_MAX_CURVE_POINTS>
pub fn CameraCharacteristics::get_tonemap_max_curve_points() -> CameraCharacteristics_Key[
  @JniRuntime.JObject,
] {
  match f_camera_characteristics__tonemap_max_curve_points.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
  }
}

///|
let m_camera_characteristics__available_capture_request_keys : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"getAvailableCaptureRequestKeys",
  b"()Ljava/util/List;", false,
)

///|
/// signature: ()Ljava/util/List<Landroid/hardware/camera2/CaptureRequest$Key<*>;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#getAvailableCaptureRequestKeys()>
pub fn CameraCharacteristics::available_capture_request_keys(
  self : CameraCharacteristics,
) -> @JavaUtil.List[CaptureRequest_Key[@JniRuntime.JObject]] {
  let value = m_camera_characteristics__available_capture_request_keys.invoke_obj_0(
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
let m_camera_characteristics__available_capture_result_keys : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"getAvailableCaptureResultKeys",
  b"()Ljava/util/List;", false,
)

///|
/// signature: ()Ljava/util/List<Landroid/hardware/camera2/CaptureResult$Key<*>;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#getAvailableCaptureResultKeys()>
pub fn CameraCharacteristics::available_capture_result_keys(
  self : CameraCharacteristics,
) -> @JavaUtil.List[CaptureResult_Key[@JniRuntime.JObject]] {
  let value = m_camera_characteristics__available_capture_result_keys.invoke_obj_0(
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
let m_camera_characteristics__available_physical_camera_request_keys : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"getAvailablePhysicalCameraRequestKeys",
  b"()Ljava/util/List;", false,
)

///|
/// signature: ()Ljava/util/List<Landroid/hardware/camera2/CaptureRequest$Key<*>;>;
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#getAvailablePhysicalCameraRequestKeys()>
pub fn CameraCharacteristics::available_physical_camera_request_keys(
  self : CameraCharacteristics,
) -> @JavaUtil.List[CaptureRequest_Key[@JniRuntime.JObject]]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_camera_characteristics__available_physical_camera_request_keys.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
pub fn CameraCharacteristics::available_physical_camera_request_keys_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_camera_characteristics__available_session_characteristics_keys : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"getAvailableSessionCharacteristicsKeys",
  b"()Ljava/util/List;", false,
)

///|
/// signature: ()Ljava/util/List<Landroid/hardware/camera2/CameraCharacteristics$Key<*>;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#getAvailableSessionCharacteristicsKeys()>
pub fn CameraCharacteristics::available_session_characteristics_keys(
  self : CameraCharacteristics,
) -> @JavaUtil.List[CameraCharacteristics_Key[@JniRuntime.JObject]] raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_camera_characteristics__available_session_characteristics_keys.invoke_obj_0(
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
pub fn CameraCharacteristics::available_session_characteristics_keys_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_camera_characteristics__available_session_keys : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"getAvailableSessionKeys",
  b"()Ljava/util/List;", false,
)

///|
/// signature: ()Ljava/util/List<Landroid/hardware/camera2/CaptureRequest$Key<*>;>;
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#getAvailableSessionKeys()>
pub fn CameraCharacteristics::available_session_keys(
  self : CameraCharacteristics,
) -> @JavaUtil.List[CaptureRequest_Key[@JniRuntime.JObject]]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_camera_characteristics__available_session_keys.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
pub fn CameraCharacteristics::available_session_keys_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_camera_characteristics__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"get", b"(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;",
  false,
)

///|
/// signature: <T:Ljava/lang/Object;>(Landroid/hardware/camera2/CameraCharacteristics$Key<TT;>;)TT;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#get(android.hardware.camera2.CameraCharacteristics.Key)>
pub fn[T : @JniRuntime.JavaObject] CameraCharacteristics::get(
  self : CameraCharacteristics,
  key : CameraCharacteristics_Key[T],
) -> T? {
  let value = m_camera_characteristics__get.invoke_obj_obj(
    self.0,
    key.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(T::from_jobject(obj))
  }
}

///|
let m_camera_characteristics__get_recommended_stream_configuration_map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"getRecommendedStreamConfigurationMap",
  b"(I)Landroid/hardware/camera2/params/RecommendedStreamConfigurationMap;", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#getRecommendedStreamConfigurationMap(int)>
pub fn CameraCharacteristics::get_recommended_stream_configuration_map(
  self : CameraCharacteristics,
  usecase : Int32,
) -> @AndroidHardwareCamera2Params.RecommendedStreamConfigurationMap? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_camera_characteristics__get_recommended_stream_configuration_map.invoke_obj_i32(
    self.0,
    usecase,
  )
  match value {
    None => None
    Some(obj) =>
      Some(
        @AndroidHardwareCamera2Params.RecommendedStreamConfigurationMap::from_jobject(
          obj,
        ),
      )
  }
}

///|
pub fn CameraCharacteristics::get_recommended_stream_configuration_map_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_camera_characteristics__keys : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"getKeys", b"()Ljava/util/List;",
  false,
)

///|
/// signature: ()Ljava/util/List<Landroid/hardware/camera2/CameraCharacteristics$Key<*>;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#getKeys()>
pub fn CameraCharacteristics::keys(
  self : CameraCharacteristics,
) -> @JavaUtil.List[CameraCharacteristics_Key[@JniRuntime.JObject]] {
  let value = m_camera_characteristics__keys.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_camera_characteristics__keys_needing_permission : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"getKeysNeedingPermission",
  b"()Ljava/util/List;", false,
)

///|
/// signature: ()Ljava/util/List<Landroid/hardware/camera2/CameraCharacteristics$Key<*>;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#getKeysNeedingPermission()>
pub fn CameraCharacteristics::keys_needing_permission(
  self : CameraCharacteristics,
) -> @JavaUtil.List[CameraCharacteristics_Key[@JniRuntime.JObject]] raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_camera_characteristics__keys_needing_permission.invoke_obj_0(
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
pub fn CameraCharacteristics::keys_needing_permission_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_camera_characteristics__physical_camera_ids : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraCharacteristics", b"getPhysicalCameraIds", b"()Ljava/util/Set;",
  false,
)

///|
/// signature: ()Ljava/util/Set<Ljava/lang/String;>;
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics#getPhysicalCameraIds()>
pub fn CameraCharacteristics::physical_camera_ids(
  self : CameraCharacteristics,
) -> @JavaUtil.Set[@JavaLang.JString] raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_camera_characteristics__physical_camera_ids.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Set::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Set::from_jobject(obj)
  }
}

///|
pub fn CameraCharacteristics::physical_camera_ids_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
pub fn[T : @JniRuntime.JavaObject] CameraCharacteristics::cast(
  obj : T,
) -> CameraCharacteristics? {
  @JniRuntime.cast(obj.as_jobject())
}
