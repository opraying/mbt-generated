///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraConstrainedHighSpeedCaptureSession>
/// java: android.hardware.camera2.CameraConstrainedHighSpeedCaptureSession
pub struct CameraConstrainedHighSpeedCaptureSession(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CameraConstrainedHighSpeedCaptureSession with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CameraConstrainedHighSpeedCaptureSession with fn from_jobject(
  obj,
) {
  CameraConstrainedHighSpeedCaptureSession(obj)
}

///|
pub impl @JniRuntime.JavaObject for CameraConstrainedHighSpeedCaptureSession with fn static_class_name() {
  Some(b"android/hardware/camera2/CameraConstrainedHighSpeedCaptureSession")
}

///|
pub impl Eq for CameraConstrainedHighSpeedCaptureSession with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for CameraConstrainedHighSpeedCaptureSession with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CameraConstrainedHighSpeedCaptureSession with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CameraConstrainedHighSpeedCaptureSession with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CameraConstrainedHighSpeedCaptureSession with Eq::{equal, not_equal}

///|
pub extend CameraConstrainedHighSpeedCaptureSession with Hash::{
  hash_combine,
  hash,
}

///|
pub extend CameraConstrainedHighSpeedCaptureSession with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for CameraConstrainedHighSpeedCaptureSession with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "CameraConstrainedHighSpeedCaptureSession",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CameraConstrainedHighSpeedCaptureSession with @debug.Debug::{to_repr}

///|
pub(open) trait IsCameraConstrainedHighSpeedCaptureSession {
  fn as_camera_constrained_high_speed_capture_session(Self) -> CameraConstrainedHighSpeedCaptureSession
}

///|
pub impl IsCameraConstrainedHighSpeedCaptureSession for CameraConstrainedHighSpeedCaptureSession with fn as_camera_constrained_high_speed_capture_session(
  self,
) {
  self
}

///|
pub extend CameraConstrainedHighSpeedCaptureSession with IsCameraConstrainedHighSpeedCaptureSession::{
  as_camera_constrained_high_speed_capture_session,
}

///|
pub impl IsCameraCaptureSession for CameraConstrainedHighSpeedCaptureSession with fn as_camera_capture_session(
  self,
) {
  CameraCaptureSession::from_jobject(self.0)
}

///|
pub extend CameraConstrainedHighSpeedCaptureSession with IsCameraCaptureSession::{
  as_camera_capture_session,
}

///|
pub impl @JavaLang.IsAutoCloseable for CameraConstrainedHighSpeedCaptureSession with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend CameraConstrainedHighSpeedCaptureSession with @JavaLang.IsAutoCloseable::{
  as_auto_closeable,
}

///|
pub impl @JavaLang.IsObject for CameraConstrainedHighSpeedCaptureSession with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CameraConstrainedHighSpeedCaptureSession with @JavaLang.IsObject::{
  as_object,
}

///|
let m_camera_constrained_high_speed_capture_session__create_high_speed_request_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraConstrainedHighSpeedCaptureSession", b"createHighSpeedRequestList",
  b"(Landroid/hardware/camera2/CaptureRequest;)Ljava/util/List;", false,
)

