///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraOfflineSession>
/// java: android.hardware.camera2.CameraOfflineSession
pub struct CameraOfflineSession(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CameraOfflineSession with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CameraOfflineSession with fn from_jobject(
  obj,
) {
  CameraOfflineSession(obj)
}

///|
pub impl @JniRuntime.JavaObject for CameraOfflineSession with fn static_class_name() {
  Some(b"android/hardware/camera2/CameraOfflineSession")
}

///|
pub impl Eq for CameraOfflineSession with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CameraOfflineSession with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CameraOfflineSession with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CameraOfflineSession with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CameraOfflineSession with Eq::{equal, not_equal}

///|
pub extend CameraOfflineSession with Hash::{hash_combine, hash}

///|
pub extend CameraOfflineSession with Show::{output, to_string}

///|
pub impl @debug.Debug for CameraOfflineSession with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CameraOfflineSession",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CameraOfflineSession with @debug.Debug::{to_repr}

///|
pub(open) trait IsCameraOfflineSession {
  fn as_camera_offline_session(Self) -> CameraOfflineSession
}

///|
pub impl IsCameraOfflineSession for CameraOfflineSession with fn as_camera_offline_session(
  self,
) {
  self
}

///|
pub extend CameraOfflineSession with IsCameraOfflineSession::{
  as_camera_offline_session,
}

///|
pub impl IsCameraCaptureSession for CameraOfflineSession with fn as_camera_capture_session(
  self,
) {
  CameraCaptureSession::from_jobject(self.0)
}

///|
pub extend CameraOfflineSession with IsCameraCaptureSession::{
  as_camera_capture_session,
}

///|
pub impl @JavaLang.IsAutoCloseable for CameraOfflineSession with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend CameraOfflineSession with @JavaLang.IsAutoCloseable::{
  as_auto_closeable,
}

///|
pub impl @JavaLang.IsObject for CameraOfflineSession with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CameraOfflineSession with @JavaLang.IsObject::{as_object}

///|
let m_camera_offline_session__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraOfflineSession", b"close", b"()V", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraOfflineSession#close()>
pub fn CameraOfflineSession::close(
  self : CameraOfflineSession,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_camera_offline_session__close.invoke_void_0(self.0)
}

///|
pub fn CameraOfflineSession::close_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_camera_offline_session__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraOfflineSession", b"<init>", b"()V", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraOfflineSession#CameraOfflineSession()>
pub fn CameraOfflineSession::new() -> CameraOfflineSession raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let made = m_camera_offline_session__new.invoke_new_0()
  match made {
    Some(obj) => CameraOfflineSession::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CameraOfflineSession::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn CameraOfflineSession::new_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] CameraOfflineSession::cast(
  obj : T,
) -> CameraOfflineSession? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCaptureSession#getDevice()>
pub fn CameraOfflineSession::device(
  self : CameraOfflineSession,
) -> CameraDevice {
  self.as_camera_capture_session().device()
}

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCaptureSession#prepare(android.view.Surface)>
pub fn[T : @AndroidView.IsSurface] CameraOfflineSession::prepare(
  self : CameraOfflineSession,
  arg0 : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_camera_capture_session().prepare(arg0)
}

///|
/// signature: (Ljava/util/List<Landroid/hardware/camera2/params/OutputConfiguration;>;)V
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCaptureSession#finalizeOutputConfigurations(java.util.List)>
pub fn[T : @JavaUtil.IsList] CameraOfflineSession::finalize_output_configurations(
  self : CameraOfflineSession,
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
] CameraOfflineSession::capture(
  self : CameraOfflineSession,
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
] CameraOfflineSession::capture_single_request(
  self : CameraOfflineSession,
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
] CameraOfflineSession::capture_burst(
  self : CameraOfflineSession,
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
] CameraOfflineSession::capture_burst_requests(
  self : CameraOfflineSession,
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
] CameraOfflineSession::set_repeating_request(
  self : CameraOfflineSession,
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
] CameraOfflineSession::set_single_repeating_request(
  self : CameraOfflineSession,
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
] CameraOfflineSession::set_repeating_burst(
  self : CameraOfflineSession,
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
] CameraOfflineSession::set_repeating_burst_requests(
  self : CameraOfflineSession,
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
pub fn CameraOfflineSession::stop_repeating(
  self : CameraOfflineSession,
) -> Unit raise @JniRuntime.JniError {
  self.as_camera_capture_session().stop_repeating()
}

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCaptureSession#abortCaptures()>
pub fn CameraOfflineSession::abort_captures(
  self : CameraOfflineSession,
) -> Unit raise @JniRuntime.JniError {
  self.as_camera_capture_session().abort_captures()
}

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCaptureSession#isReprocessable()>
pub fn CameraOfflineSession::is_reprocessable(
  self : CameraOfflineSession,
) -> Bool {
  self.as_camera_capture_session().is_reprocessable()
}

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCaptureSession#getInputSurface()>
pub fn CameraOfflineSession::input_surface(
  self : CameraOfflineSession,
) -> @AndroidView.Surface? {
  self.as_camera_capture_session().input_surface()
}

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCaptureSession#updateOutputConfiguration(android.hardware.camera2.params.OutputConfiguration)>
pub fn[T : @AndroidHardwareCamera2Params.IsOutputConfiguration] CameraOfflineSession::update_output_configuration(
  self : CameraOfflineSession,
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
] CameraOfflineSession::switch_to_offline(
  self : CameraOfflineSession,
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
pub fn[T : @AndroidView.IsSurface] CameraOfflineSession::supports_offline_processing(
  self : CameraOfflineSession,
  surface : T,
) -> Bool raise @JniRuntime.JniError {
  self.as_camera_capture_session().supports_offline_processing(surface)
}
