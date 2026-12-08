///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraExtensionSession.StateCallback>
/// java: android.hardware.camera2.CameraExtensionSession$StateCallback
pub struct CameraExtensionSession_StateCallback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CameraExtensionSession_StateCallback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CameraExtensionSession_StateCallback with fn from_jobject(
  obj,
) {
  CameraExtensionSession_StateCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for CameraExtensionSession_StateCallback with fn static_class_name() {
  Some(b"android/hardware/camera2/CameraExtensionSession$StateCallback")
}

///|
pub impl Eq for CameraExtensionSession_StateCallback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CameraExtensionSession_StateCallback with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CameraExtensionSession_StateCallback with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CameraExtensionSession_StateCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CameraExtensionSession_StateCallback with Eq::{equal, not_equal}

///|
pub extend CameraExtensionSession_StateCallback with Hash::{hash_combine, hash}

///|
pub extend CameraExtensionSession_StateCallback with Show::{output, to_string}

///|
pub impl @debug.Debug for CameraExtensionSession_StateCallback with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "CameraExtensionSession_StateCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CameraExtensionSession_StateCallback with @debug.Debug::{to_repr}

///|
pub(open) trait IsCameraExtensionSession_StateCallback {
  fn as_camera_extension_session_state_callback(Self) -> CameraExtensionSession_StateCallback
}

///|
pub impl IsCameraExtensionSession_StateCallback for CameraExtensionSession_StateCallback with fn as_camera_extension_session_state_callback(
  self,
) {
  self
}

///|
pub extend CameraExtensionSession_StateCallback with IsCameraExtensionSession_StateCallback::{
  as_camera_extension_session_state_callback,
}

///|
pub impl @JavaLang.IsObject for CameraExtensionSession_StateCallback with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CameraExtensionSession_StateCallback with @JavaLang.IsObject::{
  as_object,
}

///|
let m_camera_extension_session_state_callback__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraExtensionSession$StateCallback", b"<init>", b"()V",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraExtensionSession.StateCallback#StateCallback()>
pub fn CameraExtensionSession_StateCallback::new() -> CameraExtensionSession_StateCallback raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let made = m_camera_extension_session_state_callback__new.invoke_new_0()
  match made {
    Some(obj) => CameraExtensionSession_StateCallback::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CameraExtensionSession_StateCallback::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn CameraExtensionSession_StateCallback::new_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_camera_extension_session_state_callback__on_closed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraExtensionSession$StateCallback", b"onClosed",
  b"(Landroid/hardware/camera2/CameraExtensionSession;)V", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraExtensionSession.StateCallback#onClosed(android.hardware.camera2.CameraExtensionSession)>
pub fn[T : IsCameraExtensionSession] CameraExtensionSession_StateCallback::on_closed(
  self : CameraExtensionSession_StateCallback,
  session : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_camera_extension_session_state_callback__on_closed.invoke_void_obj(
    self.0,
    session.as_camera_extension_session().as_jobject(),
  )
}

///|
pub fn CameraExtensionSession_StateCallback::on_closed_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_camera_extension_session_state_callback__on_configure_failed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraExtensionSession$StateCallback", b"onConfigureFailed",
  b"(Landroid/hardware/camera2/CameraExtensionSession;)V", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraExtensionSession.StateCallback#onConfigureFailed(android.hardware.camera2.CameraExtensionSession)>
pub fn[T : IsCameraExtensionSession] CameraExtensionSession_StateCallback::on_configure_failed(
  self : CameraExtensionSession_StateCallback,
  arg0 : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_camera_extension_session_state_callback__on_configure_failed.invoke_void_obj(
    self.0,
    arg0.as_camera_extension_session().as_jobject(),
  )
}

///|
pub fn CameraExtensionSession_StateCallback::on_configure_failed_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_camera_extension_session_state_callback__on_configured : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraExtensionSession$StateCallback", b"onConfigured",
  b"(Landroid/hardware/camera2/CameraExtensionSession;)V", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraExtensionSession.StateCallback#onConfigured(android.hardware.camera2.CameraExtensionSession)>
pub fn[T : IsCameraExtensionSession] CameraExtensionSession_StateCallback::on_configured(
  self : CameraExtensionSession_StateCallback,
  arg0 : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_camera_extension_session_state_callback__on_configured.invoke_void_obj(
    self.0,
    arg0.as_camera_extension_session().as_jobject(),
  )
}

///|
pub fn CameraExtensionSession_StateCallback::on_configured_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
pub fn[T : @JniRuntime.JavaObject] CameraExtensionSession_StateCallback::cast(
  obj : T,
) -> CameraExtensionSession_StateCallback? {
  @JniRuntime.cast(obj.as_jobject())
}
