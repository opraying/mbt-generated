///|
/// signature: Landroid/hardware/camera2/CameraMetadata<Landroid/hardware/camera2/CaptureRequest$Key<*>;>;Landroid/os/Parcelable;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureRequest>
/// java: android.hardware.camera2.CaptureRequest
pub struct CaptureRequest(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CaptureRequest with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CaptureRequest with fn from_jobject(obj) {
  CaptureRequest(obj)
}

///|
pub impl @JniRuntime.JavaObject for CaptureRequest with fn static_class_name() {
  Some(b"android/hardware/camera2/CaptureRequest")
}

///|
pub impl Eq for CaptureRequest with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CaptureRequest with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CaptureRequest with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CaptureRequest with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CaptureRequest with Eq::{equal, not_equal}

///|
pub extend CaptureRequest with Hash::{hash_combine, hash}

///|
pub extend CaptureRequest with Show::{output, to_string}

///|
pub impl @debug.Debug for CaptureRequest with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CaptureRequest",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CaptureRequest with @debug.Debug::{to_repr}

///|
pub(open) trait IsCaptureRequest {
  fn as_capture_request(Self) -> CaptureRequest
}

///|
pub impl IsCaptureRequest for CaptureRequest with fn as_capture_request(self) {
  self
}

///|
pub extend CaptureRequest with IsCaptureRequest::{as_capture_request}

///|
pub impl IsCameraMetadata for CaptureRequest with fn as_camera_metadata(self) {
  CameraMetadata::from_jobject(self.0)
}

///|
pub extend CaptureRequest with IsCameraMetadata::{as_camera_metadata}

///|
pub impl @AndroidOs.IsParcelable for CaptureRequest with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend CaptureRequest with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for CaptureRequest with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CaptureRequest with @JavaLang.IsObject::{as_object}

///|
let f_capture_request__black_level_lock : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureRequest", b"BLACK_LEVEL_LOCK", b"Landroid/hardware/camera2/CaptureRequest$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureRequest$Key<Ljava/lang/Boolean;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureRequest#BLACK_LEVEL_LOCK>
pub fn CaptureRequest::get_black_level_lock() -> CaptureRequest_Key[
  @JniRuntime.JObject,
] {
  match f_capture_request__black_level_lock.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureRequest_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureRequest_Key::from_jobject(obj)
  }
}

///|
let f_capture_request__color_correction_aberration_mode : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureRequest", b"COLOR_CORRECTION_ABERRATION_MODE",
  b"Landroid/hardware/camera2/CaptureRequest$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureRequest$Key<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureRequest#COLOR_CORRECTION_ABERRATION_MODE>
pub fn CaptureRequest::get_color_correction_aberration_mode() -> CaptureRequest_Key[
  @JniRuntime.JObject,
] {
  match f_capture_request__color_correction_aberration_mode.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureRequest_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureRequest_Key::from_jobject(obj)
  }
}

///|
let f_capture_request__color_correction_gains : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureRequest", b"COLOR_CORRECTION_GAINS", b"Landroid/hardware/camera2/CaptureRequest$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureRequest$Key<Landroid/hardware/camera2/params/RggbChannelVector;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureRequest#COLOR_CORRECTION_GAINS>
pub fn CaptureRequest::get_color_correction_gains() -> CaptureRequest_Key[
  @JniRuntime.JObject,
] {
  match f_capture_request__color_correction_gains.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureRequest_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureRequest_Key::from_jobject(obj)
  }
}

///|
let f_capture_request__color_correction_mode : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureRequest", b"COLOR_CORRECTION_MODE", b"Landroid/hardware/camera2/CaptureRequest$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureRequest$Key<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureRequest#COLOR_CORRECTION_MODE>
pub fn CaptureRequest::get_color_correction_mode() -> CaptureRequest_Key[
  @JniRuntime.JObject,
] {
  match f_capture_request__color_correction_mode.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureRequest_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureRequest_Key::from_jobject(obj)
  }
}

///|
let f_capture_request__color_correction_transform : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureRequest", b"COLOR_CORRECTION_TRANSFORM", b"Landroid/hardware/camera2/CaptureRequest$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureRequest$Key<Landroid/hardware/camera2/params/ColorSpaceTransform;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureRequest#COLOR_CORRECTION_TRANSFORM>
pub fn CaptureRequest::get_color_correction_transform() -> CaptureRequest_Key[
  @JniRuntime.JObject,
] {
  match f_capture_request__color_correction_transform.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureRequest_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureRequest_Key::from_jobject(obj)
  }
}

///|
let f_capture_request__control_ae_antibanding_mode : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureRequest", b"CONTROL_AE_ANTIBANDING_MODE", b"Landroid/hardware/camera2/CaptureRequest$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureRequest$Key<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureRequest#CONTROL_AE_ANTIBANDING_MODE>
pub fn CaptureRequest::get_control_ae_antibanding_mode() -> CaptureRequest_Key[
  @JniRuntime.JObject,
] {
  match f_capture_request__control_ae_antibanding_mode.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureRequest_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureRequest_Key::from_jobject(obj)
  }
}

