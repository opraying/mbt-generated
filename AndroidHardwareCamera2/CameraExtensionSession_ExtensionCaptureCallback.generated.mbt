///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraExtensionSession.ExtensionCaptureCallback>
/// java: android.hardware.camera2.CameraExtensionSession$ExtensionCaptureCallback
pub struct CameraExtensionSession_ExtensionCaptureCallback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CameraExtensionSession_ExtensionCaptureCallback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CameraExtensionSession_ExtensionCaptureCallback with fn from_jobject(
  obj,
) {
  CameraExtensionSession_ExtensionCaptureCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for CameraExtensionSession_ExtensionCaptureCallback with fn static_class_name() {
  Some(
    b"android/hardware/camera2/CameraExtensionSession$ExtensionCaptureCallback",
  )
}

///|
pub impl Eq for CameraExtensionSession_ExtensionCaptureCallback with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for CameraExtensionSession_ExtensionCaptureCallback with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CameraExtensionSession_ExtensionCaptureCallback with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CameraExtensionSession_ExtensionCaptureCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CameraExtensionSession_ExtensionCaptureCallback with Eq::{
  equal,
  not_equal,
}

///|
pub extend CameraExtensionSession_ExtensionCaptureCallback with Hash::{
  hash_combine,
  hash,
}

///|
pub extend CameraExtensionSession_ExtensionCaptureCallback with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for CameraExtensionSession_ExtensionCaptureCallback with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "CameraExtensionSession_ExtensionCaptureCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CameraExtensionSession_ExtensionCaptureCallback with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsCameraExtensionSession_ExtensionCaptureCallback {
  fn as_camera_extension_session_extension_capture_callback(Self) -> CameraExtensionSession_ExtensionCaptureCallback
}

///|
pub impl IsCameraExtensionSession_ExtensionCaptureCallback for CameraExtensionSession_ExtensionCaptureCallback with fn as_camera_extension_session_extension_capture_callback(
  self,
) {
  self
}

///|
pub extend CameraExtensionSession_ExtensionCaptureCallback with IsCameraExtensionSession_ExtensionCaptureCallback::{
  as_camera_extension_session_extension_capture_callback,
}

///|
pub impl @JavaLang.IsObject for CameraExtensionSession_ExtensionCaptureCallback with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CameraExtensionSession_ExtensionCaptureCallback with @JavaLang.IsObject::{
  as_object,
}

///|
let m_camera_extension_session_extension_capture_callback__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraExtensionSession$ExtensionCaptureCallback", b"<init>",
  b"()V", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraExtensionSession.ExtensionCaptureCallback#ExtensionCaptureCallback()>
