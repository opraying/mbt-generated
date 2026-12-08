///|
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherApps>
/// java: android.content.pm.LauncherApps
pub struct LauncherApps(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LauncherApps with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LauncherApps with fn from_jobject(obj) {
  LauncherApps(obj)
}

///|
pub impl @JniRuntime.JavaObject for LauncherApps with fn static_class_name() {
  Some(b"android/content/pm/LauncherApps")
}

///|
pub impl Eq for LauncherApps with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LauncherApps with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LauncherApps with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LauncherApps with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LauncherApps with Eq::{equal, not_equal}

///|
pub extend LauncherApps with Hash::{hash_combine, hash}

///|
pub extend LauncherApps with Show::{output, to_string}

///|
pub impl @debug.Debug for LauncherApps with fn to_repr(self) {
  @debug.Repr::opaque_("LauncherApps", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend LauncherApps with @debug.Debug::{to_repr}

///|
pub(open) trait IsLauncherApps {
  fn as_launcher_apps(Self) -> LauncherApps
}

///|
pub impl IsLauncherApps for LauncherApps with fn as_launcher_apps(self) {
  self
}

///|
pub extend LauncherApps with IsLauncherApps::{as_launcher_apps}

///|
pub impl @JavaLang.IsObject for LauncherApps with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LauncherApps with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherApps#ACTION_CONFIRM_PIN_APPWIDGET>
pub const LauncherApps_ACTION_CONFIRM_PIN_APPWIDGET : String = "android.content.pm.action.CONFIRM_PIN_APPWIDGET"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherApps#ACTION_CONFIRM_PIN_SHORTCUT>
pub const LauncherApps_ACTION_CONFIRM_PIN_SHORTCUT : String = "android.content.pm.action.CONFIRM_PIN_SHORTCUT"

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherApps#EXTRA_PIN_ITEM_REQUEST>
pub const LauncherApps_EXTRA_PIN_ITEM_REQUEST : String = "android.content.pm.extra.PIN_ITEM_REQUEST"

///|
let m_launcher_apps__all_package_installer_sessions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/LauncherApps", b"getAllPackageInstallerSessions", b"()Ljava/util/List;",
  false,
)

///|
/// signature: ()Ljava/util/List<Landroid/content/pm/PackageInstaller$SessionInfo;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherApps#getAllPackageInstallerSessions()>
pub fn LauncherApps::all_package_installer_sessions(
  self : LauncherApps,
) -> @JavaUtil.List[PackageInstaller_SessionInfo] raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_launcher_apps__all_package_installer_sessions.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn LauncherApps::all_package_installer_sessions_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_launcher_apps__get_activity_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/LauncherApps", b"getActivityList", b"(Ljava/lang/String;Landroid/os/UserHandle;)Ljava/util/List;",
  false,
)

///|
/// signature: (Ljava/lang/String;Landroid/os/UserHandle;)Ljava/util/List<Landroid/content/pm/LauncherActivityInfo;>;
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherApps#getActivityList(java.lang.String,%20android.os.UserHandle)>
pub fn[T : @AndroidOs.IsUserHandle] LauncherApps::get_activity_list(
  self : LauncherApps,
  package_name : String,
  user : T,
) -> @JavaUtil.List[LauncherActivityInfo]? {
  let args = m_launcher_apps__get_activity_list.borrow_args(2)
  args.set_string(0, package_name)
  let held1 = user.as_user_handle().as_jobject()
  args.set_obj(1, held1)
  let value = m_launcher_apps__get_activity_list.invoke_obj(self.0, args)
  args.drop_locals()
  m_launcher_apps__get_activity_list.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
let m_launcher_apps__get_app_market_activity_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/LauncherApps", b"getAppMarketActivityIntent", b"(Ljava/lang/String;Landroid/os/UserHandle;)Landroid/content/IntentSender;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherApps#getAppMarketActivityIntent(java.lang.String,%20android.os.UserHandle)>
pub fn[T : @AndroidOs.IsUserHandle] LauncherApps::get_app_market_activity_intent(
  self : LauncherApps,
  package_name : String?,
  user : T,
) -> @AndroidContent.IntentSender? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_launcher_apps__get_app_market_activity_intent.borrow_args(2)
  args.set_string_opt(0, package_name)
  let held1 = user.as_user_handle().as_jobject()
  args.set_obj(1, held1)
  let value = m_launcher_apps__get_app_market_activity_intent.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_launcher_apps__get_app_market_activity_intent.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.IntentSender::from_jobject(obj))
  }
}