///|
let f_capture_request__control_ae_exposure_compensation : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureRequest", b"CONTROL_AE_EXPOSURE_COMPENSATION",
  b"Landroid/hardware/camera2/CaptureRequest$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureRequest$Key<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureRequest#CONTROL_AE_EXPOSURE_COMPENSATION>
pub fn CaptureRequest::get_control_ae_exposure_compensation() -> CaptureRequest_Key[
  @JniRuntime.JObject,
] {
  match f_capture_request__control_ae_exposure_compensation.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureRequest_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureRequest_Key::from_jobject(obj)
  }
}

///|
let f_capture_request__control_ae_lock : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureRequest", b"CONTROL_AE_LOCK", b"Landroid/hardware/camera2/CaptureRequest$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureRequest$Key<Ljava/lang/Boolean;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureRequest#CONTROL_AE_LOCK>
pub fn CaptureRequest::get_control_ae_lock() -> CaptureRequest_Key[
  @JniRuntime.JObject,
] {
  match f_capture_request__control_ae_lock.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureRequest_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureRequest_Key::from_jobject(obj)
  }
}

///|
let f_capture_request__control_ae_mode : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureRequest", b"CONTROL_AE_MODE", b"Landroid/hardware/camera2/CaptureRequest$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureRequest$Key<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureRequest#CONTROL_AE_MODE>
pub fn CaptureRequest::get_control_ae_mode() -> CaptureRequest_Key[
  @JniRuntime.JObject,
] {
  match f_capture_request__control_ae_mode.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureRequest_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureRequest_Key::from_jobject(obj)
  }
}

///|
let f_capture_request__control_ae_precapture_trigger : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureRequest", b"CONTROL_AE_PRECAPTURE_TRIGGER", b"Landroid/hardware/camera2/CaptureRequest$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureRequest$Key<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureRequest#CONTROL_AE_PRECAPTURE_TRIGGER>
pub fn CaptureRequest::get_control_ae_precapture_trigger() -> CaptureRequest_Key[
  @JniRuntime.JObject,
] {
  match f_capture_request__control_ae_precapture_trigger.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureRequest_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureRequest_Key::from_jobject(obj)
  }
}

///|
let f_capture_request__control_ae_regions : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureRequest", b"CONTROL_AE_REGIONS", b"Landroid/hardware/camera2/CaptureRequest$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureRequest$Key<[Landroid/hardware/camera2/params/MeteringRectangle;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureRequest#CONTROL_AE_REGIONS>
pub fn CaptureRequest::get_control_ae_regions() -> CaptureRequest_Key[
  @JniRuntime.JObject,
] {
  match f_capture_request__control_ae_regions.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureRequest_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureRequest_Key::from_jobject(obj)
  }
}

///|
let f_capture_request__control_ae_target_fps_range : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureRequest", b"CONTROL_AE_TARGET_FPS_RANGE", b"Landroid/hardware/camera2/CaptureRequest$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureRequest$Key<Landroid/util/Range<Ljava/lang/Integer;>;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureRequest#CONTROL_AE_TARGET_FPS_RANGE>
pub fn CaptureRequest::get_control_ae_target_fps_range() -> CaptureRequest_Key[
  @JniRuntime.JObject,
] {
  match f_capture_request__control_ae_target_fps_range.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureRequest_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureRequest_Key::from_jobject(obj)
  }
}

///|
let f_capture_request__control_af_mode : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureRequest", b"CONTROL_AF_MODE", b"Landroid/hardware/camera2/CaptureRequest$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureRequest$Key<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureRequest#CONTROL_AF_MODE>
pub fn CaptureRequest::get_control_af_mode() -> CaptureRequest_Key[
  @JniRuntime.JObject,
] {
  match f_capture_request__control_af_mode.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureRequest_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureRequest_Key::from_jobject(obj)
  }
}

///|
let f_capture_request__control_af_regions : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureRequest", b"CONTROL_AF_REGIONS", b"Landroid/hardware/camera2/CaptureRequest$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureRequest$Key<[Landroid/hardware/camera2/params/MeteringRectangle;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureRequest#CONTROL_AF_REGIONS>
pub fn CaptureRequest::get_control_af_regions() -> CaptureRequest_Key[
  @JniRuntime.JObject,
] {
  match f_capture_request__control_af_regions.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureRequest_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureRequest_Key::from_jobject(obj)
  }
}

///|
let f_capture_request__control_af_trigger : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureRequest", b"CONTROL_AF_TRIGGER", b"Landroid/hardware/camera2/CaptureRequest$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureRequest$Key<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureRequest#CONTROL_AF_TRIGGER>
pub fn CaptureRequest::get_control_af_trigger() -> CaptureRequest_Key[
  @JniRuntime.JObject,
] {
  match f_capture_request__control_af_trigger.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureRequest_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureRequest_Key::from_jobject(obj)
  }
}

