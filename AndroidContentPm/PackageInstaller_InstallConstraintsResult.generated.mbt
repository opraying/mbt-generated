///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.InstallConstraintsResult>
/// java: android.content.pm.PackageInstaller$InstallConstraintsResult
pub struct PackageInstaller_InstallConstraintsResult(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PackageInstaller_InstallConstraintsResult with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PackageInstaller_InstallConstraintsResult with fn from_jobject(
  obj,
) {
  PackageInstaller_InstallConstraintsResult(obj)
}

///|
pub impl @JniRuntime.JavaObject for PackageInstaller_InstallConstraintsResult with fn static_class_name() {
  Some(b"android/content/pm/PackageInstaller$InstallConstraintsResult")
}

///|
pub impl Eq for PackageInstaller_InstallConstraintsResult with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for PackageInstaller_InstallConstraintsResult with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PackageInstaller_InstallConstraintsResult with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PackageInstaller_InstallConstraintsResult with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PackageInstaller_InstallConstraintsResult with Eq::{equal, not_equal}

///|
pub extend PackageInstaller_InstallConstraintsResult with Hash::{
  hash_combine,
  hash,
}

///|
pub extend PackageInstaller_InstallConstraintsResult with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for PackageInstaller_InstallConstraintsResult with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "PackageInstaller_InstallConstraintsResult",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PackageInstaller_InstallConstraintsResult with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsPackageInstaller_InstallConstraintsResult {
  fn as_package_installer_install_constraints_result(Self) -> PackageInstaller_InstallConstraintsResult
}

///|
pub impl IsPackageInstaller_InstallConstraintsResult for PackageInstaller_InstallConstraintsResult with fn as_package_installer_install_constraints_result(
  self,
) {
  self
}

///|
pub extend PackageInstaller_InstallConstraintsResult with IsPackageInstaller_InstallConstraintsResult::{
  as_package_installer_install_constraints_result,
}

///|
pub impl @AndroidOs.IsParcelable for PackageInstaller_InstallConstraintsResult with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend PackageInstaller_InstallConstraintsResult with @AndroidOs.IsParcelable::{
  as_parcelable,
}

///|
pub impl @JavaLang.IsObject for PackageInstaller_InstallConstraintsResult with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PackageInstaller_InstallConstraintsResult with @JavaLang.IsObject::{
  as_object,
}

///|
let f_package_installer_install_constraints_result__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/PackageInstaller$InstallConstraintsResult", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/content/pm/PackageInstaller$InstallConstraintsResult;>;
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.InstallConstraintsResult#CREATOR>
pub fn PackageInstaller_InstallConstraintsResult::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match
    f_package_installer_install_constraints_result__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn PackageInstaller_InstallConstraintsResult::creator_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_package_installer_install_constraints_result__are_all_constraints_satisfied : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$InstallConstraintsResult", b"areAllConstraintsSatisfied",
  b"()Z", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.InstallConstraintsResult#areAllConstraintsSatisfied()>
pub fn PackageInstaller_InstallConstraintsResult::are_all_constraints_satisfied(
  self : PackageInstaller_InstallConstraintsResult,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_package_installer_install_constraints_result__are_all_constraints_satisfied.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn PackageInstaller_InstallConstraintsResult::are_all_constraints_satisfied_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_package_installer_install_constraints_result__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$InstallConstraintsResult", b"describeContents",
  b"()I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.InstallConstraintsResult#describeContents()>
pub fn PackageInstaller_InstallConstraintsResult::describe_contents(
  self : PackageInstaller_InstallConstraintsResult,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_package_installer_install_constraints_result__describe_contents.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn PackageInstaller_InstallConstraintsResult::describe_contents_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_package_installer_install_constraints_result__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$InstallConstraintsResult", b"writeToParcel",
  b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.InstallConstraintsResult#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] PackageInstaller_InstallConstraintsResult::write_to_parcel(
  self : PackageInstaller_InstallConstraintsResult,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_package_installer_install_constraints_result__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn PackageInstaller_InstallConstraintsResult::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] PackageInstaller_InstallConstraintsResult::cast(
  obj : T,
) -> PackageInstaller_InstallConstraintsResult? {
  @JniRuntime.cast(obj.as_jobject())
}
