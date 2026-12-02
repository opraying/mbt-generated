/// signature: <TKey:Ljava/lang/Object;>Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata>
/// java: android.hardware.camera2.CameraMetadata
pub struct CameraMetadata[TTKey](@JniRuntime.JObject)

pub impl[TTKey] @JniRuntime.JavaObject for CameraMetadata[TTKey] with as_jobject(self) {
  self.0
}

pub impl[TTKey] @JniRuntime.JavaObject for CameraMetadata[TTKey] with from_jobject(obj) {
  CameraMetadata(obj)
}

pub impl[TTKey] @JniRuntime.JavaObject for CameraMetadata[TTKey] with static_class_name() {
  Some(b"android/hardware/camera2/CameraMetadata")
}

pub impl[TTKey] Eq for CameraMetadata[TTKey] with equal(self, other) {
  self.0 == other.0
}

pub impl[TTKey] Hash for CameraMetadata[TTKey] with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl[TTKey] Show for CameraMetadata[TTKey] with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend CameraMetadata with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend CameraMetadata with Eq::{equal, not_equal}

pub extend CameraMetadata with Hash::{hash_combine, hash}

pub extend CameraMetadata with Show::{output, to_string}

pub impl[TTKey] @debug.Debug for CameraMetadata[TTKey] with to_repr(self) {
  @debug.Repr::opaque_("CameraMetadata", @debug.Repr::literal(self.0.to_string()))
}

pub extend CameraMetadata with @debug.Debug::{to_repr}

pub(open) trait IsCameraMetadata {
  as_camera_metadata(Self) -> CameraMetadata[@JniRuntime.JObject]
}

pub impl[TTKey] IsCameraMetadata for CameraMetadata[TTKey] with as_camera_metadata(self) {
  CameraMetadata::from_jobject(self.0)
}

pub extend CameraMetadata with IsCameraMetadata::{as_camera_metadata}