///|
/// signature: (Landroid/hardware/camera2/CaptureRequest;)Ljava/util/List<Landroid/hardware/camera2/CaptureRequest;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraConstrainedHighSpeedCaptureSession#createHighSpeedRequestList(android.hardware.camera2.CaptureRequest)>
pub fn[T : IsCaptureRequest] CameraConstrainedHighSpeedCaptureSession::create_high_speed_request_list(
  self : CameraConstrainedHighSpeedCaptureSession,
  arg0 : T,
) -> @JavaUtil.List[CaptureRequest] raise @JniRuntime.JniError {
  let value = m_camera_constrained_high_speed_capture_session__create_high_speed_request_list.invoke_obj_obj(
    self.0,
    arg0.as_capture_request().as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_camera_constrained_high_speed_capture_session__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraConstrainedHighSpeedCaptureSession", b"<init>",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraConstrainedHighSpeedCaptureSession#CameraConstrainedHighSpeedCaptureSession()>
pub fn CameraConstrainedHighSpeedCaptureSession::new() -> CameraConstrainedHighSpeedCaptureSession {
  let made = m_camera_constrained_high_speed_capture_session__new.invoke_new_0()
  match made {
    Some(obj) => CameraConstrainedHighSpeedCaptureSession::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CameraConstrainedHighSpeedCaptureSession::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] CameraConstrainedHighSpeedCaptureSession::cast(
  obj : T,
) -> CameraConstrainedHighSpeedCaptureSession? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCaptureSession#getDevice()>
pub fn CameraConstrainedHighSpeedCaptureSession::device(
  self : CameraConstrainedHighSpeedCaptureSession,
) -> CameraDevice {
  self.as_camera_capture_session().device()
}

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCaptureSession#prepare(android.view.Surface)>
pub fn[T : @AndroidView.IsSurface] CameraConstrainedHighSpeedCaptureSession::prepare(
  self : CameraConstrainedHighSpeedCaptureSession,
  arg0 : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_camera_capture_session().prepare(arg0)
}

///|
/// signature: (Ljava/util/List<Landroid/hardware/camera2/params/OutputConfiguration;>;)V
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCaptureSession#finalizeOutputConfigurations(java.util.List)>
pub fn[T : @JavaUtil.IsList] CameraConstrainedHighSpeedCaptureSession::finalize_output_configurations(
  self : CameraConstrainedHighSpeedCaptureSession,
  arg0 : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_camera_capture_session().finalize_output_configurations(arg0)
}

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCaptureSession#capture(android.hardware.camera2.CaptureRequest,%20android.hardware.camera2.CameraCaptureSession.CaptureCallback,%20android.os.Handler)>
pub fn[
  T0 : IsCaptureRequest,
  T1 : IsCameraCaptureSession_CaptureCallback,
  T2 : @AndroidOs.IsHandler,
] CameraConstrainedHighSpeedCaptureSession::capture(
  self : CameraConstrainedHighSpeedCaptureSession,
  arg0 : T0,
  arg1 : T1?,
  arg2 : T2?,
) -> Int32 raise @JniRuntime.JniError {
  self.as_camera_capture_session().capture(arg0, arg1, arg2)
}

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCaptureSession#captureSingleRequest(android.hardware.camera2.CaptureRequest,%20java.util.concurrent.Executor,%20android.hardware.camera2.CameraCaptureSession.CaptureCallback)>
pub fn[
  T0 : IsCaptureRequest,
  T1 : @JavaUtilConcurrent.IsExecutor,
  T2 : IsCameraCaptureSession_CaptureCallback,
] CameraConstrainedHighSpeedCaptureSession::capture_single_request(
  self : CameraConstrainedHighSpeedCaptureSession,
  request : T0,
  executor : T1,
  listener : T2,
) -> Int32 raise @JniRuntime.JniError {
  self
  .as_camera_capture_session()
  .capture_single_request(request, executor, listener)
}

///|
/// signature: (Ljava/util/List<Landroid/hardware/camera2/CaptureRequest;>;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;Landroid/os/Handler;)I
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCaptureSession#captureBurst(java.util.List,%20android.hardware.camera2.CameraCaptureSession.CaptureCallback,%20android.os.Handler)>
pub fn[
  T0 : @JavaUtil.IsList,
  T1 : IsCameraCaptureSession_CaptureCallback,
  T2 : @AndroidOs.IsHandler,
] CameraConstrainedHighSpeedCaptureSession::capture_burst(
  self : CameraConstrainedHighSpeedCaptureSession,
  arg0 : T0,
  arg1 : T1?,
  arg2 : T2?,
) -> Int32 raise @JniRuntime.JniError {
  self.as_camera_capture_session().capture_burst(arg0, arg1, arg2)
}

///|
/// signature: (Ljava/util/List<Landroid/hardware/camera2/CaptureRequest;>;Ljava/util/concurrent/Executor;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;)I
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCaptureSession#captureBurstRequests(java.util.List,%20java.util.concurrent.Executor,%20android.hardware.camera2.CameraCaptureSession.CaptureCallback)>
pub fn[
  T0 : @JavaUtil.IsList,
  T1 : @JavaUtilConcurrent.IsExecutor,
  T2 : IsCameraCaptureSession_CaptureCallback,
] CameraConstrainedHighSpeedCaptureSession::capture_burst_requests(
  self : CameraConstrainedHighSpeedCaptureSession,
  requests : T0,
  executor : T1,
  listener : T2,
) -> Int32 raise @JniRuntime.JniError {
  self
  .as_camera_capture_session()
  .capture_burst_requests(requests, executor, listener)
}

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCaptureSession#setRepeatingRequest(android.hardware.camera2.CaptureRequest,%20android.hardware.camera2.CameraCaptureSession.CaptureCallback,%20android.os.Handler)>
pub fn[
  T0 : IsCaptureRequest,
  T1 : IsCameraCaptureSession_CaptureCallback,
  T2 : @AndroidOs.IsHandler,
] CameraConstrainedHighSpeedCaptureSession::set_repeating_request(
  self : CameraConstrainedHighSpeedCaptureSession,
  arg0 : T0,
  arg1 : T1?,
  arg2 : T2?,
) -> Int32 raise @JniRuntime.JniError {
  self.as_camera_capture_session().set_repeating_request(arg0, arg1, arg2)
}

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCaptureSession#setSingleRepeatingRequest(android.hardware.camera2.CaptureRequest,%20java.util.concurrent.Executor,%20android.hardware.camera2.CameraCaptureSession.CaptureCallback)>
pub fn[
  T0 : IsCaptureRequest,
  T1 : @JavaUtilConcurrent.IsExecutor,
  T2 : IsCameraCaptureSession_CaptureCallback,
] CameraConstrainedHighSpeedCaptureSession::set_single_repeating_request(
  self : CameraConstrainedHighSpeedCaptureSession,
  request : T0,
  executor : T1,
  listener : T2,
) -> Int32 raise @JniRuntime.JniError {
  self
  .as_camera_capture_session()
  .set_single_repeating_request(request, executor, listener)
}

///|
/// signature: (Ljava/util/List<Landroid/hardware/camera2/CaptureRequest;>;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;Landroid/os/Handler;)I
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCaptureSession#setRepeatingBurst(java.util.List,%20android.hardware.camera2.CameraCaptureSession.CaptureCallback,%20android.os.Handler)>
pub fn[
  T0 : @JavaUtil.IsList,
  T1 : IsCameraCaptureSession_CaptureCallback,
  T2 : @AndroidOs.IsHandler,
] CameraConstrainedHighSpeedCaptureSession::set_repeating_burst(
  self : CameraConstrainedHighSpeedCaptureSession,
  arg0 : T0,
  arg1 : T1?,
  arg2 : T2?,
) -> Int32 raise @JniRuntime.JniError {
  self.as_camera_capture_session().set_repeating_burst(arg0, arg1, arg2)
}

///|
/// signature: (Ljava/util/List<Landroid/hardware/camera2/CaptureRequest;>;Ljava/util/concurrent/Executor;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;)I
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCaptureSession#setRepeatingBurstRequests(java.util.List,%20java.util.concurrent.Executor,%20android.hardware.camera2.CameraCaptureSession.CaptureCallback)>
pub fn[
  T0 : @JavaUtil.IsList,
  T1 : @JavaUtilConcurrent.IsExecutor,
  T2 : IsCameraCaptureSession_CaptureCallback,
] CameraConstrainedHighSpeedCaptureSession::set_repeating_burst_requests(
  self : CameraConstrainedHighSpeedCaptureSession,
  requests : T0,
  executor : T1,
  listener : T2,
) -> Int32 raise @JniRuntime.JniError {
  self
  .as_camera_capture_session()
  .set_repeating_burst_requests(requests, executor, listener)
}

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCaptureSession#stopRepeating()>
pub fn CameraConstrainedHighSpeedCaptureSession::stop_repeating(
  self : CameraConstrainedHighSpeedCaptureSession,
) -> Unit raise @JniRuntime.JniError {
  self.as_camera_capture_session().stop_repeating()
}

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCaptureSession#abortCaptures()>
pub fn CameraConstrainedHighSpeedCaptureSession::abort_captures(
  self : CameraConstrainedHighSpeedCaptureSession,
) -> Unit raise @JniRuntime.JniError {
  self.as_camera_capture_session().abort_captures()
}

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCaptureSession#isReprocessable()>
pub fn CameraConstrainedHighSpeedCaptureSession::is_reprocessable(
  self : CameraConstrainedHighSpeedCaptureSession,
) -> Bool {
  self.as_camera_capture_session().is_reprocessable()
}

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCaptureSession#getInputSurface()>
pub fn CameraConstrainedHighSpeedCaptureSession::input_surface(
  self : CameraConstrainedHighSpeedCaptureSession,
) -> @AndroidView.Surface? {
  self.as_camera_capture_session().input_surface()
}

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCaptureSession#updateOutputConfiguration(android.hardware.camera2.params.OutputConfiguration)>
pub fn[T : @AndroidHardwareCamera2Params.IsOutputConfiguration] CameraConstrainedHighSpeedCaptureSession::update_output_configuration(
  self : CameraConstrainedHighSpeedCaptureSession,
  config : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_camera_capture_session().update_output_configuration(config)
}

///|
/// signature: (Ljava/util/Collection<Landroid/view/Surface;>;Ljava/util/concurrent/Executor;Landroid/hardware/camera2/CameraOfflineSession$CameraOfflineSessionCallback;)Landroid/hardware/camera2/CameraOfflineSession;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCaptureSession#switchToOffline(java.util.Collection,%20java.util.concurrent.Executor,%20android.hardware.camera2.CameraOfflineSession.CameraOfflineSessionCallback)>
pub fn[
  T0 : @JavaUtil.IsCollection,
  T1 : @JavaUtilConcurrent.IsExecutor,
  T2 : IsCameraOfflineSession_CameraOfflineSessionCallback,
] CameraConstrainedHighSpeedCaptureSession::switch_to_offline(
  self : CameraConstrainedHighSpeedCaptureSession,
  offline_surfaces : T0,
  executor : T1,
  listener : T2,
) -> CameraOfflineSession? raise @JniRuntime.JniError {
  self
  .as_camera_capture_session()
  .switch_to_offline(offline_surfaces, executor, listener)
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCaptureSession#supportsOfflineProcessing(android.view.Surface)>
pub fn[T : @AndroidView.IsSurface] CameraConstrainedHighSpeedCaptureSession::supports_offline_processing(
  self : CameraConstrainedHighSpeedCaptureSession,
  surface : T,
) -> Bool raise @JniRuntime.JniError {
  self.as_camera_capture_session().supports_offline_processing(surface)
}

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCaptureSession#close()>
pub fn CameraConstrainedHighSpeedCaptureSession::close(
  self : CameraConstrainedHighSpeedCaptureSession,
) -> Unit {
  self.as_camera_capture_session().close()
}
