///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/ActivityCompat.RequestPermissionsRequestCodeValidator>
/// java: androidx.core.app.ActivityCompat$RequestPermissionsRequestCodeValidator
pub struct ActivityCompat_RequestPermissionsRequestCodeValidator(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for ActivityCompat_RequestPermissionsRequestCodeValidator with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActivityCompat_RequestPermissionsRequestCodeValidator with fn from_jobject(
  obj,
) {
  ActivityCompat_RequestPermissionsRequestCodeValidator(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActivityCompat_RequestPermissionsRequestCodeValidator with fn static_class_name() {
  Some(
    b"androidx/core/app/ActivityCompat$RequestPermissionsRequestCodeValidator",
  )
}

///|
pub impl Eq for ActivityCompat_RequestPermissionsRequestCodeValidator with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ActivityCompat_RequestPermissionsRequestCodeValidator with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActivityCompat_RequestPermissionsRequestCodeValidator with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActivityCompat_RequestPermissionsRequestCodeValidator with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActivityCompat_RequestPermissionsRequestCodeValidator with Eq::{
  equal,
  not_equal,
}

///|
pub extend ActivityCompat_RequestPermissionsRequestCodeValidator with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ActivityCompat_RequestPermissionsRequestCodeValidator with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ActivityCompat_RequestPermissionsRequestCodeValidator with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ActivityCompat_RequestPermissionsRequestCodeValidator",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActivityCompat_RequestPermissionsRequestCodeValidator with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsActivityCompat_RequestPermissionsRequestCodeValidator {
  fn as_activity_compat_request_permissions_request_code_validator(Self) -> ActivityCompat_RequestPermissionsRequestCodeValidator
}

///|
pub impl IsActivityCompat_RequestPermissionsRequestCodeValidator for ActivityCompat_RequestPermissionsRequestCodeValidator with fn as_activity_compat_request_permissions_request_code_validator(
  self,
) {
  self
}

///|
pub extend ActivityCompat_RequestPermissionsRequestCodeValidator with IsActivityCompat_RequestPermissionsRequestCodeValidator::{
  as_activity_compat_request_permissions_request_code_validator,
}

///|
pub impl @JavaLang.IsObject for ActivityCompat_RequestPermissionsRequestCodeValidator with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ActivityCompat_RequestPermissionsRequestCodeValidator with @JavaLang.IsObject::{
  as_object,
}

///|
let m_activity_compat_request_permissions_request_code_validator__validate_request_permissions_request_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/ActivityCompat$RequestPermissionsRequestCodeValidator", b"validateRequestPermissionsRequestCode",
  b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/ActivityCompat.RequestPermissionsRequestCodeValidator#validateRequestPermissionsRequestCode(int)>
pub fn ActivityCompat_RequestPermissionsRequestCodeValidator::validate_request_permissions_request_code(
  self : ActivityCompat_RequestPermissionsRequestCodeValidator,
  request_code : Int32,
) -> Unit {
  m_activity_compat_request_permissions_request_code_validator__validate_request_permissions_request_code.invoke_void_i32(
    self.0,
    request_code,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ActivityCompat_RequestPermissionsRequestCodeValidator::cast(
  obj : T,
) -> ActivityCompat_RequestPermissionsRequestCodeValidator? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.core.app.ActivityCompat$RequestPermissionsRequestCodeValidator.validateRequestPermissionsRequestCode`.
pub fn ActivityCompat_RequestPermissionsRequestCodeValidator::implement(
  validate_request_permissions_request_code : (Int32) -> Unit raise?,
) -> ActivityCompat_RequestPermissionsRequestCodeValidator raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/core/app/ActivityCompat$RequestPermissionsRequestCodeValidator"],
    (__sig, __args) => {
      if __sig == "validateRequestPermissionsRequestCode(I)V" &&
        __args.length() >= 1 {
        let __a0 = @JniRuntime.unbox_int(__args[0])
        validate_request_permissions_request_code(__a0)
        None
      } else {
        None
      }
    },
  )
  ActivityCompat_RequestPermissionsRequestCodeValidator::from_jobject(__proxy)
}