///|
pub fn LauncherApps::get_app_market_activity_intent_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_launcher_apps__get_application_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/LauncherApps", b"getApplicationInfo", b"(Ljava/lang/String;ILandroid/os/UserHandle;)Landroid/content/pm/ApplicationInfo;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherApps#getApplicationInfo(java.lang.String,%20int,%20android.os.UserHandle)>
pub fn[T : @AndroidOs.IsUserHandle] LauncherApps::get_application_info(
  self : LauncherApps,
  package_name : String,
  flags : Int32,
  user : T,
) -> ApplicationInfo? raise @JniRuntime.JniError {
  let args = m_launcher_apps__get_application_info.borrow_args(3)
  args.set_string(0, package_name)
  args.set_i32(1, flags)
  let held2 = user.as_user_handle().as_jobject()
  args.set_obj(2, held2)
  let value = m_launcher_apps__get_application_info.invoke_obj(self.0, args)
  args.drop_locals()
  m_launcher_apps__get_application_info.release_args()
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(ApplicationInfo::from_jobject(obj))
  }
}

///|
let m_launcher_apps__get_launcher_user_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/LauncherApps", b"getLauncherUserInfo", b"(Landroid/os/UserHandle;)Landroid/content/pm/LauncherUserInfo;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherApps#getLauncherUserInfo(android.os.UserHandle)>
pub fn[T : @AndroidOs.IsUserHandle] LauncherApps::get_launcher_user_info(
  self : LauncherApps,
  user_handle : T,
) -> LauncherUserInfo? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_launcher_apps__get_launcher_user_info.invoke_obj_obj(
    self.0,
    user_handle.as_user_handle().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(LauncherUserInfo::from_jobject(obj))
  }
}

///|
pub fn LauncherApps::get_launcher_user_info_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_launcher_apps__get_pin_item_request : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/LauncherApps", b"getPinItemRequest", b"(Landroid/content/Intent;)Landroid/content/pm/LauncherApps$PinItemRequest;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherApps#getPinItemRequest(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] LauncherApps::get_pin_item_request(
  self : LauncherApps,
  intent : T,
) -> LauncherApps_PinItemRequest? {
  let value = m_launcher_apps__get_pin_item_request.invoke_obj_obj(
    self.0,
    intent.as_intent().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(LauncherApps_PinItemRequest::from_jobject(obj))
  }
}

///|
let m_launcher_apps__get_pre_installed_system_packages : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/LauncherApps", b"getPreInstalledSystemPackages", b"(Landroid/os/UserHandle;)Ljava/util/List;",
  false,
)

///|
/// signature: (Landroid/os/UserHandle;)Ljava/util/List<Ljava/lang/String;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherApps#getPreInstalledSystemPackages(android.os.UserHandle)>
pub fn[T : @AndroidOs.IsUserHandle] LauncherApps::get_pre_installed_system_packages(
  self : LauncherApps,
  user_handle : T,
) -> @JavaUtil.List[@JavaLang.JString] raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_launcher_apps__get_pre_installed_system_packages.invoke_obj_obj(
    self.0,
    user_handle.as_user_handle().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn LauncherApps::get_pre_installed_system_packages_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_launcher_apps__get_shortcut_badged_icon_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/LauncherApps", b"getShortcutBadgedIconDrawable", b"(Landroid/content/pm/ShortcutInfo;I)Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherApps#getShortcutBadgedIconDrawable(android.content.pm.ShortcutInfo,%20int)>
pub fn[T : IsShortcutInfo] LauncherApps::get_shortcut_badged_icon_drawable(
  self : LauncherApps,
  shortcut : T,
  density : Int32,
) -> @AndroidGraphicsDrawable.Drawable? {
  let args = m_launcher_apps__get_shortcut_badged_icon_drawable.borrow_args(2)
  let held0 = shortcut.as_shortcut_info().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, density)
  let value = m_launcher_apps__get_shortcut_badged_icon_drawable.invoke_obj(
    self.0,
    args,
  )
  m_launcher_apps__get_shortcut_badged_icon_drawable.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
let m_launcher_apps__get_shortcut_config_activity_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/LauncherApps", b"getShortcutConfigActivityIntent", b"(Landroid/content/pm/LauncherActivityInfo;)Landroid/content/IntentSender;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherApps#getShortcutConfigActivityIntent(android.content.pm.LauncherActivityInfo)>
pub fn[T : IsLauncherActivityInfo] LauncherApps::get_shortcut_config_activity_intent(
  self : LauncherApps,
  info : T,
) -> @AndroidContent.IntentSender? {
  let value = m_launcher_apps__get_shortcut_config_activity_intent.invoke_obj_obj(
    self.0,
    info.as_launcher_activity_info().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.IntentSender::from_jobject(obj))
  }
}