///|
let f_capture_request__control_autoframing : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureRequest", b"CONTROL_AUTOFRAMING", b"Landroid/hardware/camera2/CaptureRequest$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureRequest$Key<Ljava/lang/Integer;>;
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureRequest#CONTROL_AUTOFRAMING>
pub fn CaptureRequest::get_control_autoframing() -> CaptureRequest_Key[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_capture_request__control_autoframing.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureRequest_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureRequest_Key::from_jobject(obj)
  }
}

///|
pub fn CaptureRequest::control_autoframing_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_capture_request__control_awb_lock : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureRequest", b"CONTROL_AWB_LOCK", b"Landroid/hardware/camera2/CaptureRequest$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureRequest$Key<Ljava/lang/Boolean;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureRequest#CONTROL_AWB_LOCK>
pub fn CaptureRequest::get_control_awb_lock() -> CaptureRequest_Key[
  @JniRuntime.JObject,
] {
  match f_capture_request__control_awb_lock.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureRequest_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureRequest_Key::from_jobject(obj)
  }
}

///|
let f_capture_request__control_awb_mode : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureRequest", b"CONTROL_AWB_MODE", b"Landroid/hardware/camera2/CaptureRequest$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureRequest$Key<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureRequest#CONTROL_AWB_MODE>
pub fn CaptureRequest::get_control_awb_mode() -> CaptureRequest_Key[
  @JniRuntime.JObject,
] {
  match f_capture_request__control_awb_mode.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureRequest_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureRequest_Key::from_jobject(obj)
  }
}

///|
let f_capture_request__control_awb_regions : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureRequest", b"CONTROL_AWB_REGIONS", b"Landroid/hardware/camera2/CaptureRequest$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureRequest$Key<[Landroid/hardware/camera2/params/MeteringRectangle;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureRequest#CONTROL_AWB_REGIONS>
pub fn CaptureRequest::get_control_awb_regions() -> CaptureRequest_Key[
  @JniRuntime.JObject,
] {
  match f_capture_request__control_awb_regions.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureRequest_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureRequest_Key::from_jobject(obj)
  }
}

///|
let f_capture_request__control_capture_intent : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureRequest", b"CONTROL_CAPTURE_INTENT", b"Landroid/hardware/camera2/CaptureRequest$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureRequest$Key<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureRequest#CONTROL_CAPTURE_INTENT>
pub fn CaptureRequest::get_control_capture_intent() -> CaptureRequest_Key[
  @JniRuntime.JObject,
] {
  match f_capture_request__control_capture_intent.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureRequest_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureRequest_Key::from_jobject(obj)
  }
}

///|
let f_capture_request__control_effect_mode : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureRequest", b"CONTROL_EFFECT_MODE", b"Landroid/hardware/camera2/CaptureRequest$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureRequest$Key<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureRequest#CONTROL_EFFECT_MODE>
pub fn CaptureRequest::get_control_effect_mode() -> CaptureRequest_Key[
  @JniRuntime.JObject,
] {
  match f_capture_request__control_effect_mode.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureRequest_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureRequest_Key::from_jobject(obj)
  }
}

///|
let f_capture_request__control_enable_zsl : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureRequest", b"CONTROL_ENABLE_ZSL", b"Landroid/hardware/camera2/CaptureRequest$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureRequest$Key<Ljava/lang/Boolean;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureRequest#CONTROL_ENABLE_ZSL>
pub fn CaptureRequest::get_control_enable_zsl() -> CaptureRequest_Key[
  @JniRuntime.JObject,
] {
  match f_capture_request__control_enable_zsl.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureRequest_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureRequest_Key::from_jobject(obj)
  }
}

///|
let f_capture_request__control_extended_scene_mode : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureRequest", b"CONTROL_EXTENDED_SCENE_MODE", b"Landroid/hardware/camera2/CaptureRequest$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureRequest$Key<Ljava/lang/Integer;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureRequest#CONTROL_EXTENDED_SCENE_MODE>
pub fn CaptureRequest::get_control_extended_scene_mode() -> CaptureRequest_Key[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  match f_capture_request__control_extended_scene_mode.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureRequest_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureRequest_Key::from_jobject(obj)
  }
}

///|
pub fn CaptureRequest::control_extended_scene_mode_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let f_capture_request__control_mode : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureRequest", b"CONTROL_MODE", b"Landroid/hardware/camera2/CaptureRequest$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureRequest$Key<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureRequest#CONTROL_MODE>
pub fn CaptureRequest::get_control_mode() -> CaptureRequest_Key[
  @JniRuntime.JObject,
] {
  match f_capture_request__control_mode.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureRequest_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureRequest_Key::from_jobject(obj)
  }
}

///|
let f_capture_request__control_post_raw_sensitivity_boost : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureRequest", b"CONTROL_POST_RAW_SENSITIVITY_BOOST",
  b"Landroid/hardware/camera2/CaptureRequest$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureRequest$Key<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureRequest#CONTROL_POST_RAW_SENSITIVITY_BOOST>
