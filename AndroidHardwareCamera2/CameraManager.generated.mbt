///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraManager>
/// java: android.hardware.camera2.CameraManager
pub struct CameraManager(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CameraManager with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CameraManager with fn from_jobject(obj) {
  CameraManager(obj)
}

///|
pub impl @JniRuntime.JavaObject for CameraManager with fn static_class_name() {
  Some(b"android/hardware/camera2/CameraManager")
}

///|
pub impl Eq for CameraManager with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CameraManager with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CameraManager with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CameraManager with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CameraManager with Eq::{equal, not_equal}

///|
pub extend CameraManager with Hash::{hash_combine, hash}

///|
pub extend CameraManager with Show::{output, to_string}

///|
pub impl @debug.Debug for CameraManager with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CameraManager",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CameraManager with @debug.Debug::{to_repr}

///|
pub(open) trait IsCameraManager {
  fn as_camera_manager(Self) -> CameraManager
}

///|
pub impl IsCameraManager for CameraManager with fn as_camera_manager(self) {
  self
}

///|
pub extend CameraManager with IsCameraManager::{as_camera_manager}

///|
pub impl @JavaLang.IsObject for CameraManager with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CameraManager with @JavaLang.IsObject::{as_object}

///|
let m_camera_manager__camera_id_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraManager", b"getCameraIdList", b"()[Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraManager#getCameraIdList()>
pub fn CameraManager::camera_id_list(
  self : CameraManager,
) -> @JniRuntime.JObjectArray[@JavaLang.JString] raise @JniRuntime.JniError {
  let value = m_camera_manager__camera_id_list.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObjectArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObjectArray::from_jobject(obj)
  }
}

///|
let m_camera_manager__concurrent_camera_ids : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraManager", b"getConcurrentCameraIds", b"()Ljava/util/Set;",
  false,
)

///|
/// signature: ()Ljava/util/Set<Ljava/util/Set<Ljava/lang/String;>;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraManager#getConcurrentCameraIds()>
pub fn CameraManager::concurrent_camera_ids(
  self : CameraManager,
) -> @JavaUtil.Set[@JavaUtil.Set[@JavaLang.JString]] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_camera_manager__concurrent_camera_ids.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Set::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Set::from_jobject(obj)
  }
}

///|
pub fn CameraManager::concurrent_camera_ids_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_camera_manager__get_camera_characteristics : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraManager", b"getCameraCharacteristics", b"(Ljava/lang/String;)Landroid/hardware/camera2/CameraCharacteristics;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraManager#getCameraCharacteristics(java.lang.String)>
pub fn CameraManager::get_camera_characteristics(
  self : CameraManager,
  camera_id : String,
) -> CameraCharacteristics raise @JniRuntime.JniError {
  let args = m_camera_manager__get_camera_characteristics.borrow_args(1)
  args.set_string(0, camera_id)
  let value = m_camera_manager__get_camera_characteristics.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_camera_manager__get_camera_characteristics.release_args()
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraCharacteristics::from_jobject(obj)
  }
}

///|
let m_camera_manager__get_camera_device_setup : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraManager", b"getCameraDeviceSetup", b"(Ljava/lang/String;)Landroid/hardware/camera2/CameraDevice$CameraDeviceSetup;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraManager#getCameraDeviceSetup(java.lang.String)>
pub fn CameraManager::get_camera_device_setup(
  self : CameraManager,
  camera_id : String,
) -> CameraDevice_CameraDeviceSetup raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_camera_manager__get_camera_device_setup.borrow_args(1)
  args.set_string(0, camera_id)
  let value = m_camera_manager__get_camera_device_setup.invoke_obj(self.0, args)
  args.drop_locals()
  m_camera_manager__get_camera_device_setup.release_args()
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      CameraDevice_CameraDeviceSetup::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraDevice_CameraDeviceSetup::from_jobject(obj)
  }
}

