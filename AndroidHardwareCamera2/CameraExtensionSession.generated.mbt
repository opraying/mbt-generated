///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraExtensionSession>
/// java: android.hardware.camera2.CameraExtensionSession
pub struct CameraExtensionSession(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CameraExtensionSession with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CameraExtensionSession with fn from_jobject(
  obj,
) {
  CameraExtensionSession(obj)
}

///|
pub impl @JniRuntime.JavaObject for CameraExtensionSession with fn static_class_name() {
  Some(b"android/hardware/camera2/CameraExtensionSession")
}

///|
pub impl Eq for CameraExtensionSession with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CameraExtensionSession with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CameraExtensionSession with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CameraExtensionSession with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CameraExtensionSession with Eq::{equal, not_equal}

///|
pub extend CameraExtensionSession with Hash::{hash_combine, hash}

///|
pub extend CameraExtensionSession with Show::{output, to_string}

///|
pub impl @debug.Debug for CameraExtensionSession with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CameraExtensionSession",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CameraExtensionSession with @debug.Debug::{to_repr}

///|
pub(open) trait IsCameraExtensionSession {
  fn as_camera_extension_session(Self) -> CameraExtensionSession
}

///|
pub impl IsCameraExtensionSession for CameraExtensionSession with fn as_camera_extension_session(
  self,
) {
  self
}

///|
pub extend CameraExtensionSession with IsCameraExtensionSession::{
  as_camera_extension_session,
}

///|
pub impl @JavaLang.IsAutoCloseable for CameraExtensionSession with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend CameraExtensionSession with @JavaLang.IsAutoCloseable::{
  as_auto_closeable,
}

///|
pub impl @JavaLang.IsObject for CameraExtensionSession with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CameraExtensionSession with @JavaLang.IsObject::{as_object}

///|
let m_camera_extension_session__capture : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraExtensionSession", b"capture", b"(Landroid/hardware/camera2/CaptureRequest;Ljava/util/concurrent/Executor;Landroid/hardware/camera2/CameraExtensionSession$ExtensionCaptureCallback;)I",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraExtensionSession#capture(android.hardware.camera2.CaptureRequest,%20java.util.concurrent.Executor,%20android.hardware.camera2.CameraExtensionSession.ExtensionCaptureCallback)>
pub fn[
  T0 : IsCaptureRequest,
  T1 : @JavaUtilConcurrent.IsExecutor,
  T2 : IsCameraExtensionSession_ExtensionCaptureCallback,
] CameraExtensionSession::capture(
  self : CameraExtensionSession,
  request : T0,
  executor : T1,
  listener : T2,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_camera_extension_session__capture.borrow_args(3)
  let held0 = request.as_capture_request().as_jobject()
  args.set_obj(0, held0)
  let held1 = executor.as_executor().as_jobject()
  args.set_obj(1, held1)
  let held2 = listener
    .as_camera_extension_session_extension_capture_callback()
    .as_jobject()
  args.set_obj(2, held2)
  let value = m_camera_extension_session__capture.invoke_i32(self.0, args)
  m_camera_extension_session__capture.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  value
}

///|
pub fn CameraExtensionSession::capture_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_camera_extension_session__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraExtensionSession", b"close", b"()V", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraExtensionSession#close()>
pub fn CameraExtensionSession::close(
  self : CameraExtensionSession,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_camera_extension_session__close.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
pub fn CameraExtensionSession::close_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_camera_extension_session__device : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraExtensionSession", b"getDevice", b"()Landroid/hardware/camera2/CameraDevice;",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraExtensionSession#getDevice()>
pub fn CameraExtensionSession::device(
  self : CameraExtensionSession,
) -> CameraDevice raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_camera_extension_session__device.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      CameraDevice::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraDevice::from_jobject(obj)
  }
}

///|
pub fn CameraExtensionSession::device_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_camera_extension_session__realtime_still_capture_latency : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraExtensionSession", b"getRealtimeStillCaptureLatency",
  b"()Landroid/hardware/camera2/CameraExtensionSession$StillCaptureLatency;", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraExtensionSession#getRealtimeStillCaptureLatency()>
pub fn CameraExtensionSession::realtime_still_capture_latency(
  self : CameraExtensionSession,
) -> CameraExtensionSession_StillCaptureLatency? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_camera_extension_session__realtime_still_capture_latency.invoke_obj_0(
    self.0,
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) =>
      Some(CameraExtensionSession_StillCaptureLatency::from_jobject(obj))
  }
}

///|
pub fn CameraExtensionSession::realtime_still_capture_latency_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_camera_extension_session__set_repeating_request : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraExtensionSession", b"setRepeatingRequest", b"(Landroid/hardware/camera2/CaptureRequest;Ljava/util/concurrent/Executor;Landroid/hardware/camera2/CameraExtensionSession$ExtensionCaptureCallback;)I",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraExtensionSession#setRepeatingRequest(android.hardware.camera2.CaptureRequest,%20java.util.concurrent.Executor,%20android.hardware.camera2.CameraExtensionSession.ExtensionCaptureCallback)>
pub fn[
  T0 : IsCaptureRequest,
  T1 : @JavaUtilConcurrent.IsExecutor,
  T2 : IsCameraExtensionSession_ExtensionCaptureCallback,
] CameraExtensionSession::set_repeating_request(
  self : CameraExtensionSession,
  request : T0,
  executor : T1,
  listener : T2,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_camera_extension_session__set_repeating_request.borrow_args(3)
  let held0 = request.as_capture_request().as_jobject()
  args.set_obj(0, held0)
  let held1 = executor.as_executor().as_jobject()
  args.set_obj(1, held1)
  let held2 = listener
    .as_camera_extension_session_extension_capture_callback()
    .as_jobject()
  args.set_obj(2, held2)
  let value = m_camera_extension_session__set_repeating_request.invoke_i32(
    self.0,
    args,
  )
  m_camera_extension_session__set_repeating_request.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  value
}

///|
pub fn CameraExtensionSession::set_repeating_request_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_camera_extension_session__stop_repeating : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraExtensionSession", b"stopRepeating", b"()V", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraExtensionSession#stopRepeating()>
pub fn CameraExtensionSession::stop_repeating(
  self : CameraExtensionSession,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_camera_extension_session__stop_repeating.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
pub fn CameraExtensionSession::stop_repeating_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
pub fn[T : @JniRuntime.JavaObject] CameraExtensionSession::cast(
  obj : T,
) -> CameraExtensionSession? {
  @JniRuntime.cast(obj.as_jobject())
}