pub impl[TTKey] @JavaLang.IsObject for CameraMetadata[TTKey] with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend CameraMetadata with @JavaLang.IsObject::{as_object}

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#AUTOMOTIVE_LENS_FACING_EXTERIOR_FRONT>
pub const CameraMetadata_AUTOMOTIVE_LENS_FACING_EXTERIOR_FRONT : Int = 1

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#AUTOMOTIVE_LENS_FACING_EXTERIOR_LEFT>
pub const CameraMetadata_AUTOMOTIVE_LENS_FACING_EXTERIOR_LEFT : Int = 3

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#AUTOMOTIVE_LENS_FACING_EXTERIOR_OTHER>
pub const CameraMetadata_AUTOMOTIVE_LENS_FACING_EXTERIOR_OTHER : Int = 0

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#AUTOMOTIVE_LENS_FACING_EXTERIOR_REAR>
pub const CameraMetadata_AUTOMOTIVE_LENS_FACING_EXTERIOR_REAR : Int = 2

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#AUTOMOTIVE_LENS_FACING_EXTERIOR_RIGHT>
pub const CameraMetadata_AUTOMOTIVE_LENS_FACING_EXTERIOR_RIGHT : Int = 4

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#AUTOMOTIVE_LENS_FACING_INTERIOR_OTHER>
pub const CameraMetadata_AUTOMOTIVE_LENS_FACING_INTERIOR_OTHER : Int = 5

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#AUTOMOTIVE_LENS_FACING_INTERIOR_SEAT_ROW_1_CENTER>
pub const CameraMetadata_AUTOMOTIVE_LENS_FACING_INTERIOR_SEAT_ROW_1_CENTER : Int = 7

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#AUTOMOTIVE_LENS_FACING_INTERIOR_SEAT_ROW_1_LEFT>
pub const CameraMetadata_AUTOMOTIVE_LENS_FACING_INTERIOR_SEAT_ROW_1_LEFT : Int = 6

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#AUTOMOTIVE_LENS_FACING_INTERIOR_SEAT_ROW_1_RIGHT>
pub const CameraMetadata_AUTOMOTIVE_LENS_FACING_INTERIOR_SEAT_ROW_1_RIGHT : Int = 8

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#AUTOMOTIVE_LENS_FACING_INTERIOR_SEAT_ROW_2_CENTER>
pub const CameraMetadata_AUTOMOTIVE_LENS_FACING_INTERIOR_SEAT_ROW_2_CENTER : Int = 10

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#AUTOMOTIVE_LENS_FACING_INTERIOR_SEAT_ROW_2_LEFT>
pub const CameraMetadata_AUTOMOTIVE_LENS_FACING_INTERIOR_SEAT_ROW_2_LEFT : Int = 9

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#AUTOMOTIVE_LENS_FACING_INTERIOR_SEAT_ROW_2_RIGHT>
pub const CameraMetadata_AUTOMOTIVE_LENS_FACING_INTERIOR_SEAT_ROW_2_RIGHT : Int = 11

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#AUTOMOTIVE_LENS_FACING_INTERIOR_SEAT_ROW_3_CENTER>
pub const CameraMetadata_AUTOMOTIVE_LENS_FACING_INTERIOR_SEAT_ROW_3_CENTER : Int = 13

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#AUTOMOTIVE_LENS_FACING_INTERIOR_SEAT_ROW_3_LEFT>
pub const CameraMetadata_AUTOMOTIVE_LENS_FACING_INTERIOR_SEAT_ROW_3_LEFT : Int = 12

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#AUTOMOTIVE_LENS_FACING_INTERIOR_SEAT_ROW_3_RIGHT>
pub const CameraMetadata_AUTOMOTIVE_LENS_FACING_INTERIOR_SEAT_ROW_3_RIGHT : Int = 14

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#AUTOMOTIVE_LOCATION_EXTERIOR_FRONT>
pub const CameraMetadata_AUTOMOTIVE_LOCATION_EXTERIOR_FRONT : Int = 2

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#AUTOMOTIVE_LOCATION_EXTERIOR_LEFT>
pub const CameraMetadata_AUTOMOTIVE_LOCATION_EXTERIOR_LEFT : Int = 4

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#AUTOMOTIVE_LOCATION_EXTERIOR_OTHER>
pub const CameraMetadata_AUTOMOTIVE_LOCATION_EXTERIOR_OTHER : Int = 1

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#AUTOMOTIVE_LOCATION_EXTERIOR_REAR>
pub const CameraMetadata_AUTOMOTIVE_LOCATION_EXTERIOR_REAR : Int = 3

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#AUTOMOTIVE_LOCATION_EXTERIOR_RIGHT>
pub const CameraMetadata_AUTOMOTIVE_LOCATION_EXTERIOR_RIGHT : Int = 5

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#AUTOMOTIVE_LOCATION_EXTRA_FRONT>
pub const CameraMetadata_AUTOMOTIVE_LOCATION_EXTRA_FRONT : Int = 7

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#AUTOMOTIVE_LOCATION_EXTRA_LEFT>
pub const CameraMetadata_AUTOMOTIVE_LOCATION_EXTRA_LEFT : Int = 9

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#AUTOMOTIVE_LOCATION_EXTRA_OTHER>
pub const CameraMetadata_AUTOMOTIVE_LOCATION_EXTRA_OTHER : Int = 6

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#AUTOMOTIVE_LOCATION_EXTRA_REAR>
pub const CameraMetadata_AUTOMOTIVE_LOCATION_EXTRA_REAR : Int = 8

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#AUTOMOTIVE_LOCATION_EXTRA_RIGHT>
pub const CameraMetadata_AUTOMOTIVE_LOCATION_EXTRA_RIGHT : Int = 10

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#AUTOMOTIVE_LOCATION_INTERIOR>
pub const CameraMetadata_AUTOMOTIVE_LOCATION_INTERIOR : Int = 0

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#COLOR_CORRECTION_ABERRATION_MODE_FAST>
pub const CameraMetadata_COLOR_CORRECTION_ABERRATION_MODE_FAST : Int = 1

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#COLOR_CORRECTION_ABERRATION_MODE_HIGH_QUALITY>
pub const CameraMetadata_COLOR_CORRECTION_ABERRATION_MODE_HIGH_QUALITY : Int = 2

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#COLOR_CORRECTION_ABERRATION_MODE_OFF>
pub const CameraMetadata_COLOR_CORRECTION_ABERRATION_MODE_OFF : Int = 0

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#COLOR_CORRECTION_MODE_FAST>
pub const CameraMetadata_COLOR_CORRECTION_MODE_FAST : Int = 1

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#COLOR_CORRECTION_MODE_HIGH_QUALITY>
pub const CameraMetadata_COLOR_CORRECTION_MODE_HIGH_QUALITY : Int = 2

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#COLOR_CORRECTION_MODE_TRANSFORM_MATRIX>
pub const CameraMetadata_COLOR_CORRECTION_MODE_TRANSFORM_MATRIX : Int = 0

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_AE_ANTIBANDING_MODE_50HZ>
pub const CameraMetadata_CONTROL_AE_ANTIBANDING_MODE_50HZ : Int = 1

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_AE_ANTIBANDING_MODE_60HZ>
pub const CameraMetadata_CONTROL_AE_ANTIBANDING_MODE_60HZ : Int = 2

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_AE_ANTIBANDING_MODE_AUTO>
pub const CameraMetadata_CONTROL_AE_ANTIBANDING_MODE_AUTO : Int = 3

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_AE_ANTIBANDING_MODE_OFF>
pub const CameraMetadata_CONTROL_AE_ANTIBANDING_MODE_OFF : Int = 0

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_AE_MODE_OFF>
pub const CameraMetadata_CONTROL_AE_MODE_OFF : Int = 0

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_AE_MODE_ON>
pub const CameraMetadata_CONTROL_AE_MODE_ON : Int = 1

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_AE_MODE_ON_ALWAYS_FLASH>
pub const CameraMetadata_CONTROL_AE_MODE_ON_ALWAYS_FLASH : Int = 3

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_AE_MODE_ON_AUTO_FLASH>
pub const CameraMetadata_CONTROL_AE_MODE_ON_AUTO_FLASH : Int = 2

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_AE_MODE_ON_AUTO_FLASH_REDEYE>
pub const CameraMetadata_CONTROL_AE_MODE_ON_AUTO_FLASH_REDEYE : Int = 4

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_AE_MODE_ON_EXTERNAL_FLASH>
pub const CameraMetadata_CONTROL_AE_MODE_ON_EXTERNAL_FLASH : Int = 5

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_AE_MODE_ON_LOW_LIGHT_BOOST_BRIGHTNESS_PRIORITY>
pub const CameraMetadata_CONTROL_AE_MODE_ON_LOW_LIGHT_BOOST_BRIGHTNESS_PRIORITY : Int = 6

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_AE_PRECAPTURE_TRIGGER_CANCEL>
pub const CameraMetadata_CONTROL_AE_PRECAPTURE_TRIGGER_CANCEL : Int = 2

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_AE_PRECAPTURE_TRIGGER_IDLE>
pub const CameraMetadata_CONTROL_AE_PRECAPTURE_TRIGGER_IDLE : Int = 0

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_AE_PRECAPTURE_TRIGGER_START>
pub const CameraMetadata_CONTROL_AE_PRECAPTURE_TRIGGER_START : Int = 1

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_AE_STATE_CONVERGED>
pub const CameraMetadata_CONTROL_AE_STATE_CONVERGED : Int = 2

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_AE_STATE_FLASH_REQUIRED>
pub const CameraMetadata_CONTROL_AE_STATE_FLASH_REQUIRED : Int = 4

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_AE_STATE_INACTIVE>
pub const CameraMetadata_CONTROL_AE_STATE_INACTIVE : Int = 0

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_AE_STATE_LOCKED>
pub const CameraMetadata_CONTROL_AE_STATE_LOCKED : Int = 3

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_AE_STATE_PRECAPTURE>
pub const CameraMetadata_CONTROL_AE_STATE_PRECAPTURE : Int = 5

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_AE_STATE_SEARCHING>
pub const CameraMetadata_CONTROL_AE_STATE_SEARCHING : Int = 1

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_AF_MODE_AUTO>
pub const CameraMetadata_CONTROL_AF_MODE_AUTO : Int = 1

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_AF_MODE_CONTINUOUS_PICTURE>
pub const CameraMetadata_CONTROL_AF_MODE_CONTINUOUS_PICTURE : Int = 4

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_AF_MODE_CONTINUOUS_VIDEO>
pub const CameraMetadata_CONTROL_AF_MODE_CONTINUOUS_VIDEO : Int = 3

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_AF_MODE_EDOF>
pub const CameraMetadata_CONTROL_AF_MODE_EDOF : Int = 5

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_AF_MODE_MACRO>
pub const CameraMetadata_CONTROL_AF_MODE_MACRO : Int = 2

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_AF_MODE_OFF>
pub const CameraMetadata_CONTROL_AF_MODE_OFF : Int = 0

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_AF_SCENE_CHANGE_DETECTED>
pub const CameraMetadata_CONTROL_AF_SCENE_CHANGE_DETECTED : Int = 1

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_AF_SCENE_CHANGE_NOT_DETECTED>
pub const CameraMetadata_CONTROL_AF_SCENE_CHANGE_NOT_DETECTED : Int = 0

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_AF_STATE_ACTIVE_SCAN>
pub const CameraMetadata_CONTROL_AF_STATE_ACTIVE_SCAN : Int = 3

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_AF_STATE_FOCUSED_LOCKED>
pub const CameraMetadata_CONTROL_AF_STATE_FOCUSED_LOCKED : Int = 4

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_AF_STATE_INACTIVE>
pub const CameraMetadata_CONTROL_AF_STATE_INACTIVE : Int = 0

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_AF_STATE_NOT_FOCUSED_LOCKED>
pub const CameraMetadata_CONTROL_AF_STATE_NOT_FOCUSED_LOCKED : Int = 5

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_AF_STATE_PASSIVE_FOCUSED>
pub const CameraMetadata_CONTROL_AF_STATE_PASSIVE_FOCUSED : Int = 2

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_AF_STATE_PASSIVE_SCAN>
pub const CameraMetadata_CONTROL_AF_STATE_PASSIVE_SCAN : Int = 1

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_AF_STATE_PASSIVE_UNFOCUSED>
pub const CameraMetadata_CONTROL_AF_STATE_PASSIVE_UNFOCUSED : Int = 6

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_AF_TRIGGER_CANCEL>
pub const CameraMetadata_CONTROL_AF_TRIGGER_CANCEL : Int = 2

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_AF_TRIGGER_IDLE>
pub const CameraMetadata_CONTROL_AF_TRIGGER_IDLE : Int = 0

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_AF_TRIGGER_START>
pub const CameraMetadata_CONTROL_AF_TRIGGER_START : Int = 1

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_AUTOFRAMING_OFF>
pub const CameraMetadata_CONTROL_AUTOFRAMING_OFF : Int = 0

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_AUTOFRAMING_ON>
pub const CameraMetadata_CONTROL_AUTOFRAMING_ON : Int = 1

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_AUTOFRAMING_STATE_CONVERGED>
pub const CameraMetadata_CONTROL_AUTOFRAMING_STATE_CONVERGED : Int = 2

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_AUTOFRAMING_STATE_FRAMING>
pub const CameraMetadata_CONTROL_AUTOFRAMING_STATE_FRAMING : Int = 1

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_AUTOFRAMING_STATE_INACTIVE>
pub const CameraMetadata_CONTROL_AUTOFRAMING_STATE_INACTIVE : Int = 0

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_AWB_MODE_AUTO>
pub const CameraMetadata_CONTROL_AWB_MODE_AUTO : Int = 1

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_AWB_MODE_CLOUDY_DAYLIGHT>
pub const CameraMetadata_CONTROL_AWB_MODE_CLOUDY_DAYLIGHT : Int = 6

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_AWB_MODE_DAYLIGHT>
pub const CameraMetadata_CONTROL_AWB_MODE_DAYLIGHT : Int = 5

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_AWB_MODE_FLUORESCENT>
pub const CameraMetadata_CONTROL_AWB_MODE_FLUORESCENT : Int = 3

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_AWB_MODE_INCANDESCENT>
pub const CameraMetadata_CONTROL_AWB_MODE_INCANDESCENT : Int = 2

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_AWB_MODE_OFF>
pub const CameraMetadata_CONTROL_AWB_MODE_OFF : Int = 0

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_AWB_MODE_SHADE>
pub const CameraMetadata_CONTROL_AWB_MODE_SHADE : Int = 8

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_AWB_MODE_TWILIGHT>
pub const CameraMetadata_CONTROL_AWB_MODE_TWILIGHT : Int = 7

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_AWB_MODE_WARM_FLUORESCENT>
pub const CameraMetadata_CONTROL_AWB_MODE_WARM_FLUORESCENT : Int = 4

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_AWB_STATE_CONVERGED>
pub const CameraMetadata_CONTROL_AWB_STATE_CONVERGED : Int = 2

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_AWB_STATE_INACTIVE>
pub const CameraMetadata_CONTROL_AWB_STATE_INACTIVE : Int = 0

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_AWB_STATE_LOCKED>
pub const CameraMetadata_CONTROL_AWB_STATE_LOCKED : Int = 3

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_AWB_STATE_SEARCHING>
pub const CameraMetadata_CONTROL_AWB_STATE_SEARCHING : Int = 1

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_CAPTURE_INTENT_CUSTOM>
pub const CameraMetadata_CONTROL_CAPTURE_INTENT_CUSTOM : Int = 0

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_CAPTURE_INTENT_MANUAL>
pub const CameraMetadata_CONTROL_CAPTURE_INTENT_MANUAL : Int = 6

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_CAPTURE_INTENT_MOTION_TRACKING>
pub const CameraMetadata_CONTROL_CAPTURE_INTENT_MOTION_TRACKING : Int = 7

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_CAPTURE_INTENT_PREVIEW>
pub const CameraMetadata_CONTROL_CAPTURE_INTENT_PREVIEW : Int = 1

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_CAPTURE_INTENT_STILL_CAPTURE>
pub const CameraMetadata_CONTROL_CAPTURE_INTENT_STILL_CAPTURE : Int = 2

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_CAPTURE_INTENT_VIDEO_RECORD>
pub const CameraMetadata_CONTROL_CAPTURE_INTENT_VIDEO_RECORD : Int = 3

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_CAPTURE_INTENT_VIDEO_SNAPSHOT>
pub const CameraMetadata_CONTROL_CAPTURE_INTENT_VIDEO_SNAPSHOT : Int = 4

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_CAPTURE_INTENT_ZERO_SHUTTER_LAG>
pub const CameraMetadata_CONTROL_CAPTURE_INTENT_ZERO_SHUTTER_LAG : Int = 5

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_EFFECT_MODE_AQUA>
pub const CameraMetadata_CONTROL_EFFECT_MODE_AQUA : Int = 8

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_EFFECT_MODE_BLACKBOARD>
pub const CameraMetadata_CONTROL_EFFECT_MODE_BLACKBOARD : Int = 7

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_EFFECT_MODE_MONO>
pub const CameraMetadata_CONTROL_EFFECT_MODE_MONO : Int = 1

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_EFFECT_MODE_NEGATIVE>
pub const CameraMetadata_CONTROL_EFFECT_MODE_NEGATIVE : Int = 2

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_EFFECT_MODE_OFF>
pub const CameraMetadata_CONTROL_EFFECT_MODE_OFF : Int = 0

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_EFFECT_MODE_POSTERIZE>
pub const CameraMetadata_CONTROL_EFFECT_MODE_POSTERIZE : Int = 5

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_EFFECT_MODE_SEPIA>
pub const CameraMetadata_CONTROL_EFFECT_MODE_SEPIA : Int = 4

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_EFFECT_MODE_SOLARIZE>
pub const CameraMetadata_CONTROL_EFFECT_MODE_SOLARIZE : Int = 3

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_EFFECT_MODE_WHITEBOARD>
pub const CameraMetadata_CONTROL_EFFECT_MODE_WHITEBOARD : Int = 6

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_EXTENDED_SCENE_MODE_BOKEH_CONTINUOUS>
pub const CameraMetadata_CONTROL_EXTENDED_SCENE_MODE_BOKEH_CONTINUOUS : Int = 2

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_EXTENDED_SCENE_MODE_BOKEH_STILL_CAPTURE>
pub const CameraMetadata_CONTROL_EXTENDED_SCENE_MODE_BOKEH_STILL_CAPTURE : Int = 1

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_EXTENDED_SCENE_MODE_DISABLED>
pub const CameraMetadata_CONTROL_EXTENDED_SCENE_MODE_DISABLED : Int = 0

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_LOW_LIGHT_BOOST_STATE_ACTIVE>
pub const CameraMetadata_CONTROL_LOW_LIGHT_BOOST_STATE_ACTIVE : Int = 1

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_LOW_LIGHT_BOOST_STATE_INACTIVE>
pub const CameraMetadata_CONTROL_LOW_LIGHT_BOOST_STATE_INACTIVE : Int = 0

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_MODE_AUTO>
pub const CameraMetadata_CONTROL_MODE_AUTO : Int = 1

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_MODE_OFF>
pub const CameraMetadata_CONTROL_MODE_OFF : Int = 0

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_MODE_OFF_KEEP_STATE>
pub const CameraMetadata_CONTROL_MODE_OFF_KEEP_STATE : Int = 3

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_MODE_USE_EXTENDED_SCENE_MODE>
pub const CameraMetadata_CONTROL_MODE_USE_EXTENDED_SCENE_MODE : Int = 4

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_MODE_USE_SCENE_MODE>
pub const CameraMetadata_CONTROL_MODE_USE_SCENE_MODE : Int = 2

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_SCENE_MODE_ACTION>
pub const CameraMetadata_CONTROL_SCENE_MODE_ACTION : Int = 2

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_SCENE_MODE_BARCODE>
pub const CameraMetadata_CONTROL_SCENE_MODE_BARCODE : Int = 16

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_SCENE_MODE_BEACH>
pub const CameraMetadata_CONTROL_SCENE_MODE_BEACH : Int = 8

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_SCENE_MODE_CANDLELIGHT>
pub const CameraMetadata_CONTROL_SCENE_MODE_CANDLELIGHT : Int = 15

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_SCENE_MODE_DISABLED>
pub const CameraMetadata_CONTROL_SCENE_MODE_DISABLED : Int = 0

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_SCENE_MODE_FACE_PRIORITY>
pub const CameraMetadata_CONTROL_SCENE_MODE_FACE_PRIORITY : Int = 1

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_SCENE_MODE_FIREWORKS>
pub const CameraMetadata_CONTROL_SCENE_MODE_FIREWORKS : Int = 12

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_SCENE_MODE_HDR>
pub const CameraMetadata_CONTROL_SCENE_MODE_HDR : Int = 18

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_SCENE_MODE_HIGH_SPEED_VIDEO>
pub const CameraMetadata_CONTROL_SCENE_MODE_HIGH_SPEED_VIDEO : Int = 17

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_SCENE_MODE_LANDSCAPE>
pub const CameraMetadata_CONTROL_SCENE_MODE_LANDSCAPE : Int = 4

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_SCENE_MODE_NIGHT>
pub const CameraMetadata_CONTROL_SCENE_MODE_NIGHT : Int = 5

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_SCENE_MODE_NIGHT_PORTRAIT>
pub const CameraMetadata_CONTROL_SCENE_MODE_NIGHT_PORTRAIT : Int = 6

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_SCENE_MODE_PARTY>
pub const CameraMetadata_CONTROL_SCENE_MODE_PARTY : Int = 14

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_SCENE_MODE_PORTRAIT>
pub const CameraMetadata_CONTROL_SCENE_MODE_PORTRAIT : Int = 3

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_SCENE_MODE_SNOW>
pub const CameraMetadata_CONTROL_SCENE_MODE_SNOW : Int = 9

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_SCENE_MODE_SPORTS>
pub const CameraMetadata_CONTROL_SCENE_MODE_SPORTS : Int = 13

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_SCENE_MODE_STEADYPHOTO>
pub const CameraMetadata_CONTROL_SCENE_MODE_STEADYPHOTO : Int = 11

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_SCENE_MODE_SUNSET>
pub const CameraMetadata_CONTROL_SCENE_MODE_SUNSET : Int = 10

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_SCENE_MODE_THEATRE>
pub const CameraMetadata_CONTROL_SCENE_MODE_THEATRE : Int = 7

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_SETTINGS_OVERRIDE_OFF>
pub const CameraMetadata_CONTROL_SETTINGS_OVERRIDE_OFF : Int = 0

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_SETTINGS_OVERRIDE_ZOOM>
pub const CameraMetadata_CONTROL_SETTINGS_OVERRIDE_ZOOM : Int = 1

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_VIDEO_STABILIZATION_MODE_OFF>
pub const CameraMetadata_CONTROL_VIDEO_STABILIZATION_MODE_OFF : Int = 0

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_VIDEO_STABILIZATION_MODE_ON>
pub const CameraMetadata_CONTROL_VIDEO_STABILIZATION_MODE_ON : Int = 1

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#CONTROL_VIDEO_STABILIZATION_MODE_PREVIEW_STABILIZATION>
pub const CameraMetadata_CONTROL_VIDEO_STABILIZATION_MODE_PREVIEW_STABILIZATION : Int = 2

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#DISTORTION_CORRECTION_MODE_FAST>
pub const CameraMetadata_DISTORTION_CORRECTION_MODE_FAST : Int = 1

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#DISTORTION_CORRECTION_MODE_HIGH_QUALITY>
pub const CameraMetadata_DISTORTION_CORRECTION_MODE_HIGH_QUALITY : Int = 2

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#DISTORTION_CORRECTION_MODE_OFF>
pub const CameraMetadata_DISTORTION_CORRECTION_MODE_OFF : Int = 0

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#EDGE_MODE_FAST>
pub const CameraMetadata_EDGE_MODE_FAST : Int = 1

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#EDGE_MODE_HIGH_QUALITY>
pub const CameraMetadata_EDGE_MODE_HIGH_QUALITY : Int = 2

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#EDGE_MODE_OFF>
pub const CameraMetadata_EDGE_MODE_OFF : Int = 0

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#EDGE_MODE_ZERO_SHUTTER_LAG>
pub const CameraMetadata_EDGE_MODE_ZERO_SHUTTER_LAG : Int = 3

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#FLASH_MODE_OFF>
pub const CameraMetadata_FLASH_MODE_OFF : Int = 0

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#FLASH_MODE_SINGLE>
pub const CameraMetadata_FLASH_MODE_SINGLE : Int = 1

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#FLASH_MODE_TORCH>
pub const CameraMetadata_FLASH_MODE_TORCH : Int = 2

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#FLASH_STATE_CHARGING>
pub const CameraMetadata_FLASH_STATE_CHARGING : Int = 1

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#FLASH_STATE_FIRED>
pub const CameraMetadata_FLASH_STATE_FIRED : Int = 3

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#FLASH_STATE_PARTIAL>
pub const CameraMetadata_FLASH_STATE_PARTIAL : Int = 4

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#FLASH_STATE_READY>
pub const CameraMetadata_FLASH_STATE_READY : Int = 2

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#FLASH_STATE_UNAVAILABLE>
pub const CameraMetadata_FLASH_STATE_UNAVAILABLE : Int = 0

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#HOT_PIXEL_MODE_FAST>
pub const CameraMetadata_HOT_PIXEL_MODE_FAST : Int = 1

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#HOT_PIXEL_MODE_HIGH_QUALITY>
pub const CameraMetadata_HOT_PIXEL_MODE_HIGH_QUALITY : Int = 2

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#HOT_PIXEL_MODE_OFF>
pub const CameraMetadata_HOT_PIXEL_MODE_OFF : Int = 0

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#INFO_SUPPORTED_HARDWARE_LEVEL_3>
pub const CameraMetadata_INFO_SUPPORTED_HARDWARE_LEVEL_3 : Int = 3

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#INFO_SUPPORTED_HARDWARE_LEVEL_EXTERNAL>
pub const CameraMetadata_INFO_SUPPORTED_HARDWARE_LEVEL_EXTERNAL : Int = 4

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#INFO_SUPPORTED_HARDWARE_LEVEL_FULL>
pub const CameraMetadata_INFO_SUPPORTED_HARDWARE_LEVEL_FULL : Int = 1

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#INFO_SUPPORTED_HARDWARE_LEVEL_LEGACY>
pub const CameraMetadata_INFO_SUPPORTED_HARDWARE_LEVEL_LEGACY : Int = 2

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#INFO_SUPPORTED_HARDWARE_LEVEL_LIMITED>
pub const CameraMetadata_INFO_SUPPORTED_HARDWARE_LEVEL_LIMITED : Int = 0

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#LENS_FACING_BACK>
pub const CameraMetadata_LENS_FACING_BACK : Int = 1

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#LENS_FACING_EXTERNAL>
pub const CameraMetadata_LENS_FACING_EXTERNAL : Int = 2

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#LENS_FACING_FRONT>
pub const CameraMetadata_LENS_FACING_FRONT : Int = 0

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#LENS_INFO_FOCUS_DISTANCE_CALIBRATION_APPROXIMATE>
pub const CameraMetadata_LENS_INFO_FOCUS_DISTANCE_CALIBRATION_APPROXIMATE : Int = 1

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#LENS_INFO_FOCUS_DISTANCE_CALIBRATION_CALIBRATED>
pub const CameraMetadata_LENS_INFO_FOCUS_DISTANCE_CALIBRATION_CALIBRATED : Int = 2

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#LENS_INFO_FOCUS_DISTANCE_CALIBRATION_UNCALIBRATED>
pub const CameraMetadata_LENS_INFO_FOCUS_DISTANCE_CALIBRATION_UNCALIBRATED : Int = 0

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#LENS_OPTICAL_STABILIZATION_MODE_OFF>
pub const CameraMetadata_LENS_OPTICAL_STABILIZATION_MODE_OFF : Int = 0

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#LENS_OPTICAL_STABILIZATION_MODE_ON>
pub const CameraMetadata_LENS_OPTICAL_STABILIZATION_MODE_ON : Int = 1

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#LENS_POSE_REFERENCE_AUTOMOTIVE>
pub const CameraMetadata_LENS_POSE_REFERENCE_AUTOMOTIVE : Int = 3

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#LENS_POSE_REFERENCE_GYROSCOPE>
pub const CameraMetadata_LENS_POSE_REFERENCE_GYROSCOPE : Int = 1

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#LENS_POSE_REFERENCE_PRIMARY_CAMERA>
pub const CameraMetadata_LENS_POSE_REFERENCE_PRIMARY_CAMERA : Int = 0

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#LENS_POSE_REFERENCE_UNDEFINED>
pub const CameraMetadata_LENS_POSE_REFERENCE_UNDEFINED : Int = 2

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#LENS_STATE_MOVING>
pub const CameraMetadata_LENS_STATE_MOVING : Int = 1

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#LENS_STATE_STATIONARY>
pub const CameraMetadata_LENS_STATE_STATIONARY : Int = 0

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#LOGICAL_MULTI_CAMERA_SENSOR_SYNC_TYPE_APPROXIMATE>
pub const CameraMetadata_LOGICAL_MULTI_CAMERA_SENSOR_SYNC_TYPE_APPROXIMATE : Int = 0

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#LOGICAL_MULTI_CAMERA_SENSOR_SYNC_TYPE_CALIBRATED>
pub const CameraMetadata_LOGICAL_MULTI_CAMERA_SENSOR_SYNC_TYPE_CALIBRATED : Int = 1

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#NOISE_REDUCTION_MODE_FAST>
pub const CameraMetadata_NOISE_REDUCTION_MODE_FAST : Int = 1

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#NOISE_REDUCTION_MODE_HIGH_QUALITY>
pub const CameraMetadata_NOISE_REDUCTION_MODE_HIGH_QUALITY : Int = 2

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#NOISE_REDUCTION_MODE_MINIMAL>
pub const CameraMetadata_NOISE_REDUCTION_MODE_MINIMAL : Int = 3

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#NOISE_REDUCTION_MODE_OFF>
pub const CameraMetadata_NOISE_REDUCTION_MODE_OFF : Int = 0

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#NOISE_REDUCTION_MODE_ZERO_SHUTTER_LAG>
pub const CameraMetadata_NOISE_REDUCTION_MODE_ZERO_SHUTTER_LAG : Int = 4

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#REQUEST_AVAILABLE_CAPABILITIES_BACKWARD_COMPATIBLE>
pub const CameraMetadata_REQUEST_AVAILABLE_CAPABILITIES_BACKWARD_COMPATIBLE : Int = 0

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#REQUEST_AVAILABLE_CAPABILITIES_BURST_CAPTURE>
pub const CameraMetadata_REQUEST_AVAILABLE_CAPABILITIES_BURST_CAPTURE : Int = 6

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#REQUEST_AVAILABLE_CAPABILITIES_COLOR_SPACE_PROFILES>
pub const CameraMetadata_REQUEST_AVAILABLE_CAPABILITIES_COLOR_SPACE_PROFILES : Int = 20

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#REQUEST_AVAILABLE_CAPABILITIES_CONSTRAINED_HIGH_SPEED_VIDEO>
pub const CameraMetadata_REQUEST_AVAILABLE_CAPABILITIES_CONSTRAINED_HIGH_SPEED_VIDEO : Int = 9

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#REQUEST_AVAILABLE_CAPABILITIES_DEPTH_OUTPUT>
pub const CameraMetadata_REQUEST_AVAILABLE_CAPABILITIES_DEPTH_OUTPUT : Int = 8

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#REQUEST_AVAILABLE_CAPABILITIES_DYNAMIC_RANGE_TEN_BIT>
pub const CameraMetadata_REQUEST_AVAILABLE_CAPABILITIES_DYNAMIC_RANGE_TEN_BIT : Int = 18

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#REQUEST_AVAILABLE_CAPABILITIES_LOGICAL_MULTI_CAMERA>
pub const CameraMetadata_REQUEST_AVAILABLE_CAPABILITIES_LOGICAL_MULTI_CAMERA : Int = 11

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#REQUEST_AVAILABLE_CAPABILITIES_MANUAL_POST_PROCESSING>
pub const CameraMetadata_REQUEST_AVAILABLE_CAPABILITIES_MANUAL_POST_PROCESSING : Int = 2

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#REQUEST_AVAILABLE_CAPABILITIES_MANUAL_SENSOR>
pub const CameraMetadata_REQUEST_AVAILABLE_CAPABILITIES_MANUAL_SENSOR : Int = 1

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#REQUEST_AVAILABLE_CAPABILITIES_MONOCHROME>
pub const CameraMetadata_REQUEST_AVAILABLE_CAPABILITIES_MONOCHROME : Int = 12

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#REQUEST_AVAILABLE_CAPABILITIES_MOTION_TRACKING>
pub const CameraMetadata_REQUEST_AVAILABLE_CAPABILITIES_MOTION_TRACKING : Int = 10

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#REQUEST_AVAILABLE_CAPABILITIES_OFFLINE_PROCESSING>
pub const CameraMetadata_REQUEST_AVAILABLE_CAPABILITIES_OFFLINE_PROCESSING : Int = 15

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#REQUEST_AVAILABLE_CAPABILITIES_PRIVATE_REPROCESSING>
pub const CameraMetadata_REQUEST_AVAILABLE_CAPABILITIES_PRIVATE_REPROCESSING : Int = 4

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#REQUEST_AVAILABLE_CAPABILITIES_RAW>
pub const CameraMetadata_REQUEST_AVAILABLE_CAPABILITIES_RAW : Int = 3

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#REQUEST_AVAILABLE_CAPABILITIES_READ_SENSOR_SETTINGS>
pub const CameraMetadata_REQUEST_AVAILABLE_CAPABILITIES_READ_SENSOR_SETTINGS : Int = 5

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#REQUEST_AVAILABLE_CAPABILITIES_REMOSAIC_REPROCESSING>
pub const CameraMetadata_REQUEST_AVAILABLE_CAPABILITIES_REMOSAIC_REPROCESSING : Int = 17

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#REQUEST_AVAILABLE_CAPABILITIES_SECURE_IMAGE_DATA>
pub const CameraMetadata_REQUEST_AVAILABLE_CAPABILITIES_SECURE_IMAGE_DATA : Int = 13

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#REQUEST_AVAILABLE_CAPABILITIES_STREAM_USE_CASE>
pub const CameraMetadata_REQUEST_AVAILABLE_CAPABILITIES_STREAM_USE_CASE : Int = 19

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#REQUEST_AVAILABLE_CAPABILITIES_SYSTEM_CAMERA>
pub const CameraMetadata_REQUEST_AVAILABLE_CAPABILITIES_SYSTEM_CAMERA : Int = 14

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#REQUEST_AVAILABLE_CAPABILITIES_ULTRA_HIGH_RESOLUTION_SENSOR>
pub const CameraMetadata_REQUEST_AVAILABLE_CAPABILITIES_ULTRA_HIGH_RESOLUTION_SENSOR : Int = 16

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#REQUEST_AVAILABLE_CAPABILITIES_YUV_REPROCESSING>
pub const CameraMetadata_REQUEST_AVAILABLE_CAPABILITIES_YUV_REPROCESSING : Int = 7

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#SCALER_AVAILABLE_STREAM_USE_CASES_CROPPED_RAW>
pub const CameraMetadata_SCALER_AVAILABLE_STREAM_USE_CASES_CROPPED_RAW : Int = 6

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#SCALER_AVAILABLE_STREAM_USE_CASES_DEFAULT>
pub const CameraMetadata_SCALER_AVAILABLE_STREAM_USE_CASES_DEFAULT : Int = 0

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#SCALER_AVAILABLE_STREAM_USE_CASES_PREVIEW>
pub const CameraMetadata_SCALER_AVAILABLE_STREAM_USE_CASES_PREVIEW : Int = 1

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#SCALER_AVAILABLE_STREAM_USE_CASES_PREVIEW_VIDEO_STILL>
pub const CameraMetadata_SCALER_AVAILABLE_STREAM_USE_CASES_PREVIEW_VIDEO_STILL : Int = 4

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#SCALER_AVAILABLE_STREAM_USE_CASES_STILL_CAPTURE>
pub const CameraMetadata_SCALER_AVAILABLE_STREAM_USE_CASES_STILL_CAPTURE : Int = 2

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#SCALER_AVAILABLE_STREAM_USE_CASES_VIDEO_CALL>
pub const CameraMetadata_SCALER_AVAILABLE_STREAM_USE_CASES_VIDEO_CALL : Int = 5

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#SCALER_AVAILABLE_STREAM_USE_CASES_VIDEO_RECORD>
pub const CameraMetadata_SCALER_AVAILABLE_STREAM_USE_CASES_VIDEO_RECORD : Int = 3

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#SCALER_CROPPING_TYPE_CENTER_ONLY>
pub const CameraMetadata_SCALER_CROPPING_TYPE_CENTER_ONLY : Int = 0

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#SCALER_CROPPING_TYPE_FREEFORM>
pub const CameraMetadata_SCALER_CROPPING_TYPE_FREEFORM : Int = 1

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#SCALER_ROTATE_AND_CROP_180>
pub const CameraMetadata_SCALER_ROTATE_AND_CROP_180 : Int = 2

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#SCALER_ROTATE_AND_CROP_270>
pub const CameraMetadata_SCALER_ROTATE_AND_CROP_270 : Int = 3

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#SCALER_ROTATE_AND_CROP_90>
pub const CameraMetadata_SCALER_ROTATE_AND_CROP_90 : Int = 1

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#SCALER_ROTATE_AND_CROP_AUTO>
pub const CameraMetadata_SCALER_ROTATE_AND_CROP_AUTO : Int = 4

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#SCALER_ROTATE_AND_CROP_NONE>
pub const CameraMetadata_SCALER_ROTATE_AND_CROP_NONE : Int = 0

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#SENSOR_INFO_COLOR_FILTER_ARRANGEMENT_BGGR>
pub const CameraMetadata_SENSOR_INFO_COLOR_FILTER_ARRANGEMENT_BGGR : Int = 3

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#SENSOR_INFO_COLOR_FILTER_ARRANGEMENT_GBRG>
pub const CameraMetadata_SENSOR_INFO_COLOR_FILTER_ARRANGEMENT_GBRG : Int = 2

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#SENSOR_INFO_COLOR_FILTER_ARRANGEMENT_GRBG>
pub const CameraMetadata_SENSOR_INFO_COLOR_FILTER_ARRANGEMENT_GRBG : Int = 1

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#SENSOR_INFO_COLOR_FILTER_ARRANGEMENT_MONO>
pub const CameraMetadata_SENSOR_INFO_COLOR_FILTER_ARRANGEMENT_MONO : Int = 5

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#SENSOR_INFO_COLOR_FILTER_ARRANGEMENT_NIR>
pub const CameraMetadata_SENSOR_INFO_COLOR_FILTER_ARRANGEMENT_NIR : Int = 6

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#SENSOR_INFO_COLOR_FILTER_ARRANGEMENT_RGB>
pub const CameraMetadata_SENSOR_INFO_COLOR_FILTER_ARRANGEMENT_RGB : Int = 4

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#SENSOR_INFO_COLOR_FILTER_ARRANGEMENT_RGGB>
pub const CameraMetadata_SENSOR_INFO_COLOR_FILTER_ARRANGEMENT_RGGB : Int = 0

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#SENSOR_INFO_TIMESTAMP_SOURCE_REALTIME>
pub const CameraMetadata_SENSOR_INFO_TIMESTAMP_SOURCE_REALTIME : Int = 1

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#SENSOR_INFO_TIMESTAMP_SOURCE_UNKNOWN>
pub const CameraMetadata_SENSOR_INFO_TIMESTAMP_SOURCE_UNKNOWN : Int = 0

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#SENSOR_PIXEL_MODE_DEFAULT>
pub const CameraMetadata_SENSOR_PIXEL_MODE_DEFAULT : Int = 0

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#SENSOR_PIXEL_MODE_MAXIMUM_RESOLUTION>
pub const CameraMetadata_SENSOR_PIXEL_MODE_MAXIMUM_RESOLUTION : Int = 1

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#SENSOR_READOUT_TIMESTAMP_HARDWARE>
pub const CameraMetadata_SENSOR_READOUT_TIMESTAMP_HARDWARE : Int = 1

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#SENSOR_READOUT_TIMESTAMP_NOT_SUPPORTED>
pub const CameraMetadata_SENSOR_READOUT_TIMESTAMP_NOT_SUPPORTED : Int = 0

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#SENSOR_REFERENCE_ILLUMINANT1_CLOUDY_WEATHER>
pub const CameraMetadata_SENSOR_REFERENCE_ILLUMINANT1_CLOUDY_WEATHER : Int = 10

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#SENSOR_REFERENCE_ILLUMINANT1_COOL_WHITE_FLUORESCENT>
pub const CameraMetadata_SENSOR_REFERENCE_ILLUMINANT1_COOL_WHITE_FLUORESCENT : Int = 14

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#SENSOR_REFERENCE_ILLUMINANT1_D50>
pub const CameraMetadata_SENSOR_REFERENCE_ILLUMINANT1_D50 : Int = 23

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#SENSOR_REFERENCE_ILLUMINANT1_D55>
pub const CameraMetadata_SENSOR_REFERENCE_ILLUMINANT1_D55 : Int = 20

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#SENSOR_REFERENCE_ILLUMINANT1_D65>
pub const CameraMetadata_SENSOR_REFERENCE_ILLUMINANT1_D65 : Int = 21

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#SENSOR_REFERENCE_ILLUMINANT1_D75>
pub const CameraMetadata_SENSOR_REFERENCE_ILLUMINANT1_D75 : Int = 22

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#SENSOR_REFERENCE_ILLUMINANT1_DAYLIGHT>
pub const CameraMetadata_SENSOR_REFERENCE_ILLUMINANT1_DAYLIGHT : Int = 1

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#SENSOR_REFERENCE_ILLUMINANT1_DAYLIGHT_FLUORESCENT>
pub const CameraMetadata_SENSOR_REFERENCE_ILLUMINANT1_DAYLIGHT_FLUORESCENT : Int = 12

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#SENSOR_REFERENCE_ILLUMINANT1_DAY_WHITE_FLUORESCENT>
pub const CameraMetadata_SENSOR_REFERENCE_ILLUMINANT1_DAY_WHITE_FLUORESCENT : Int = 13

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#SENSOR_REFERENCE_ILLUMINANT1_FINE_WEATHER>
pub const CameraMetadata_SENSOR_REFERENCE_ILLUMINANT1_FINE_WEATHER : Int = 9

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#SENSOR_REFERENCE_ILLUMINANT1_FLASH>
pub const CameraMetadata_SENSOR_REFERENCE_ILLUMINANT1_FLASH : Int = 4

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#SENSOR_REFERENCE_ILLUMINANT1_FLUORESCENT>
pub const CameraMetadata_SENSOR_REFERENCE_ILLUMINANT1_FLUORESCENT : Int = 2

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#SENSOR_REFERENCE_ILLUMINANT1_ISO_STUDIO_TUNGSTEN>
pub const CameraMetadata_SENSOR_REFERENCE_ILLUMINANT1_ISO_STUDIO_TUNGSTEN : Int = 24

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#SENSOR_REFERENCE_ILLUMINANT1_SHADE>
pub const CameraMetadata_SENSOR_REFERENCE_ILLUMINANT1_SHADE : Int = 11

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#SENSOR_REFERENCE_ILLUMINANT1_STANDARD_A>
pub const CameraMetadata_SENSOR_REFERENCE_ILLUMINANT1_STANDARD_A : Int = 17

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#SENSOR_REFERENCE_ILLUMINANT1_STANDARD_B>
pub const CameraMetadata_SENSOR_REFERENCE_ILLUMINANT1_STANDARD_B : Int = 18

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#SENSOR_REFERENCE_ILLUMINANT1_STANDARD_C>
pub const CameraMetadata_SENSOR_REFERENCE_ILLUMINANT1_STANDARD_C : Int = 19

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#SENSOR_REFERENCE_ILLUMINANT1_TUNGSTEN>
pub const CameraMetadata_SENSOR_REFERENCE_ILLUMINANT1_TUNGSTEN : Int = 3

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#SENSOR_REFERENCE_ILLUMINANT1_WHITE_FLUORESCENT>
pub const CameraMetadata_SENSOR_REFERENCE_ILLUMINANT1_WHITE_FLUORESCENT : Int = 15

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#SENSOR_TEST_PATTERN_MODE_COLOR_BARS>
pub const CameraMetadata_SENSOR_TEST_PATTERN_MODE_COLOR_BARS : Int = 2

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#SENSOR_TEST_PATTERN_MODE_COLOR_BARS_FADE_TO_GRAY>
pub const CameraMetadata_SENSOR_TEST_PATTERN_MODE_COLOR_BARS_FADE_TO_GRAY : Int = 3

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#SENSOR_TEST_PATTERN_MODE_CUSTOM1>
pub const CameraMetadata_SENSOR_TEST_PATTERN_MODE_CUSTOM1 : Int = 256

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#SENSOR_TEST_PATTERN_MODE_OFF>
pub const CameraMetadata_SENSOR_TEST_PATTERN_MODE_OFF : Int = 0

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#SENSOR_TEST_PATTERN_MODE_PN9>
pub const CameraMetadata_SENSOR_TEST_PATTERN_MODE_PN9 : Int = 4

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#SENSOR_TEST_PATTERN_MODE_SOLID_COLOR>
pub const CameraMetadata_SENSOR_TEST_PATTERN_MODE_SOLID_COLOR : Int = 1

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#SHADING_MODE_FAST>
pub const CameraMetadata_SHADING_MODE_FAST : Int = 1

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#SHADING_MODE_HIGH_QUALITY>
pub const CameraMetadata_SHADING_MODE_HIGH_QUALITY : Int = 2

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#SHADING_MODE_OFF>
pub const CameraMetadata_SHADING_MODE_OFF : Int = 0

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#STATISTICS_FACE_DETECT_MODE_FULL>
pub const CameraMetadata_STATISTICS_FACE_DETECT_MODE_FULL : Int = 2

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#STATISTICS_FACE_DETECT_MODE_OFF>
pub const CameraMetadata_STATISTICS_FACE_DETECT_MODE_OFF : Int = 0

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#STATISTICS_FACE_DETECT_MODE_SIMPLE>
pub const CameraMetadata_STATISTICS_FACE_DETECT_MODE_SIMPLE : Int = 1

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#STATISTICS_LENS_SHADING_MAP_MODE_OFF>
pub const CameraMetadata_STATISTICS_LENS_SHADING_MAP_MODE_OFF : Int = 0

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#STATISTICS_LENS_SHADING_MAP_MODE_ON>
pub const CameraMetadata_STATISTICS_LENS_SHADING_MAP_MODE_ON : Int = 1

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#STATISTICS_OIS_DATA_MODE_OFF>
pub const CameraMetadata_STATISTICS_OIS_DATA_MODE_OFF : Int = 0

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#STATISTICS_OIS_DATA_MODE_ON>
pub const CameraMetadata_STATISTICS_OIS_DATA_MODE_ON : Int = 1

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#STATISTICS_SCENE_FLICKER_50HZ>
pub const CameraMetadata_STATISTICS_SCENE_FLICKER_50HZ : Int = 1

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#STATISTICS_SCENE_FLICKER_60HZ>
pub const CameraMetadata_STATISTICS_SCENE_FLICKER_60HZ : Int = 2

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#STATISTICS_SCENE_FLICKER_NONE>
pub const CameraMetadata_STATISTICS_SCENE_FLICKER_NONE : Int = 0

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#SYNC_MAX_LATENCY_PER_FRAME_CONTROL>
pub const CameraMetadata_SYNC_MAX_LATENCY_PER_FRAME_CONTROL : Int = 0

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#SYNC_MAX_LATENCY_UNKNOWN>
pub const CameraMetadata_SYNC_MAX_LATENCY_UNKNOWN : Int = -1

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#TONEMAP_MODE_CONTRAST_CURVE>
pub const CameraMetadata_TONEMAP_MODE_CONTRAST_CURVE : Int = 0

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#TONEMAP_MODE_FAST>
pub const CameraMetadata_TONEMAP_MODE_FAST : Int = 1

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#TONEMAP_MODE_GAMMA_VALUE>
pub const CameraMetadata_TONEMAP_MODE_GAMMA_VALUE : Int = 3

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#TONEMAP_MODE_HIGH_QUALITY>
pub const CameraMetadata_TONEMAP_MODE_HIGH_QUALITY : Int = 2

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#TONEMAP_MODE_PRESET_CURVE>
pub const CameraMetadata_TONEMAP_MODE_PRESET_CURVE : Int = 4

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#TONEMAP_PRESET_CURVE_REC709>
pub const CameraMetadata_TONEMAP_PRESET_CURVE_REC709 : Int = 1

/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#TONEMAP_PRESET_CURVE_SRGB>
pub const CameraMetadata_TONEMAP_PRESET_CURVE_SRGB : Int = 0

let m_camera_metadata__keys : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/hardware/camera2/CameraMetadata", b"getKeys", b"()Ljava/util/List;", false)
/// signature: ()Ljava/util/List<TTKey;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraMetadata#getKeys()>
pub fn[TTKey] CameraMetadata::keys(self : CameraMetadata[TTKey]) -> @JavaUtil.List[TTKey] {
  let value = m_camera_metadata__keys.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

pub fn[T : @JniRuntime.JavaObject, TTKey] CameraMetadata::cast(obj : T) -> CameraMetadata[TTKey]? {
  @JniRuntime.cast(obj.as_jobject())
}