///|
pub fn CameraManager::get_camera_device_setup_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_camera_manager__get_camera_extension_characteristics : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraManager", b"getCameraExtensionCharacteristics",
  b"(Ljava/lang/String;)Landroid/hardware/camera2/CameraExtensionCharacteristics;",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraManager#getCameraExtensionCharacteristics(java.lang.String)>
pub fn CameraManager::get_camera_extension_characteristics(
  self : CameraManager,
  camera_id : String,
) -> CameraExtensionCharacteristics raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_camera_manager__get_camera_extension_characteristics.borrow_args(
    1,
  )
  args.set_string(0, camera_id)
  let value = m_camera_manager__get_camera_extension_characteristics.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_camera_manager__get_camera_extension_characteristics.release_args()
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      CameraExtensionCharacteristics::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CameraExtensionCharacteristics::from_jobject(obj)
  }
}

///|
pub fn CameraManager::get_camera_extension_characteristics_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_camera_manager__get_torch_strength_level : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraManager", b"getTorchStrengthLevel", b"(Ljava/lang/String;)I",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraManager#getTorchStrengthLevel(java.lang.String)>
pub fn CameraManager::get_torch_strength_level(
  self : CameraManager,
  camera_id : String,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_camera_manager__get_torch_strength_level.borrow_args(1)
  args.set_string(0, camera_id)
  let value = m_camera_manager__get_torch_strength_level.invoke_i32(
    self.0,
    args,
  )
  args.drop_locals()
  m_camera_manager__get_torch_strength_level.release_args()
  @JniRuntime.check_jni()
  value
}

///|
pub fn CameraManager::get_torch_strength_level_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_camera_manager__is_camera_device_setup_supported : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraManager", b"isCameraDeviceSetupSupported", b"(Ljava/lang/String;)Z",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraManager#isCameraDeviceSetupSupported(java.lang.String)>
pub fn CameraManager::is_camera_device_setup_supported(
  self : CameraManager,
  camera_id : String,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_camera_manager__is_camera_device_setup_supported.borrow_args(1)
  args.set_string(0, camera_id)
  let value = m_camera_manager__is_camera_device_setup_supported.invoke_bool(
    self.0,
    args,
  )
  args.drop_locals()
  m_camera_manager__is_camera_device_setup_supported.release_args()
  @JniRuntime.check_jni()
  value
}

///|
pub fn CameraManager::is_camera_device_setup_supported_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_camera_manager__is_concurrent_session_configuration_supported : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraManager", b"isConcurrentSessionConfigurationSupported",
  b"(Ljava/util/Map;)Z", false,
)

///|
/// signature: (Ljava/util/Map<Ljava/lang/String;Landroid/hardware/camera2/params/SessionConfiguration;>;)Z
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraManager#isConcurrentSessionConfigurationSupported(java.util.Map)>
pub fn[T : @JavaUtil.IsMap] CameraManager::is_concurrent_session_configuration_supported(
  self : CameraManager,
  camera_id_and_session_config : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_camera_manager__is_concurrent_session_configuration_supported.invoke_bool_obj(
    self.0,
    camera_id_and_session_config.as_map().as_jobject(),
  )
  @JniRuntime.check_jni()
  value
}