pub fn CaptureRequest::get_control_post_raw_sensitivity_boost() -> CaptureRequest_Key[
  @JniRuntime.JObject,
] {
  match f_capture_request__control_post_raw_sensitivity_boost.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureRequest_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureRequest_Key::from_jobject(obj)
  }
}

///|
let f_capture_request__control_scene_mode : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureRequest", b"CONTROL_SCENE_MODE", b"Landroid/hardware/camera2/CaptureRequest$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureRequest$Key<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureRequest#CONTROL_SCENE_MODE>
pub fn CaptureRequest::get_control_scene_mode() -> CaptureRequest_Key[
  @JniRuntime.JObject,
] {
  match f_capture_request__control_scene_mode.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureRequest_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureRequest_Key::from_jobject(obj)
  }
}

///|
let f_capture_request__control_settings_override : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureRequest", b"CONTROL_SETTINGS_OVERRIDE", b"Landroid/hardware/camera2/CaptureRequest$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureRequest$Key<Ljava/lang/Integer;>;
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureRequest#CONTROL_SETTINGS_OVERRIDE>
pub fn CaptureRequest::get_control_settings_override() -> CaptureRequest_Key[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_capture_request__control_settings_override.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureRequest_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureRequest_Key::from_jobject(obj)
  }
}

///|
pub fn CaptureRequest::control_settings_override_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_capture_request__control_video_stabilization_mode : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureRequest", b"CONTROL_VIDEO_STABILIZATION_MODE",
  b"Landroid/hardware/camera2/CaptureRequest$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureRequest$Key<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureRequest#CONTROL_VIDEO_STABILIZATION_MODE>
pub fn CaptureRequest::get_control_video_stabilization_mode() -> CaptureRequest_Key[
  @JniRuntime.JObject,
] {
  match f_capture_request__control_video_stabilization_mode.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureRequest_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureRequest_Key::from_jobject(obj)
  }
}

///|
let f_capture_request__control_zoom_ratio : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureRequest", b"CONTROL_ZOOM_RATIO", b"Landroid/hardware/camera2/CaptureRequest$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureRequest$Key<Ljava/lang/Float;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureRequest#CONTROL_ZOOM_RATIO>
pub fn CaptureRequest::get_control_zoom_ratio() -> CaptureRequest_Key[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  match f_capture_request__control_zoom_ratio.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureRequest_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureRequest_Key::from_jobject(obj)
  }
}

///|
pub fn CaptureRequest::control_zoom_ratio_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let f_capture_request__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureRequest", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/hardware/camera2/CaptureRequest;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureRequest#CREATOR>
pub fn CaptureRequest::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_capture_request__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
let f_capture_request__distortion_correction_mode : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureRequest", b"DISTORTION_CORRECTION_MODE", b"Landroid/hardware/camera2/CaptureRequest$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureRequest$Key<Ljava/lang/Integer;>;
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureRequest#DISTORTION_CORRECTION_MODE>
pub fn CaptureRequest::get_distortion_correction_mode() -> CaptureRequest_Key[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  match f_capture_request__distortion_correction_mode.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureRequest_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureRequest_Key::from_jobject(obj)
  }
}

///|
pub fn CaptureRequest::distortion_correction_mode_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let f_capture_request__edge_mode : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureRequest", b"EDGE_MODE", b"Landroid/hardware/camera2/CaptureRequest$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureRequest$Key<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureRequest#EDGE_MODE>
pub fn CaptureRequest::get_edge_mode() -> CaptureRequest_Key[
  @JniRuntime.JObject,
] {
  match f_capture_request__edge_mode.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureRequest_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureRequest_Key::from_jobject(obj)
  }
}

///|
let f_capture_request__extension_strength : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureRequest", b"EXTENSION_STRENGTH", b"Landroid/hardware/camera2/CaptureRequest$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureRequest$Key<Ljava/lang/Integer;>;
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureRequest#EXTENSION_STRENGTH>
pub fn CaptureRequest::get_extension_strength() -> CaptureRequest_Key[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_capture_request__extension_strength.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureRequest_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureRequest_Key::from_jobject(obj)
  }
}

///|
pub fn CaptureRequest::extension_strength_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_capture_request__flash_mode : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureRequest", b"FLASH_MODE", b"Landroid/hardware/camera2/CaptureRequest$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureRequest$Key<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureRequest#FLASH_MODE>
pub fn CaptureRequest::get_flash_mode() -> CaptureRequest_Key[
  @JniRuntime.JObject,
] {
  match f_capture_request__flash_mode.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureRequest_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureRequest_Key::from_jobject(obj)
  }
}

