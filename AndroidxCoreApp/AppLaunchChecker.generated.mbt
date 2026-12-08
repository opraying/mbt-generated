///|
/// This class provides APIs for determining how an app has been launched.
/// Docs: <https://developer.android.com/reference/androidx/core/app/AppLaunchChecker>
/// java: androidx.core.app.AppLaunchChecker
pub struct AppLaunchChecker(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AppLaunchChecker with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AppLaunchChecker with fn from_jobject(obj) {
  AppLaunchChecker(obj)
}

///|
pub impl @JniRuntime.JavaObject for AppLaunchChecker with fn static_class_name() {
  Some(b"androidx/core/app/AppLaunchChecker")
}

///|
pub impl Eq for AppLaunchChecker with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AppLaunchChecker with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AppLaunchChecker with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AppLaunchChecker with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AppLaunchChecker with Eq::{equal, not_equal}

///|
pub extend AppLaunchChecker with Hash::{hash_combine, hash}

///|
pub extend AppLaunchChecker with Show::{output, to_string}

///|
pub impl @debug.Debug for AppLaunchChecker with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AppLaunchChecker",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AppLaunchChecker with @debug.Debug::{to_repr}

///|
pub(open) trait IsAppLaunchChecker {
  fn as_app_launch_checker(Self) -> AppLaunchChecker
}

///|
pub impl IsAppLaunchChecker for AppLaunchChecker with fn as_app_launch_checker(
  self,
) {
  self
}

///|
pub extend AppLaunchChecker with IsAppLaunchChecker::{as_app_launch_checker}

///|
pub impl @JavaLang.IsObject for AppLaunchChecker with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AppLaunchChecker with @JavaLang.IsObject::{as_object}

///|
let m_app_launch_checker__has_started_from_launcher : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/AppLaunchChecker", b"hasStartedFromLauncher", b"(Landroid/content/Context;)Z",
  true,
)

///|
/// Checks if this app has been launched by the user from their launcher or home screen since it was installed.
/// Docs: <https://developer.android.com/reference/androidx/core/app/AppLaunchChecker#hasStartedFromLauncher(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] AppLaunchChecker::has_started_from_launcher(
  context : T,
) -> Bool {
  let value = m_app_launch_checker__has_started_from_launcher.invoke_static_bool_obj(
    context.as_context().as_jobject(),
  )
  value
}

///|
let m_app_launch_checker__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/AppLaunchChecker", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/AppLaunchChecker#AppLaunchChecker()>
pub fn AppLaunchChecker::new() -> AppLaunchChecker {
  let made = m_app_launch_checker__new.invoke_new_0()
  match made {
    Some(obj) => AppLaunchChecker::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AppLaunchChecker::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_app_launch_checker__on_activity_create : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/AppLaunchChecker", b"onActivityCreate", b"(Landroid/app/Activity;)V",
  true,
)

///|
/// Records the parameters of an activity's launch for later use by the other methods available on this class.
/// Docs: <https://developer.android.com/reference/androidx/core/app/AppLaunchChecker#onActivityCreate(android.app.Activity)>
pub fn[T : @AndroidApp.IsActivity] AppLaunchChecker::on_activity_create(
  activity : T,
) -> Unit {
  m_app_launch_checker__on_activity_create.invoke_static_void_obj(
    activity.as_activity().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] AppLaunchChecker::cast(
  obj : T,
) -> AppLaunchChecker? {
  @JniRuntime.cast(obj.as_jobject())
}
