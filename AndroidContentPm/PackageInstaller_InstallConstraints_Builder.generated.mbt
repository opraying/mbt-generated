///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.InstallConstraints.Builder>
/// java: android.content.pm.PackageInstaller$InstallConstraints$Builder
pub struct PackageInstaller_InstallConstraints_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PackageInstaller_InstallConstraints_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PackageInstaller_InstallConstraints_Builder with fn from_jobject(
  obj,
) {
  PackageInstaller_InstallConstraints_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for PackageInstaller_InstallConstraints_Builder with fn static_class_name() {
  Some(b"android/content/pm/PackageInstaller$InstallConstraints$Builder")
}

///|
pub impl Eq for PackageInstaller_InstallConstraints_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for PackageInstaller_InstallConstraints_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PackageInstaller_InstallConstraints_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PackageInstaller_InstallConstraints_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PackageInstaller_InstallConstraints_Builder with Eq::{
  equal,
  not_equal,
}

///|
pub extend PackageInstaller_InstallConstraints_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend PackageInstaller_InstallConstraints_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for PackageInstaller_InstallConstraints_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "PackageInstaller_InstallConstraints_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PackageInstaller_InstallConstraints_Builder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsPackageInstaller_InstallConstraints_Builder {
  fn as_package_installer_install_constraints_builder(Self) -> PackageInstaller_InstallConstraints_Builder
}

///|
pub impl IsPackageInstaller_InstallConstraints_Builder for PackageInstaller_InstallConstraints_Builder with fn as_package_installer_install_constraints_builder(
  self,
) {
  self
}

///|
pub extend PackageInstaller_InstallConstraints_Builder with IsPackageInstaller_InstallConstraints_Builder::{
  as_package_installer_install_constraints_builder,
}

///|
pub impl @JavaLang.IsObject for PackageInstaller_InstallConstraints_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PackageInstaller_InstallConstraints_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_package_installer_install_constraints_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$InstallConstraints$Builder", b"build", b"()Landroid/content/pm/PackageInstaller$InstallConstraints;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.InstallConstraints.Builder#build()>
pub fn PackageInstaller_InstallConstraints_Builder::build(
  self : PackageInstaller_InstallConstraints_Builder,
) -> PackageInstaller_InstallConstraints raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_package_installer_install_constraints_builder__build.invoke_obj_0(
    self.0,
  )
  match value {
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
pub fn PackageInstaller_InstallConstraints_Builder::build_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_package_installer_install_constraints_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$InstallConstraints$Builder", b"<init>", b"()V",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.InstallConstraints.Builder#Builder()>
pub fn PackageInstaller_InstallConstraints_Builder::new() -> PackageInstaller_InstallConstraints_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let made = m_package_installer_install_constraints_builder__new.invoke_new_0()
  match made {
    Some(obj) => PackageInstaller_InstallConstraints_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PackageInstaller_InstallConstraints_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn PackageInstaller_InstallConstraints_Builder::new_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_package_installer_install_constraints_builder__set_app_not_foreground_required : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$InstallConstraints$Builder", b"setAppNotForegroundRequired",
  b"()Landroid/content/pm/PackageInstaller$InstallConstraints$Builder;", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.InstallConstraints.Builder#setAppNotForegroundRequired()>
pub fn PackageInstaller_InstallConstraints_Builder::set_app_not_foreground_required(
  self : PackageInstaller_InstallConstraints_Builder,
) -> PackageInstaller_InstallConstraints_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_package_installer_install_constraints_builder__set_app_not_foreground_required.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      PackageInstaller_InstallConstraints_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => PackageInstaller_InstallConstraints_Builder::from_jobject(obj)
  }
}

///|
pub fn PackageInstaller_InstallConstraints_Builder::set_app_not_foreground_required_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_package_installer_install_constraints_builder__set_app_not_interacting_required : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$InstallConstraints$Builder", b"setAppNotInteractingRequired",
  b"()Landroid/content/pm/PackageInstaller$InstallConstraints$Builder;", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.InstallConstraints.Builder#setAppNotInteractingRequired()>
pub fn PackageInstaller_InstallConstraints_Builder::set_app_not_interacting_required(
  self : PackageInstaller_InstallConstraints_Builder,
) -> PackageInstaller_InstallConstraints_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_package_installer_install_constraints_builder__set_app_not_interacting_required.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      PackageInstaller_InstallConstraints_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => PackageInstaller_InstallConstraints_Builder::from_jobject(obj)
  }
}

///|
pub fn PackageInstaller_InstallConstraints_Builder::set_app_not_interacting_required_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_package_installer_install_constraints_builder__set_app_not_top_visible_required : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$InstallConstraints$Builder", b"setAppNotTopVisibleRequired",
  b"()Landroid/content/pm/PackageInstaller$InstallConstraints$Builder;", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.InstallConstraints.Builder#setAppNotTopVisibleRequired()>
pub fn PackageInstaller_InstallConstraints_Builder::set_app_not_top_visible_required(
  self : PackageInstaller_InstallConstraints_Builder,
) -> PackageInstaller_InstallConstraints_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_package_installer_install_constraints_builder__set_app_not_top_visible_required.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      PackageInstaller_InstallConstraints_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => PackageInstaller_InstallConstraints_Builder::from_jobject(obj)
  }
}

///|
pub fn PackageInstaller_InstallConstraints_Builder::set_app_not_top_visible_required_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_package_installer_install_constraints_builder__set_device_idle_required : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$InstallConstraints$Builder", b"setDeviceIdleRequired",
  b"()Landroid/content/pm/PackageInstaller$InstallConstraints$Builder;", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.InstallConstraints.Builder#setDeviceIdleRequired()>
pub fn PackageInstaller_InstallConstraints_Builder::set_device_idle_required(
  self : PackageInstaller_InstallConstraints_Builder,
) -> PackageInstaller_InstallConstraints_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_package_installer_install_constraints_builder__set_device_idle_required.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      PackageInstaller_InstallConstraints_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => PackageInstaller_InstallConstraints_Builder::from_jobject(obj)
  }
}

///|
pub fn PackageInstaller_InstallConstraints_Builder::set_device_idle_required_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_package_installer_install_constraints_builder__set_not_in_call_required : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageInstaller$InstallConstraints$Builder", b"setNotInCallRequired",
  b"()Landroid/content/pm/PackageInstaller$InstallConstraints$Builder;", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageInstaller.InstallConstraints.Builder#setNotInCallRequired()>
pub fn PackageInstaller_InstallConstraints_Builder::set_not_in_call_required(
  self : PackageInstaller_InstallConstraints_Builder,
) -> PackageInstaller_InstallConstraints_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_package_installer_install_constraints_builder__set_not_in_call_required.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      PackageInstaller_InstallConstraints_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => PackageInstaller_InstallConstraints_Builder::from_jobject(obj)
  }
}

///|
pub fn PackageInstaller_InstallConstraints_Builder::set_not_in_call_required_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] PackageInstaller_InstallConstraints_Builder::cast(
  obj : T,
) -> PackageInstaller_InstallConstraints_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
