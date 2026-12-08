///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.InstallConstraints>
/// java: android.content.pm.PackageInstaller$InstallConstraints
pub struct PackageInstaller_InstallConstraints(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PackageInstaller_InstallConstraints with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PackageInstaller_InstallConstraints with fn from_jobject(
  obj,
) {
  PackageInstaller_InstallConstraints(obj)
}

///|
pub impl @JniRuntime.JavaObject for PackageInstaller_InstallConstraints with fn static_class_name() {
  Some(b"android/content/pm/PackageInstaller$InstallConstraints")
}

///|
pub impl Eq for PackageInstaller_InstallConstraints with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PackageInstaller_InstallConstraints with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PackageInstaller_InstallConstraints with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PackageInstaller_InstallConstraints with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PackageInstaller_InstallConstraints with Eq::{equal, not_equal}

///|
pub extend PackageInstaller_InstallConstraints with Hash::{hash_combine, hash}

///|
pub extend PackageInstaller_InstallConstraints with Show::{output, to_string}

///|
pub impl @debug.Debug for PackageInstaller_InstallConstraints with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "PackageInstaller_InstallConstraints",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PackageInstaller_InstallConstraints with @debug.Debug::{to_repr}

///|
pub(open) trait IsPackageInstaller_InstallConstraints {
  fn as_package_installer_install_constraints(Self) -> PackageInstaller_InstallConstraints
}

///|
pub impl IsPackageInstaller_InstallConstraints for PackageInstaller_InstallConstraints with fn as_package_installer_install_constraints(
  self,
) {
  self
}

///|
pub extend PackageInstaller_InstallConstraints with IsPackageInstaller_InstallConstraints::{
  as_package_installer_install_constraints,
}

///|
pub impl @AndroidOs.IsParcelable for PackageInstaller_InstallConstraints with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend PackageInstaller_InstallConstraints with @AndroidOs.IsParcelable::{
  as_parcelable,
}

///|
pub impl @JavaLang.IsObject for PackageInstaller_InstallConstraints with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PackageInstaller_InstallConstraints with @JavaLang.IsObject::{
  as_object,
}

///|
let f_package_installer_install_constraints__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/PackageInstaller$InstallConstraints", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/content/pm/PackageInstaller$InstallConstraints;>;
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.InstallConstraints#CREATOR>
pub fn PackageInstaller_InstallConstraints::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_package_installer_install_constraints__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn PackageInstaller_InstallConstraints::creator_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_package_installer_install_constraints__gentle_update : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/PackageInstaller$InstallConstraints", b"GENTLE_UPDATE", b"Landroid/content/pm/PackageInstaller$InstallConstraints;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.InstallConstraints#GENTLE_UPDATE>
pub fn PackageInstaller_InstallConstraints::get_gentle_update() -> PackageInstaller_InstallConstraints raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match
    f_package_installer_install_constraints__gentle_update.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      PackageInstaller_InstallConstraints::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => PackageInstaller_InstallConstraints::from_jobject(obj)
  }
}

///|
pub fn PackageInstaller_InstallConstraints::gentle_update_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_package_installer_install_constraints__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$InstallConstraints", b"describeContents",
  b"()I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.InstallConstraints#describeContents()>
pub fn PackageInstaller_InstallConstraints::describe_contents(
  self : PackageInstaller_InstallConstraints,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_package_installer_install_constraints__describe_contents.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn PackageInstaller_InstallConstraints::describe_contents_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_package_installer_install_constraints__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$InstallConstraints", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.InstallConstraints#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] PackageInstaller_InstallConstraints::equals(
  self : PackageInstaller_InstallConstraints,
  o : T?,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_package_installer_install_constraints__equals.invoke_bool_obj(
    self.0,
    held0,
  )
  value
}

///|
pub fn PackageInstaller_InstallConstraints::equals_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_package_installer_install_constraints__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$InstallConstraints", b"hashCode", b"()I",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.InstallConstraints#hashCode()>
pub fn PackageInstaller_InstallConstraints::hash_code(
  self : PackageInstaller_InstallConstraints,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_package_installer_install_constraints__hash_code.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn PackageInstaller_InstallConstraints::hash_code_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_package_installer_install_constraints__is_app_not_foreground_required : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$InstallConstraints", b"isAppNotForegroundRequired",
  b"()Z", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.InstallConstraints#isAppNotForegroundRequired()>
pub fn PackageInstaller_InstallConstraints::is_app_not_foreground_required(
  self : PackageInstaller_InstallConstraints,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_package_installer_install_constraints__is_app_not_foreground_required.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn PackageInstaller_InstallConstraints::is_app_not_foreground_required_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_package_installer_install_constraints__is_app_not_interacting_required : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$InstallConstraints", b"isAppNotInteractingRequired",
  b"()Z", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.InstallConstraints#isAppNotInteractingRequired()>
pub fn PackageInstaller_InstallConstraints::is_app_not_interacting_required(
  self : PackageInstaller_InstallConstraints,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_package_installer_install_constraints__is_app_not_interacting_required.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn PackageInstaller_InstallConstraints::is_app_not_interacting_required_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_package_installer_install_constraints__is_app_not_top_visible_required : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$InstallConstraints", b"isAppNotTopVisibleRequired",
  b"()Z", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.InstallConstraints#isAppNotTopVisibleRequired()>
pub fn PackageInstaller_InstallConstraints::is_app_not_top_visible_required(
  self : PackageInstaller_InstallConstraints,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_package_installer_install_constraints__is_app_not_top_visible_required.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn PackageInstaller_InstallConstraints::is_app_not_top_visible_required_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_package_installer_install_constraints__is_device_idle_required : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$InstallConstraints", b"isDeviceIdleRequired",
  b"()Z", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.InstallConstraints#isDeviceIdleRequired()>
pub fn PackageInstaller_InstallConstraints::is_device_idle_required(
  self : PackageInstaller_InstallConstraints,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_package_installer_install_constraints__is_device_idle_required.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn PackageInstaller_InstallConstraints::is_device_idle_required_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_package_installer_install_constraints__is_not_in_call_required : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$InstallConstraints", b"isNotInCallRequired",
  b"()Z", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.InstallConstraints#isNotInCallRequired()>
pub fn PackageInstaller_InstallConstraints::is_not_in_call_required(
  self : PackageInstaller_InstallConstraints,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_package_installer_install_constraints__is_not_in_call_required.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn PackageInstaller_InstallConstraints::is_not_in_call_required_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_package_installer_install_constraints__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$InstallConstraints", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.InstallConstraints#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] PackageInstaller_InstallConstraints::write_to_parcel(
  self : PackageInstaller_InstallConstraints,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_package_installer_install_constraints__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn PackageInstaller_InstallConstraints::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] PackageInstaller_InstallConstraints::cast(
  obj : T,
) -> PackageInstaller_InstallConstraints? {
  @JniRuntime.cast(obj.as_jobject())
}
