///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraDevice.CameraDeviceSetup>
/// java: android.hardware.camera2.CameraDevice$CameraDeviceSetup
pub struct CameraDevice_CameraDeviceSetup(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CameraDevice_CameraDeviceSetup with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CameraDevice_CameraDeviceSetup with fn from_jobject(
  obj,
) {
  CameraDevice_CameraDeviceSetup(obj)
}

///|
pub impl @JniRuntime.JavaObject for CameraDevice_CameraDeviceSetup with fn static_class_name() {
  Some(b"android/hardware/camera2/CameraDevice$CameraDeviceSetup")
}

///|
pub impl Eq for CameraDevice_CameraDeviceSetup with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CameraDevice_CameraDeviceSetup with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CameraDevice_CameraDeviceSetup with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CameraDevice_CameraDeviceSetup with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CameraDevice_CameraDeviceSetup with Eq::{equal, not_equal}

///|
pub extend CameraDevice_CameraDeviceSetup with Hash::{hash_combine, hash}

///|
pub extend CameraDevice_CameraDeviceSetup with Show::{output, to_string}

///|
pub impl @debug.Debug for CameraDevice_CameraDeviceSetup with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CameraDevice_CameraDeviceSetup",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CameraDevice_CameraDeviceSetup with @debug.Debug::{to_repr}

///|
pub(open) trait IsCameraDevice_CameraDeviceSetup {
  fn as_camera_device_camera_device_setup(Self) -> CameraDevice_CameraDeviceSetup
}

///|
pub impl IsCameraDevice_CameraDeviceSetup for CameraDevice_CameraDeviceSetup with fn as_camera_device_camera_device_setup(
  self,
) {
  self
}

///|
pub extend CameraDevice_CameraDeviceSetup with IsCameraDevice_CameraDeviceSetup::{
  as_camera_device_camera_device_setup,
}

///|
pub impl @JavaLang.IsObject for CameraDevice_CameraDeviceSetup with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CameraDevice_CameraDeviceSetup with @JavaLang.IsObject::{as_object}

///|
let m_camera_device_camera_device_setup__create_capture_request : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraDevice$CameraDeviceSetup", b"createCaptureRequest",
  b"(I)Landroid/hardware/camera2/CaptureRequest$Builder;", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraDevice.CameraDeviceSetup#createCaptureRequest(int)>
pub fn CameraDevice_CameraDeviceSetup::create_capture_request(
  self : CameraDevice_CameraDeviceSetup,
  arg0 : Int32,
) -> CaptureRequest_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_camera_device_camera_device_setup__create_capture_request.invoke_obj_i32(
    self.0,
    arg0,
  )
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      CaptureRequest_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureRequest_Builder::from_jobject(obj)
  }
}

///|
pub fn CameraDevice_CameraDeviceSetup::create_capture_request_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_camera_device_camera_device_setup__get_session_characteristics : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraDevice$CameraDeviceSetup", b"getSessionCharacteristics",
  b"(Landroid/hardware/camera2/params/SessionConfiguration;)Landroid/hardware/camera2/CameraCharacteristics;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraDevice.CameraDeviceSetup#getSessionCharacteristics(android.hardware.camera2.params.SessionConfiguration)>
pub fn[T : @AndroidHardwareCamera2Params.IsSessionConfiguration] CameraDevice_CameraDeviceSetup::get_session_characteristics(
  self : CameraDevice_CameraDeviceSetup,
  arg0 : T,
) -> CameraCharacteristics raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_camera_device_camera_device_setup__get_session_characteristics.invoke_obj_obj(
    self.0,
    arg0.as_session_configuration().as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics::from_jobject(obj)
  }
}

///|
pub fn CameraDevice_CameraDeviceSetup::get_session_characteristics_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_camera_device_camera_device_setup__id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraDevice$CameraDeviceSetup", b"getId", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraDevice.CameraDeviceSetup#getId()>
pub fn CameraDevice_CameraDeviceSetup::id(
  self : CameraDevice_CameraDeviceSetup,
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_camera_device_camera_device_setup__id.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn CameraDevice_CameraDeviceSetup::id_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_camera_device_camera_device_setup__is_session_configuration_supported : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraDevice$CameraDeviceSetup", b"isSessionConfigurationSupported",
  b"(Landroid/hardware/camera2/params/SessionConfiguration;)Z", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraDevice.CameraDeviceSetup#isSessionConfigurationSupported(android.hardware.camera2.params.SessionConfiguration)>
pub fn[T : @AndroidHardwareCamera2Params.IsSessionConfiguration] CameraDevice_CameraDeviceSetup::is_session_configuration_supported(
  self : CameraDevice_CameraDeviceSetup,
  arg0 : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_camera_device_camera_device_setup__is_session_configuration_supported.invoke_bool_obj(
    self.0,
    arg0.as_session_configuration().as_jobject(),
  )
  @JniRuntime.check_jni()
  value
}

///|
pub fn CameraDevice_CameraDeviceSetup::is_session_configuration_supported_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_camera_device_camera_device_setup__open_camera : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraDevice$CameraDeviceSetup", b"openCamera", b"(Ljava/util/concurrent/Executor;Landroid/hardware/camera2/CameraDevice$StateCallback;)V",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraDevice.CameraDeviceSetup#openCamera(java.util.concurrent.Executor,%20android.hardware.camera2.CameraDevice.StateCallback)>
pub fn[T0 : @JavaUtilConcurrent.IsExecutor, T1 : IsCameraDevice_StateCallback] CameraDevice_CameraDeviceSetup::open_camera(
  self : CameraDevice_CameraDeviceSetup,
  arg0 : T0,
  arg1 : T1,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_camera_device_camera_device_setup__open_camera.invoke_void_obj_obj(
    self.0,
    arg0.as_executor().as_jobject(),
    arg1.as_camera_device_state_callback().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
pub fn CameraDevice_CameraDeviceSetup::open_camera_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
pub fn[T : @JniRuntime.JavaObject] CameraDevice_CameraDeviceSetup::cast(
  obj : T,
) -> CameraDevice_CameraDeviceSetup? {
  @JniRuntime.cast(obj.as_jobject())
}