///|
pub fn CameraManager::is_concurrent_session_configuration_supported_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_camera_manager__open_camera : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraManager", b"openCamera", b"(Ljava/lang/String;Landroid/hardware/camera2/CameraDevice$StateCallback;Landroid/os/Handler;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraManager#openCamera(java.lang.String,%20android.hardware.camera2.CameraDevice.StateCallback,%20android.os.Handler)>
pub fn[T1 : IsCameraDevice_StateCallback, T2 : @AndroidOs.IsHandler] CameraManager::open_camera(
  self : CameraManager,
  camera_id : String,
  callback : T1,
  handler : T2?,
) -> Unit raise @JniRuntime.JniError {
  let args = m_camera_manager__open_camera.borrow_args(3)
  args.set_string(0, camera_id)
  let held1 = callback.as_camera_device_state_callback().as_jobject()
  args.set_obj(1, held1)
  let held2 = match handler {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_handler().as_jobject()
  }
  args.set_obj(2, held2)
  m_camera_manager__open_camera.invoke_void(self.0, args)
  args.drop_locals()
  m_camera_manager__open_camera.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
}

///|
let m_camera_manager__open_camera_executor_state_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraManager", b"openCamera", b"(Ljava/lang/String;Ljava/util/concurrent/Executor;Landroid/hardware/camera2/CameraDevice$StateCallback;)V",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraManager#openCamera(java.lang.String,%20java.util.concurrent.Executor,%20android.hardware.camera2.CameraDevice.StateCallback)>
pub fn[T1 : @JavaUtilConcurrent.IsExecutor, T2 : IsCameraDevice_StateCallback] CameraManager::open_camera_executor_state_callback(
  self : CameraManager,
  camera_id : String,
  executor : T1,
  callback : T2,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_camera_manager__open_camera_executor_state_callback.borrow_args(
    3,
  )
  args.set_string(0, camera_id)
  let held1 = executor.as_executor().as_jobject()
  args.set_obj(1, held1)
  let held2 = callback.as_camera_device_state_callback().as_jobject()
  args.set_obj(2, held2)
  m_camera_manager__open_camera_executor_state_callback.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_camera_manager__open_camera_executor_state_callback.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
}

///|
pub fn CameraManager::open_camera_executor_state_callback_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_camera_manager__register_availability_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraManager", b"registerAvailabilityCallback", b"(Landroid/hardware/camera2/CameraManager$AvailabilityCallback;Landroid/os/Handler;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraManager#registerAvailabilityCallback(android.hardware.camera2.CameraManager.AvailabilityCallback,%20android.os.Handler)>
pub fn[T0 : IsCameraManager_AvailabilityCallback, T1 : @AndroidOs.IsHandler] CameraManager::register_availability_callback(
  self : CameraManager,
  callback : T0,
  handler : T1?,
) -> Unit {
  let held1 = match handler {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_handler().as_jobject()
  }
  m_camera_manager__register_availability_callback.invoke_void_obj_obj(
    self.0,
    callback.as_camera_manager_availability_callback().as_jobject(),
    held1,
  )
}

///|
let m_camera_manager__register_availability_callback_executor_availability_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraManager", b"registerAvailabilityCallback", b"(Ljava/util/concurrent/Executor;Landroid/hardware/camera2/CameraManager$AvailabilityCallback;)V",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraManager#registerAvailabilityCallback(java.util.concurrent.Executor,%20android.hardware.camera2.CameraManager.AvailabilityCallback)>
pub fn[
  T0 : @JavaUtilConcurrent.IsExecutor,
  T1 : IsCameraManager_AvailabilityCallback,
] CameraManager::register_availability_callback_executor_availability_callback(
  self : CameraManager,
  executor : T0,
  callback : T1,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_camera_manager__register_availability_callback_executor_availability_callback.invoke_void_obj_obj(
    self.0,
    executor.as_executor().as_jobject(),
    callback.as_camera_manager_availability_callback().as_jobject(),
  )
}

///|
pub fn CameraManager::register_availability_callback_executor_availability_callback_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_camera_manager__register_torch_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraManager", b"registerTorchCallback", b"(Landroid/hardware/camera2/CameraManager$TorchCallback;Landroid/os/Handler;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraManager#registerTorchCallback(android.hardware.camera2.CameraManager.TorchCallback,%20android.os.Handler)>
pub fn[T0 : IsCameraManager_TorchCallback, T1 : @AndroidOs.IsHandler] CameraManager::register_torch_callback(
  self : CameraManager,
  callback : T0,
  handler : T1?,
) -> Unit {
  let held1 = match handler {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_handler().as_jobject()
  }
  m_camera_manager__register_torch_callback.invoke_void_obj_obj(
    self.0,
    callback.as_camera_manager_torch_callback().as_jobject(),
    held1,
  )
}

///|
let m_camera_manager__register_torch_callback_executor_torch_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraManager", b"registerTorchCallback", b"(Ljava/util/concurrent/Executor;Landroid/hardware/camera2/CameraManager$TorchCallback;)V",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraManager#registerTorchCallback(java.util.concurrent.Executor,%20android.hardware.camera2.CameraManager.TorchCallback)>
pub fn[T0 : @JavaUtilConcurrent.IsExecutor, T1 : IsCameraManager_TorchCallback] CameraManager::register_torch_callback_executor_torch_callback(
  self : CameraManager,
  executor : T0,
  callback : T1,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_camera_manager__register_torch_callback_executor_torch_callback.invoke_void_obj_obj(
    self.0,
    executor.as_executor().as_jobject(),
    callback.as_camera_manager_torch_callback().as_jobject(),
  )
}

///|
pub fn CameraManager::register_torch_callback_executor_torch_callback_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_camera_manager__set_torch_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraManager", b"setTorchMode", b"(Ljava/lang/String;Z)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraManager#setTorchMode(java.lang.String,%20boolean)>
pub fn CameraManager::set_torch_mode(
  self : CameraManager,
  camera_id : String,
  enabled : Bool,
) -> Unit raise @JniRuntime.JniError {
  let args = m_camera_manager__set_torch_mode.borrow_args(2)
  args.set_string(0, camera_id)
  args.set_bool(1, enabled)
  m_camera_manager__set_torch_mode.invoke_void(self.0, args)
  args.drop_locals()
  m_camera_manager__set_torch_mode.release_args()
  @JniRuntime.check_jni()
}

///|
let m_camera_manager__turn_on_torch_with_strength_level : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraManager", b"turnOnTorchWithStrengthLevel", b"(Ljava/lang/String;I)V",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraManager#turnOnTorchWithStrengthLevel(java.lang.String,%20int)>
pub fn CameraManager::turn_on_torch_with_strength_level(
  self : CameraManager,
  camera_id : String,
  torch_strength : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_camera_manager__turn_on_torch_with_strength_level.borrow_args(2)
  args.set_string(0, camera_id)
  args.set_i32(1, torch_strength)
  m_camera_manager__turn_on_torch_with_strength_level.invoke_void(self.0, args)
  args.drop_locals()
  m_camera_manager__turn_on_torch_with_strength_level.release_args()
  @JniRuntime.check_jni()
}

///|
pub fn CameraManager::turn_on_torch_with_strength_level_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_camera_manager__unregister_availability_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraManager", b"unregisterAvailabilityCallback", b"(Landroid/hardware/camera2/CameraManager$AvailabilityCallback;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraManager#unregisterAvailabilityCallback(android.hardware.camera2.CameraManager.AvailabilityCallback)>
pub fn[T : IsCameraManager_AvailabilityCallback] CameraManager::unregister_availability_callback(
  self : CameraManager,
  callback : T,
) -> Unit {
  m_camera_manager__unregister_availability_callback.invoke_void_obj(
    self.0,
    callback.as_camera_manager_availability_callback().as_jobject(),
  )
}

///|
let m_camera_manager__unregister_torch_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraManager", b"unregisterTorchCallback", b"(Landroid/hardware/camera2/CameraManager$TorchCallback;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraManager#unregisterTorchCallback(android.hardware.camera2.CameraManager.TorchCallback)>
pub fn[T : IsCameraManager_TorchCallback] CameraManager::unregister_torch_callback(
  self : CameraManager,
  callback : T,
) -> Unit {
  m_camera_manager__unregister_torch_callback.invoke_void_obj(
    self.0,
    callback.as_camera_manager_torch_callback().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] CameraManager::cast(
  obj : T,
) -> CameraManager? {
  @JniRuntime.cast(obj.as_jobject())
}
