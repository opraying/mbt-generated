///|
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherApps.Callback>
/// java: android.content.pm.LauncherApps$Callback
pub struct LauncherApps_Callback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LauncherApps_Callback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LauncherApps_Callback with fn from_jobject(
  obj,
) {
  LauncherApps_Callback(obj)
}

///|
pub impl @JniRuntime.JavaObject for LauncherApps_Callback with fn static_class_name() {
  Some(b"android/content/pm/LauncherApps$Callback")
}

///|
pub impl Eq for LauncherApps_Callback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LauncherApps_Callback with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LauncherApps_Callback with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LauncherApps_Callback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LauncherApps_Callback with Eq::{equal, not_equal}

///|
pub extend LauncherApps_Callback with Hash::{hash_combine, hash}

///|
pub extend LauncherApps_Callback with Show::{output, to_string}

///|
pub impl @debug.Debug for LauncherApps_Callback with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LauncherApps_Callback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LauncherApps_Callback with @debug.Debug::{to_repr}

///|
pub(open) trait IsLauncherApps_Callback {
  fn as_launcher_apps_callback(Self) -> LauncherApps_Callback
}

///|
pub impl IsLauncherApps_Callback for LauncherApps_Callback with fn as_launcher_apps_callback(
  self,
) {
  self
}

///|
pub extend LauncherApps_Callback with IsLauncherApps_Callback::{
  as_launcher_apps_callback,
}

///|
pub impl @JavaLang.IsObject for LauncherApps_Callback with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LauncherApps_Callback with @JavaLang.IsObject::{as_object}

