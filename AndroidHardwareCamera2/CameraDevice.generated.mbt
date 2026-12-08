///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraDevice>
/// java: android.hardware.camera2.CameraDevice
pub struct CameraDevice(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CameraDevice with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CameraDevice with fn from_jobject(obj) {
  CameraDevice(obj)
}

///|
pub impl @JniRuntime.JavaObject for CameraDevice with fn static_class_name() {
  Some(b"android/hardware/camera2/CameraDevice")
}

///|
pub impl Eq for CameraDevice with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CameraDevice with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CameraDevice with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CameraDevice with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CameraDevice with Eq::{equal, not_equal}

///|
pub extend CameraDevice with Hash::{hash_combine, hash}

///|
pub extend CameraDevice with Show::{output, to_string}

///|
pub impl @debug.Debug for CameraDevice with fn to_repr(self) {
  @debug.Repr::opaque_("CameraDevice", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend CameraDevice with @debug.Debug::{to_repr}

///|
pub(open) trait IsCameraDevice {
  fn as_camera_device(Self) -> CameraDevice
}

///|
pub impl IsCameraDevice for CameraDevice with fn as_camera_device(self) {
  self
}

///|
pub extend CameraDevice with IsCameraDevice::{as_camera_device}

///|
pub impl @JavaLang.IsAutoCloseable for CameraDevice with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend CameraDevice with @JavaLang.IsAutoCloseable::{as_auto_closeable}

///|
pub impl @JavaLang.IsObject for CameraDevice with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CameraDevice with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraDevice#AUDIO_RESTRICTION_NONE>
pub const CameraDevice_AUDIO_RESTRICTION_NONE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraDevice#AUDIO_RESTRICTION_VIBRATION>
pub const CameraDevice_AUDIO_RESTRICTION_VIBRATION : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraDevice#AUDIO_RESTRICTION_VIBRATION_SOUND>
pub const CameraDevice_AUDIO_RESTRICTION_VIBRATION_SOUND : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraDevice#TEMPLATE_MANUAL>
pub const CameraDevice_TEMPLATE_MANUAL : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraDevice#TEMPLATE_PREVIEW>
pub const CameraDevice_TEMPLATE_PREVIEW : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraDevice#TEMPLATE_RECORD>
pub const CameraDevice_TEMPLATE_RECORD : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraDevice#TEMPLATE_STILL_CAPTURE>
pub const CameraDevice_TEMPLATE_STILL_CAPTURE : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraDevice#TEMPLATE_VIDEO_SNAPSHOT>
pub const CameraDevice_TEMPLATE_VIDEO_SNAPSHOT : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraDevice#TEMPLATE_ZERO_SHUTTER_LAG>
pub const CameraDevice_TEMPLATE_ZERO_SHUTTER_LAG : Int32 = 5

///|
let m_camera_device__camera_audio_restriction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraDevice", b"getCameraAudioRestriction", b"()I",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraDevice#getCameraAudioRestriction()>
pub fn CameraDevice::camera_audio_restriction(
  self : CameraDevice,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_camera_device__camera_audio_restriction.invoke_i32_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
pub fn CameraDevice::camera_audio_restriction_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_camera_device__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraDevice", b"close", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraDevice#close()>
pub fn CameraDevice::close(self : CameraDevice) -> Unit {
  m_camera_device__close.invoke_void_0(self.0)
}

///|
let m_camera_device__create_capture_request : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraDevice", b"createCaptureRequest", b"(I)Landroid/hardware/camera2/CaptureRequest$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraDevice#createCaptureRequest(int)>
pub fn CameraDevice::create_capture_request(
  self : CameraDevice,
  arg0 : Int32,
) -> CaptureRequest_Builder raise @JniRuntime.JniError {
  let value = m_camera_device__create_capture_request.invoke_obj_i32(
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
let m_camera_device__create_capture_request_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraDevice", b"createCaptureRequest", b"(ILjava/util/Set;)Landroid/hardware/camera2/CaptureRequest$Builder;",
  false,
)

///|
/// signature: (ILjava/util/Set<Ljava/lang/String;>;)Landroid/hardware/camera2/CaptureRequest$Builder;
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraDevice#createCaptureRequest(int,%20java.util.Set)>
pub fn[T : @JavaUtil.IsSet] CameraDevice::create_capture_request_set(
  self : CameraDevice,
  template_type : Int32,
  physical_camera_id_set : T,
) -> CaptureRequest_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_camera_device__create_capture_request_set.invoke_obj_i32_obj(
    self.0,
    template_type,
    physical_camera_id_set.as_set().as_jobject(),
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
pub fn CameraDevice::create_capture_request_set_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_camera_device__create_capture_session : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraDevice", b"createCaptureSession", b"(Ljava/util/List;Landroid/hardware/camera2/CameraCaptureSession$StateCallback;Landroid/os/Handler;)V",
  false,
)

///|
/// signature: (Ljava/util/List<Landroid/view/Surface;>;Landroid/hardware/camera2/CameraCaptureSession$StateCallback;Landroid/os/Handler;)V
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraDevice#createCaptureSession(java.util.List,%20android.hardware.camera2.CameraCaptureSession.StateCallback,%20android.os.Handler)>
pub fn[
  T0 : @JavaUtil.IsList,
  T1 : IsCameraCaptureSession_StateCallback,
  T2 : @AndroidOs.IsHandler,
] CameraDevice::create_capture_session(
  self : CameraDevice,
  arg0 : T0,
  arg1 : T1,
  arg2 : T2?,
) -> Unit raise @JniRuntime.JniError {
  let args = m_camera_device__create_capture_session.borrow_args(3)
  let held0 = arg0.as_list().as_jobject()
  args.set_obj(0, held0)
  let held1 = arg1.as_camera_capture_session_state_callback().as_jobject()
  args.set_obj(1, held1)
  let held2 = match arg2 {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_handler().as_jobject()
  }
  args.set_obj(2, held2)
  m_camera_device__create_capture_session.invoke_void(self.0, args)
  m_camera_device__create_capture_session.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
}

///|
let m_camera_device__create_capture_session_by_output_configurations : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraDevice", b"createCaptureSessionByOutputConfigurations",
  b"(Ljava/util/List;Landroid/hardware/camera2/CameraCaptureSession$StateCallback;Landroid/os/Handler;)V",
  false,
)

///|
/// signature: (Ljava/util/List<Landroid/hardware/camera2/params/OutputConfiguration;>;Landroid/hardware/camera2/CameraCaptureSession$StateCallback;Landroid/os/Handler;)V
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraDevice#createCaptureSessionByOutputConfigurations(java.util.List,%20android.hardware.camera2.CameraCaptureSession.StateCallback,%20android.os.Handler)>
pub fn[
  T0 : @JavaUtil.IsList,
  T1 : IsCameraCaptureSession_StateCallback,
  T2 : @AndroidOs.IsHandler,
] CameraDevice::create_capture_session_by_output_configurations(
  self : CameraDevice,
  arg0 : T0,
  arg1 : T1,
  arg2 : T2?,
) -> Unit raise @JniRuntime.JniError {
  let args = m_camera_device__create_capture_session_by_output_configurations.borrow_args(
    3,
  )
  let held0 = arg0.as_list().as_jobject()
  args.set_obj(0, held0)
  let held1 = arg1.as_camera_capture_session_state_callback().as_jobject()
  args.set_obj(1, held1)
  let held2 = match arg2 {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_handler().as_jobject()
  }
  args.set_obj(2, held2)
  m_camera_device__create_capture_session_by_output_configurations.invoke_void(
    self.0,
    args,
  )
  m_camera_device__create_capture_session_by_output_configurations.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
}

///|
let m_camera_device__create_capture_session_session_configuration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraDevice", b"createCaptureSession", b"(Landroid/hardware/camera2/params/SessionConfiguration;)V",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraDevice#createCaptureSession(android.hardware.camera2.params.SessionConfiguration)>
pub fn[T : @AndroidHardwareCamera2Params.IsSessionConfiguration] CameraDevice::create_capture_session_session_configuration(
  self : CameraDevice,
  config : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_camera_device__create_capture_session_session_configuration.invoke_void_obj(
    self.0,
    config.as_session_configuration().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
pub fn CameraDevice::create_capture_session_session_configuration_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_camera_device__create_constrained_high_speed_capture_session : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraDevice", b"createConstrainedHighSpeedCaptureSession",
  b"(Ljava/util/List;Landroid/hardware/camera2/CameraCaptureSession$StateCallback;Landroid/os/Handler;)V",
  false,
)

///|
/// signature: (Ljava/util/List<Landroid/view/Surface;>;Landroid/hardware/camera2/CameraCaptureSession$StateCallback;Landroid/os/Handler;)V
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraDevice#createConstrainedHighSpeedCaptureSession(java.util.List,%20android.hardware.camera2.CameraCaptureSession.StateCallback,%20android.os.Handler)>
pub fn[
  T0 : @JavaUtil.IsList,
  T1 : IsCameraCaptureSession_StateCallback,
  T2 : @AndroidOs.IsHandler,
] CameraDevice::create_constrained_high_speed_capture_session(
  self : CameraDevice,
  arg0 : T0,
  arg1 : T1,
  arg2 : T2?,
) -> Unit raise @JniRuntime.JniError {
  let args = m_camera_device__create_constrained_high_speed_capture_session.borrow_args(
    3,
  )
  let held0 = arg0.as_list().as_jobject()
  args.set_obj(0, held0)
  let held1 = arg1.as_camera_capture_session_state_callback().as_jobject()
  args.set_obj(1, held1)
  let held2 = match arg2 {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_handler().as_jobject()
  }
  args.set_obj(2, held2)
  m_camera_device__create_constrained_high_speed_capture_session.invoke_void(
    self.0,
    args,
  )
  m_camera_device__create_constrained_high_speed_capture_session.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
}

///|
let m_camera_device__create_extension_session : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraDevice", b"createExtensionSession", b"(Landroid/hardware/camera2/params/ExtensionSessionConfiguration;)V",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraDevice#createExtensionSession(android.hardware.camera2.params.ExtensionSessionConfiguration)>
pub fn[T : @AndroidHardwareCamera2Params.IsExtensionSessionConfiguration] CameraDevice::create_extension_session(
  self : CameraDevice,
  extension_configuration : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_camera_device__create_extension_session.invoke_void_obj(
    self.0,
    extension_configuration.as_extension_session_configuration().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
pub fn CameraDevice::create_extension_session_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_camera_device__create_reprocess_capture_request : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraDevice", b"createReprocessCaptureRequest", b"(Landroid/hardware/camera2/TotalCaptureResult;)Landroid/hardware/camera2/CaptureRequest$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraDevice#createReprocessCaptureRequest(android.hardware.camera2.TotalCaptureResult)>
pub fn[T : IsTotalCaptureResult] CameraDevice::create_reprocess_capture_request(
  self : CameraDevice,
  arg0 : T,
) -> CaptureRequest_Builder raise @JniRuntime.JniError {
  let value = m_camera_device__create_reprocess_capture_request.invoke_obj_obj(
    self.0,
    arg0.as_total_capture_result().as_jobject(),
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
let m_camera_device__create_reprocessable_capture_session : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraDevice", b"createReprocessableCaptureSession",
  b"(Landroid/hardware/camera2/params/InputConfiguration;Ljava/util/List;Landroid/hardware/camera2/CameraCaptureSession$StateCallback;Landroid/os/Handler;)V",
  false,
)

///|
/// signature: (Landroid/hardware/camera2/params/InputConfiguration;Ljava/util/List<Landroid/view/Surface;>;Landroid/hardware/camera2/CameraCaptureSession$StateCallback;Landroid/os/Handler;)V
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraDevice#createReprocessableCaptureSession(android.hardware.camera2.params.InputConfiguration,%20java.util.List,%20android.hardware.camera2.CameraCaptureSession.StateCallback,%20android.os.Handler)>
pub fn[
  T0 : @AndroidHardwareCamera2Params.IsInputConfiguration,
  T1 : @JavaUtil.IsList,
  T2 : IsCameraCaptureSession_StateCallback,
  T3 : @AndroidOs.IsHandler,
] CameraDevice::create_reprocessable_capture_session(
  self : CameraDevice,
  arg0 : T0,
  arg1 : T1,
  arg2 : T2,
  arg3 : T3?,
) -> Unit raise @JniRuntime.JniError {
  let args = m_camera_device__create_reprocessable_capture_session.borrow_args(
    4,
  )
  let held0 = arg0.as_input_configuration().as_jobject()
  args.set_obj(0, held0)
  let held1 = arg1.as_list().as_jobject()
  args.set_obj(1, held1)
  let held2 = arg2.as_camera_capture_session_state_callback().as_jobject()
  args.set_obj(2, held2)
  let held3 = match arg3 {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_handler().as_jobject()
  }
  args.set_obj(3, held3)
  m_camera_device__create_reprocessable_capture_session.invoke_void(
    self.0,
    args,
  )
  m_camera_device__create_reprocessable_capture_session.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.check_jni()
}

///|
let m_camera_device__create_reprocessable_capture_session_by_configurations : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraDevice", b"createReprocessableCaptureSessionByConfigurations",
  b"(Landroid/hardware/camera2/params/InputConfiguration;Ljava/util/List;Landroid/hardware/camera2/CameraCaptureSession$StateCallback;Landroid/os/Handler;)V",
  false,
)

///|
/// signature: (Landroid/hardware/camera2/params/InputConfiguration;Ljava/util/List<Landroid/hardware/camera2/params/OutputConfiguration;>;Landroid/hardware/camera2/CameraCaptureSession$StateCallback;Landroid/os/Handler;)V
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraDevice#createReprocessableCaptureSessionByConfigurations(android.hardware.camera2.params.InputConfiguration,%20java.util.List,%20android.hardware.camera2.CameraCaptureSession.StateCallback,%20android.os.Handler)>
pub fn[
  T0 : @AndroidHardwareCamera2Params.IsInputConfiguration,
  T1 : @JavaUtil.IsList,
  T2 : IsCameraCaptureSession_StateCallback,
  T3 : @AndroidOs.IsHandler,
] CameraDevice::create_reprocessable_capture_session_by_configurations(
  self : CameraDevice,
  arg0 : T0,
  arg1 : T1,
  arg2 : T2,
  arg3 : T3?,
) -> Unit raise @JniRuntime.JniError {
  let args = m_camera_device__create_reprocessable_capture_session_by_configurations.borrow_args(
    4,
  )
  let held0 = arg0.as_input_configuration().as_jobject()
  args.set_obj(0, held0)
  let held1 = arg1.as_list().as_jobject()
  args.set_obj(1, held1)
  let held2 = arg2.as_camera_capture_session_state_callback().as_jobject()
  args.set_obj(2, held2)
  let held3 = match arg3 {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_handler().as_jobject()
  }
  args.set_obj(3, held3)
  m_camera_device__create_reprocessable_capture_session_by_configurations.invoke_void(
    self.0,
    args,
  )
  m_camera_device__create_reprocessable_capture_session_by_configurations.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.check_jni()
}

///|
let m_camera_device__id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraDevice", b"getId", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraDevice#getId()>
pub fn CameraDevice::id(self : CameraDevice) -> String {
  let value = m_camera_device__id.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_camera_device__is_session_configuration_supported : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraDevice", b"isSessionConfigurationSupported", b"(Landroid/hardware/camera2/params/SessionConfiguration;)Z",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraDevice#isSessionConfigurationSupported(android.hardware.camera2.params.SessionConfiguration)>
pub fn[T : @AndroidHardwareCamera2Params.IsSessionConfiguration] CameraDevice::is_session_configuration_supported(
  self : CameraDevice,
  session_config : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_camera_device__is_session_configuration_supported.invoke_bool_obj(
    self.0,
    session_config.as_session_configuration().as_jobject(),
  )
  @JniRuntime.check_jni()
  value
}

///|
pub fn CameraDevice::is_session_configuration_supported_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_camera_device__set_camera_audio_restriction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraDevice", b"setCameraAudioRestriction", b"(I)V",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraDevice#setCameraAudioRestriction(int)>
pub fn CameraDevice::set_camera_audio_restriction(
  self : CameraDevice,
  mode : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_camera_device__set_camera_audio_restriction.invoke_void_i32(self.0, mode)
  @JniRuntime.check_jni()
}

///|
pub fn CameraDevice::set_camera_audio_restriction_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] CameraDevice::cast(obj : T) -> CameraDevice? {
  @JniRuntime.cast(obj.as_jobject())
}
