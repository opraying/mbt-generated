///|
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherActivityInfo>
/// java: android.content.pm.LauncherActivityInfo
pub struct LauncherActivityInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LauncherActivityInfo with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LauncherActivityInfo with fn from_jobject(
  obj,
) {
  LauncherActivityInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for LauncherActivityInfo with fn static_class_name() {
  Some(b"android/content/pm/LauncherActivityInfo")
}

///|
pub impl Eq for LauncherActivityInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LauncherActivityInfo with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LauncherActivityInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LauncherActivityInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LauncherActivityInfo with Eq::{equal, not_equal}

///|
pub extend LauncherActivityInfo with Hash::{hash_combine, hash}

///|
pub extend LauncherActivityInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for LauncherActivityInfo with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LauncherActivityInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LauncherActivityInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsLauncherActivityInfo {
  fn as_launcher_activity_info(Self) -> LauncherActivityInfo
}

///|
pub impl IsLauncherActivityInfo for LauncherActivityInfo with fn as_launcher_activity_info(
  self,
) {
  self
}

///|
pub extend LauncherActivityInfo with IsLauncherActivityInfo::{
  as_launcher_activity_info,
}

///|
pub impl @JavaLang.IsObject for LauncherActivityInfo with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LauncherActivityInfo with @JavaLang.IsObject::{as_object}

///|
let m_launcher_activity_info__activity_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/LauncherActivityInfo", b"getActivityInfo", b"()Landroid/content/pm/ActivityInfo;",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherActivityInfo#getActivityInfo()>
pub fn LauncherActivityInfo::activity_info(
  self : LauncherActivityInfo,
) -> ActivityInfo raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_launcher_activity_info__activity_info.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ActivityInfo::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ActivityInfo::from_jobject(obj)
  }
}

///|
pub fn LauncherActivityInfo::activity_info_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_launcher_activity_info__application_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/LauncherActivityInfo", b"getApplicationInfo", b"()Landroid/content/pm/ApplicationInfo;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherActivityInfo#getApplicationInfo()>
pub fn LauncherActivityInfo::application_info(
  self : LauncherActivityInfo,
) -> ApplicationInfo? {
  let value = m_launcher_activity_info__application_info.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ApplicationInfo::from_jobject(obj))
  }
}

///|
let m_launcher_activity_info__component_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/LauncherActivityInfo", b"getComponentName", b"()Landroid/content/ComponentName;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherActivityInfo#getComponentName()>
pub fn LauncherActivityInfo::component_name(
  self : LauncherActivityInfo,
) -> @AndroidContent.ComponentName? {
  let value = m_launcher_activity_info__component_name.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.ComponentName::from_jobject(obj))
  }
}

///|
let m_launcher_activity_info__first_install_time : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/LauncherActivityInfo", b"getFirstInstallTime", b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherActivityInfo#getFirstInstallTime()>
pub fn LauncherActivityInfo::first_install_time(
  self : LauncherActivityInfo,
) -> Int64 {
  let value = m_launcher_activity_info__first_install_time.invoke_i64_0(self.0)
  value
}

///|
let m_launcher_activity_info__get_badged_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/LauncherActivityInfo", b"getBadgedIcon", b"(I)Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherActivityInfo#getBadgedIcon(int)>
pub fn LauncherActivityInfo::get_badged_icon(
  self : LauncherActivityInfo,
  density : Int32,
) -> @AndroidGraphicsDrawable.Drawable? {
  let value = m_launcher_activity_info__get_badged_icon.invoke_obj_i32(
    self.0,
    density,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
let m_launcher_activity_info__get_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/LauncherActivityInfo", b"getIcon", b"(I)Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherActivityInfo#getIcon(int)>
pub fn LauncherActivityInfo::get_icon(
  self : LauncherActivityInfo,
  density : Int32,
) -> @AndroidGraphicsDrawable.Drawable? {
  let value = m_launcher_activity_info__get_icon.invoke_obj_i32(self.0, density)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
let m_launcher_activity_info__label : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/LauncherActivityInfo", b"getLabel", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherActivityInfo#getLabel()>
pub fn LauncherActivityInfo::label(
  self : LauncherActivityInfo,
) -> @JavaLang.CharSequence? {
  let value = m_launcher_activity_info__label.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_launcher_activity_info__loading_progress : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/LauncherActivityInfo", b"getLoadingProgress", b"()F", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherActivityInfo#getLoadingProgress()>
pub fn LauncherActivityInfo::loading_progress(
  self : LauncherActivityInfo,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_launcher_activity_info__loading_progress.invoke_f32_0(self.0)
  value
}

///|
pub fn LauncherActivityInfo::loading_progress_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_launcher_activity_info__name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/LauncherActivityInfo", b"getName", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherActivityInfo#getName()>
pub fn LauncherActivityInfo::name(self : LauncherActivityInfo) -> String? {
  let value = m_launcher_activity_info__name.invoke_string_0(self.0)
  value
}

///|
let m_launcher_activity_info__user : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/LauncherActivityInfo", b"getUser", b"()Landroid/os/UserHandle;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherActivityInfo#getUser()>
pub fn LauncherActivityInfo::user(
  self : LauncherActivityInfo,
) -> @AndroidOs.UserHandle? {
  let value = m_launcher_activity_info__user.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.UserHandle::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] LauncherActivityInfo::cast(
  obj : T,
) -> LauncherActivityInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