///|
let m_launcher_apps__get_shortcut_config_activity_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/LauncherApps", b"getShortcutConfigActivityList", b"(Ljava/lang/String;Landroid/os/UserHandle;)Ljava/util/List;",
  false,
)

///|
/// signature: (Ljava/lang/String;Landroid/os/UserHandle;)Ljava/util/List<Landroid/content/pm/LauncherActivityInfo;>;
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherApps#getShortcutConfigActivityList(java.lang.String,%20android.os.UserHandle)>
pub fn[T : @AndroidOs.IsUserHandle] LauncherApps::get_shortcut_config_activity_list(
  self : LauncherApps,
  package_name : String?,
  user : T,
) -> @JavaUtil.List[LauncherActivityInfo]? {
  let args = m_launcher_apps__get_shortcut_config_activity_list.borrow_args(2)
  args.set_string_opt(0, package_name)
  let held1 = user.as_user_handle().as_jobject()
  args.set_obj(1, held1)
  let value = m_launcher_apps__get_shortcut_config_activity_list.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_launcher_apps__get_shortcut_config_activity_list.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
let m_launcher_apps__get_shortcut_icon_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/LauncherApps", b"getShortcutIconDrawable", b"(Landroid/content/pm/ShortcutInfo;I)Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherApps#getShortcutIconDrawable(android.content.pm.ShortcutInfo,%20int)>
pub fn[T : IsShortcutInfo] LauncherApps::get_shortcut_icon_drawable(
  self : LauncherApps,
  shortcut : T,
  density : Int32,
) -> @AndroidGraphicsDrawable.Drawable? {
  let args = m_launcher_apps__get_shortcut_icon_drawable.borrow_args(2)
  let held0 = shortcut.as_shortcut_info().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, density)
  let value = m_launcher_apps__get_shortcut_icon_drawable.invoke_obj(
    self.0,
    args,
  )
  m_launcher_apps__get_shortcut_icon_drawable.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
let m_launcher_apps__get_shortcut_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/LauncherApps", b"getShortcutIntent", b"(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;Landroid/os/UserHandle;)Landroid/app/PendingIntent;",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherApps#getShortcutIntent(java.lang.String,%20java.lang.String,%20android.os.Bundle,%20android.os.UserHandle)>
pub fn[T2 : @AndroidOs.IsBundle, T3 : @AndroidOs.IsUserHandle] LauncherApps::get_shortcut_intent(
  self : LauncherApps,
  package_name : String,
  shortcut_id : String,
  opts : T2?,
  user : T3,
) -> @JniRuntime.JObject? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_launcher_apps__get_shortcut_intent.borrow_args(4)
  args.set_string(0, package_name)
  args.set_string(1, shortcut_id)
  let held2 = match opts {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(2, held2)
  let held3 = user.as_user_handle().as_jobject()
  args.set_obj(3, held3)
  let value = m_launcher_apps__get_shortcut_intent.invoke_obj(self.0, args)
  args.drop_locals()
  m_launcher_apps__get_shortcut_intent.release_args()
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
pub fn LauncherApps::get_shortcut_intent_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_launcher_apps__get_shortcuts : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/LauncherApps", b"getShortcuts", b"(Landroid/content/pm/LauncherApps$ShortcutQuery;Landroid/os/UserHandle;)Ljava/util/List;",
  false,
)

///|
/// signature: (Landroid/content/pm/LauncherApps$ShortcutQuery;Landroid/os/UserHandle;)Ljava/util/List<Landroid/content/pm/ShortcutInfo;>;
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherApps#getShortcuts(android.content.pm.LauncherApps.ShortcutQuery,%20android.os.UserHandle)>
pub fn[T0 : IsLauncherApps_ShortcutQuery, T1 : @AndroidOs.IsUserHandle] LauncherApps::get_shortcuts(
  self : LauncherApps,
  query : T0,
  user : T1,
) -> @JavaUtil.List[ShortcutInfo]? {
  let value = m_launcher_apps__get_shortcuts.invoke_obj_obj_obj(
    self.0,
    query.as_launcher_apps_shortcut_query().as_jobject(),
    user.as_user_handle().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
let m_launcher_apps__get_suspended_package_launcher_extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/LauncherApps", b"getSuspendedPackageLauncherExtras", b"(Ljava/lang/String;Landroid/os/UserHandle;)Landroid/os/Bundle;",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherApps#getSuspendedPackageLauncherExtras(java.lang.String,%20android.os.UserHandle)>
pub fn[T : @AndroidOs.IsUserHandle] LauncherApps::get_suspended_package_launcher_extras(
  self : LauncherApps,
  package_name : String,
  user : T,
) -> @AndroidOs.Bundle? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_launcher_apps__get_suspended_package_launcher_extras.borrow_args(
    2,
  )
  args.set_string(0, package_name)
  let held1 = user.as_user_handle().as_jobject()
  args.set_obj(1, held1)
  let value = m_launcher_apps__get_suspended_package_launcher_extras.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_launcher_apps__get_suspended_package_launcher_extras.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Bundle::from_jobject(obj))
  }
}