///|
let f_capture_request__flash_strength_level : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureRequest", b"FLASH_STRENGTH_LEVEL", b"Landroid/hardware/camera2/CaptureRequest$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureRequest$Key<Ljava/lang/Integer;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureRequest#FLASH_STRENGTH_LEVEL>
pub fn CaptureRequest::get_flash_strength_level() -> CaptureRequest_Key[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  match f_capture_request__flash_strength_level.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureRequest_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureRequest_Key::from_jobject(obj)
  }
}

///|
pub fn CaptureRequest::flash_strength_level_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let f_capture_request__hot_pixel_mode : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureRequest", b"HOT_PIXEL_MODE", b"Landroid/hardware/camera2/CaptureRequest$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureRequest$Key<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureRequest#HOT_PIXEL_MODE>
pub fn CaptureRequest::get_hot_pixel_mode() -> CaptureRequest_Key[
  @JniRuntime.JObject,
] {
  match f_capture_request__hot_pixel_mode.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureRequest_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureRequest_Key::from_jobject(obj)
  }
}

///|
let f_capture_request__jpeg_gps_location : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureRequest", b"JPEG_GPS_LOCATION", b"Landroid/hardware/camera2/CaptureRequest$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureRequest$Key<Landroid/location/Location;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureRequest#JPEG_GPS_LOCATION>
pub fn CaptureRequest::get_jpeg_gps_location() -> CaptureRequest_Key[
  @JniRuntime.JObject,
] {
  match f_capture_request__jpeg_gps_location.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureRequest_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureRequest_Key::from_jobject(obj)
  }
}

///|
let f_capture_request__jpeg_orientation : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureRequest", b"JPEG_ORIENTATION", b"Landroid/hardware/camera2/CaptureRequest$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureRequest$Key<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureRequest#JPEG_ORIENTATION>
pub fn CaptureRequest::get_jpeg_orientation() -> CaptureRequest_Key[
  @JniRuntime.JObject,
] {
  match f_capture_request__jpeg_orientation.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureRequest_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureRequest_Key::from_jobject(obj)
  }
}

///|
let f_capture_request__jpeg_quality : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureRequest", b"JPEG_QUALITY", b"Landroid/hardware/camera2/CaptureRequest$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureRequest$Key<Ljava/lang/Byte;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureRequest#JPEG_QUALITY>
pub fn CaptureRequest::get_jpeg_quality() -> CaptureRequest_Key[
  @JniRuntime.JObject,
] {
  match f_capture_request__jpeg_quality.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureRequest_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureRequest_Key::from_jobject(obj)
  }
}

///|
let f_capture_request__jpeg_thumbnail_quality : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureRequest", b"JPEG_THUMBNAIL_QUALITY", b"Landroid/hardware/camera2/CaptureRequest$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureRequest$Key<Ljava/lang/Byte;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureRequest#JPEG_THUMBNAIL_QUALITY>
pub fn CaptureRequest::get_jpeg_thumbnail_quality() -> CaptureRequest_Key[
  @JniRuntime.JObject,
] {
  match f_capture_request__jpeg_thumbnail_quality.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureRequest_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureRequest_Key::from_jobject(obj)
  }
}

///|
let f_capture_request__jpeg_thumbnail_size : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureRequest", b"JPEG_THUMBNAIL_SIZE", b"Landroid/hardware/camera2/CaptureRequest$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureRequest$Key<Landroid/util/Size;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureRequest#JPEG_THUMBNAIL_SIZE>
pub fn CaptureRequest::get_jpeg_thumbnail_size() -> CaptureRequest_Key[
  @JniRuntime.JObject,
] {
  match f_capture_request__jpeg_thumbnail_size.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureRequest_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureRequest_Key::from_jobject(obj)
  }
}

///|
let f_capture_request__lens_aperture : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureRequest", b"LENS_APERTURE", b"Landroid/hardware/camera2/CaptureRequest$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureRequest$Key<Ljava/lang/Float;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureRequest#LENS_APERTURE>
pub fn CaptureRequest::get_lens_aperture() -> CaptureRequest_Key[
  @JniRuntime.JObject,
] {
  match f_capture_request__lens_aperture.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureRequest_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureRequest_Key::from_jobject(obj)
  }
}

///|
let f_capture_request__lens_filter_density : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureRequest", b"LENS_FILTER_DENSITY", b"Landroid/hardware/camera2/CaptureRequest$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureRequest$Key<Ljava/lang/Float;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureRequest#LENS_FILTER_DENSITY>
pub fn CaptureRequest::get_lens_filter_density() -> CaptureRequest_Key[
  @JniRuntime.JObject,
] {
  match f_capture_request__lens_filter_density.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureRequest_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureRequest_Key::from_jobject(obj)
  }
}

///|
let f_capture_request__lens_focal_length : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureRequest", b"LENS_FOCAL_LENGTH", b"Landroid/hardware/camera2/CaptureRequest$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureRequest$Key<Ljava/lang/Float;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureRequest#LENS_FOCAL_LENGTH>
pub fn CaptureRequest::get_lens_focal_length() -> CaptureRequest_Key[
  @JniRuntime.JObject,
] {
  match f_capture_request__lens_focal_length.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureRequest_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureRequest_Key::from_jobject(obj)
  }
}

