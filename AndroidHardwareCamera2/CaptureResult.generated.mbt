///|
/// signature: Landroid/hardware/camera2/CameraMetadata<Landroid/hardware/camera2/CaptureResult$Key<*>;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult>
/// java: android.hardware.camera2.CaptureResult
pub struct CaptureResult(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CaptureResult with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CaptureResult with fn from_jobject(obj) {
  CaptureResult(obj)
}

///|
pub impl @JniRuntime.JavaObject for CaptureResult with fn static_class_name() {
  Some(b"android/hardware/camera2/CaptureResult")
}

///|
pub impl Eq for CaptureResult with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CaptureResult with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CaptureResult with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CaptureResult with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CaptureResult with Eq::{equal, not_equal}

///|
pub extend CaptureResult with Hash::{hash_combine, hash}

///|
pub extend CaptureResult with Show::{output, to_string}

///|
pub impl @debug.Debug for CaptureResult with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CaptureResult",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CaptureResult with @debug.Debug::{to_repr}

///|
pub(open) trait IsCaptureResult {
  fn as_capture_result(Self) -> CaptureResult
}

///|
pub impl IsCaptureResult for CaptureResult with fn as_capture_result(self) {
  self
}

///|
pub extend CaptureResult with IsCaptureResult::{as_capture_result}

///|
pub impl IsCameraMetadata for CaptureResult with fn as_camera_metadata(self) {
  CameraMetadata::from_jobject(self.0)
}

///|
pub extend CaptureResult with IsCameraMetadata::{as_camera_metadata}

///|
pub impl @JavaLang.IsObject for CaptureResult with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CaptureResult with @JavaLang.IsObject::{as_object}

///|
let f_capture_result__black_level_lock : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"BLACK_LEVEL_LOCK", b"Landroid/hardware/camera2/CaptureResult$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<Ljava/lang/Boolean;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#BLACK_LEVEL_LOCK>
pub fn CaptureResult::get_black_level_lock() -> CaptureResult_Key[
  @JniRuntime.JObject,
] {
  match f_capture_result__black_level_lock.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
let f_capture_result__color_correction_aberration_mode : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"COLOR_CORRECTION_ABERRATION_MODE",
  b"Landroid/hardware/camera2/CaptureResult$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#COLOR_CORRECTION_ABERRATION_MODE>
pub fn CaptureResult::get_color_correction_aberration_mode() -> CaptureResult_Key[
  @JniRuntime.JObject,
] {
  match f_capture_result__color_correction_aberration_mode.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
let f_capture_result__color_correction_gains : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"COLOR_CORRECTION_GAINS", b"Landroid/hardware/camera2/CaptureResult$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<Landroid/hardware/camera2/params/RggbChannelVector;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#COLOR_CORRECTION_GAINS>
pub fn CaptureResult::get_color_correction_gains() -> CaptureResult_Key[
  @JniRuntime.JObject,
] {
  match f_capture_result__color_correction_gains.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
let f_capture_result__color_correction_mode : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"COLOR_CORRECTION_MODE", b"Landroid/hardware/camera2/CaptureResult$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#COLOR_CORRECTION_MODE>
pub fn CaptureResult::get_color_correction_mode() -> CaptureResult_Key[
  @JniRuntime.JObject,
] {
  match f_capture_result__color_correction_mode.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
let f_capture_result__color_correction_transform : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"COLOR_CORRECTION_TRANSFORM", b"Landroid/hardware/camera2/CaptureResult$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<Landroid/hardware/camera2/params/ColorSpaceTransform;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#COLOR_CORRECTION_TRANSFORM>
pub fn CaptureResult::get_color_correction_transform() -> CaptureResult_Key[
  @JniRuntime.JObject,
] {
  match f_capture_result__color_correction_transform.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
let f_capture_result__control_ae_antibanding_mode : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"CONTROL_AE_ANTIBANDING_MODE", b"Landroid/hardware/camera2/CaptureResult$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#CONTROL_AE_ANTIBANDING_MODE>
pub fn CaptureResult::get_control_ae_antibanding_mode() -> CaptureResult_Key[
  @JniRuntime.JObject,
] {
  match f_capture_result__control_ae_antibanding_mode.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
let f_capture_result__control_ae_exposure_compensation : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"CONTROL_AE_EXPOSURE_COMPENSATION",
  b"Landroid/hardware/camera2/CaptureResult$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#CONTROL_AE_EXPOSURE_COMPENSATION>
pub fn CaptureResult::get_control_ae_exposure_compensation() -> CaptureResult_Key[
  @JniRuntime.JObject,
] {
  match f_capture_result__control_ae_exposure_compensation.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
let f_capture_result__control_ae_lock : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"CONTROL_AE_LOCK", b"Landroid/hardware/camera2/CaptureResult$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<Ljava/lang/Boolean;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#CONTROL_AE_LOCK>
pub fn CaptureResult::get_control_ae_lock() -> CaptureResult_Key[
  @JniRuntime.JObject,
] {
  match f_capture_result__control_ae_lock.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
let f_capture_result__control_ae_mode : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"CONTROL_AE_MODE", b"Landroid/hardware/camera2/CaptureResult$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#CONTROL_AE_MODE>
pub fn CaptureResult::get_control_ae_mode() -> CaptureResult_Key[
  @JniRuntime.JObject,
] {
  match f_capture_result__control_ae_mode.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
let f_capture_result__control_ae_precapture_trigger : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"CONTROL_AE_PRECAPTURE_TRIGGER", b"Landroid/hardware/camera2/CaptureResult$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#CONTROL_AE_PRECAPTURE_TRIGGER>
pub fn CaptureResult::get_control_ae_precapture_trigger() -> CaptureResult_Key[
  @JniRuntime.JObject,
] {
  match f_capture_result__control_ae_precapture_trigger.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
let f_capture_result__control_ae_regions : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"CONTROL_AE_REGIONS", b"Landroid/hardware/camera2/CaptureResult$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<[Landroid/hardware/camera2/params/MeteringRectangle;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#CONTROL_AE_REGIONS>
pub fn CaptureResult::get_control_ae_regions() -> CaptureResult_Key[
  @JniRuntime.JObject,
] {
  match f_capture_result__control_ae_regions.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
let f_capture_result__control_ae_state : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"CONTROL_AE_STATE", b"Landroid/hardware/camera2/CaptureResult$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#CONTROL_AE_STATE>
pub fn CaptureResult::get_control_ae_state() -> CaptureResult_Key[
  @JniRuntime.JObject,
] {
  match f_capture_result__control_ae_state.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
let f_capture_result__control_ae_target_fps_range : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"CONTROL_AE_TARGET_FPS_RANGE", b"Landroid/hardware/camera2/CaptureResult$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<Landroid/util/Range<Ljava/lang/Integer;>;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#CONTROL_AE_TARGET_FPS_RANGE>
pub fn CaptureResult::get_control_ae_target_fps_range() -> CaptureResult_Key[
  @JniRuntime.JObject,
] {
  match f_capture_result__control_ae_target_fps_range.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
let f_capture_result__control_af_mode : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"CONTROL_AF_MODE", b"Landroid/hardware/camera2/CaptureResult$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#CONTROL_AF_MODE>
pub fn CaptureResult::get_control_af_mode() -> CaptureResult_Key[
  @JniRuntime.JObject,
] {
  match f_capture_result__control_af_mode.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
let f_capture_result__control_af_regions : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"CONTROL_AF_REGIONS", b"Landroid/hardware/camera2/CaptureResult$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<[Landroid/hardware/camera2/params/MeteringRectangle;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#CONTROL_AF_REGIONS>
pub fn CaptureResult::get_control_af_regions() -> CaptureResult_Key[
  @JniRuntime.JObject,
] {
  match f_capture_result__control_af_regions.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
let f_capture_result__control_af_scene_change : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"CONTROL_AF_SCENE_CHANGE", b"Landroid/hardware/camera2/CaptureResult$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<Ljava/lang/Integer;>;
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#CONTROL_AF_SCENE_CHANGE>
pub fn CaptureResult::get_control_af_scene_change() -> CaptureResult_Key[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  match f_capture_result__control_af_scene_change.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
pub fn CaptureResult::control_af_scene_change_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let f_capture_result__control_af_state : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"CONTROL_AF_STATE", b"Landroid/hardware/camera2/CaptureResult$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#CONTROL_AF_STATE>
pub fn CaptureResult::get_control_af_state() -> CaptureResult_Key[
  @JniRuntime.JObject,
] {
  match f_capture_result__control_af_state.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
let f_capture_result__control_af_trigger : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"CONTROL_AF_TRIGGER", b"Landroid/hardware/camera2/CaptureResult$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#CONTROL_AF_TRIGGER>
pub fn CaptureResult::get_control_af_trigger() -> CaptureResult_Key[
  @JniRuntime.JObject,
] {
  match f_capture_result__control_af_trigger.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
let f_capture_result__control_autoframing : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"CONTROL_AUTOFRAMING", b"Landroid/hardware/camera2/CaptureResult$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<Ljava/lang/Integer;>;
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#CONTROL_AUTOFRAMING>
pub fn CaptureResult::get_control_autoframing() -> CaptureResult_Key[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_capture_result__control_autoframing.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
pub fn CaptureResult::control_autoframing_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_capture_result__control_autoframing_state : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"CONTROL_AUTOFRAMING_STATE", b"Landroid/hardware/camera2/CaptureResult$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<Ljava/lang/Integer;>;
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#CONTROL_AUTOFRAMING_STATE>
pub fn CaptureResult::get_control_autoframing_state() -> CaptureResult_Key[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_capture_result__control_autoframing_state.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
pub fn CaptureResult::control_autoframing_state_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_capture_result__control_awb_lock : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"CONTROL_AWB_LOCK", b"Landroid/hardware/camera2/CaptureResult$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<Ljava/lang/Boolean;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#CONTROL_AWB_LOCK>
pub fn CaptureResult::get_control_awb_lock() -> CaptureResult_Key[
  @JniRuntime.JObject,
] {
  match f_capture_result__control_awb_lock.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
let f_capture_result__control_awb_mode : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"CONTROL_AWB_MODE", b"Landroid/hardware/camera2/CaptureResult$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#CONTROL_AWB_MODE>
pub fn CaptureResult::get_control_awb_mode() -> CaptureResult_Key[
  @JniRuntime.JObject,
] {
  match f_capture_result__control_awb_mode.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
let f_capture_result__control_awb_regions : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"CONTROL_AWB_REGIONS", b"Landroid/hardware/camera2/CaptureResult$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<[Landroid/hardware/camera2/params/MeteringRectangle;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#CONTROL_AWB_REGIONS>
pub fn CaptureResult::get_control_awb_regions() -> CaptureResult_Key[
  @JniRuntime.JObject,
] {
  match f_capture_result__control_awb_regions.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
let f_capture_result__control_awb_state : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"CONTROL_AWB_STATE", b"Landroid/hardware/camera2/CaptureResult$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#CONTROL_AWB_STATE>
pub fn CaptureResult::get_control_awb_state() -> CaptureResult_Key[
  @JniRuntime.JObject,
] {
  match f_capture_result__control_awb_state.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
let f_capture_result__control_capture_intent : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"CONTROL_CAPTURE_INTENT", b"Landroid/hardware/camera2/CaptureResult$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#CONTROL_CAPTURE_INTENT>
pub fn CaptureResult::get_control_capture_intent() -> CaptureResult_Key[
  @JniRuntime.JObject,
] {
  match f_capture_result__control_capture_intent.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
let f_capture_result__control_effect_mode : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"CONTROL_EFFECT_MODE", b"Landroid/hardware/camera2/CaptureResult$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#CONTROL_EFFECT_MODE>
pub fn CaptureResult::get_control_effect_mode() -> CaptureResult_Key[
  @JniRuntime.JObject,
] {
  match f_capture_result__control_effect_mode.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
let f_capture_result__control_enable_zsl : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"CONTROL_ENABLE_ZSL", b"Landroid/hardware/camera2/CaptureResult$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<Ljava/lang/Boolean;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#CONTROL_ENABLE_ZSL>
pub fn CaptureResult::get_control_enable_zsl() -> CaptureResult_Key[
  @JniRuntime.JObject,
] {
  match f_capture_result__control_enable_zsl.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
let f_capture_result__control_extended_scene_mode : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"CONTROL_EXTENDED_SCENE_MODE", b"Landroid/hardware/camera2/CaptureResult$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<Ljava/lang/Integer;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#CONTROL_EXTENDED_SCENE_MODE>
pub fn CaptureResult::get_control_extended_scene_mode() -> CaptureResult_Key[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  match f_capture_result__control_extended_scene_mode.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
pub fn CaptureResult::control_extended_scene_mode_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let f_capture_result__control_low_light_boost_state : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"CONTROL_LOW_LIGHT_BOOST_STATE", b"Landroid/hardware/camera2/CaptureResult$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<Ljava/lang/Integer;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#CONTROL_LOW_LIGHT_BOOST_STATE>
pub fn CaptureResult::get_control_low_light_boost_state() -> CaptureResult_Key[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  match f_capture_result__control_low_light_boost_state.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
pub fn CaptureResult::control_low_light_boost_state_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let f_capture_result__control_mode : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"CONTROL_MODE", b"Landroid/hardware/camera2/CaptureResult$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#CONTROL_MODE>
pub fn CaptureResult::get_control_mode() -> CaptureResult_Key[
  @JniRuntime.JObject,
] {
  match f_capture_result__control_mode.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
let f_capture_result__control_post_raw_sensitivity_boost : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"CONTROL_POST_RAW_SENSITIVITY_BOOST",
  b"Landroid/hardware/camera2/CaptureResult$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#CONTROL_POST_RAW_SENSITIVITY_BOOST>
pub fn CaptureResult::get_control_post_raw_sensitivity_boost() -> CaptureResult_Key[
  @JniRuntime.JObject,
] {
  match f_capture_result__control_post_raw_sensitivity_boost.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
let f_capture_result__control_scene_mode : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"CONTROL_SCENE_MODE", b"Landroid/hardware/camera2/CaptureResult$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#CONTROL_SCENE_MODE>
pub fn CaptureResult::get_control_scene_mode() -> CaptureResult_Key[
  @JniRuntime.JObject,
] {
  match f_capture_result__control_scene_mode.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
let f_capture_result__control_settings_override : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"CONTROL_SETTINGS_OVERRIDE", b"Landroid/hardware/camera2/CaptureResult$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<Ljava/lang/Integer;>;
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#CONTROL_SETTINGS_OVERRIDE>
pub fn CaptureResult::get_control_settings_override() -> CaptureResult_Key[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_capture_result__control_settings_override.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
pub fn CaptureResult::control_settings_override_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_capture_result__control_video_stabilization_mode : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"CONTROL_VIDEO_STABILIZATION_MODE",
  b"Landroid/hardware/camera2/CaptureResult$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#CONTROL_VIDEO_STABILIZATION_MODE>
pub fn CaptureResult::get_control_video_stabilization_mode() -> CaptureResult_Key[
  @JniRuntime.JObject,
] {
  match f_capture_result__control_video_stabilization_mode.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
let f_capture_result__control_zoom_ratio : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"CONTROL_ZOOM_RATIO", b"Landroid/hardware/camera2/CaptureResult$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<Ljava/lang/Float;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#CONTROL_ZOOM_RATIO>
pub fn CaptureResult::get_control_zoom_ratio() -> CaptureResult_Key[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  match f_capture_result__control_zoom_ratio.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
pub fn CaptureResult::control_zoom_ratio_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let f_capture_result__distortion_correction_mode : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"DISTORTION_CORRECTION_MODE", b"Landroid/hardware/camera2/CaptureResult$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<Ljava/lang/Integer;>;
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#DISTORTION_CORRECTION_MODE>
pub fn CaptureResult::get_distortion_correction_mode() -> CaptureResult_Key[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  match f_capture_result__distortion_correction_mode.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
pub fn CaptureResult::distortion_correction_mode_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let f_capture_result__edge_mode : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"EDGE_MODE", b"Landroid/hardware/camera2/CaptureResult$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#EDGE_MODE>
pub fn CaptureResult::get_edge_mode() -> CaptureResult_Key[@JniRuntime.JObject] {
  match f_capture_result__edge_mode.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
let f_capture_result__extension_current_type : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"EXTENSION_CURRENT_TYPE", b"Landroid/hardware/camera2/CaptureResult$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<Ljava/lang/Integer;>;
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#EXTENSION_CURRENT_TYPE>
pub fn CaptureResult::get_extension_current_type() -> CaptureResult_Key[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_capture_result__extension_current_type.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
pub fn CaptureResult::extension_current_type_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_capture_result__extension_strength : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"EXTENSION_STRENGTH", b"Landroid/hardware/camera2/CaptureResult$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<Ljava/lang/Integer;>;
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#EXTENSION_STRENGTH>
pub fn CaptureResult::get_extension_strength() -> CaptureResult_Key[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_capture_result__extension_strength.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
pub fn CaptureResult::extension_strength_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_capture_result__flash_mode : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"FLASH_MODE", b"Landroid/hardware/camera2/CaptureResult$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#FLASH_MODE>
pub fn CaptureResult::get_flash_mode() -> CaptureResult_Key[@JniRuntime.JObject] {
  match f_capture_result__flash_mode.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
let f_capture_result__flash_state : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"FLASH_STATE", b"Landroid/hardware/camera2/CaptureResult$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#FLASH_STATE>
pub fn CaptureResult::get_flash_state() -> CaptureResult_Key[
  @JniRuntime.JObject,
] {
  match f_capture_result__flash_state.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
let f_capture_result__flash_strength_level : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"FLASH_STRENGTH_LEVEL", b"Landroid/hardware/camera2/CaptureResult$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<Ljava/lang/Integer;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#FLASH_STRENGTH_LEVEL>
pub fn CaptureResult::get_flash_strength_level() -> CaptureResult_Key[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  match f_capture_result__flash_strength_level.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
pub fn CaptureResult::flash_strength_level_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let f_capture_result__hot_pixel_mode : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"HOT_PIXEL_MODE", b"Landroid/hardware/camera2/CaptureResult$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#HOT_PIXEL_MODE>
pub fn CaptureResult::get_hot_pixel_mode() -> CaptureResult_Key[
  @JniRuntime.JObject,
] {
  match f_capture_result__hot_pixel_mode.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
let f_capture_result__jpeg_gps_location : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"JPEG_GPS_LOCATION", b"Landroid/hardware/camera2/CaptureResult$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<Landroid/location/Location;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#JPEG_GPS_LOCATION>
pub fn CaptureResult::get_jpeg_gps_location() -> CaptureResult_Key[
  @JniRuntime.JObject,
] {
  match f_capture_result__jpeg_gps_location.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
let f_capture_result__jpeg_orientation : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"JPEG_ORIENTATION", b"Landroid/hardware/camera2/CaptureResult$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#JPEG_ORIENTATION>
pub fn CaptureResult::get_jpeg_orientation() -> CaptureResult_Key[
  @JniRuntime.JObject,
] {
  match f_capture_result__jpeg_orientation.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
let f_capture_result__jpeg_quality : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"JPEG_QUALITY", b"Landroid/hardware/camera2/CaptureResult$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<Ljava/lang/Byte;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#JPEG_QUALITY>
pub fn CaptureResult::get_jpeg_quality() -> CaptureResult_Key[
  @JniRuntime.JObject,
] {
  match f_capture_result__jpeg_quality.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
let f_capture_result__jpeg_thumbnail_quality : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"JPEG_THUMBNAIL_QUALITY", b"Landroid/hardware/camera2/CaptureResult$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<Ljava/lang/Byte;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#JPEG_THUMBNAIL_QUALITY>
pub fn CaptureResult::get_jpeg_thumbnail_quality() -> CaptureResult_Key[
  @JniRuntime.JObject,
] {
  match f_capture_result__jpeg_thumbnail_quality.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
let f_capture_result__jpeg_thumbnail_size : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"JPEG_THUMBNAIL_SIZE", b"Landroid/hardware/camera2/CaptureResult$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<Landroid/util/Size;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#JPEG_THUMBNAIL_SIZE>
pub fn CaptureResult::get_jpeg_thumbnail_size() -> CaptureResult_Key[
  @JniRuntime.JObject,
] {
  match f_capture_result__jpeg_thumbnail_size.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
let f_capture_result__lens_aperture : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"LENS_APERTURE", b"Landroid/hardware/camera2/CaptureResult$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<Ljava/lang/Float;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#LENS_APERTURE>
pub fn CaptureResult::get_lens_aperture() -> CaptureResult_Key[
  @JniRuntime.JObject,
] {
  match f_capture_result__lens_aperture.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
let f_capture_result__lens_distortion : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"LENS_DISTORTION", b"Landroid/hardware/camera2/CaptureResult$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<[F>;
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#LENS_DISTORTION>
pub fn CaptureResult::get_lens_distortion() -> CaptureResult_Key[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  match f_capture_result__lens_distortion.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
pub fn CaptureResult::lens_distortion_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let f_capture_result__lens_filter_density : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"LENS_FILTER_DENSITY", b"Landroid/hardware/camera2/CaptureResult$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<Ljava/lang/Float;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#LENS_FILTER_DENSITY>
pub fn CaptureResult::get_lens_filter_density() -> CaptureResult_Key[
  @JniRuntime.JObject,
] {
  match f_capture_result__lens_filter_density.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
let f_capture_result__lens_focal_length : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"LENS_FOCAL_LENGTH", b"Landroid/hardware/camera2/CaptureResult$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<Ljava/lang/Float;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#LENS_FOCAL_LENGTH>
pub fn CaptureResult::get_lens_focal_length() -> CaptureResult_Key[
  @JniRuntime.JObject,
] {
  match f_capture_result__lens_focal_length.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
let f_capture_result__lens_focus_distance : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"LENS_FOCUS_DISTANCE", b"Landroid/hardware/camera2/CaptureResult$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<Ljava/lang/Float;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#LENS_FOCUS_DISTANCE>
pub fn CaptureResult::get_lens_focus_distance() -> CaptureResult_Key[
  @JniRuntime.JObject,
] {
  match f_capture_result__lens_focus_distance.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
let f_capture_result__lens_focus_range : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"LENS_FOCUS_RANGE", b"Landroid/hardware/camera2/CaptureResult$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<Landroid/util/Pair<Ljava/lang/Float;Ljava/lang/Float;>;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#LENS_FOCUS_RANGE>
pub fn CaptureResult::get_lens_focus_range() -> CaptureResult_Key[
  @JniRuntime.JObject,
] {
  match f_capture_result__lens_focus_range.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
let f_capture_result__lens_intrinsic_calibration : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"LENS_INTRINSIC_CALIBRATION", b"Landroid/hardware/camera2/CaptureResult$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<[F>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#LENS_INTRINSIC_CALIBRATION>
pub fn CaptureResult::get_lens_intrinsic_calibration() -> CaptureResult_Key[
  @JniRuntime.JObject,
] {
  match f_capture_result__lens_intrinsic_calibration.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
let f_capture_result__lens_optical_stabilization_mode : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"LENS_OPTICAL_STABILIZATION_MODE",
  b"Landroid/hardware/camera2/CaptureResult$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#LENS_OPTICAL_STABILIZATION_MODE>
pub fn CaptureResult::get_lens_optical_stabilization_mode() -> CaptureResult_Key[
  @JniRuntime.JObject,
] {
  match f_capture_result__lens_optical_stabilization_mode.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
let f_capture_result__lens_pose_rotation : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"LENS_POSE_ROTATION", b"Landroid/hardware/camera2/CaptureResult$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<[F>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#LENS_POSE_ROTATION>
pub fn CaptureResult::get_lens_pose_rotation() -> CaptureResult_Key[
  @JniRuntime.JObject,
] {
  match f_capture_result__lens_pose_rotation.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
let f_capture_result__lens_pose_translation : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"LENS_POSE_TRANSLATION", b"Landroid/hardware/camera2/CaptureResult$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<[F>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#LENS_POSE_TRANSLATION>
pub fn CaptureResult::get_lens_pose_translation() -> CaptureResult_Key[
  @JniRuntime.JObject,
] {
  match f_capture_result__lens_pose_translation.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
let f_capture_result__lens_radial_distortion : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"LENS_RADIAL_DISTORTION", b"Landroid/hardware/camera2/CaptureResult$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<[F>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#LENS_RADIAL_DISTORTION>
pub fn CaptureResult::get_lens_radial_distortion() -> CaptureResult_Key[
  @JniRuntime.JObject,
] {
  match f_capture_result__lens_radial_distortion.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
let f_capture_result__lens_state : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"LENS_STATE", b"Landroid/hardware/camera2/CaptureResult$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#LENS_STATE>
pub fn CaptureResult::get_lens_state() -> CaptureResult_Key[@JniRuntime.JObject] {
  match f_capture_result__lens_state.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
let f_capture_result__logical_multi_camera_active_physical_id : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"LOGICAL_MULTI_CAMERA_ACTIVE_PHYSICAL_ID",
  b"Landroid/hardware/camera2/CaptureResult$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<Ljava/lang/String;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#LOGICAL_MULTI_CAMERA_ACTIVE_PHYSICAL_ID>
pub fn CaptureResult::get_logical_multi_camera_active_physical_id() -> CaptureResult_Key[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match
    f_capture_result__logical_multi_camera_active_physical_id.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
pub fn CaptureResult::logical_multi_camera_active_physical_id_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let f_capture_result__logical_multi_camera_active_physical_sensor_crop_region : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"LOGICAL_MULTI_CAMERA_ACTIVE_PHYSICAL_SENSOR_CROP_REGION",
  b"Landroid/hardware/camera2/CaptureResult$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<Landroid/graphics/Rect;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#LOGICAL_MULTI_CAMERA_ACTIVE_PHYSICAL_SENSOR_CROP_REGION>
pub fn CaptureResult::get_logical_multi_camera_active_physical_sensor_crop_region() -> CaptureResult_Key[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  match
    f_capture_result__logical_multi_camera_active_physical_sensor_crop_region.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
pub fn CaptureResult::logical_multi_camera_active_physical_sensor_crop_region_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let f_capture_result__noise_reduction_mode : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"NOISE_REDUCTION_MODE", b"Landroid/hardware/camera2/CaptureResult$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#NOISE_REDUCTION_MODE>
pub fn CaptureResult::get_noise_reduction_mode() -> CaptureResult_Key[
  @JniRuntime.JObject,
] {
  match f_capture_result__noise_reduction_mode.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
let f_capture_result__reprocess_effective_exposure_factor : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"REPROCESS_EFFECTIVE_EXPOSURE_FACTOR",
  b"Landroid/hardware/camera2/CaptureResult$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<Ljava/lang/Float;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#REPROCESS_EFFECTIVE_EXPOSURE_FACTOR>
pub fn CaptureResult::get_reprocess_effective_exposure_factor() -> CaptureResult_Key[
  @JniRuntime.JObject,
] {
  match f_capture_result__reprocess_effective_exposure_factor.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
let f_capture_result__request_pipeline_depth : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"REQUEST_PIPELINE_DEPTH", b"Landroid/hardware/camera2/CaptureResult$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<Ljava/lang/Byte;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#REQUEST_PIPELINE_DEPTH>
pub fn CaptureResult::get_request_pipeline_depth() -> CaptureResult_Key[
  @JniRuntime.JObject,
] {
  match f_capture_result__request_pipeline_depth.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
let f_capture_result__scaler_crop_region : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"SCALER_CROP_REGION", b"Landroid/hardware/camera2/CaptureResult$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<Landroid/graphics/Rect;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#SCALER_CROP_REGION>
pub fn CaptureResult::get_scaler_crop_region() -> CaptureResult_Key[
  @JniRuntime.JObject,
] {
  match f_capture_result__scaler_crop_region.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
let f_capture_result__scaler_raw_crop_region : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"SCALER_RAW_CROP_REGION", b"Landroid/hardware/camera2/CaptureResult$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<Landroid/graphics/Rect;>;
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#SCALER_RAW_CROP_REGION>
pub fn CaptureResult::get_scaler_raw_crop_region() -> CaptureResult_Key[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_capture_result__scaler_raw_crop_region.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
pub fn CaptureResult::scaler_raw_crop_region_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_capture_result__scaler_rotate_and_crop : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"SCALER_ROTATE_AND_CROP", b"Landroid/hardware/camera2/CaptureResult$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<Ljava/lang/Integer;>;
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#SCALER_ROTATE_AND_CROP>
pub fn CaptureResult::get_scaler_rotate_and_crop() -> CaptureResult_Key[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  match f_capture_result__scaler_rotate_and_crop.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
pub fn CaptureResult::scaler_rotate_and_crop_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let f_capture_result__sensor_dynamic_black_level : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"SENSOR_DYNAMIC_BLACK_LEVEL", b"Landroid/hardware/camera2/CaptureResult$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<[F>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#SENSOR_DYNAMIC_BLACK_LEVEL>
pub fn CaptureResult::get_sensor_dynamic_black_level() -> CaptureResult_Key[
  @JniRuntime.JObject,
] {
  match f_capture_result__sensor_dynamic_black_level.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
let f_capture_result__sensor_dynamic_white_level : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"SENSOR_DYNAMIC_WHITE_LEVEL", b"Landroid/hardware/camera2/CaptureResult$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#SENSOR_DYNAMIC_WHITE_LEVEL>
pub fn CaptureResult::get_sensor_dynamic_white_level() -> CaptureResult_Key[
  @JniRuntime.JObject,
] {
  match f_capture_result__sensor_dynamic_white_level.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
let f_capture_result__sensor_exposure_time : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"SENSOR_EXPOSURE_TIME", b"Landroid/hardware/camera2/CaptureResult$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<Ljava/lang/Long;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#SENSOR_EXPOSURE_TIME>
pub fn CaptureResult::get_sensor_exposure_time() -> CaptureResult_Key[
  @JniRuntime.JObject,
] {
  match f_capture_result__sensor_exposure_time.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
let f_capture_result__sensor_frame_duration : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"SENSOR_FRAME_DURATION", b"Landroid/hardware/camera2/CaptureResult$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<Ljava/lang/Long;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#SENSOR_FRAME_DURATION>
pub fn CaptureResult::get_sensor_frame_duration() -> CaptureResult_Key[
  @JniRuntime.JObject,
] {
  match f_capture_result__sensor_frame_duration.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
let f_capture_result__sensor_green_split : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"SENSOR_GREEN_SPLIT", b"Landroid/hardware/camera2/CaptureResult$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<Ljava/lang/Float;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#SENSOR_GREEN_SPLIT>
pub fn CaptureResult::get_sensor_green_split() -> CaptureResult_Key[
  @JniRuntime.JObject,
] {
  match f_capture_result__sensor_green_split.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
let f_capture_result__sensor_neutral_color_point : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"SENSOR_NEUTRAL_COLOR_POINT", b"Landroid/hardware/camera2/CaptureResult$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<[Landroid/util/Rational;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#SENSOR_NEUTRAL_COLOR_POINT>
pub fn CaptureResult::get_sensor_neutral_color_point() -> CaptureResult_Key[
  @JniRuntime.JObject,
] {
  match f_capture_result__sensor_neutral_color_point.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
let f_capture_result__sensor_noise_profile : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"SENSOR_NOISE_PROFILE", b"Landroid/hardware/camera2/CaptureResult$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<[Landroid/util/Pair<Ljava/lang/Double;Ljava/lang/Double;>;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#SENSOR_NOISE_PROFILE>
pub fn CaptureResult::get_sensor_noise_profile() -> CaptureResult_Key[
  @JniRuntime.JObject,
] {
  match f_capture_result__sensor_noise_profile.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
let f_capture_result__sensor_pixel_mode : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"SENSOR_PIXEL_MODE", b"Landroid/hardware/camera2/CaptureResult$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<Ljava/lang/Integer;>;
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#SENSOR_PIXEL_MODE>
pub fn CaptureResult::get_sensor_pixel_mode() -> CaptureResult_Key[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  match f_capture_result__sensor_pixel_mode.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
pub fn CaptureResult::sensor_pixel_mode_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let f_capture_result__sensor_raw_binning_factor_used : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"SENSOR_RAW_BINNING_FACTOR_USED", b"Landroid/hardware/camera2/CaptureResult$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<Ljava/lang/Boolean;>;
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#SENSOR_RAW_BINNING_FACTOR_USED>
pub fn CaptureResult::get_sensor_raw_binning_factor_used() -> CaptureResult_Key[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  match f_capture_result__sensor_raw_binning_factor_used.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
pub fn CaptureResult::sensor_raw_binning_factor_used_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let f_capture_result__sensor_rolling_shutter_skew : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"SENSOR_ROLLING_SHUTTER_SKEW", b"Landroid/hardware/camera2/CaptureResult$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<Ljava/lang/Long;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#SENSOR_ROLLING_SHUTTER_SKEW>
pub fn CaptureResult::get_sensor_rolling_shutter_skew() -> CaptureResult_Key[
  @JniRuntime.JObject,
] {
  match f_capture_result__sensor_rolling_shutter_skew.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
let f_capture_result__sensor_sensitivity : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"SENSOR_SENSITIVITY", b"Landroid/hardware/camera2/CaptureResult$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#SENSOR_SENSITIVITY>
pub fn CaptureResult::get_sensor_sensitivity() -> CaptureResult_Key[
  @JniRuntime.JObject,
] {
  match f_capture_result__sensor_sensitivity.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
let f_capture_result__sensor_test_pattern_data : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"SENSOR_TEST_PATTERN_DATA", b"Landroid/hardware/camera2/CaptureResult$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<[I>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#SENSOR_TEST_PATTERN_DATA>
pub fn CaptureResult::get_sensor_test_pattern_data() -> CaptureResult_Key[
  @JniRuntime.JObject,
] {
  match f_capture_result__sensor_test_pattern_data.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
let f_capture_result__sensor_test_pattern_mode : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"SENSOR_TEST_PATTERN_MODE", b"Landroid/hardware/camera2/CaptureResult$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#SENSOR_TEST_PATTERN_MODE>
pub fn CaptureResult::get_sensor_test_pattern_mode() -> CaptureResult_Key[
  @JniRuntime.JObject,
] {
  match f_capture_result__sensor_test_pattern_mode.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
let f_capture_result__sensor_timestamp : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"SENSOR_TIMESTAMP", b"Landroid/hardware/camera2/CaptureResult$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<Ljava/lang/Long;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#SENSOR_TIMESTAMP>
pub fn CaptureResult::get_sensor_timestamp() -> CaptureResult_Key[
  @JniRuntime.JObject,
] {
  match f_capture_result__sensor_timestamp.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
let f_capture_result__shading_mode : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"SHADING_MODE", b"Landroid/hardware/camera2/CaptureResult$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#SHADING_MODE>
pub fn CaptureResult::get_shading_mode() -> CaptureResult_Key[
  @JniRuntime.JObject,
] {
  match f_capture_result__shading_mode.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
let f_capture_result__statistics_faces : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"STATISTICS_FACES", b"Landroid/hardware/camera2/CaptureResult$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<[Landroid/hardware/camera2/params/Face;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#STATISTICS_FACES>
pub fn CaptureResult::get_statistics_faces() -> CaptureResult_Key[
  @JniRuntime.JObject,
] {
  match f_capture_result__statistics_faces.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
let f_capture_result__statistics_face_detect_mode : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"STATISTICS_FACE_DETECT_MODE", b"Landroid/hardware/camera2/CaptureResult$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#STATISTICS_FACE_DETECT_MODE>
pub fn CaptureResult::get_statistics_face_detect_mode() -> CaptureResult_Key[
  @JniRuntime.JObject,
] {
  match f_capture_result__statistics_face_detect_mode.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
let f_capture_result__statistics_hot_pixel_map : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"STATISTICS_HOT_PIXEL_MAP", b"Landroid/hardware/camera2/CaptureResult$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<[Landroid/graphics/Point;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#STATISTICS_HOT_PIXEL_MAP>
pub fn CaptureResult::get_statistics_hot_pixel_map() -> CaptureResult_Key[
  @JniRuntime.JObject,
] {
  match f_capture_result__statistics_hot_pixel_map.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
let f_capture_result__statistics_hot_pixel_map_mode : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"STATISTICS_HOT_PIXEL_MAP_MODE", b"Landroid/hardware/camera2/CaptureResult$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<Ljava/lang/Boolean;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#STATISTICS_HOT_PIXEL_MAP_MODE>
pub fn CaptureResult::get_statistics_hot_pixel_map_mode() -> CaptureResult_Key[
  @JniRuntime.JObject,
] {
  match f_capture_result__statistics_hot_pixel_map_mode.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
let f_capture_result__statistics_lens_intrinsics_samples : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"STATISTICS_LENS_INTRINSICS_SAMPLES",
  b"Landroid/hardware/camera2/CaptureResult$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<[Landroid/hardware/camera2/params/LensIntrinsicsSample;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#STATISTICS_LENS_INTRINSICS_SAMPLES>
pub fn CaptureResult::get_statistics_lens_intrinsics_samples() -> CaptureResult_Key[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  match f_capture_result__statistics_lens_intrinsics_samples.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
pub fn CaptureResult::statistics_lens_intrinsics_samples_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let f_capture_result__statistics_lens_shading_correction_map : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"STATISTICS_LENS_SHADING_CORRECTION_MAP",
  b"Landroid/hardware/camera2/CaptureResult$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<Landroid/hardware/camera2/params/LensShadingMap;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#STATISTICS_LENS_SHADING_CORRECTION_MAP>
pub fn CaptureResult::get_statistics_lens_shading_correction_map() -> CaptureResult_Key[
  @JniRuntime.JObject,
] {
  match
    f_capture_result__statistics_lens_shading_correction_map.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
let f_capture_result__statistics_lens_shading_map_mode : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"STATISTICS_LENS_SHADING_MAP_MODE",
  b"Landroid/hardware/camera2/CaptureResult$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#STATISTICS_LENS_SHADING_MAP_MODE>
pub fn CaptureResult::get_statistics_lens_shading_map_mode() -> CaptureResult_Key[
  @JniRuntime.JObject,
] {
  match f_capture_result__statistics_lens_shading_map_mode.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
let f_capture_result__statistics_ois_data_mode : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"STATISTICS_OIS_DATA_MODE", b"Landroid/hardware/camera2/CaptureResult$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<Ljava/lang/Integer;>;
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#STATISTICS_OIS_DATA_MODE>
pub fn CaptureResult::get_statistics_ois_data_mode() -> CaptureResult_Key[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  match f_capture_result__statistics_ois_data_mode.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
pub fn CaptureResult::statistics_ois_data_mode_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let f_capture_result__statistics_ois_samples : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"STATISTICS_OIS_SAMPLES", b"Landroid/hardware/camera2/CaptureResult$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<[Landroid/hardware/camera2/params/OisSample;>;
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#STATISTICS_OIS_SAMPLES>
pub fn CaptureResult::get_statistics_ois_samples() -> CaptureResult_Key[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  match f_capture_result__statistics_ois_samples.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
pub fn CaptureResult::statistics_ois_samples_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let f_capture_result__statistics_scene_flicker : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"STATISTICS_SCENE_FLICKER", b"Landroid/hardware/camera2/CaptureResult$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#STATISTICS_SCENE_FLICKER>
pub fn CaptureResult::get_statistics_scene_flicker() -> CaptureResult_Key[
  @JniRuntime.JObject,
] {
  match f_capture_result__statistics_scene_flicker.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
let f_capture_result__tonemap_curve : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"TONEMAP_CURVE", b"Landroid/hardware/camera2/CaptureResult$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<Landroid/hardware/camera2/params/TonemapCurve;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#TONEMAP_CURVE>
pub fn CaptureResult::get_tonemap_curve() -> CaptureResult_Key[
  @JniRuntime.JObject,
] {
  match f_capture_result__tonemap_curve.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
let f_capture_result__tonemap_gamma : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"TONEMAP_GAMMA", b"Landroid/hardware/camera2/CaptureResult$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<Ljava/lang/Float;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#TONEMAP_GAMMA>
pub fn CaptureResult::get_tonemap_gamma() -> CaptureResult_Key[
  @JniRuntime.JObject,
] {
  match f_capture_result__tonemap_gamma.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
let f_capture_result__tonemap_mode : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"TONEMAP_MODE", b"Landroid/hardware/camera2/CaptureResult$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#TONEMAP_MODE>
pub fn CaptureResult::get_tonemap_mode() -> CaptureResult_Key[
  @JniRuntime.JObject,
] {
  match f_capture_result__tonemap_mode.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
let f_capture_result__tonemap_preset_curve : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureResult", b"TONEMAP_PRESET_CURVE", b"Landroid/hardware/camera2/CaptureResult$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureResult$Key<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#TONEMAP_PRESET_CURVE>
pub fn CaptureResult::get_tonemap_preset_curve() -> CaptureResult_Key[
  @JniRuntime.JObject,
] {
  match f_capture_result__tonemap_preset_curve.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureResult_Key::from_jobject(obj)
  }
}

///|
let m_capture_result__camera_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CaptureResult", b"getCameraId", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#getCameraId()>
pub fn CaptureResult::camera_id(
  self : CaptureResult,
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_capture_result__camera_id.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn CaptureResult::camera_id_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_capture_result__frame_number : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CaptureResult", b"getFrameNumber", b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#getFrameNumber()>
pub fn CaptureResult::frame_number(self : CaptureResult) -> Int64 {
  let value = m_capture_result__frame_number.invoke_i64_0(self.0)
  value
}

///|
let m_capture_result__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CaptureResult", b"get", b"(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;",
  false,
)

///|
/// signature: <T:Ljava/lang/Object;>(Landroid/hardware/camera2/CaptureResult$Key<TT;>;)TT;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#get(android.hardware.camera2.CaptureResult.Key)>
pub fn[T : @JniRuntime.JavaObject] CaptureResult::get(
  self : CaptureResult,
  key : CaptureResult_Key[T],
) -> T? {
  let value = m_capture_result__get.invoke_obj_obj(self.0, key.as_jobject())
  match value {
    None => None
    Some(obj) => Some(T::from_jobject(obj))
  }
}

///|
let m_capture_result__keys : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CaptureResult", b"getKeys", b"()Ljava/util/List;", false,
)

///|
/// signature: ()Ljava/util/List<Landroid/hardware/camera2/CaptureResult$Key<*>;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#getKeys()>
pub fn CaptureResult::keys(
  self : CaptureResult,
) -> @JavaUtil.List[CaptureResult_Key[@JniRuntime.JObject]] {
  let value = m_capture_result__keys.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_capture_result__request : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CaptureResult", b"getRequest", b"()Landroid/hardware/camera2/CaptureRequest;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#getRequest()>
pub fn CaptureResult::request(self : CaptureResult) -> CaptureRequest {
  let value = m_capture_result__request.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      CaptureRequest::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureRequest::from_jobject(obj)
  }
}

///|
let m_capture_result__sequence_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CaptureResult", b"getSequenceId", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#getSequenceId()>
pub fn CaptureResult::sequence_id(self : CaptureResult) -> Int32 {
  let value = m_capture_result__sequence_id.invoke_i32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] CaptureResult::cast(
  obj : T,
) -> CaptureResult? {
  @JniRuntime.cast(obj.as_jobject())
}
