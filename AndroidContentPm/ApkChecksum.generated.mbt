///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/ApkChecksum>
/// java: android.content.pm.ApkChecksum
pub struct ApkChecksum(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ApkChecksum with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ApkChecksum with fn from_jobject(obj) {
  ApkChecksum(obj)
}

///|
pub impl @JniRuntime.JavaObject for ApkChecksum with fn static_class_name() {
  Some(b"android/content/pm/ApkChecksum")
}

///|
pub impl Eq for ApkChecksum with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ApkChecksum with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ApkChecksum with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ApkChecksum with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ApkChecksum with Eq::{equal, not_equal}

///|
pub extend ApkChecksum with Hash::{hash_combine, hash}

///|
pub extend ApkChecksum with Show::{output, to_string}

///|
pub impl @debug.Debug for ApkChecksum with fn to_repr(self) {
  @debug.Repr::opaque_("ApkChecksum", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend ApkChecksum with @debug.Debug::{to_repr}

///|
pub(open) trait IsApkChecksum {
  fn as_apk_checksum(Self) -> ApkChecksum
}

///|
pub impl IsApkChecksum for ApkChecksum with fn as_apk_checksum(self) {
  self
}

///|
pub extend ApkChecksum with IsApkChecksum::{as_apk_checksum}

///|
pub impl @AndroidOs.IsParcelable for ApkChecksum with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend ApkChecksum with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for ApkChecksum with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ApkChecksum with @JavaLang.IsObject::{as_object}

///|
let f_apk_checksum__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ApkChecksum", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/content/pm/ApkChecksum;>;
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/ApkChecksum#CREATOR>
pub fn ApkChecksum::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  match f_apk_checksum__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn ApkChecksum::creator_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_apk_checksum__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ApkChecksum", b"describeContents", b"()I", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/ApkChecksum#describeContents()>
pub fn ApkChecksum::describe_contents(
  self : ApkChecksum,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_apk_checksum__describe_contents.invoke_i32_0(self.0)
  value
}

///|
pub fn ApkChecksum::describe_contents_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_apk_checksum__get_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ApkChecksum", b"getType", b"()I", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/ApkChecksum#getType()>
pub fn ApkChecksum::get_type(
  self : ApkChecksum,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_apk_checksum__get_type.invoke_i32_0(self.0)
  value
}

///|
pub fn ApkChecksum::get_type_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_apk_checksum__installer_certificate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ApkChecksum", b"getInstallerCertificate", b"()Ljava/security/cert/Certificate;",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/ApkChecksum#getInstallerCertificate()>
pub fn ApkChecksum::installer_certificate(
  self : ApkChecksum,
) -> @JavaSecurityCert.Certificate? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_apk_checksum__installer_certificate.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaSecurityCert.Certificate::from_jobject(obj))
  }
}

///|
pub fn ApkChecksum::installer_certificate_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_apk_checksum__installer_package_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ApkChecksum", b"getInstallerPackageName", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/ApkChecksum#getInstallerPackageName()>
pub fn ApkChecksum::installer_package_name(
  self : ApkChecksum,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_apk_checksum__installer_package_name.invoke_string_0(self.0)
  value
}

///|
pub fn ApkChecksum::installer_package_name_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_apk_checksum__split_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ApkChecksum", b"getSplitName", b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/ApkChecksum#getSplitName()>
pub fn ApkChecksum::split_name(
  self : ApkChecksum,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_apk_checksum__split_name.invoke_string_0(self.0)
  value
}

///|
pub fn ApkChecksum::split_name_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_apk_checksum__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ApkChecksum", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/ApkChecksum#toString()>
pub fn ApkChecksum::to_string_(
  self : ApkChecksum,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_apk_checksum__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn ApkChecksum::to_string__available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_apk_checksum__value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ApkChecksum", b"getValue", b"()[B", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/ApkChecksum#getValue()>
pub fn ApkChecksum::value(
  self : ApkChecksum,
) -> @JniRuntime.JByteArray raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_apk_checksum__value.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JByteArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JByteArray::from_jobject(obj)
  }
}

///|
pub fn ApkChecksum::value_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_apk_checksum__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ApkChecksum", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/ApkChecksum#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] ApkChecksum::write_to_parcel(
  self : ApkChecksum,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_apk_checksum__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn ApkChecksum::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
pub fn[T : @JniRuntime.JavaObject] ApkChecksum::cast(obj : T) -> ApkChecksum? {
  @JniRuntime.cast(obj.as_jobject())
}
