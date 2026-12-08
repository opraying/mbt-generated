///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraManager.TorchCallback>
/// java: android.hardware.camera2.CameraManager$TorchCallback
pub struct CameraManager_TorchCallback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CameraManager_TorchCallback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CameraManager_TorchCallback with fn from_jobject(
  obj,
) {
  CameraManager_TorchCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for CameraManager_TorchCallback with fn static_class_name() {
  Some(b"android/hardware/camera2/CameraManager$TorchCallback")
}

///|
pub impl Eq for CameraManager_TorchCallback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CameraManager_TorchCallback with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CameraManager_TorchCallback with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CameraManager_TorchCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CameraManager_TorchCallback with Eq::{equal, not_equal}

///|
pub extend CameraManager_TorchCallback with Hash::{hash_combine, hash}

///|
pub extend CameraManager_TorchCallback with Show::{output, to_string}

///|
pub impl @debug.Debug for CameraManager_TorchCallback with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CameraManager_TorchCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CameraManager_TorchCallback with @debug.Debug::{to_repr}

///|
pub(open) trait IsCameraManager_TorchCallback {
  fn as_camera_manager_torch_callback(Self) -> CameraManager_TorchCallback
}

///|
pub impl IsCameraManager_TorchCallback for CameraManager_TorchCallback with fn as_camera_manager_torch_callback(
  self,
) {
  self
}

///|
pub extend CameraManager_TorchCallback with IsCameraManager_TorchCallback::{
  as_camera_manager_torch_callback,
}

///|
pub impl @JavaLang.IsObject for CameraManager_TorchCallback with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CameraManager_TorchCallback with @JavaLang.IsObject::{as_object}

///|
let m_camera_manager_torch_callback__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraManager$TorchCallback", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraManager.TorchCallback#TorchCallback()>
pub fn CameraManager_TorchCallback::new() -> CameraManager_TorchCallback {
  let made = m_camera_manager_torch_callback__new.invoke_new_0()
  match made {
    Some(obj) => CameraManager_TorchCallback::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CameraManager_TorchCallback::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_camera_manager_torch_callback__on_torch_mode_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraManager$TorchCallback", b"onTorchModeChanged",
  b"(Ljava/lang/String;Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraManager.TorchCallback#onTorchModeChanged(java.lang.String,%20boolean)>
pub fn CameraManager_TorchCallback::on_torch_mode_changed(
  self : CameraManager_TorchCallback,
  camera_id : String,
  enabled : Bool,
) -> Unit {
  let args = m_camera_manager_torch_callback__on_torch_mode_changed.borrow_args(
    2,
  )
  args.set_string(0, camera_id)
  args.set_bool(1, enabled)
  m_camera_manager_torch_callback__on_torch_mode_changed.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_camera_manager_torch_callback__on_torch_mode_changed.release_args()
}

///|
let m_camera_manager_torch_callback__on_torch_mode_unavailable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraManager$TorchCallback", b"onTorchModeUnavailable",
  b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraManager.TorchCallback#onTorchModeUnavailable(java.lang.String)>
pub fn CameraManager_TorchCallback::on_torch_mode_unavailable(
  self : CameraManager_TorchCallback,
  camera_id : String,
) -> Unit {
  let args = m_camera_manager_torch_callback__on_torch_mode_unavailable.borrow_args(
    1,
  )
  args.set_string(0, camera_id)
  m_camera_manager_torch_callback__on_torch_mode_unavailable.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_camera_manager_torch_callback__on_torch_mode_unavailable.release_args()
}

///|
let m_camera_manager_torch_callback__on_torch_strength_level_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraManager$TorchCallback", b"onTorchStrengthLevelChanged",
  b"(Ljava/lang/String;I)V", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraManager.TorchCallback#onTorchStrengthLevelChanged(java.lang.String,%20int)>
pub fn CameraManager_TorchCallback::on_torch_strength_level_changed(
  self : CameraManager_TorchCallback,
  camera_id : String,
  new_strength_level : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_camera_manager_torch_callback__on_torch_strength_level_changed.borrow_args(
    2,
  )
  args.set_string(0, camera_id)
  args.set_i32(1, new_strength_level)
  m_camera_manager_torch_callback__on_torch_strength_level_changed.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_camera_manager_torch_callback__on_torch_strength_level_changed.release_args()
}

///|
pub fn CameraManager_TorchCallback::on_torch_strength_level_changed_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject] CameraManager_TorchCallback::cast(
  obj : T,
) -> CameraManager_TorchCallback? {
  @JniRuntime.cast(obj.as_jobject())
}
