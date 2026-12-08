///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherApps.ArchiveCompatibilityParams>
/// java: android.content.pm.LauncherApps$ArchiveCompatibilityParams
pub struct LauncherApps_ArchiveCompatibilityParams(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LauncherApps_ArchiveCompatibilityParams with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LauncherApps_ArchiveCompatibilityParams with fn from_jobject(
  obj,
) {
  LauncherApps_ArchiveCompatibilityParams(obj)
}

///|
pub impl @JniRuntime.JavaObject for LauncherApps_ArchiveCompatibilityParams with fn static_class_name() {
  Some(b"android/content/pm/LauncherApps$ArchiveCompatibilityParams")
}

///|
pub impl Eq for LauncherApps_ArchiveCompatibilityParams with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for LauncherApps_ArchiveCompatibilityParams with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LauncherApps_ArchiveCompatibilityParams with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LauncherApps_ArchiveCompatibilityParams with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LauncherApps_ArchiveCompatibilityParams with Eq::{equal, not_equal}

///|
pub extend LauncherApps_ArchiveCompatibilityParams with Hash::{
  hash_combine,
  hash,
}

///|
pub extend LauncherApps_ArchiveCompatibilityParams with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for LauncherApps_ArchiveCompatibilityParams with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LauncherApps_ArchiveCompatibilityParams",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LauncherApps_ArchiveCompatibilityParams with @debug.Debug::{to_repr}

///|
pub(open) trait IsLauncherApps_ArchiveCompatibilityParams {
  fn as_launcher_apps_archive_compatibility_params(Self) -> LauncherApps_ArchiveCompatibilityParams
}

///|
pub impl IsLauncherApps_ArchiveCompatibilityParams for LauncherApps_ArchiveCompatibilityParams with fn as_launcher_apps_archive_compatibility_params(
  self,
) {
  self
}

///|
pub extend LauncherApps_ArchiveCompatibilityParams with IsLauncherApps_ArchiveCompatibilityParams::{
  as_launcher_apps_archive_compatibility_params,
}

///|
pub impl @JavaLang.IsObject for LauncherApps_ArchiveCompatibilityParams with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LauncherApps_ArchiveCompatibilityParams with @JavaLang.IsObject::{
  as_object,
}

///|
let m_launcher_apps_archive_compatibility_params__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/LauncherApps$ArchiveCompatibilityParams", b"<init>", b"()V",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherApps.ArchiveCompatibilityParams#ArchiveCompatibilityParams()>
pub fn LauncherApps_ArchiveCompatibilityParams::new() -> LauncherApps_ArchiveCompatibilityParams raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let made = m_launcher_apps_archive_compatibility_params__new.invoke_new_0()
  match made {
    Some(obj) => LauncherApps_ArchiveCompatibilityParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LauncherApps_ArchiveCompatibilityParams::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn LauncherApps_ArchiveCompatibilityParams::new_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_launcher_apps_archive_compatibility_params__set_enable_icon_overlay : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/LauncherApps$ArchiveCompatibilityParams", b"setEnableIconOverlay",
  b"(Z)V", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherApps.ArchiveCompatibilityParams#setEnableIconOverlay(boolean)>
pub fn LauncherApps_ArchiveCompatibilityParams::set_enable_icon_overlay(
  self : LauncherApps_ArchiveCompatibilityParams,
  enable_icon_overlay : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_launcher_apps_archive_compatibility_params__set_enable_icon_overlay.invoke_void_bool(
    self.0,
    enable_icon_overlay,
  )
}

///|
pub fn LauncherApps_ArchiveCompatibilityParams::set_enable_icon_overlay_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_launcher_apps_archive_compatibility_params__set_enable_unarchival_confirmation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/LauncherApps$ArchiveCompatibilityParams", b"setEnableUnarchivalConfirmation",
  b"(Z)V", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherApps.ArchiveCompatibilityParams#setEnableUnarchivalConfirmation(boolean)>
pub fn LauncherApps_ArchiveCompatibilityParams::set_enable_unarchival_confirmation(
  self : LauncherApps_ArchiveCompatibilityParams,
  enable_unarchival_confirmation : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_launcher_apps_archive_compatibility_params__set_enable_unarchival_confirmation.invoke_void_bool(
    self.0,
    enable_unarchival_confirmation,
  )
}

///|
pub fn LauncherApps_ArchiveCompatibilityParams::set_enable_unarchival_confirmation_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
pub fn[T : @JniRuntime.JavaObject] LauncherApps_ArchiveCompatibilityParams::cast(
  obj : T,
) -> LauncherApps_ArchiveCompatibilityParams? {
  @JniRuntime.cast(obj.as_jobject())
}
