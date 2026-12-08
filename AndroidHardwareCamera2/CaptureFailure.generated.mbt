///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureFailure>
/// java: android.hardware.camera2.CaptureFailure
pub struct CaptureFailure(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CaptureFailure with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CaptureFailure with fn from_jobject(obj) {
  CaptureFailure(obj)
}

///|
pub impl @JniRuntime.JavaObject for CaptureFailure with fn static_class_name() {
  Some(b"android/hardware/camera2/CaptureFailure")
}

///|
pub impl Eq for CaptureFailure with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CaptureFailure with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CaptureFailure with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CaptureFailure with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CaptureFailure with Eq::{equal, not_equal}

///|
pub extend CaptureFailure with Hash::{hash_combine, hash}

///|
pub extend CaptureFailure with Show::{output, to_string}

///|
pub impl @debug.Debug for CaptureFailure with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CaptureFailure",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CaptureFailure with @debug.Debug::{to_repr}

///|
pub(open) trait IsCaptureFailure {
  fn as_capture_failure(Self) -> CaptureFailure
}

///|
pub impl IsCaptureFailure for CaptureFailure with fn as_capture_failure(self) {
  self
}

///|
pub extend CaptureFailure with IsCaptureFailure::{as_capture_failure}

///|
pub impl @JavaLang.IsObject for CaptureFailure with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CaptureFailure with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureFailure#REASON_ERROR>
pub const CaptureFailure_REASON_ERROR : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureFailure#REASON_FLUSHED>
pub const CaptureFailure_REASON_FLUSHED : Int32 = 1

///|
let m_capture_failure__frame_number : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CaptureFailure", b"getFrameNumber", b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureFailure#getFrameNumber()>
pub fn CaptureFailure::frame_number(self : CaptureFailure) -> Int64 {
  let value = m_capture_failure__frame_number.invoke_i64_0(self.0)
  value
}

///|
let m_capture_failure__physical_camera_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CaptureFailure", b"getPhysicalCameraId", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureFailure#getPhysicalCameraId()>
pub fn CaptureFailure::physical_camera_id(
  self : CaptureFailure,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_capture_failure__physical_camera_id.invoke_string_0(self.0)
  value
}

///|
pub fn CaptureFailure::physical_camera_id_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_capture_failure__reason : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CaptureFailure", b"getReason", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureFailure#getReason()>
pub fn CaptureFailure::reason(self : CaptureFailure) -> Int32 {
  let value = m_capture_failure__reason.invoke_i32_0(self.0)
  value
}

///|
let m_capture_failure__request : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CaptureFailure", b"getRequest", b"()Landroid/hardware/camera2/CaptureRequest;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureFailure#getRequest()>
pub fn CaptureFailure::request(self : CaptureFailure) -> CaptureRequest {
  let value = m_capture_failure__request.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      CaptureRequest::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureRequest::from_jobject(obj)
  }
}

///|
let m_capture_failure__sequence_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CaptureFailure", b"getSequenceId", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureFailure#getSequenceId()>
pub fn CaptureFailure::sequence_id(self : CaptureFailure) -> Int32 {
  let value = m_capture_failure__sequence_id.invoke_i32_0(self.0)
  value
}

///|
let m_capture_failure__was_image_captured : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CaptureFailure", b"wasImageCaptured", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureFailure#wasImageCaptured()>
pub fn CaptureFailure::was_image_captured(self : CaptureFailure) -> Bool {
  let value = m_capture_failure__was_image_captured.invoke_bool_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] CaptureFailure::cast(
  obj : T,
) -> CaptureFailure? {
  @JniRuntime.cast(obj.as_jobject())
}