///|
pub fn LauncherApps::get_suspended_package_launcher_extras_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_launcher_apps__has_shortcut_host_permission : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/LauncherApps", b"hasShortcutHostPermission", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherApps#hasShortcutHostPermission()>
pub fn LauncherApps::has_shortcut_host_permission(self : LauncherApps) -> Bool {
  let value = m_launcher_apps__has_shortcut_host_permission.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_launcher_apps__is_activity_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/LauncherApps", b"isActivityEnabled", b"(Landroid/content/ComponentName;Landroid/os/UserHandle;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherApps#isActivityEnabled(android.content.ComponentName,%20android.os.UserHandle)>
pub fn[T0 : @AndroidContent.IsComponentName, T1 : @AndroidOs.IsUserHandle] LauncherApps::is_activity_enabled(
  self : LauncherApps,
  component : T0,
  user : T1,
) -> Bool {
  let args = m_launcher_apps__is_activity_enabled.borrow_args(2)
  let held0 = component.as_component_name().as_jobject()
  args.set_obj(0, held0)
  let held1 = user.as_user_handle().as_jobject()
  args.set_obj(1, held1)
  let value = m_launcher_apps__is_activity_enabled.invoke_bool(self.0, args)
  m_launcher_apps__is_activity_enabled.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_launcher_apps__is_package_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/LauncherApps", b"isPackageEnabled", b"(Ljava/lang/String;Landroid/os/UserHandle;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherApps#isPackageEnabled(java.lang.String,%20android.os.UserHandle)>
pub fn[T : @AndroidOs.IsUserHandle] LauncherApps::is_package_enabled(
  self : LauncherApps,
  package_name : String,
  user : T,
) -> Bool {
  let args = m_launcher_apps__is_package_enabled.borrow_args(2)
  args.set_string(0, package_name)
  let held1 = user.as_user_handle().as_jobject()
  args.set_obj(1, held1)
  let value = m_launcher_apps__is_package_enabled.invoke_bool(self.0, args)
  args.drop_locals()
  m_launcher_apps__is_package_enabled.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_launcher_apps__pin_shortcuts : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/LauncherApps", b"pinShortcuts", b"(Ljava/lang/String;Ljava/util/List;Landroid/os/UserHandle;)V",
  false,
)

///|
/// signature: (Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;Landroid/os/UserHandle;)V
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherApps#pinShortcuts(java.lang.String,%20java.util.List,%20android.os.UserHandle)>
pub fn[T1 : @JavaUtil.IsList, T2 : @AndroidOs.IsUserHandle] LauncherApps::pin_shortcuts(
  self : LauncherApps,
  package_name : String,
  shortcut_ids : T1,
  user : T2,
) -> Unit {
  let args = m_launcher_apps__pin_shortcuts.borrow_args(3)
  args.set_string(0, package_name)
  let held1 = shortcut_ids.as_list().as_jobject()
  args.set_obj(1, held1)
  let held2 = user.as_user_handle().as_jobject()
  args.set_obj(2, held2)
  m_launcher_apps__pin_shortcuts.invoke_void(self.0, args)
  args.drop_locals()
  m_launcher_apps__pin_shortcuts.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_launcher_apps__profiles : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/LauncherApps", b"getProfiles", b"()Ljava/util/List;", false,
)

///|
/// signature: ()Ljava/util/List<Landroid/os/UserHandle;>;
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherApps#getProfiles()>
pub fn LauncherApps::profiles(
  self : LauncherApps,
) -> @JavaUtil.List[@AndroidOs.UserHandle]? {
  let value = m_launcher_apps__profiles.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
let m_launcher_apps__register_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/LauncherApps", b"registerCallback", b"(Landroid/content/pm/LauncherApps$Callback;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherApps#registerCallback(android.content.pm.LauncherApps.Callback)>
pub fn[T : IsLauncherApps_Callback] LauncherApps::register_callback(
  self : LauncherApps,
  callback : T,
) -> Unit {
  m_launcher_apps__register_callback.invoke_void_obj(
    self.0,
    callback.as_launcher_apps_callback().as_jobject(),
  )
}

///|
let m_launcher_apps__register_callback_handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/LauncherApps", b"registerCallback", b"(Landroid/content/pm/LauncherApps$Callback;Landroid/os/Handler;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherApps#registerCallback(android.content.pm.LauncherApps.Callback,%20android.os.Handler)>
pub fn[T0 : IsLauncherApps_Callback, T1 : @AndroidOs.IsHandler] LauncherApps::register_callback_handler(
  self : LauncherApps,
  callback : T0,
  handler : T1,
) -> Unit {
  m_launcher_apps__register_callback_handler.invoke_void_obj_obj(
    self.0,
    callback.as_launcher_apps_callback().as_jobject(),
    handler.as_handler().as_jobject(),
  )
}

///|
let m_launcher_apps__register_package_installer_session_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/LauncherApps", b"registerPackageInstallerSessionCallback",
  b"(Ljava/util/concurrent/Executor;Landroid/content/pm/PackageInstaller$SessionCallback;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherApps#registerPackageInstallerSessionCallback(java.util.concurrent.Executor,%20android.content.pm.PackageInstaller.SessionCallback)>
pub fn[
  T0 : @JavaUtilConcurrent.IsExecutor,
  T1 : IsPackageInstaller_SessionCallback,
] LauncherApps::register_package_installer_session_callback(
  self : LauncherApps,
  executor : T0,
  callback : T1,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_launcher_apps__register_package_installer_session_callback.invoke_void_obj_obj(
    self.0,
    executor.as_executor().as_jobject(),
    callback.as_package_installer_session_callback().as_jobject(),
  )
}

///|
pub fn LauncherApps::register_package_installer_session_callback_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_launcher_apps__resolve_activity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/LauncherApps", b"resolveActivity", b"(Landroid/content/Intent;Landroid/os/UserHandle;)Landroid/content/pm/LauncherActivityInfo;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherApps#resolveActivity(android.content.Intent,%20android.os.UserHandle)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidOs.IsUserHandle] LauncherApps::resolve_activity(
  self : LauncherApps,
  intent : T0,
  user : T1,
) -> LauncherActivityInfo? {
  let value = m_launcher_apps__resolve_activity.invoke_obj_obj_obj(
    self.0,
    intent.as_intent().as_jobject(),
    user.as_user_handle().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(LauncherActivityInfo::from_jobject(obj))
  }
}

///|
let m_launcher_apps__set_archive_compatibility : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/LauncherApps", b"setArchiveCompatibility", b"(Landroid/content/pm/LauncherApps$ArchiveCompatibilityParams;)V",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherApps#setArchiveCompatibility(android.content.pm.LauncherApps.ArchiveCompatibilityParams)>
pub fn[T : IsLauncherApps_ArchiveCompatibilityParams] LauncherApps::set_archive_compatibility(
  self : LauncherApps,
  params : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_launcher_apps__set_archive_compatibility.invoke_void_obj(
    self.0,
    params.as_launcher_apps_archive_compatibility_params().as_jobject(),
  )
}

///|
pub fn LauncherApps::set_archive_compatibility_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_launcher_apps__should_hide_from_suggestions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/LauncherApps", b"shouldHideFromSuggestions", b"(Ljava/lang/String;Landroid/os/UserHandle;)Z",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherApps#shouldHideFromSuggestions(java.lang.String,%20android.os.UserHandle)>
pub fn[T : @AndroidOs.IsUserHandle] LauncherApps::should_hide_from_suggestions(
  self : LauncherApps,
  package_name : String,
  user : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_launcher_apps__should_hide_from_suggestions.borrow_args(2)
  args.set_string(0, package_name)
  let held1 = user.as_user_handle().as_jobject()
  args.set_obj(1, held1)
  let value = m_launcher_apps__should_hide_from_suggestions.invoke_bool(
    self.0,
    args,
  )
  args.drop_locals()
  m_launcher_apps__should_hide_from_suggestions.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn LauncherApps::should_hide_from_suggestions_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_launcher_apps__start_app_details_activity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/LauncherApps", b"startAppDetailsActivity", b"(Landroid/content/ComponentName;Landroid/os/UserHandle;Landroid/graphics/Rect;Landroid/os/Bundle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherApps#startAppDetailsActivity(android.content.ComponentName,%20android.os.UserHandle,%20android.graphics.Rect,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidContent.IsComponentName,
  T1 : @AndroidOs.IsUserHandle,
  T2 : @AndroidGraphics.IsRect,
  T3 : @AndroidOs.IsBundle,
] LauncherApps::start_app_details_activity(
  self : LauncherApps,
  component : T0,
  user : T1,
  source_bounds : T2,
  opts : T3,
) -> Unit {
  let args = m_launcher_apps__start_app_details_activity.borrow_args(4)
  let held0 = component.as_component_name().as_jobject()
  args.set_obj(0, held0)
  let held1 = user.as_user_handle().as_jobject()
  args.set_obj(1, held1)
  let held2 = source_bounds.as_rect().as_jobject()
  args.set_obj(2, held2)
  let held3 = opts.as_bundle().as_jobject()
  args.set_obj(3, held3)
  m_launcher_apps__start_app_details_activity.invoke_void(self.0, args)
  m_launcher_apps__start_app_details_activity.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
}

///|
let m_launcher_apps__start_main_activity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/LauncherApps", b"startMainActivity", b"(Landroid/content/ComponentName;Landroid/os/UserHandle;Landroid/graphics/Rect;Landroid/os/Bundle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherApps#startMainActivity(android.content.ComponentName,%20android.os.UserHandle,%20android.graphics.Rect,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidContent.IsComponentName,
  T1 : @AndroidOs.IsUserHandle,
  T2 : @AndroidGraphics.IsRect,
  T3 : @AndroidOs.IsBundle,
] LauncherApps::start_main_activity(
  self : LauncherApps,
  component : T0,
  user : T1,
  source_bounds : T2,
  opts : T3,
) -> Unit {
  let args = m_launcher_apps__start_main_activity.borrow_args(4)
  let held0 = component.as_component_name().as_jobject()
  args.set_obj(0, held0)
  let held1 = user.as_user_handle().as_jobject()
  args.set_obj(1, held1)
  let held2 = source_bounds.as_rect().as_jobject()
  args.set_obj(2, held2)
  let held3 = opts.as_bundle().as_jobject()
  args.set_obj(3, held3)
  m_launcher_apps__start_main_activity.invoke_void(self.0, args)
  m_launcher_apps__start_main_activity.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
}

///|
let m_launcher_apps__start_package_installer_session_details_activity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/LauncherApps", b"startPackageInstallerSessionDetailsActivity",
  b"(Landroid/content/pm/PackageInstaller$SessionInfo;Landroid/graphics/Rect;Landroid/os/Bundle;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherApps#startPackageInstallerSessionDetailsActivity(android.content.pm.PackageInstaller.SessionInfo,%20android.graphics.Rect,%20android.os.Bundle)>
pub fn[
  T0 : IsPackageInstaller_SessionInfo,
  T1 : @AndroidGraphics.IsRect,
  T2 : @AndroidOs.IsBundle,
] LauncherApps::start_package_installer_session_details_activity(
  self : LauncherApps,
  session_info : T0,
  source_bounds : T1?,
  opts : T2?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_launcher_apps__start_package_installer_session_details_activity.borrow_args(
    3,
  )
  let held0 = session_info.as_package_installer_session_info().as_jobject()
  args.set_obj(0, held0)
  let held1 = match source_bounds {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_rect().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = match opts {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(2, held2)
  m_launcher_apps__start_package_installer_session_details_activity.invoke_void(
    self.0,
    args,
  )
  m_launcher_apps__start_package_installer_session_details_activity.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
pub fn LauncherApps::start_package_installer_session_details_activity_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_launcher_apps__start_shortcut : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/LauncherApps", b"startShortcut", b"(Landroid/content/pm/ShortcutInfo;Landroid/graphics/Rect;Landroid/os/Bundle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherApps#startShortcut(android.content.pm.ShortcutInfo,%20android.graphics.Rect,%20android.os.Bundle)>
pub fn[
  T0 : IsShortcutInfo,
  T1 : @AndroidGraphics.IsRect,
  T2 : @AndroidOs.IsBundle,
] LauncherApps::start_shortcut(
  self : LauncherApps,
  shortcut : T0,
  source_bounds : T1?,
  start_activity_options : T2?,
) -> Unit {
  let args = m_launcher_apps__start_shortcut.borrow_args(3)
  let held0 = shortcut.as_shortcut_info().as_jobject()
  args.set_obj(0, held0)
  let held1 = match source_bounds {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_rect().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = match start_activity_options {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(2, held2)
  m_launcher_apps__start_shortcut.invoke_void(self.0, args)
  m_launcher_apps__start_shortcut.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_launcher_apps__start_shortcut_string_string_rect_bundle_user_handle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/LauncherApps", b"startShortcut", b"(Ljava/lang/String;Ljava/lang/String;Landroid/graphics/Rect;Landroid/os/Bundle;Landroid/os/UserHandle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherApps#startShortcut(java.lang.String,%20java.lang.String,%20android.graphics.Rect,%20android.os.Bundle,%20android.os.UserHandle)>
pub fn[
  T2 : @AndroidGraphics.IsRect,
  T3 : @AndroidOs.IsBundle,
  T4 : @AndroidOs.IsUserHandle,
] LauncherApps::start_shortcut_string_string_rect_bundle_user_handle(
  self : LauncherApps,
  package_name : String,
  shortcut_id : String,
  source_bounds : T2?,
  start_activity_options : T3?,
  user : T4,
) -> Unit {
  let args = m_launcher_apps__start_shortcut_string_string_rect_bundle_user_handle.borrow_args(
    5,
  )
  args.set_string(0, package_name)
  args.set_string(1, shortcut_id)
  let held2 = match source_bounds {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_rect().as_jobject()
  }
  args.set_obj(2, held2)
  let held3 = match start_activity_options {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(3, held3)
  let held4 = user.as_user_handle().as_jobject()
  args.set_obj(4, held4)
  m_launcher_apps__start_shortcut_string_string_rect_bundle_user_handle.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_launcher_apps__start_shortcut_string_string_rect_bundle_user_handle.release_args()
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
}

///|
let m_launcher_apps__unregister_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/LauncherApps", b"unregisterCallback", b"(Landroid/content/pm/LauncherApps$Callback;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherApps#unregisterCallback(android.content.pm.LauncherApps.Callback)>
pub fn[T : IsLauncherApps_Callback] LauncherApps::unregister_callback(
  self : LauncherApps,
  callback : T,
) -> Unit {
  m_launcher_apps__unregister_callback.invoke_void_obj(
    self.0,
    callback.as_launcher_apps_callback().as_jobject(),
  )
}

///|
let m_launcher_apps__unregister_package_installer_session_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/LauncherApps", b"unregisterPackageInstallerSessionCallback",
  b"(Landroid/content/pm/PackageInstaller$SessionCallback;)V", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherApps#unregisterPackageInstallerSessionCallback(android.content.pm.PackageInstaller.SessionCallback)>
pub fn[T : IsPackageInstaller_SessionCallback] LauncherApps::unregister_package_installer_session_callback(
  self : LauncherApps,
  callback : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_launcher_apps__unregister_package_installer_session_callback.invoke_void_obj(
    self.0,
    callback.as_package_installer_session_callback().as_jobject(),
  )
}

///|
pub fn LauncherApps::unregister_package_installer_session_callback_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] LauncherApps::cast(obj : T) -> LauncherApps? {
  @JniRuntime.cast(obj.as_jobject())
}