///|
let f_capture_request__lens_focus_distance : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureRequest", b"LENS_FOCUS_DISTANCE", b"Landroid/hardware/camera2/CaptureRequest$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureRequest$Key<Ljava/lang/Float;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureRequest#LENS_FOCUS_DISTANCE>
pub fn CaptureRequest::get_lens_focus_distance() -> CaptureRequest_Key[
  @JniRuntime.JObject,
] {
  match f_capture_request__lens_focus_distance.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureRequest_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureRequest_Key::from_jobject(obj)
  }
}

///|
let f_capture_request__lens_optical_stabilization_mode : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureRequest", b"LENS_OPTICAL_STABILIZATION_MODE",
  b"Landroid/hardware/camera2/CaptureRequest$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureRequest$Key<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureRequest#LENS_OPTICAL_STABILIZATION_MODE>
pub fn CaptureRequest::get_lens_optical_stabilization_mode() -> CaptureRequest_Key[
  @JniRuntime.JObject,
] {
  match f_capture_request__lens_optical_stabilization_mode.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureRequest_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureRequest_Key::from_jobject(obj)
  }
}

///|
let f_capture_request__noise_reduction_mode : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureRequest", b"NOISE_REDUCTION_MODE", b"Landroid/hardware/camera2/CaptureRequest$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureRequest$Key<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureRequest#NOISE_REDUCTION_MODE>
pub fn CaptureRequest::get_noise_reduction_mode() -> CaptureRequest_Key[
  @JniRuntime.JObject,
] {
  match f_capture_request__noise_reduction_mode.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureRequest_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureRequest_Key::from_jobject(obj)
  }
}

///|
let f_capture_request__reprocess_effective_exposure_factor : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureRequest", b"REPROCESS_EFFECTIVE_EXPOSURE_FACTOR",
  b"Landroid/hardware/camera2/CaptureRequest$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureRequest$Key<Ljava/lang/Float;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureRequest#REPROCESS_EFFECTIVE_EXPOSURE_FACTOR>
pub fn CaptureRequest::get_reprocess_effective_exposure_factor() -> CaptureRequest_Key[
  @JniRuntime.JObject,
] {
  match
    f_capture_request__reprocess_effective_exposure_factor.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureRequest_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureRequest_Key::from_jobject(obj)
  }
}

///|
let f_capture_request__scaler_crop_region : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureRequest", b"SCALER_CROP_REGION", b"Landroid/hardware/camera2/CaptureRequest$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureRequest$Key<Landroid/graphics/Rect;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureRequest#SCALER_CROP_REGION>
pub fn CaptureRequest::get_scaler_crop_region() -> CaptureRequest_Key[
  @JniRuntime.JObject,
] {
  match f_capture_request__scaler_crop_region.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureRequest_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureRequest_Key::from_jobject(obj)
  }
}

///|
let f_capture_request__scaler_rotate_and_crop : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureRequest", b"SCALER_ROTATE_AND_CROP", b"Landroid/hardware/camera2/CaptureRequest$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureRequest$Key<Ljava/lang/Integer;>;
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureRequest#SCALER_ROTATE_AND_CROP>
pub fn CaptureRequest::get_scaler_rotate_and_crop() -> CaptureRequest_Key[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  match f_capture_request__scaler_rotate_and_crop.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureRequest_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureRequest_Key::from_jobject(obj)
  }
}

///|
pub fn CaptureRequest::scaler_rotate_and_crop_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let f_capture_request__sensor_exposure_time : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureRequest", b"SENSOR_EXPOSURE_TIME", b"Landroid/hardware/camera2/CaptureRequest$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureRequest$Key<Ljava/lang/Long;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureRequest#SENSOR_EXPOSURE_TIME>
pub fn CaptureRequest::get_sensor_exposure_time() -> CaptureRequest_Key[
  @JniRuntime.JObject,
] {
  match f_capture_request__sensor_exposure_time.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureRequest_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureRequest_Key::from_jobject(obj)
  }
}

///|
let f_capture_request__sensor_frame_duration : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureRequest", b"SENSOR_FRAME_DURATION", b"Landroid/hardware/camera2/CaptureRequest$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureRequest$Key<Ljava/lang/Long;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureRequest#SENSOR_FRAME_DURATION>
pub fn CaptureRequest::get_sensor_frame_duration() -> CaptureRequest_Key[
  @JniRuntime.JObject,
] {
  match f_capture_request__sensor_frame_duration.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureRequest_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureRequest_Key::from_jobject(obj)
  }
}

///|
let f_capture_request__sensor_pixel_mode : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureRequest", b"SENSOR_PIXEL_MODE", b"Landroid/hardware/camera2/CaptureRequest$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureRequest$Key<Ljava/lang/Integer;>;
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureRequest#SENSOR_PIXEL_MODE>
pub fn CaptureRequest::get_sensor_pixel_mode() -> CaptureRequest_Key[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  match f_capture_request__sensor_pixel_mode.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureRequest_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureRequest_Key::from_jobject(obj)
  }
}

