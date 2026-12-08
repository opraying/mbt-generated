///|
/// A class that provides system information related to biometrics (e.g.
/// Docs: <https://developer.android.com/reference/androidx/biometric/BiometricManager>
/// java: androidx.biometric.BiometricManager
pub struct BiometricManager(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BiometricManager with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BiometricManager with fn from_jobject(obj) {
  BiometricManager(obj)
}

///|
pub impl @JniRuntime.JavaObject for BiometricManager with fn static_class_name() {
  Some(b"androidx/biometric/BiometricManager")
}

///|
pub impl Eq for BiometricManager with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BiometricManager with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BiometricManager with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BiometricManager with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BiometricManager with Eq::{equal, not_equal}

///|
pub extend BiometricManager with Hash::{hash_combine, hash}

///|
pub extend BiometricManager with Show::{output, to_string}

///|
pub impl @debug.Debug for BiometricManager with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BiometricManager",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BiometricManager with @debug.Debug::{to_repr}

///|
pub(open) trait IsBiometricManager {
  fn as_biometric_manager(Self) -> BiometricManager
}

///|
pub impl IsBiometricManager for BiometricManager with fn as_biometric_manager(
  self,
) {
  self
}

///|
pub extend BiometricManager with IsBiometricManager::{as_biometric_manager}

///|
pub impl @JavaLang.IsObject for BiometricManager with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BiometricManager with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/biometric/BiometricManager#BIOMETRIC_ERROR_HW_UNAVAILABLE>
pub const BiometricManager_BIOMETRIC_ERROR_HW_UNAVAILABLE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/biometric/BiometricManager#BIOMETRIC_ERROR_NONE_ENROLLED>
pub const BiometricManager_BIOMETRIC_ERROR_NONE_ENROLLED : Int32 = 11

///|
/// Docs: <https://developer.android.com/reference/androidx/biometric/BiometricManager#BIOMETRIC_ERROR_NO_HARDWARE>
pub const BiometricManager_BIOMETRIC_ERROR_NO_HARDWARE : Int32 = 12

///|
/// Docs: <https://developer.android.com/reference/androidx/biometric/BiometricManager#BIOMETRIC_ERROR_SECURITY_UPDATE_REQUIRED>
pub const BiometricManager_BIOMETRIC_ERROR_SECURITY_UPDATE_REQUIRED : Int32 = 15

///|
/// Docs: <https://developer.android.com/reference/androidx/biometric/BiometricManager#BIOMETRIC_ERROR_UNSUPPORTED>
pub const BiometricManager_BIOMETRIC_ERROR_UNSUPPORTED : Int32 = -2

///|
/// Docs: <https://developer.android.com/reference/androidx/biometric/BiometricManager#BIOMETRIC_STATUS_UNKNOWN>
pub const BiometricManager_BIOMETRIC_STATUS_UNKNOWN : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/androidx/biometric/BiometricManager#BIOMETRIC_SUCCESS>
pub const BiometricManager_BIOMETRIC_SUCCESS : Int32 = 0

///|
let m_biometric_manager__can_authenticate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/biometric/BiometricManager", b"canAuthenticate", b"()I", false,
)

///|
/// Checks if the user can authenticate with biometrics.
/// Docs: <https://developer.android.com/reference/androidx/biometric/BiometricManager#canAuthenticate()>
pub fn BiometricManager::can_authenticate(self : BiometricManager) -> Int32 {
  let value = m_biometric_manager__can_authenticate.invoke_i32_0(self.0)
  value
}

///|
let m_biometric_manager__can_authenticate_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/biometric/BiometricManager", b"canAuthenticate", b"(I)I", false,
)

///|
/// Checks if the user can authenticate with an authenticator that meets the given requirements.
/// Docs: <https://developer.android.com/reference/androidx/biometric/BiometricManager#canAuthenticate(int)>
pub fn BiometricManager::can_authenticate_int(
  self : BiometricManager,
  authenticators : Int32,
) -> Int32 {
  let value = m_biometric_manager__can_authenticate_int.invoke_i32_i32(
    self.0,
    authenticators,
  )
  value
}

///|
let m_biometric_manager__from : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/biometric/BiometricManager", b"from", b"(Landroid/content/Context;)Landroidx/biometric/BiometricManager;",
  true,
)

///|
/// Creates a `BiometricManager` instance from the given context.
/// Docs: <https://developer.android.com/reference/androidx/biometric/BiometricManager#from(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] BiometricManager::from(
  context : T,
) -> BiometricManager {
  let value = m_biometric_manager__from.invoke_static_obj_obj(
    context.as_context().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      BiometricManager::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BiometricManager::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] BiometricManager::cast(
  obj : T,
) -> BiometricManager? {
  @JniRuntime.cast(obj.as_jobject())
}