pub fn CameraExtensionSession_ExtensionCaptureCallback::new() -> CameraExtensionSession_ExtensionCaptureCallback raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let made = m_camera_extension_session_extension_capture_callback__new.invoke_new_0()
  match made {
    Some(obj) =>
      CameraExtensionSession_ExtensionCaptureCallback::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CameraExtensionSession_ExtensionCaptureCallback::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn CameraExtensionSession_ExtensionCaptureCallback::new_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_camera_extension_session_extension_capture_callback__on_capture_failed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraExtensionSession$ExtensionCaptureCallback", b"onCaptureFailed",
  b"(Landroid/hardware/camera2/CameraExtensionSession;Landroid/hardware/camera2/CaptureRequest;)V",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraExtensionSession.ExtensionCaptureCallback#onCaptureFailed(android.hardware.camera2.CameraExtensionSession,%20android.hardware.camera2.CaptureRequest)>
pub fn[T0 : IsCameraExtensionSession, T1 : IsCaptureRequest] CameraExtensionSession_ExtensionCaptureCallback::on_capture_failed(
  self : CameraExtensionSession_ExtensionCaptureCallback,
  session : T0,
  request : T1,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_camera_extension_session_extension_capture_callback__on_capture_failed.invoke_void_obj_obj(
    self.0,
    session.as_camera_extension_session().as_jobject(),
    request.as_capture_request().as_jobject(),
  )
}

///|
pub fn CameraExtensionSession_ExtensionCaptureCallback::on_capture_failed_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_camera_extension_session_extension_capture_callback__on_capture_failed_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraExtensionSession$ExtensionCaptureCallback", b"onCaptureFailed",
  b"(Landroid/hardware/camera2/CameraExtensionSession;Landroid/hardware/camera2/CaptureRequest;I)V",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraExtensionSession.ExtensionCaptureCallback#onCaptureFailed(android.hardware.camera2.CameraExtensionSession,%20android.hardware.camera2.CaptureRequest,%20int)>
pub fn[T0 : IsCameraExtensionSession, T1 : IsCaptureRequest] CameraExtensionSession_ExtensionCaptureCallback::on_capture_failed_int(
  self : CameraExtensionSession_ExtensionCaptureCallback,
  session : T0,
  request : T1,
  failure : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_camera_extension_session_extension_capture_callback__on_capture_failed_int.borrow_args(
    3,
  )
  let held0 = session.as_camera_extension_session().as_jobject()
  args.set_obj(0, held0)
  let held1 = request.as_capture_request().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, failure)
  m_camera_extension_session_extension_capture_callback__on_capture_failed_int.invoke_void(
    self.0,
    args,
  )
  m_camera_extension_session_extension_capture_callback__on_capture_failed_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
pub fn CameraExtensionSession_ExtensionCaptureCallback::on_capture_failed_int_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_camera_extension_session_extension_capture_callback__on_capture_process_progressed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraExtensionSession$ExtensionCaptureCallback", b"onCaptureProcessProgressed",
  b"(Landroid/hardware/camera2/CameraExtensionSession;Landroid/hardware/camera2/CaptureRequest;I)V",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraExtensionSession.ExtensionCaptureCallback#onCaptureProcessProgressed(android.hardware.camera2.CameraExtensionSession,%20android.hardware.camera2.CaptureRequest,%20int)>
pub fn[T0 : IsCameraExtensionSession, T1 : IsCaptureRequest] CameraExtensionSession_ExtensionCaptureCallback::on_capture_process_progressed(
  self : CameraExtensionSession_ExtensionCaptureCallback,
  session : T0,
  request : T1,
  progress : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_camera_extension_session_extension_capture_callback__on_capture_process_progressed.borrow_args(
    3,
  )
  let held0 = session.as_camera_extension_session().as_jobject()
  args.set_obj(0, held0)
  let held1 = request.as_capture_request().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, progress)
  m_camera_extension_session_extension_capture_callback__on_capture_process_progressed.invoke_void(
    self.0,
    args,
  )
  m_camera_extension_session_extension_capture_callback__on_capture_process_progressed.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
pub fn CameraExtensionSession_ExtensionCaptureCallback::on_capture_process_progressed_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_camera_extension_session_extension_capture_callback__on_capture_process_started : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraExtensionSession$ExtensionCaptureCallback", b"onCaptureProcessStarted",
  b"(Landroid/hardware/camera2/CameraExtensionSession;Landroid/hardware/camera2/CaptureRequest;)V",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraExtensionSession.ExtensionCaptureCallback#onCaptureProcessStarted(android.hardware.camera2.CameraExtensionSession,%20android.hardware.camera2.CaptureRequest)>
pub fn[T0 : IsCameraExtensionSession, T1 : IsCaptureRequest] CameraExtensionSession_ExtensionCaptureCallback::on_capture_process_started(
  self : CameraExtensionSession_ExtensionCaptureCallback,
  session : T0,
  request : T1,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_camera_extension_session_extension_capture_callback__on_capture_process_started.invoke_void_obj_obj(
    self.0,
    session.as_camera_extension_session().as_jobject(),
    request.as_capture_request().as_jobject(),
  )
}

///|
pub fn CameraExtensionSession_ExtensionCaptureCallback::on_capture_process_started_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_camera_extension_session_extension_capture_callback__on_capture_result_available : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraExtensionSession$ExtensionCaptureCallback", b"onCaptureResultAvailable",
  b"(Landroid/hardware/camera2/CameraExtensionSession;Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/TotalCaptureResult;)V",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraExtensionSession.ExtensionCaptureCallback#onCaptureResultAvailable(android.hardware.camera2.CameraExtensionSession,%20android.hardware.camera2.CaptureRequest,%20android.hardware.camera2.TotalCaptureResult)>
pub fn[
  T0 : IsCameraExtensionSession,
  T1 : IsCaptureRequest,
  T2 : IsTotalCaptureResult,
] CameraExtensionSession_ExtensionCaptureCallback::on_capture_result_available(
  self : CameraExtensionSession_ExtensionCaptureCallback,
  session : T0,
  request : T1,
  result : T2,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_camera_extension_session_extension_capture_callback__on_capture_result_available.borrow_args(
    3,
  )
  let held0 = session.as_camera_extension_session().as_jobject()
  args.set_obj(0, held0)
  let held1 = request.as_capture_request().as_jobject()
  args.set_obj(1, held1)
  let held2 = result.as_total_capture_result().as_jobject()
  args.set_obj(2, held2)
  m_camera_extension_session_extension_capture_callback__on_capture_result_available.invoke_void(
    self.0,
    args,
  )
  m_camera_extension_session_extension_capture_callback__on_capture_result_available.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
pub fn CameraExtensionSession_ExtensionCaptureCallback::on_capture_result_available_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_camera_extension_session_extension_capture_callback__on_capture_sequence_aborted : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraExtensionSession$ExtensionCaptureCallback", b"onCaptureSequenceAborted",
  b"(Landroid/hardware/camera2/CameraExtensionSession;I)V", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraExtensionSession.ExtensionCaptureCallback#onCaptureSequenceAborted(android.hardware.camera2.CameraExtensionSession,%20int)>
pub fn[T : IsCameraExtensionSession] CameraExtensionSession_ExtensionCaptureCallback::on_capture_sequence_aborted(
  self : CameraExtensionSession_ExtensionCaptureCallback,
  session : T,
  sequence_id : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_camera_extension_session_extension_capture_callback__on_capture_sequence_aborted.invoke_void_obj_i32(
    self.0,
    session.as_camera_extension_session().as_jobject(),
    sequence_id,
  )
}

///|
pub fn CameraExtensionSession_ExtensionCaptureCallback::on_capture_sequence_aborted_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_camera_extension_session_extension_capture_callback__on_capture_sequence_completed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraExtensionSession$ExtensionCaptureCallback", b"onCaptureSequenceCompleted",
  b"(Landroid/hardware/camera2/CameraExtensionSession;I)V", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraExtensionSession.ExtensionCaptureCallback#onCaptureSequenceCompleted(android.hardware.camera2.CameraExtensionSession,%20int)>
pub fn[T : IsCameraExtensionSession] CameraExtensionSession_ExtensionCaptureCallback::on_capture_sequence_completed(
  self : CameraExtensionSession_ExtensionCaptureCallback,
  session : T,
  sequence_id : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_camera_extension_session_extension_capture_callback__on_capture_sequence_completed.invoke_void_obj_i32(
    self.0,
    session.as_camera_extension_session().as_jobject(),
    sequence_id,
  )
}

///|
pub fn CameraExtensionSession_ExtensionCaptureCallback::on_capture_sequence_completed_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_camera_extension_session_extension_capture_callback__on_capture_started : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraExtensionSession$ExtensionCaptureCallback", b"onCaptureStarted",
  b"(Landroid/hardware/camera2/CameraExtensionSession;Landroid/hardware/camera2/CaptureRequest;J)V",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraExtensionSession.ExtensionCaptureCallback#onCaptureStarted(android.hardware.camera2.CameraExtensionSession,%20android.hardware.camera2.CaptureRequest,%20long)>
pub fn[T0 : IsCameraExtensionSession, T1 : IsCaptureRequest] CameraExtensionSession_ExtensionCaptureCallback::on_capture_started(
  self : CameraExtensionSession_ExtensionCaptureCallback,
  session : T0,
  request : T1,
  timestamp : Int64,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_camera_extension_session_extension_capture_callback__on_capture_started.borrow_args(
    3,
  )
  let held0 = session.as_camera_extension_session().as_jobject()
  args.set_obj(0, held0)
  let held1 = request.as_capture_request().as_jobject()
  args.set_obj(1, held1)
  args.set_i64(2, timestamp)
  m_camera_extension_session_extension_capture_callback__on_capture_started.invoke_void(
    self.0,
    args,
  )
  m_camera_extension_session_extension_capture_callback__on_capture_started.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
pub fn CameraExtensionSession_ExtensionCaptureCallback::on_capture_started_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
pub fn[T : @JniRuntime.JavaObject] CameraExtensionSession_ExtensionCaptureCallback::cast(
  obj : T,
) -> CameraExtensionSession_ExtensionCaptureCallback? {
  @JniRuntime.cast(obj.as_jobject())
}