///|
pub fn CaptureRequest::sensor_pixel_mode_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let f_capture_request__sensor_sensitivity : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureRequest", b"SENSOR_SENSITIVITY", b"Landroid/hardware/camera2/CaptureRequest$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureRequest$Key<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureRequest#SENSOR_SENSITIVITY>
pub fn CaptureRequest::get_sensor_sensitivity() -> CaptureRequest_Key[
  @JniRuntime.JObject,
] {
  match f_capture_request__sensor_sensitivity.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureRequest_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureRequest_Key::from_jobject(obj)
  }
}

///|
let f_capture_request__sensor_test_pattern_data : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureRequest", b"SENSOR_TEST_PATTERN_DATA", b"Landroid/hardware/camera2/CaptureRequest$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureRequest$Key<[I>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureRequest#SENSOR_TEST_PATTERN_DATA>
pub fn CaptureRequest::get_sensor_test_pattern_data() -> CaptureRequest_Key[
  @JniRuntime.JObject,
] {
  match f_capture_request__sensor_test_pattern_data.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureRequest_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureRequest_Key::from_jobject(obj)
  }
}

///|
let f_capture_request__sensor_test_pattern_mode : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureRequest", b"SENSOR_TEST_PATTERN_MODE", b"Landroid/hardware/camera2/CaptureRequest$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureRequest$Key<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureRequest#SENSOR_TEST_PATTERN_MODE>
pub fn CaptureRequest::get_sensor_test_pattern_mode() -> CaptureRequest_Key[
  @JniRuntime.JObject,
] {
  match f_capture_request__sensor_test_pattern_mode.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureRequest_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureRequest_Key::from_jobject(obj)
  }
}

///|
let f_capture_request__shading_mode : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureRequest", b"SHADING_MODE", b"Landroid/hardware/camera2/CaptureRequest$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureRequest$Key<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureRequest#SHADING_MODE>
pub fn CaptureRequest::get_shading_mode() -> CaptureRequest_Key[
  @JniRuntime.JObject,
] {
  match f_capture_request__shading_mode.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureRequest_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureRequest_Key::from_jobject(obj)
  }
}

///|
let f_capture_request__statistics_face_detect_mode : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureRequest", b"STATISTICS_FACE_DETECT_MODE", b"Landroid/hardware/camera2/CaptureRequest$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureRequest$Key<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureRequest#STATISTICS_FACE_DETECT_MODE>
pub fn CaptureRequest::get_statistics_face_detect_mode() -> CaptureRequest_Key[
  @JniRuntime.JObject,
] {
  match f_capture_request__statistics_face_detect_mode.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureRequest_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureRequest_Key::from_jobject(obj)
  }
}

///|
let f_capture_request__statistics_hot_pixel_map_mode : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureRequest", b"STATISTICS_HOT_PIXEL_MAP_MODE", b"Landroid/hardware/camera2/CaptureRequest$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureRequest$Key<Ljava/lang/Boolean;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureRequest#STATISTICS_HOT_PIXEL_MAP_MODE>
pub fn CaptureRequest::get_statistics_hot_pixel_map_mode() -> CaptureRequest_Key[
  @JniRuntime.JObject,
] {
  match f_capture_request__statistics_hot_pixel_map_mode.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureRequest_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureRequest_Key::from_jobject(obj)
  }
}

///|
let f_capture_request__statistics_lens_shading_map_mode : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureRequest", b"STATISTICS_LENS_SHADING_MAP_MODE",
  b"Landroid/hardware/camera2/CaptureRequest$Key;", true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureRequest$Key<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureRequest#STATISTICS_LENS_SHADING_MAP_MODE>
pub fn CaptureRequest::get_statistics_lens_shading_map_mode() -> CaptureRequest_Key[
  @JniRuntime.JObject,
] {
  match f_capture_request__statistics_lens_shading_map_mode.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureRequest_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureRequest_Key::from_jobject(obj)
  }
}

///|
let f_capture_request__statistics_ois_data_mode : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureRequest", b"STATISTICS_OIS_DATA_MODE", b"Landroid/hardware/camera2/CaptureRequest$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureRequest$Key<Ljava/lang/Integer;>;
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureRequest#STATISTICS_OIS_DATA_MODE>
pub fn CaptureRequest::get_statistics_ois_data_mode() -> CaptureRequest_Key[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  match f_capture_request__statistics_ois_data_mode.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureRequest_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureRequest_Key::from_jobject(obj)
  }
}