///|
let m_launcher_apps_callback__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/LauncherApps$Callback", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherApps.Callback#Callback()>
pub fn LauncherApps_Callback::new() -> LauncherApps_Callback {
  let made = m_launcher_apps_callback__new.invoke_new_0()
  match made {
    Some(obj) => LauncherApps_Callback::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LauncherApps_Callback::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_launcher_apps_callback__on_package_added : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/LauncherApps$Callback", b"onPackageAdded", b"(Ljava/lang/String;Landroid/os/UserHandle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherApps.Callback#onPackageAdded(java.lang.String,%20android.os.UserHandle)>
pub fn[T : @AndroidOs.IsUserHandle] LauncherApps_Callback::on_package_added(
  self : LauncherApps_Callback,
  arg0 : String,
  arg1 : T,
) -> Unit {
  let args = m_launcher_apps_callback__on_package_added.borrow_args(2)
  args.set_string(0, arg0)
  let held1 = arg1.as_user_handle().as_jobject()
  args.set_obj(1, held1)
  m_launcher_apps_callback__on_package_added.invoke_void(self.0, args)
  args.drop_locals()
  m_launcher_apps_callback__on_package_added.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_launcher_apps_callback__on_package_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/LauncherApps$Callback", b"onPackageChanged", b"(Ljava/lang/String;Landroid/os/UserHandle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherApps.Callback#onPackageChanged(java.lang.String,%20android.os.UserHandle)>
pub fn[T : @AndroidOs.IsUserHandle] LauncherApps_Callback::on_package_changed(
  self : LauncherApps_Callback,
  arg0 : String,
  arg1 : T,
) -> Unit {
  let args = m_launcher_apps_callback__on_package_changed.borrow_args(2)
  args.set_string(0, arg0)
  let held1 = arg1.as_user_handle().as_jobject()
  args.set_obj(1, held1)
  m_launcher_apps_callback__on_package_changed.invoke_void(self.0, args)
  args.drop_locals()
  m_launcher_apps_callback__on_package_changed.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_launcher_apps_callback__on_package_loading_progress_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/LauncherApps$Callback", b"onPackageLoadingProgressChanged",
  b"(Ljava/lang/String;Landroid/os/UserHandle;F)V", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherApps.Callback#onPackageLoadingProgressChanged(java.lang.String,%20android.os.UserHandle,%20float)>
pub fn[T : @AndroidOs.IsUserHandle] LauncherApps_Callback::on_package_loading_progress_changed(
  self : LauncherApps_Callback,
  package_name : String,
  user : T,
  progress : Float,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_launcher_apps_callback__on_package_loading_progress_changed.borrow_args(
    3,
  )
  args.set_string(0, package_name)
  let held1 = user.as_user_handle().as_jobject()
  args.set_obj(1, held1)
  args.set_f32(2, progress)
  m_launcher_apps_callback__on_package_loading_progress_changed.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_launcher_apps_callback__on_package_loading_progress_changed.release_args()
  @JniRuntime.keepalive(held1)
}

///|
pub fn LauncherApps_Callback::on_package_loading_progress_changed_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_launcher_apps_callback__on_package_removed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/LauncherApps$Callback", b"onPackageRemoved", b"(Ljava/lang/String;Landroid/os/UserHandle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherApps.Callback#onPackageRemoved(java.lang.String,%20android.os.UserHandle)>
pub fn[T : @AndroidOs.IsUserHandle] LauncherApps_Callback::on_package_removed(
  self : LauncherApps_Callback,
  arg0 : String,
  arg1 : T,
) -> Unit {
  let args = m_launcher_apps_callback__on_package_removed.borrow_args(2)
  args.set_string(0, arg0)
  let held1 = arg1.as_user_handle().as_jobject()
  args.set_obj(1, held1)
  m_launcher_apps_callback__on_package_removed.invoke_void(self.0, args)
  args.drop_locals()
  m_launcher_apps_callback__on_package_removed.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_launcher_apps_callback__on_packages_available : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/LauncherApps$Callback", b"onPackagesAvailable", b"([Ljava/lang/String;Landroid/os/UserHandle;Z)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherApps.Callback#onPackagesAvailable(java.lang.String[],%20android.os.UserHandle,%20boolean)>
pub fn[T : @AndroidOs.IsUserHandle] LauncherApps_Callback::on_packages_available(
  self : LauncherApps_Callback,
  arg0 : @JniRuntime.JObjectArray[@JavaLang.JString],
  arg1 : T,
  arg2 : Bool,
) -> Unit {
  let args = m_launcher_apps_callback__on_packages_available.borrow_args(3)
  let held0 = arg0.as_jobject()
  args.set_obj(0, held0)
  let held1 = arg1.as_user_handle().as_jobject()
  args.set_obj(1, held1)
  args.set_bool(2, arg2)
  m_launcher_apps_callback__on_packages_available.invoke_void(self.0, args)
  m_launcher_apps_callback__on_packages_available.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_launcher_apps_callback__on_packages_suspended : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/LauncherApps$Callback", b"onPackagesSuspended", b"([Ljava/lang/String;Landroid/os/UserHandle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherApps.Callback#onPackagesSuspended(java.lang.String[],%20android.os.UserHandle)>
pub fn[T : @AndroidOs.IsUserHandle] LauncherApps_Callback::on_packages_suspended(
  self : LauncherApps_Callback,
  package_names : @JniRuntime.JObjectArray[@JavaLang.JString],
  user : T,
) -> Unit {
  m_launcher_apps_callback__on_packages_suspended.invoke_void_obj_obj(
    self.0,
    package_names.as_jobject(),
    user.as_user_handle().as_jobject(),
  )
}

///|
let m_launcher_apps_callback__on_packages_suspended_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/LauncherApps$Callback", b"onPackagesSuspended", b"([Ljava/lang/String;Landroid/os/UserHandle;Landroid/os/Bundle;)V",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherApps.Callback#onPackagesSuspended(java.lang.String[],%20android.os.UserHandle,%20android.os.Bundle)>
pub fn[T1 : @AndroidOs.IsUserHandle, T2 : @AndroidOs.IsBundle] LauncherApps_Callback::on_packages_suspended_bundle(
  self : LauncherApps_Callback,
  package_names : @JniRuntime.JObjectArray[@JavaLang.JString],
  user : T1,
  launcher_extras : T2?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_launcher_apps_callback__on_packages_suspended_bundle.borrow_args(
    3,
  )
  let held0 = package_names.as_jobject()
  args.set_obj(0, held0)
  let held1 = user.as_user_handle().as_jobject()
  args.set_obj(1, held1)
  let held2 = match launcher_extras {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(2, held2)
  m_launcher_apps_callback__on_packages_suspended_bundle.invoke_void(
    self.0,
    args,
  )
  m_launcher_apps_callback__on_packages_suspended_bundle.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
pub fn LauncherApps_Callback::on_packages_suspended_bundle_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_launcher_apps_callback__on_packages_unavailable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/LauncherApps$Callback", b"onPackagesUnavailable", b"([Ljava/lang/String;Landroid/os/UserHandle;Z)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherApps.Callback#onPackagesUnavailable(java.lang.String[],%20android.os.UserHandle,%20boolean)>
pub fn[T : @AndroidOs.IsUserHandle] LauncherApps_Callback::on_packages_unavailable(
  self : LauncherApps_Callback,
  arg0 : @JniRuntime.JObjectArray[@JavaLang.JString],
  arg1 : T,
  arg2 : Bool,
) -> Unit {
  let args = m_launcher_apps_callback__on_packages_unavailable.borrow_args(3)
  let held0 = arg0.as_jobject()
  args.set_obj(0, held0)
  let held1 = arg1.as_user_handle().as_jobject()
  args.set_obj(1, held1)
  args.set_bool(2, arg2)
  m_launcher_apps_callback__on_packages_unavailable.invoke_void(self.0, args)
  m_launcher_apps_callback__on_packages_unavailable.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_launcher_apps_callback__on_packages_unsuspended : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/LauncherApps$Callback", b"onPackagesUnsuspended", b"([Ljava/lang/String;Landroid/os/UserHandle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherApps.Callback#onPackagesUnsuspended(java.lang.String[],%20android.os.UserHandle)>
pub fn[T : @AndroidOs.IsUserHandle] LauncherApps_Callback::on_packages_unsuspended(
  self : LauncherApps_Callback,
  package_names : @JniRuntime.JObjectArray[@JavaLang.JString],
  user : T,
) -> Unit {
  m_launcher_apps_callback__on_packages_unsuspended.invoke_void_obj_obj(
    self.0,
    package_names.as_jobject(),
    user.as_user_handle().as_jobject(),
  )
}

///|
let m_launcher_apps_callback__on_shortcuts_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/LauncherApps$Callback", b"onShortcutsChanged", b"(Ljava/lang/String;Ljava/util/List;Landroid/os/UserHandle;)V",
  false,
)

///|
/// signature: (Ljava/lang/String;Ljava/util/List<Landroid/content/pm/ShortcutInfo;>;Landroid/os/UserHandle;)V
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherApps.Callback#onShortcutsChanged(java.lang.String,%20java.util.List,%20android.os.UserHandle)>
pub fn[T1 : @JavaUtil.IsList, T2 : @AndroidOs.IsUserHandle] LauncherApps_Callback::on_shortcuts_changed(
  self : LauncherApps_Callback,
  package_name : String,
  shortcuts : T1,
  user : T2,
) -> Unit {
  let args = m_launcher_apps_callback__on_shortcuts_changed.borrow_args(3)
  args.set_string(0, package_name)
  let held1 = shortcuts.as_list().as_jobject()
  args.set_obj(1, held1)
  let held2 = user.as_user_handle().as_jobject()
  args.set_obj(2, held2)
  m_launcher_apps_callback__on_shortcuts_changed.invoke_void(self.0, args)
  args.drop_locals()
  m_launcher_apps_callback__on_shortcuts_changed.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
pub fn[T : @JniRuntime.JavaObject] LauncherApps_Callback::cast(
  obj : T,
) -> LauncherApps_Callback? {
  @JniRuntime.cast(obj.as_jobject())
}
