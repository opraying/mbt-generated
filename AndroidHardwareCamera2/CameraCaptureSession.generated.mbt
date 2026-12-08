///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCaptureSession>
/// java: android.hardware.camera2.CameraCaptureSession
pub struct CameraCaptureSession(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CameraCaptureSession with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CameraCaptureSession with fn from_jobject(
  obj,
) {
  CameraCaptureSession(obj)
}

///|
pub impl @JniRuntime.JavaObject for CameraCaptureSession with fn static_class_name() {
  Some(b"android/hardware/camera2/CameraCaptureSession")
}

///|
pub impl Eq for CameraCaptureSession with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CameraCaptureSession with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CameraCaptureSession with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CameraCaptureSession with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CameraCaptureSession with Eq::{equal, not_equal}

///|
pub extend CameraCaptureSession with Hash::{hash_combine, hash}

///|
pub extend CameraCaptureSession with Show::{output, to_string}

///|
pub impl @debug.Debug for CameraCaptureSession with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CameraCaptureSession",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CameraCaptureSession with @debug.Debug::{to_repr}

///|
pub(open) trait IsCameraCaptureSession {
  fn as_camera_capture_session(Self) -> CameraCaptureSession
}

///|
pub impl IsCameraCaptureSession for CameraCaptureSession with fn as_camera_capture_session(
  self,
) {
  self
}

///|
pub extend CameraCaptureSession with IsCameraCaptureSession::{
  as_camera_capture_session,
}

///|
pub impl @JavaLang.IsAutoCloseable for CameraCaptureSession with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend CameraCaptureSession with @JavaLang.IsAutoCloseable::{
  as_auto_closeable,
}

///|
pub impl @JavaLang.IsObject for CameraCaptureSession with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CameraCaptureSession with @JavaLang.IsObject::{as_object}

///|
let m_camera_capture_session__abort_captures : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraCaptureSession", b"abortCaptures", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCaptureSession#abortCaptures()>
pub fn CameraCaptureSession::abort_captures(
  self : CameraCaptureSession,
) -> Unit raise @JniRuntime.JniError {
  m_camera_capture_session__abort_captures.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_camera_capture_session__capture : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraCaptureSession", b"capture", b"(Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;Landroid/os/Handler;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCaptureSession#capture(android.hardware.camera2.CaptureRequest,%20android.hardware.camera2.CameraCaptureSession.CaptureCallback,%20android.os.Handler)>
pub fn[
  T0 : IsCaptureRequest,
  T1 : IsCameraCaptureSession_CaptureCallback,
  T2 : @AndroidOs.IsHandler,
] CameraCaptureSession::capture(
  self : CameraCaptureSession,
  arg0 : T0,
  arg1 : T1?,
  arg2 : T2?,
) -> Int32 raise @JniRuntime.JniError {
  let args = m_camera_capture_session__capture.borrow_args(3)
  let held0 = arg0.as_capture_request().as_jobject()
  args.set_obj(0, held0)
  let held1 = match arg1 {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_camera_capture_session_capture_callback().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = match arg2 {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_handler().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_camera_capture_session__capture.invoke_i32(self.0, args)
  m_camera_capture_session__capture.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  value
}

///|
let m_camera_capture_session__capture_burst : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraCaptureSession", b"captureBurst", b"(Ljava/util/List;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;Landroid/os/Handler;)I",
  false,
)

///|
/// signature: (Ljava/util/List<Landroid/hardware/camera2/CaptureRequest;>;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;Landroid/os/Handler;)I
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCaptureSession#captureBurst(java.util.List,%20android.hardware.camera2.CameraCaptureSession.CaptureCallback,%20android.os.Handler)>
pub fn[
  T0 : @JavaUtil.IsList,
  T1 : IsCameraCaptureSession_CaptureCallback,
  T2 : @AndroidOs.IsHandler,
] CameraCaptureSession::capture_burst(
  self : CameraCaptureSession,
  arg0 : T0,
  arg1 : T1?,
  arg2 : T2?,
) -> Int32 raise @JniRuntime.JniError {
  let args = m_camera_capture_session__capture_burst.borrow_args(3)
  let held0 = arg0.as_list().as_jobject()
  args.set_obj(0, held0)
  let held1 = match arg1 {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_camera_capture_session_capture_callback().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = match arg2 {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_handler().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_camera_capture_session__capture_burst.invoke_i32(self.0, args)
  m_camera_capture_session__capture_burst.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  value
}

///|
let m_camera_capture_session__capture_burst_requests : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraCaptureSession", b"captureBurstRequests", b"(Ljava/util/List;Ljava/util/concurrent/Executor;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;)I",
  false,
)

///|
/// signature: (Ljava/util/List<Landroid/hardware/camera2/CaptureRequest;>;Ljava/util/concurrent/Executor;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;)I
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCaptureSession#captureBurstRequests(java.util.List,%20java.util.concurrent.Executor,%20android.hardware.camera2.CameraCaptureSession.CaptureCallback)>
pub fn[
  T0 : @JavaUtil.IsList,
  T1 : @JavaUtilConcurrent.IsExecutor,
  T2 : IsCameraCaptureSession_CaptureCallback,
] CameraCaptureSession::capture_burst_requests(
  self : CameraCaptureSession,
  requests : T0,
  executor : T1,
  listener : T2,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_camera_capture_session__capture_burst_requests.borrow_args(3)
  let held0 = requests.as_list().as_jobject()
  args.set_obj(0, held0)
  let held1 = executor.as_executor().as_jobject()
  args.set_obj(1, held1)
  let held2 = listener.as_camera_capture_session_capture_callback().as_jobject()
  args.set_obj(2, held2)
  let value = m_camera_capture_session__capture_burst_requests.invoke_i32(
    self.0,
    args,
  )
  m_camera_capture_session__capture_burst_requests.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  value
}

///|
pub fn CameraCaptureSession::capture_burst_requests_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_camera_capture_session__capture_single_request : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraCaptureSession", b"captureSingleRequest", b"(Landroid/hardware/camera2/CaptureRequest;Ljava/util/concurrent/Executor;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;)I",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCaptureSession#captureSingleRequest(android.hardware.camera2.CaptureRequest,%20java.util.concurrent.Executor,%20android.hardware.camera2.CameraCaptureSession.CaptureCallback)>
pub fn[
  T0 : IsCaptureRequest,
  T1 : @JavaUtilConcurrent.IsExecutor,
  T2 : IsCameraCaptureSession_CaptureCallback,
] CameraCaptureSession::capture_single_request(
  self : CameraCaptureSession,
  request : T0,
  executor : T1,
  listener : T2,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_camera_capture_session__capture_single_request.borrow_args(3)
  let held0 = request.as_capture_request().as_jobject()
  args.set_obj(0, held0)
  let held1 = executor.as_executor().as_jobject()
  args.set_obj(1, held1)
  let held2 = listener.as_camera_capture_session_capture_callback().as_jobject()
  args.set_obj(2, held2)
  let value = m_camera_capture_session__capture_single_request.invoke_i32(
    self.0,
    args,
  )
  m_camera_capture_session__capture_single_request.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  value
}

///|
pub fn CameraCaptureSession::capture_single_request_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_camera_capture_session__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraCaptureSession", b"close", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCaptureSession#close()>
pub fn CameraCaptureSession::close(self : CameraCaptureSession) -> Unit {
  m_camera_capture_session__close.invoke_void_0(self.0)
}

///|
let m_camera_capture_session__device : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraCaptureSession", b"getDevice", b"()Landroid/hardware/camera2/CameraDevice;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCaptureSession#getDevice()>
pub fn CameraCaptureSession::device(
  self : CameraCaptureSession,
) -> CameraDevice {
  let value = m_camera_capture_session__device.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      CameraDevice::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraDevice::from_jobject(obj)
  }
}

///|
let m_camera_capture_session__finalize_output_configurations : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraCaptureSession", b"finalizeOutputConfigurations",
  b"(Ljava/util/List;)V", false,
)

///|
/// signature: (Ljava/util/List<Landroid/hardware/camera2/params/OutputConfiguration;>;)V
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCaptureSession#finalizeOutputConfigurations(java.util.List)>
pub fn[T : @JavaUtil.IsList] CameraCaptureSession::finalize_output_configurations(
  self : CameraCaptureSession,
  arg0 : T,
) -> Unit raise @JniRuntime.JniError {
  m_camera_capture_session__finalize_output_configurations.invoke_void_obj(
    self.0,
    arg0.as_list().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_camera_capture_session__input_surface : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraCaptureSession", b"getInputSurface", b"()Landroid/view/Surface;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCaptureSession#getInputSurface()>
pub fn CameraCaptureSession::input_surface(
  self : CameraCaptureSession,
) -> @AndroidView.Surface? {
  let value = m_camera_capture_session__input_surface.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.Surface::from_jobject(obj))
  }
}

///|
let m_camera_capture_session__is_reprocessable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraCaptureSession", b"isReprocessable", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCaptureSession#isReprocessable()>
pub fn CameraCaptureSession::is_reprocessable(
  self : CameraCaptureSession,
) -> Bool {
  let value = m_camera_capture_session__is_reprocessable.invoke_bool_0(self.0)
  value
}

///|
let m_camera_capture_session__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraCaptureSession", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCaptureSession#CameraCaptureSession()>
pub fn CameraCaptureSession::new() -> CameraCaptureSession {
  let made = m_camera_capture_session__new.invoke_new_0()
  match made {
    Some(obj) => CameraCaptureSession::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CameraCaptureSession::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_camera_capture_session__prepare : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraCaptureSession", b"prepare", b"(Landroid/view/Surface;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCaptureSession#prepare(android.view.Surface)>
pub fn[T : @AndroidView.IsSurface] CameraCaptureSession::prepare(
  self : CameraCaptureSession,
  arg0 : T,
) -> Unit raise @JniRuntime.JniError {
  m_camera_capture_session__prepare.invoke_void_obj(
    self.0,
    arg0.as_surface().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_camera_capture_session__set_repeating_burst : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraCaptureSession", b"setRepeatingBurst", b"(Ljava/util/List;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;Landroid/os/Handler;)I",
  false,
)

///|
/// signature: (Ljava/util/List<Landroid/hardware/camera2/CaptureRequest;>;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;Landroid/os/Handler;)I
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCaptureSession#setRepeatingBurst(java.util.List,%20android.hardware.camera2.CameraCaptureSession.CaptureCallback,%20android.os.Handler)>
pub fn[
  T0 : @JavaUtil.IsList,
  T1 : IsCameraCaptureSession_CaptureCallback,
  T2 : @AndroidOs.IsHandler,
] CameraCaptureSession::set_repeating_burst(
  self : CameraCaptureSession,
  arg0 : T0,
  arg1 : T1?,
  arg2 : T2?,
) -> Int32 raise @JniRuntime.JniError {
  let args = m_camera_capture_session__set_repeating_burst.borrow_args(3)
  let held0 = arg0.as_list().as_jobject()
  args.set_obj(0, held0)
  let held1 = match arg1 {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_camera_capture_session_capture_callback().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = match arg2 {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_handler().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_camera_capture_session__set_repeating_burst.invoke_i32(
    self.0,
    args,
  )
  m_camera_capture_session__set_repeating_burst.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  value
}

///|
let m_camera_capture_session__set_repeating_burst_requests : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraCaptureSession", b"setRepeatingBurstRequests",
  b"(Ljava/util/List;Ljava/util/concurrent/Executor;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;)I",
  false,
)

///|
/// signature: (Ljava/util/List<Landroid/hardware/camera2/CaptureRequest;>;Ljava/util/concurrent/Executor;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;)I
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCaptureSession#setRepeatingBurstRequests(java.util.List,%20java.util.concurrent.Executor,%20android.hardware.camera2.CameraCaptureSession.CaptureCallback)>
pub fn[
  T0 : @JavaUtil.IsList,
  T1 : @JavaUtilConcurrent.IsExecutor,
  T2 : IsCameraCaptureSession_CaptureCallback,
] CameraCaptureSession::set_repeating_burst_requests(
  self : CameraCaptureSession,
  requests : T0,
  executor : T1,
  listener : T2,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_camera_capture_session__set_repeating_burst_requests.borrow_args(
    3,
  )
  let held0 = requests.as_list().as_jobject()
  args.set_obj(0, held0)
  let held1 = executor.as_executor().as_jobject()
  args.set_obj(1, held1)
  let held2 = listener.as_camera_capture_session_capture_callback().as_jobject()
  args.set_obj(2, held2)
  let value = m_camera_capture_session__set_repeating_burst_requests.invoke_i32(
    self.0,
    args,
  )
  m_camera_capture_session__set_repeating_burst_requests.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  value
}

///|
pub fn CameraCaptureSession::set_repeating_burst_requests_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_camera_capture_session__set_repeating_request : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraCaptureSession", b"setRepeatingRequest", b"(Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;Landroid/os/Handler;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCaptureSession#setRepeatingRequest(android.hardware.camera2.CaptureRequest,%20android.hardware.camera2.CameraCaptureSession.CaptureCallback,%20android.os.Handler)>
pub fn[
  T0 : IsCaptureRequest,
  T1 : IsCameraCaptureSession_CaptureCallback,
  T2 : @AndroidOs.IsHandler,
] CameraCaptureSession::set_repeating_request(
  self : CameraCaptureSession,
  arg0 : T0,
  arg1 : T1?,
  arg2 : T2?,
) -> Int32 raise @JniRuntime.JniError {
  let args = m_camera_capture_session__set_repeating_request.borrow_args(3)
  let held0 = arg0.as_capture_request().as_jobject()
  args.set_obj(0, held0)
  let held1 = match arg1 {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_camera_capture_session_capture_callback().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = match arg2 {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_handler().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_camera_capture_session__set_repeating_request.invoke_i32(
    self.0,
    args,
  )
  m_camera_capture_session__set_repeating_request.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  value
}

///|
let m_camera_capture_session__set_single_repeating_request : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraCaptureSession", b"setSingleRepeatingRequest",
  b"(Landroid/hardware/camera2/CaptureRequest;Ljava/util/concurrent/Executor;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;)I",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCaptureSession#setSingleRepeatingRequest(android.hardware.camera2.CaptureRequest,%20java.util.concurrent.Executor,%20android.hardware.camera2.CameraCaptureSession.CaptureCallback)>
pub fn[
  T0 : IsCaptureRequest,
  T1 : @JavaUtilConcurrent.IsExecutor,
  T2 : IsCameraCaptureSession_CaptureCallback,
] CameraCaptureSession::set_single_repeating_request(
  self : CameraCaptureSession,
  request : T0,
  executor : T1,
  listener : T2,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_camera_capture_session__set_single_repeating_request.borrow_args(
    3,
  )
  let held0 = request.as_capture_request().as_jobject()
  args.set_obj(0, held0)
  let held1 = executor.as_executor().as_jobject()
  args.set_obj(1, held1)
  let held2 = listener.as_camera_capture_session_capture_callback().as_jobject()
  args.set_obj(2, held2)
  let value = m_camera_capture_session__set_single_repeating_request.invoke_i32(
    self.0,
    args,
  )
  m_camera_capture_session__set_single_repeating_request.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  value
}

///|
pub fn CameraCaptureSession::set_single_repeating_request_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_camera_capture_session__stop_repeating : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraCaptureSession", b"stopRepeating", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCaptureSession#stopRepeating()>
pub fn CameraCaptureSession::stop_repeating(
  self : CameraCaptureSession,
) -> Unit raise @JniRuntime.JniError {
  m_camera_capture_session__stop_repeating.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_camera_capture_session__supports_offline_processing : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraCaptureSession", b"supportsOfflineProcessing",
  b"(Landroid/view/Surface;)Z", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCaptureSession#supportsOfflineProcessing(android.view.Surface)>
pub fn[T : @AndroidView.IsSurface] CameraCaptureSession::supports_offline_processing(
  self : CameraCaptureSession,
  surface : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_camera_capture_session__supports_offline_processing.invoke_bool_obj(
    self.0,
    surface.as_surface().as_jobject(),
  )
  value
}

///|
pub fn CameraCaptureSession::supports_offline_processing_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_camera_capture_session__switch_to_offline : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraCaptureSession", b"switchToOffline", b"(Ljava/util/Collection;Ljava/util/concurrent/Executor;Landroid/hardware/camera2/CameraOfflineSession$CameraOfflineSessionCallback;)Landroid/hardware/camera2/CameraOfflineSession;",
  false,
)

///|
/// signature: (Ljava/util/Collection<Landroid/view/Surface;>;Ljava/util/concurrent/Executor;Landroid/hardware/camera2/CameraOfflineSession$CameraOfflineSessionCallback;)Landroid/hardware/camera2/CameraOfflineSession;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCaptureSession#switchToOffline(java.util.Collection,%20java.util.concurrent.Executor,%20android.hardware.camera2.CameraOfflineSession.CameraOfflineSessionCallback)>
pub fn[
  T0 : @JavaUtil.IsCollection,
  T1 : @JavaUtilConcurrent.IsExecutor,
  T2 : IsCameraOfflineSession_CameraOfflineSessionCallback,
] CameraCaptureSession::switch_to_offline(
  self : CameraCaptureSession,
  offline_surfaces : T0,
  executor : T1,
  listener : T2,
) -> CameraOfflineSession? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_camera_capture_session__switch_to_offline.borrow_args(3)
  let held0 = offline_surfaces.as_collection().as_jobject()
  args.set_obj(0, held0)
  let held1 = executor.as_executor().as_jobject()
  args.set_obj(1, held1)
  let held2 = listener
    .as_camera_offline_session_camera_offline_session_callback()
    .as_jobject()
  args.set_obj(2, held2)
  let value = m_camera_capture_session__switch_to_offline.invoke_obj(
    self.0,
    args,
  )
  m_camera_capture_session__switch_to_offline.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(CameraOfflineSession::from_jobject(obj))
  }
}

///|
pub fn CameraCaptureSession::switch_to_offline_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_camera_capture_session__update_output_configuration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraCaptureSession", b"updateOutputConfiguration",
  b"(Landroid/hardware/camera2/params/OutputConfiguration;)V", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCaptureSession#updateOutputConfiguration(android.hardware.camera2.params.OutputConfiguration)>
pub fn[T : @AndroidHardwareCamera2Params.IsOutputConfiguration] CameraCaptureSession::update_output_configuration(
  self : CameraCaptureSession,
  config : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_camera_capture_session__update_output_configuration.invoke_void_obj(
    self.0,
    config.as_output_configuration().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
pub fn CameraCaptureSession::update_output_configuration_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
pub fn[T : @JniRuntime.JavaObject] CameraCaptureSession::cast(
  obj : T,
) -> CameraCaptureSession? {
  @JniRuntime.cast(obj.as_jobject())
}
