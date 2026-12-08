///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraOfflineSession.CameraOfflineSessionCallback>
/// java: android.hardware.camera2.CameraOfflineSession$CameraOfflineSessionCallback
pub struct CameraOfflineSession_CameraOfflineSessionCallback(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for CameraOfflineSession_CameraOfflineSessionCallback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CameraOfflineSession_CameraOfflineSessionCallback with fn from_jobject(
  obj,
) {
  CameraOfflineSession_CameraOfflineSessionCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for CameraOfflineSession_CameraOfflineSessionCallback with fn static_class_name() {
  Some(
    b"android/hardware/camera2/CameraOfflineSession$CameraOfflineSessionCallback",
  )
}

///|
pub impl Eq for CameraOfflineSession_CameraOfflineSessionCallback with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for CameraOfflineSession_CameraOfflineSessionCallback with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CameraOfflineSession_CameraOfflineSessionCallback with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CameraOfflineSession_CameraOfflineSessionCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CameraOfflineSession_CameraOfflineSessionCallback with Eq::{
  equal,
  not_equal,
}

///|
pub extend CameraOfflineSession_CameraOfflineSessionCallback with Hash::{
  hash_combine,
  hash,
}

///|
pub extend CameraOfflineSession_CameraOfflineSessionCallback with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for CameraOfflineSession_CameraOfflineSessionCallback with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "CameraOfflineSession_CameraOfflineSessionCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CameraOfflineSession_CameraOfflineSessionCallback with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsCameraOfflineSession_CameraOfflineSessionCallback {
  fn as_camera_offline_session_camera_offline_session_callback(Self) -> CameraOfflineSession_CameraOfflineSessionCallback
}

///|
pub impl IsCameraOfflineSession_CameraOfflineSessionCallback for CameraOfflineSession_CameraOfflineSessionCallback with fn as_camera_offline_session_camera_offline_session_callback(
  self,
) {
  self
}

///|
pub extend CameraOfflineSession_CameraOfflineSessionCallback with IsCameraOfflineSession_CameraOfflineSessionCallback::{
  as_camera_offline_session_camera_offline_session_callback,
}

///|
pub impl @JavaLang.IsObject for CameraOfflineSession_CameraOfflineSessionCallback with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CameraOfflineSession_CameraOfflineSessionCallback with @JavaLang.IsObject::{
  as_object,
}

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraOfflineSession.CameraOfflineSessionCallback#STATUS_INTERNAL_ERROR>
pub const CameraOfflineSession_CameraOfflineSessionCallback_STATUS_INTERNAL_ERROR : Int32 = 0

///|
let m_camera_offline_session_camera_offline_session_callback__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraOfflineSession$CameraOfflineSessionCallback",
  b"<init>", b"()V", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraOfflineSession.CameraOfflineSessionCallback#CameraOfflineSessionCallback()>
pub fn CameraOfflineSession_CameraOfflineSessionCallback::new() -> CameraOfflineSession_CameraOfflineSessionCallback raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let made = m_camera_offline_session_camera_offline_session_callback__new.invoke_new_0()
  match made {
    Some(obj) =>
      CameraOfflineSession_CameraOfflineSessionCallback::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CameraOfflineSession_CameraOfflineSessionCallback::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn CameraOfflineSession_CameraOfflineSessionCallback::new_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_camera_offline_session_camera_offline_session_callback__on_closed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraOfflineSession$CameraOfflineSessionCallback",
  b"onClosed", b"(Landroid/hardware/camera2/CameraOfflineSession;)V", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraOfflineSession.CameraOfflineSessionCallback#onClosed(android.hardware.camera2.CameraOfflineSession)>
pub fn[T : IsCameraOfflineSession] CameraOfflineSession_CameraOfflineSessionCallback::on_closed(
  self : CameraOfflineSession_CameraOfflineSessionCallback,
  arg0 : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_camera_offline_session_camera_offline_session_callback__on_closed.invoke_void_obj(
    self.0,
    arg0.as_camera_offline_session().as_jobject(),
  )
}

///|
pub fn CameraOfflineSession_CameraOfflineSessionCallback::on_closed_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_camera_offline_session_camera_offline_session_callback__on_error : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraOfflineSession$CameraOfflineSessionCallback",
  b"onError", b"(Landroid/hardware/camera2/CameraOfflineSession;I)V", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraOfflineSession.CameraOfflineSessionCallback#onError(android.hardware.camera2.CameraOfflineSession,%20int)>
pub fn[T : IsCameraOfflineSession] CameraOfflineSession_CameraOfflineSessionCallback::on_error(
  self : CameraOfflineSession_CameraOfflineSessionCallback,
  arg0 : T,
  arg1 : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_camera_offline_session_camera_offline_session_callback__on_error.invoke_void_obj_i32(
    self.0,
    arg0.as_camera_offline_session().as_jobject(),
    arg1,
  )
}

///|
pub fn CameraOfflineSession_CameraOfflineSessionCallback::on_error_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_camera_offline_session_camera_offline_session_callback__on_idle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraOfflineSession$CameraOfflineSessionCallback",
  b"onIdle", b"(Landroid/hardware/camera2/CameraOfflineSession;)V", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraOfflineSession.CameraOfflineSessionCallback#onIdle(android.hardware.camera2.CameraOfflineSession)>
pub fn[T : IsCameraOfflineSession] CameraOfflineSession_CameraOfflineSessionCallback::on_idle(
  self : CameraOfflineSession_CameraOfflineSessionCallback,
  arg0 : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_camera_offline_session_camera_offline_session_callback__on_idle.invoke_void_obj(
    self.0,
    arg0.as_camera_offline_session().as_jobject(),
  )
}

///|
pub fn CameraOfflineSession_CameraOfflineSessionCallback::on_idle_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_camera_offline_session_camera_offline_session_callback__on_ready : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraOfflineSession$CameraOfflineSessionCallback",
  b"onReady", b"(Landroid/hardware/camera2/CameraOfflineSession;)V", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraOfflineSession.CameraOfflineSessionCallback#onReady(android.hardware.camera2.CameraOfflineSession)>
pub fn[T : IsCameraOfflineSession] CameraOfflineSession_CameraOfflineSessionCallback::on_ready(
  self : CameraOfflineSession_CameraOfflineSessionCallback,
  arg0 : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_camera_offline_session_camera_offline_session_callback__on_ready.invoke_void_obj(
    self.0,
    arg0.as_camera_offline_session().as_jobject(),
  )
}

///|
pub fn CameraOfflineSession_CameraOfflineSessionCallback::on_ready_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_camera_offline_session_camera_offline_session_callback__on_switch_failed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraOfflineSession$CameraOfflineSessionCallback",
  b"onSwitchFailed", b"(Landroid/hardware/camera2/CameraOfflineSession;)V", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraOfflineSession.CameraOfflineSessionCallback#onSwitchFailed(android.hardware.camera2.CameraOfflineSession)>
pub fn[T : IsCameraOfflineSession] CameraOfflineSession_CameraOfflineSessionCallback::on_switch_failed(
  self : CameraOfflineSession_CameraOfflineSessionCallback,
  arg0 : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_camera_offline_session_camera_offline_session_callback__on_switch_failed.invoke_void_obj(
    self.0,
    arg0.as_camera_offline_session().as_jobject(),
  )
}

///|
pub fn CameraOfflineSession_CameraOfflineSessionCallback::on_switch_failed_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] CameraOfflineSession_CameraOfflineSessionCallback::cast(
  obj : T,
) -> CameraOfflineSession_CameraOfflineSessionCallback? {
  @JniRuntime.cast(obj.as_jobject())
}
