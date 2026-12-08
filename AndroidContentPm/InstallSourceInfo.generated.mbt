///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/InstallSourceInfo>
/// java: android.content.pm.InstallSourceInfo
pub struct InstallSourceInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for InstallSourceInfo with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for InstallSourceInfo with fn from_jobject(obj) {
  InstallSourceInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for InstallSourceInfo with fn static_class_name() {
  Some(b"android/content/pm/InstallSourceInfo")
}

///|
pub impl Eq for InstallSourceInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for InstallSourceInfo with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for InstallSourceInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend InstallSourceInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend InstallSourceInfo with Eq::{equal, not_equal}

///|
pub extend InstallSourceInfo with Hash::{hash_combine, hash}

///|
pub extend InstallSourceInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for InstallSourceInfo with fn to_repr(self) {
  @debug.Repr::opaque_(
    "InstallSourceInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend InstallSourceInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsInstallSourceInfo {
  fn as_install_source_info(Self) -> InstallSourceInfo
}

///|
pub impl IsInstallSourceInfo for InstallSourceInfo with fn as_install_source_info(
  self,
) {
  self
}

///|
pub extend InstallSourceInfo with IsInstallSourceInfo::{as_install_source_info}

///|
pub impl @AndroidOs.IsParcelable for InstallSourceInfo with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend InstallSourceInfo with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for InstallSourceInfo with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend InstallSourceInfo with @JavaLang.IsObject::{as_object}

///|
let f_install_source_info__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/InstallSourceInfo", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/content/pm/InstallSourceInfo;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/InstallSourceInfo#CREATOR>
pub fn InstallSourceInfo::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  match f_install_source_info__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn InstallSourceInfo::creator_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_install_source_info__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/InstallSourceInfo", b"describeContents", b"()I", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/InstallSourceInfo#describeContents()>
pub fn InstallSourceInfo::describe_contents(
  self : InstallSourceInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_install_source_info__describe_contents.invoke_i32_0(self.0)
  value
}

///|
pub fn InstallSourceInfo::describe_contents_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_install_source_info__initiating_package_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/InstallSourceInfo", b"getInitiatingPackageName", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/InstallSourceInfo#getInitiatingPackageName()>
pub fn InstallSourceInfo::initiating_package_name(
  self : InstallSourceInfo,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_install_source_info__initiating_package_name.invoke_string_0(
    self.0,
  )
  value
}

///|
pub fn InstallSourceInfo::initiating_package_name_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_install_source_info__initiating_package_signing_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/InstallSourceInfo", b"getInitiatingPackageSigningInfo", b"()Landroid/content/pm/SigningInfo;",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/InstallSourceInfo#getInitiatingPackageSigningInfo()>
pub fn InstallSourceInfo::initiating_package_signing_info(
  self : InstallSourceInfo,
) -> SigningInfo? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_install_source_info__initiating_package_signing_info.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(SigningInfo::from_jobject(obj))
  }
}

///|
pub fn InstallSourceInfo::initiating_package_signing_info_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_install_source_info__installing_package_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/InstallSourceInfo", b"getInstallingPackageName", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/InstallSourceInfo#getInstallingPackageName()>
pub fn InstallSourceInfo::installing_package_name(
  self : InstallSourceInfo,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_install_source_info__installing_package_name.invoke_string_0(
    self.0,
  )
  value
}

///|
pub fn InstallSourceInfo::installing_package_name_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_install_source_info__originating_package_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/InstallSourceInfo", b"getOriginatingPackageName", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/InstallSourceInfo#getOriginatingPackageName()>
pub fn InstallSourceInfo::originating_package_name(
  self : InstallSourceInfo,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_install_source_info__originating_package_name.invoke_string_0(
    self.0,
  )
  value
}

///|
pub fn InstallSourceInfo::originating_package_name_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_install_source_info__package_source : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/InstallSourceInfo", b"getPackageSource", b"()I", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/InstallSourceInfo#getPackageSource()>
pub fn InstallSourceInfo::package_source(
  self : InstallSourceInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_install_source_info__package_source.invoke_i32_0(self.0)
  value
}

///|
pub fn InstallSourceInfo::package_source_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_install_source_info__update_owner_package_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/InstallSourceInfo", b"getUpdateOwnerPackageName", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/InstallSourceInfo#getUpdateOwnerPackageName()>
pub fn InstallSourceInfo::update_owner_package_name(
  self : InstallSourceInfo,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_install_source_info__update_owner_package_name.invoke_string_0(
    self.0,
  )
  value
}

///|
pub fn InstallSourceInfo::update_owner_package_name_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_install_source_info__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/InstallSourceInfo", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/InstallSourceInfo#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] InstallSourceInfo::write_to_parcel(
  self : InstallSourceInfo,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_install_source_info__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn InstallSourceInfo::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] InstallSourceInfo::cast(
  obj : T,
) -> InstallSourceInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