///|
pub fn CaptureRequest::statistics_ois_data_mode_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let f_capture_request__tonemap_curve : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureRequest", b"TONEMAP_CURVE", b"Landroid/hardware/camera2/CaptureRequest$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureRequest$Key<Landroid/hardware/camera2/params/TonemapCurve;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureRequest#TONEMAP_CURVE>
pub fn CaptureRequest::get_tonemap_curve() -> CaptureRequest_Key[
  @JniRuntime.JObject,
] {
  match f_capture_request__tonemap_curve.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureRequest_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureRequest_Key::from_jobject(obj)
  }
}

///|
let f_capture_request__tonemap_gamma : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureRequest", b"TONEMAP_GAMMA", b"Landroid/hardware/camera2/CaptureRequest$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureRequest$Key<Ljava/lang/Float;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureRequest#TONEMAP_GAMMA>
pub fn CaptureRequest::get_tonemap_gamma() -> CaptureRequest_Key[
  @JniRuntime.JObject,
] {
  match f_capture_request__tonemap_gamma.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureRequest_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureRequest_Key::from_jobject(obj)
  }
}

///|
let f_capture_request__tonemap_mode : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureRequest", b"TONEMAP_MODE", b"Landroid/hardware/camera2/CaptureRequest$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureRequest$Key<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureRequest#TONEMAP_MODE>
pub fn CaptureRequest::get_tonemap_mode() -> CaptureRequest_Key[
  @JniRuntime.JObject,
] {
  match f_capture_request__tonemap_mode.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureRequest_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureRequest_Key::from_jobject(obj)
  }
}

///|
let f_capture_request__tonemap_preset_curve : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/CaptureRequest", b"TONEMAP_PRESET_CURVE", b"Landroid/hardware/camera2/CaptureRequest$Key;",
  true,
)

///|
/// signature: Landroid/hardware/camera2/CaptureRequest$Key<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureRequest#TONEMAP_PRESET_CURVE>
pub fn CaptureRequest::get_tonemap_preset_curve() -> CaptureRequest_Key[
  @JniRuntime.JObject,
] {
  match f_capture_request__tonemap_preset_curve.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CaptureRequest_Key::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureRequest_Key::from_jobject(obj)
  }
}

///|
let m_capture_request__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CaptureRequest", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureRequest#describeContents()>
pub fn CaptureRequest::describe_contents(self : CaptureRequest) -> Int32 {
  let value = m_capture_request__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_capture_request__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CaptureRequest", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureRequest#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] CaptureRequest::equals(
  self : CaptureRequest,
  other : T?,
) -> Bool {
  let held0 = match other {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_capture_request__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_capture_request__finalize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CaptureRequest", b"finalize", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureRequest#finalize()>
pub fn CaptureRequest::finalize(self : CaptureRequest) -> Unit {
  m_capture_request__finalize.invoke_void_0(self.0)
}

///|
let m_capture_request__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CaptureRequest", b"get", b"(Landroid/hardware/camera2/CaptureRequest$Key;)Ljava/lang/Object;",
  false,
)

///|
/// signature: <T:Ljava/lang/Object;>(Landroid/hardware/camera2/CaptureRequest$Key<TT;>;)TT;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureRequest#get(android.hardware.camera2.CaptureRequest.Key)>
pub fn[T : @JniRuntime.JavaObject] CaptureRequest::get(
  self : CaptureRequest,
  key : CaptureRequest_Key[T],
) -> T? {
  let value = m_capture_request__get.invoke_obj_obj(self.0, key.as_jobject())
  match value {
    None => None
    Some(obj) => Some(T::from_jobject(obj))
  }
}

///|
let m_capture_request__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CaptureRequest", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureRequest#hashCode()>
pub fn CaptureRequest::hash_code(self : CaptureRequest) -> Int32 {
  let value = m_capture_request__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_capture_request__is_reprocess : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CaptureRequest", b"isReprocess", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureRequest#isReprocess()>
pub fn CaptureRequest::is_reprocess(self : CaptureRequest) -> Bool {
  let value = m_capture_request__is_reprocess.invoke_bool_0(self.0)
  value
}

///|
let m_capture_request__keys : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CaptureRequest", b"getKeys", b"()Ljava/util/List;",
  false,
)

///|
/// signature: ()Ljava/util/List<Landroid/hardware/camera2/CaptureRequest$Key<*>;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureRequest#getKeys()>
pub fn CaptureRequest::keys(
  self : CaptureRequest,
) -> @JavaUtil.List[CaptureRequest_Key[@JniRuntime.JObject]] {
  let value = m_capture_request__keys.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_capture_request__tag : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CaptureRequest", b"getTag", b"()Ljava/lang/Object;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureRequest#getTag()>
pub fn CaptureRequest::tag(self : CaptureRequest) -> @JavaLang.Object? {
  let value = m_capture_request__tag.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_capture_request__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CaptureRequest", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureRequest#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] CaptureRequest::write_to_parcel(
  self : CaptureRequest,
  dest : T,
  flags : Int32,
) -> Unit {
  m_capture_request__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] CaptureRequest::cast(
  obj : T,
) -> CaptureRequest? {
  @JniRuntime.cast(obj.as_jobject())
}
