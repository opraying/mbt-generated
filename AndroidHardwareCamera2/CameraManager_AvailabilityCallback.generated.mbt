///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraManager.AvailabilityCallback>
/// java: android.hardware.camera2.CameraManager$AvailabilityCallback
pub struct CameraManager_AvailabilityCallback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CameraManager_AvailabilityCallback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CameraManager_AvailabilityCallback with fn from_jobject(
  obj,
) {
  CameraManager_AvailabilityCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for CameraManager_AvailabilityCallback with fn static_class_name() {
  Some(b"android/hardware/camera2/CameraManager$AvailabilityCallback")
}

///|
pub impl Eq for CameraManager_AvailabilityCallback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CameraManager_AvailabilityCallback with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CameraManager_AvailabilityCallback with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CameraManager_AvailabilityCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CameraManager_AvailabilityCallback with Eq::{equal, not_equal}

///|
pub extend CameraManager_AvailabilityCallback with Hash::{hash_combine, hash}

///|
pub extend CameraManager_AvailabilityCallback with Show::{output, to_string}

///|
pub impl @debug.Debug for CameraManager_AvailabilityCallback with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "CameraManager_AvailabilityCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CameraManager_AvailabilityCallback with @debug.Debug::{to_repr}

///|
pub(open) trait IsCameraManager_AvailabilityCallback {
  fn as_camera_manager_availability_callback(Self) -> CameraManager_AvailabilityCallback
}

///|
pub impl IsCameraManager_AvailabilityCallback for CameraManager_AvailabilityCallback with fn as_camera_manager_availability_callback(
  self,
) {
  self
}

///|
pub extend CameraManager_AvailabilityCallback with IsCameraManager_AvailabilityCallback::{
  as_camera_manager_availability_callback,
}

///|
pub impl @JavaLang.IsObject for CameraManager_AvailabilityCallback with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CameraManager_AvailabilityCallback with @JavaLang.IsObject::{
  as_object,
}

///|
let m_camera_manager_availability_callback__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraManager$AvailabilityCallback", b"<init>", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraManager.AvailabilityCallback#AvailabilityCallback()>
pub fn CameraManager_AvailabilityCallback::new() -> CameraManager_AvailabilityCallback {
  let made = m_camera_manager_availability_callback__new.invoke_new_0()
  match made {
    Some(obj) => CameraManager_AvailabilityCallback::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CameraManager_AvailabilityCallback::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_camera_manager_availability_callback__on_camera_access_priorities_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraManager$AvailabilityCallback", b"onCameraAccessPrioritiesChanged",
  b"()V", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraManager.AvailabilityCallback#onCameraAccessPrioritiesChanged()>
pub fn CameraManager_AvailabilityCallback::on_camera_access_priorities_changed(
  self : CameraManager_AvailabilityCallback,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_camera_manager_availability_callback__on_camera_access_priorities_changed.invoke_void_0(
    self.0,
  )
}

///|
pub fn CameraManager_AvailabilityCallback::on_camera_access_priorities_changed_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_camera_manager_availability_callback__on_camera_available : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraManager$AvailabilityCallback", b"onCameraAvailable",
  b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraManager.AvailabilityCallback#onCameraAvailable(java.lang.String)>
pub fn CameraManager_AvailabilityCallback::on_camera_available(
  self : CameraManager_AvailabilityCallback,
  camera_id : String,
) -> Unit {
  let args = m_camera_manager_availability_callback__on_camera_available.borrow_args(
    1,
  )
  args.set_string(0, camera_id)
  m_camera_manager_availability_callback__on_camera_available.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_camera_manager_availability_callback__on_camera_available.release_args()
}

///|
let m_camera_manager_availability_callback__on_camera_unavailable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraManager$AvailabilityCallback", b"onCameraUnavailable",
  b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraManager.AvailabilityCallback#onCameraUnavailable(java.lang.String)>
pub fn CameraManager_AvailabilityCallback::on_camera_unavailable(
  self : CameraManager_AvailabilityCallback,
  camera_id : String,
) -> Unit {
  let args = m_camera_manager_availability_callback__on_camera_unavailable.borrow_args(
    1,
  )
  args.set_string(0, camera_id)
  m_camera_manager_availability_callback__on_camera_unavailable.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_camera_manager_availability_callback__on_camera_unavailable.release_args()
}

///|
let m_camera_manager_availability_callback__on_physical_camera_available : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraManager$AvailabilityCallback", b"onPhysicalCameraAvailable",
  b"(Ljava/lang/String;Ljava/lang/String;)V", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraManager.AvailabilityCallback#onPhysicalCameraAvailable(java.lang.String,%20java.lang.String)>
pub fn CameraManager_AvailabilityCallback::on_physical_camera_available(
  self : CameraManager_AvailabilityCallback,
  camera_id : String,
  physical_camera_id : String,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_camera_manager_availability_callback__on_physical_camera_available.borrow_args(
    2,
  )
  args.set_string(0, camera_id)
  args.set_string(1, physical_camera_id)
  m_camera_manager_availability_callback__on_physical_camera_available.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_camera_manager_availability_callback__on_physical_camera_available.release_args()
}

///|
pub fn CameraManager_AvailabilityCallback::on_physical_camera_available_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_camera_manager_availability_callback__on_physical_camera_unavailable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraManager$AvailabilityCallback", b"onPhysicalCameraUnavailable",
  b"(Ljava/lang/String;Ljava/lang/String;)V", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraManager.AvailabilityCallback#onPhysicalCameraUnavailable(java.lang.String,%20java.lang.String)>
pub fn CameraManager_AvailabilityCallback::on_physical_camera_unavailable(
  self : CameraManager_AvailabilityCallback,
  camera_id : String,
  physical_camera_id : String,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_camera_manager_availability_callback__on_physical_camera_unavailable.borrow_args(
    2,
  )
  args.set_string(0, camera_id)
  args.set_string(1, physical_camera_id)
  m_camera_manager_availability_callback__on_physical_camera_unavailable.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_camera_manager_availability_callback__on_physical_camera_unavailable.release_args()
}

///|
pub fn CameraManager_AvailabilityCallback::on_physical_camera_unavailable_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] CameraManager_AvailabilityCallback::cast(
  obj : T,
) -> CameraManager_AvailabilityCallback? {
  @JniRuntime.cast(obj.as_jobject())
}
