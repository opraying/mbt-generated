///|
/// Docs: <https://developer.android.com/reference/android/app/Application.ActivityLifecycleCallbacks>
/// java: android.app.Application$ActivityLifecycleCallbacks
pub struct Application_ActivityLifecycleCallbacks(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Application_ActivityLifecycleCallbacks with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Application_ActivityLifecycleCallbacks with fn from_jobject(
  obj,
) {
  Application_ActivityLifecycleCallbacks(obj)
}

///|
pub impl @JniRuntime.JavaObject for Application_ActivityLifecycleCallbacks with fn static_class_name() {
  Some(b"android/app/Application$ActivityLifecycleCallbacks")
}

///|
pub impl Eq for Application_ActivityLifecycleCallbacks with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for Application_ActivityLifecycleCallbacks with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Application_ActivityLifecycleCallbacks with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Application_ActivityLifecycleCallbacks with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Application_ActivityLifecycleCallbacks with Eq::{equal, not_equal}

///|
pub extend Application_ActivityLifecycleCallbacks with Hash::{
  hash_combine,
  hash,
}

///|
pub extend Application_ActivityLifecycleCallbacks with Show::{output, to_string}

///|
pub impl @debug.Debug for Application_ActivityLifecycleCallbacks with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "Application_ActivityLifecycleCallbacks",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Application_ActivityLifecycleCallbacks with @debug.Debug::{to_repr}

///|
pub(open) trait IsApplication_ActivityLifecycleCallbacks {
  fn as_application_activity_lifecycle_callbacks(Self) -> Application_ActivityLifecycleCallbacks
}

///|
pub impl IsApplication_ActivityLifecycleCallbacks for Application_ActivityLifecycleCallbacks with fn as_application_activity_lifecycle_callbacks(
  self,
) {
  self
}

///|
pub extend Application_ActivityLifecycleCallbacks with IsApplication_ActivityLifecycleCallbacks::{
  as_application_activity_lifecycle_callbacks,
}

///|
pub impl @JavaLang.IsObject for Application_ActivityLifecycleCallbacks with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Application_ActivityLifecycleCallbacks with @JavaLang.IsObject::{
  as_object,
}

///|
let m_application_activity_lifecycle_callbacks__on_activity_created : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Application$ActivityLifecycleCallbacks", b"onActivityCreated", b"(Landroid/app/Activity;Landroid/os/Bundle;)V",
  false,
)

///|
/// Called when the Activity calls `Activity#onCreate super.onCreate()`.
/// Docs: <https://developer.android.com/reference/android/app/Application.ActivityLifecycleCallbacks#onActivityCreated(android.app.Activity,%20android.os.Bundle)>
pub fn[T0 : IsActivity, T1 : @AndroidOs.IsBundle] Application_ActivityLifecycleCallbacks::on_activity_created(
  self : Application_ActivityLifecycleCallbacks,
  activity : T0,
  saved_instance_state : T1?,
) -> Unit {
  let held1 = match saved_instance_state {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  m_application_activity_lifecycle_callbacks__on_activity_created.invoke_void_obj_obj(
    self.0,
    activity.as_activity().as_jobject(),
    held1,
  )
}

///|
let m_application_activity_lifecycle_callbacks__on_activity_destroyed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Application$ActivityLifecycleCallbacks", b"onActivityDestroyed",
  b"(Landroid/app/Activity;)V", false,
)

///|
/// Called when the Activity calls `Activity#onDestroy super.onDestroy()`.
/// Docs: <https://developer.android.com/reference/android/app/Application.ActivityLifecycleCallbacks#onActivityDestroyed(android.app.Activity)>
pub fn[T : IsActivity] Application_ActivityLifecycleCallbacks::on_activity_destroyed(
  self : Application_ActivityLifecycleCallbacks,
  activity : T,
) -> Unit {
  m_application_activity_lifecycle_callbacks__on_activity_destroyed.invoke_void_obj(
    self.0,
    activity.as_activity().as_jobject(),
  )
}

///|
let m_application_activity_lifecycle_callbacks__on_activity_paused : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Application$ActivityLifecycleCallbacks", b"onActivityPaused", b"(Landroid/app/Activity;)V",
  false,
)

///|
/// Called when the Activity calls `Activity#onPause super.onPause()`.
/// Docs: <https://developer.android.com/reference/android/app/Application.ActivityLifecycleCallbacks#onActivityPaused(android.app.Activity)>
pub fn[T : IsActivity] Application_ActivityLifecycleCallbacks::on_activity_paused(
  self : Application_ActivityLifecycleCallbacks,
  activity : T,
) -> Unit {
  m_application_activity_lifecycle_callbacks__on_activity_paused.invoke_void_obj(
    self.0,
    activity.as_activity().as_jobject(),
  )
}

///|
let m_application_activity_lifecycle_callbacks__on_activity_post_created : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Application$ActivityLifecycleCallbacks", b"onActivityPostCreated",
  b"(Landroid/app/Activity;Landroid/os/Bundle;)V", false,
)

///|
/// Called as the last step of the Activity being created.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Application.ActivityLifecycleCallbacks#onActivityPostCreated(android.app.Activity,%20android.os.Bundle)>
pub fn[T0 : IsActivity, T1 : @AndroidOs.IsBundle] Application_ActivityLifecycleCallbacks::on_activity_post_created(
  self : Application_ActivityLifecycleCallbacks,
  activity : T0,
  saved_instance_state : T1?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let held1 = match saved_instance_state {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  m_application_activity_lifecycle_callbacks__on_activity_post_created.invoke_void_obj_obj(
    self.0,
    activity.as_activity().as_jobject(),
    held1,
  )
}

///|
pub fn Application_ActivityLifecycleCallbacks::on_activity_post_created_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_application_activity_lifecycle_callbacks__on_activity_post_destroyed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Application$ActivityLifecycleCallbacks", b"onActivityPostDestroyed",
  b"(Landroid/app/Activity;)V", false,
)

///|
/// Called as the last step of the Activity being destroyed.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Application.ActivityLifecycleCallbacks#onActivityPostDestroyed(android.app.Activity)>
pub fn[T : IsActivity] Application_ActivityLifecycleCallbacks::on_activity_post_destroyed(
  self : Application_ActivityLifecycleCallbacks,
  activity : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_application_activity_lifecycle_callbacks__on_activity_post_destroyed.invoke_void_obj(
    self.0,
    activity.as_activity().as_jobject(),
  )
}

///|
pub fn Application_ActivityLifecycleCallbacks::on_activity_post_destroyed_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_application_activity_lifecycle_callbacks__on_activity_post_paused : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Application$ActivityLifecycleCallbacks", b"onActivityPostPaused",
  b"(Landroid/app/Activity;)V", false,
)

///|
/// Called as the last step of the Activity being paused.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Application.ActivityLifecycleCallbacks#onActivityPostPaused(android.app.Activity)>
pub fn[T : IsActivity] Application_ActivityLifecycleCallbacks::on_activity_post_paused(
  self : Application_ActivityLifecycleCallbacks,
  activity : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_application_activity_lifecycle_callbacks__on_activity_post_paused.invoke_void_obj(
    self.0,
    activity.as_activity().as_jobject(),
  )
}

///|
pub fn Application_ActivityLifecycleCallbacks::on_activity_post_paused_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_application_activity_lifecycle_callbacks__on_activity_post_resumed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Application$ActivityLifecycleCallbacks", b"onActivityPostResumed",
  b"(Landroid/app/Activity;)V", false,
)

///|
/// Called as the last step of the Activity being resumed.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Application.ActivityLifecycleCallbacks#onActivityPostResumed(android.app.Activity)>
pub fn[T : IsActivity] Application_ActivityLifecycleCallbacks::on_activity_post_resumed(
  self : Application_ActivityLifecycleCallbacks,
  activity : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_application_activity_lifecycle_callbacks__on_activity_post_resumed.invoke_void_obj(
    self.0,
    activity.as_activity().as_jobject(),
  )
}

///|
pub fn Application_ActivityLifecycleCallbacks::on_activity_post_resumed_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_application_activity_lifecycle_callbacks__on_activity_post_save_instance_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Application$ActivityLifecycleCallbacks", b"onActivityPostSaveInstanceState",
  b"(Landroid/app/Activity;Landroid/os/Bundle;)V", false,
)

///|
/// Called as the last step of the Activity saving its instance state.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Application.ActivityLifecycleCallbacks#onActivityPostSaveInstanceState(android.app.Activity,%20android.os.Bundle)>
pub fn[T0 : IsActivity, T1 : @AndroidOs.IsBundle] Application_ActivityLifecycleCallbacks::on_activity_post_save_instance_state(
  self : Application_ActivityLifecycleCallbacks,
  activity : T0,
  out_state : T1,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_application_activity_lifecycle_callbacks__on_activity_post_save_instance_state.invoke_void_obj_obj(
    self.0,
    activity.as_activity().as_jobject(),
    out_state.as_bundle().as_jobject(),
  )
}

///|
pub fn Application_ActivityLifecycleCallbacks::on_activity_post_save_instance_state_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_application_activity_lifecycle_callbacks__on_activity_post_started : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Application$ActivityLifecycleCallbacks", b"onActivityPostStarted",
  b"(Landroid/app/Activity;)V", false,
)

///|
/// Called as the last step of the Activity being started.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Application.ActivityLifecycleCallbacks#onActivityPostStarted(android.app.Activity)>
pub fn[T : IsActivity] Application_ActivityLifecycleCallbacks::on_activity_post_started(
  self : Application_ActivityLifecycleCallbacks,
  activity : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_application_activity_lifecycle_callbacks__on_activity_post_started.invoke_void_obj(
    self.0,
    activity.as_activity().as_jobject(),
  )
}

///|
pub fn Application_ActivityLifecycleCallbacks::on_activity_post_started_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_application_activity_lifecycle_callbacks__on_activity_post_stopped : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Application$ActivityLifecycleCallbacks", b"onActivityPostStopped",
  b"(Landroid/app/Activity;)V", false,
)

///|
/// Called as the last step of the Activity being stopped.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Application.ActivityLifecycleCallbacks#onActivityPostStopped(android.app.Activity)>
pub fn[T : IsActivity] Application_ActivityLifecycleCallbacks::on_activity_post_stopped(
  self : Application_ActivityLifecycleCallbacks,
  activity : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_application_activity_lifecycle_callbacks__on_activity_post_stopped.invoke_void_obj(
    self.0,
    activity.as_activity().as_jobject(),
  )
}

///|
pub fn Application_ActivityLifecycleCallbacks::on_activity_post_stopped_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_application_activity_lifecycle_callbacks__on_activity_pre_created : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Application$ActivityLifecycleCallbacks", b"onActivityPreCreated",
  b"(Landroid/app/Activity;Landroid/os/Bundle;)V", false,
)

///|
/// Called as the first step of the Activity being created.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Application.ActivityLifecycleCallbacks#onActivityPreCreated(android.app.Activity,%20android.os.Bundle)>
pub fn[T0 : IsActivity, T1 : @AndroidOs.IsBundle] Application_ActivityLifecycleCallbacks::on_activity_pre_created(
  self : Application_ActivityLifecycleCallbacks,
  activity : T0,
  saved_instance_state : T1?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let held1 = match saved_instance_state {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  m_application_activity_lifecycle_callbacks__on_activity_pre_created.invoke_void_obj_obj(
    self.0,
    activity.as_activity().as_jobject(),
    held1,
  )
}

///|
pub fn Application_ActivityLifecycleCallbacks::on_activity_pre_created_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_application_activity_lifecycle_callbacks__on_activity_pre_destroyed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Application$ActivityLifecycleCallbacks", b"onActivityPreDestroyed",
  b"(Landroid/app/Activity;)V", false,
)

///|
/// Called as the first step of the Activity being destroyed.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Application.ActivityLifecycleCallbacks#onActivityPreDestroyed(android.app.Activity)>
pub fn[T : IsActivity] Application_ActivityLifecycleCallbacks::on_activity_pre_destroyed(
  self : Application_ActivityLifecycleCallbacks,
  activity : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_application_activity_lifecycle_callbacks__on_activity_pre_destroyed.invoke_void_obj(
    self.0,
    activity.as_activity().as_jobject(),
  )
}

///|
pub fn Application_ActivityLifecycleCallbacks::on_activity_pre_destroyed_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_application_activity_lifecycle_callbacks__on_activity_pre_paused : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Application$ActivityLifecycleCallbacks", b"onActivityPrePaused",
  b"(Landroid/app/Activity;)V", false,
)

///|
/// Called as the first step of the Activity being paused.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Application.ActivityLifecycleCallbacks#onActivityPrePaused(android.app.Activity)>
pub fn[T : IsActivity] Application_ActivityLifecycleCallbacks::on_activity_pre_paused(
  self : Application_ActivityLifecycleCallbacks,
  activity : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_application_activity_lifecycle_callbacks__on_activity_pre_paused.invoke_void_obj(
    self.0,
    activity.as_activity().as_jobject(),
  )
}

///|
pub fn Application_ActivityLifecycleCallbacks::on_activity_pre_paused_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_application_activity_lifecycle_callbacks__on_activity_pre_resumed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Application$ActivityLifecycleCallbacks", b"onActivityPreResumed",
  b"(Landroid/app/Activity;)V", false,
)

///|
/// Called as the first step of the Activity being resumed.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Application.ActivityLifecycleCallbacks#onActivityPreResumed(android.app.Activity)>
pub fn[T : IsActivity] Application_ActivityLifecycleCallbacks::on_activity_pre_resumed(
  self : Application_ActivityLifecycleCallbacks,
  activity : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_application_activity_lifecycle_callbacks__on_activity_pre_resumed.invoke_void_obj(
    self.0,
    activity.as_activity().as_jobject(),
  )
}

///|
pub fn Application_ActivityLifecycleCallbacks::on_activity_pre_resumed_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_application_activity_lifecycle_callbacks__on_activity_pre_save_instance_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Application$ActivityLifecycleCallbacks", b"onActivityPreSaveInstanceState",
  b"(Landroid/app/Activity;Landroid/os/Bundle;)V", false,
)

///|
/// Called as the first step of the Activity saving its instance state.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Application.ActivityLifecycleCallbacks#onActivityPreSaveInstanceState(android.app.Activity,%20android.os.Bundle)>
pub fn[T0 : IsActivity, T1 : @AndroidOs.IsBundle] Application_ActivityLifecycleCallbacks::on_activity_pre_save_instance_state(
  self : Application_ActivityLifecycleCallbacks,
  activity : T0,
  out_state : T1,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_application_activity_lifecycle_callbacks__on_activity_pre_save_instance_state.invoke_void_obj_obj(
    self.0,
    activity.as_activity().as_jobject(),
    out_state.as_bundle().as_jobject(),
  )
}

///|
pub fn Application_ActivityLifecycleCallbacks::on_activity_pre_save_instance_state_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_application_activity_lifecycle_callbacks__on_activity_pre_started : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Application$ActivityLifecycleCallbacks", b"onActivityPreStarted",
  b"(Landroid/app/Activity;)V", false,
)

///|
/// Called as the first step of the Activity being started.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Application.ActivityLifecycleCallbacks#onActivityPreStarted(android.app.Activity)>
pub fn[T : IsActivity] Application_ActivityLifecycleCallbacks::on_activity_pre_started(
  self : Application_ActivityLifecycleCallbacks,
  activity : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_application_activity_lifecycle_callbacks__on_activity_pre_started.invoke_void_obj(
    self.0,
    activity.as_activity().as_jobject(),
  )
}

///|
pub fn Application_ActivityLifecycleCallbacks::on_activity_pre_started_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_application_activity_lifecycle_callbacks__on_activity_pre_stopped : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Application$ActivityLifecycleCallbacks", b"onActivityPreStopped",
  b"(Landroid/app/Activity;)V", false,
)

///|
/// Called as the first step of the Activity being stopped.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Application.ActivityLifecycleCallbacks#onActivityPreStopped(android.app.Activity)>
pub fn[T : IsActivity] Application_ActivityLifecycleCallbacks::on_activity_pre_stopped(
  self : Application_ActivityLifecycleCallbacks,
  activity : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_application_activity_lifecycle_callbacks__on_activity_pre_stopped.invoke_void_obj(
    self.0,
    activity.as_activity().as_jobject(),
  )
}

///|
pub fn Application_ActivityLifecycleCallbacks::on_activity_pre_stopped_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_application_activity_lifecycle_callbacks__on_activity_resumed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Application$ActivityLifecycleCallbacks", b"onActivityResumed", b"(Landroid/app/Activity;)V",
  false,
)

///|
/// Called when the Activity calls `Activity#onResume super.onResume()`.
/// Docs: <https://developer.android.com/reference/android/app/Application.ActivityLifecycleCallbacks#onActivityResumed(android.app.Activity)>
pub fn[T : IsActivity] Application_ActivityLifecycleCallbacks::on_activity_resumed(
  self : Application_ActivityLifecycleCallbacks,
  activity : T,
) -> Unit {
  m_application_activity_lifecycle_callbacks__on_activity_resumed.invoke_void_obj(
    self.0,
    activity.as_activity().as_jobject(),
  )
}

///|
let m_application_activity_lifecycle_callbacks__on_activity_save_instance_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Application$ActivityLifecycleCallbacks", b"onActivitySaveInstanceState",
  b"(Landroid/app/Activity;Landroid/os/Bundle;)V", false,
)

///|
/// Called when the Activity calls `Activity#onSaveInstanceState super.onSaveInstanceState()`.
/// Docs: <https://developer.android.com/reference/android/app/Application.ActivityLifecycleCallbacks#onActivitySaveInstanceState(android.app.Activity,%20android.os.Bundle)>
pub fn[T0 : IsActivity, T1 : @AndroidOs.IsBundle] Application_ActivityLifecycleCallbacks::on_activity_save_instance_state(
  self : Application_ActivityLifecycleCallbacks,
  activity : T0,
  out_state : T1,
) -> Unit {
  m_application_activity_lifecycle_callbacks__on_activity_save_instance_state.invoke_void_obj_obj(
    self.0,
    activity.as_activity().as_jobject(),
    out_state.as_bundle().as_jobject(),
  )
}

///|
let m_application_activity_lifecycle_callbacks__on_activity_started : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Application$ActivityLifecycleCallbacks", b"onActivityStarted", b"(Landroid/app/Activity;)V",
  false,
)

///|
/// Called when the Activity calls `Activity#onStart super.onStart()`.
/// Docs: <https://developer.android.com/reference/android/app/Application.ActivityLifecycleCallbacks#onActivityStarted(android.app.Activity)>
pub fn[T : IsActivity] Application_ActivityLifecycleCallbacks::on_activity_started(
  self : Application_ActivityLifecycleCallbacks,
  activity : T,
) -> Unit {
  m_application_activity_lifecycle_callbacks__on_activity_started.invoke_void_obj(
    self.0,
    activity.as_activity().as_jobject(),
  )
}

///|
let m_application_activity_lifecycle_callbacks__on_activity_stopped : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Application$ActivityLifecycleCallbacks", b"onActivityStopped", b"(Landroid/app/Activity;)V",
  false,
)

///|
/// Called when the Activity calls `Activity#onStop super.onStop()`.
/// Docs: <https://developer.android.com/reference/android/app/Application.ActivityLifecycleCallbacks#onActivityStopped(android.app.Activity)>
pub fn[T : IsActivity] Application_ActivityLifecycleCallbacks::on_activity_stopped(
  self : Application_ActivityLifecycleCallbacks,
  activity : T,
) -> Unit {
  m_application_activity_lifecycle_callbacks__on_activity_stopped.invoke_void_obj(
    self.0,
    activity.as_activity().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] Application_ActivityLifecycleCallbacks::cast(
  obj : T,
) -> Application_ActivityLifecycleCallbacks? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.app.Application$ActivityLifecycleCallbacks`.
pub fn Application_ActivityLifecycleCallbacks::implement(
  on_activity_created? : (Activity, @AndroidOs.Bundle?) -> Unit raise?,
  on_activity_started? : (Activity) -> Unit raise?,
  on_activity_resumed? : (Activity) -> Unit raise?,
  on_activity_paused? : (Activity) -> Unit raise?,
  on_activity_stopped? : (Activity) -> Unit raise?,
  on_activity_save_instance_state? : (Activity, @AndroidOs.Bundle) -> Unit raise?,
  on_activity_destroyed? : (Activity) -> Unit raise?,
) -> Application_ActivityLifecycleCallbacks raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/app/Application$ActivityLifecycleCallbacks"],
    (__sig, __args) => {
      if __sig ==
        "onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V" &&
        __args.length() >= 2 {
        match on_activity_created {
          None => None
          Some(__cb) => {
            let __a0 : Activity = match __args[0] {
              None => {
                @JniRuntime.abort_null()
                Activity::from_jobject(@JniRuntime.null_object())
              }
              Some(obj) => Activity::from_jobject(obj)
            }
            let __a1 : @AndroidOs.Bundle? = match __args[1] {
              None => None
              Some(obj) => Some(@AndroidOs.Bundle::from_jobject(obj))
            }
            __cb(__a0, __a1)
            None
          }
        }
      } else if __sig == "onActivityStarted(Landroid/app/Activity;)V" &&
        __args.length() >= 1 {
        match on_activity_started {
          None => None
          Some(__cb) => {
            let __a0 : Activity = match __args[0] {
              None => {
                @JniRuntime.abort_null()
                Activity::from_jobject(@JniRuntime.null_object())
              }
              Some(obj) => Activity::from_jobject(obj)
            }
            __cb(__a0)
            None
          }
        }
      } else if __sig == "onActivityResumed(Landroid/app/Activity;)V" &&
        __args.length() >= 1 {
        match on_activity_resumed {
          None => None
          Some(__cb) => {
            let __a0 : Activity = match __args[0] {
              None => {
                @JniRuntime.abort_null()
                Activity::from_jobject(@JniRuntime.null_object())
              }
              Some(obj) => Activity::from_jobject(obj)
            }
            __cb(__a0)
            None
          }
        }
      } else if __sig == "onActivityPaused(Landroid/app/Activity;)V" &&
        __args.length() >= 1 {
        match on_activity_paused {
          None => None
          Some(__cb) => {
            let __a0 : Activity = match __args[0] {
              None => {
                @JniRuntime.abort_null()
                Activity::from_jobject(@JniRuntime.null_object())
              }
              Some(obj) => Activity::from_jobject(obj)
            }
            __cb(__a0)
            None
          }
        }
      } else if __sig == "onActivityStopped(Landroid/app/Activity;)V" &&
        __args.length() >= 1 {
        match on_activity_stopped {
          None => None
          Some(__cb) => {
            let __a0 : Activity = match __args[0] {
              None => {
                @JniRuntime.abort_null()
                Activity::from_jobject(@JniRuntime.null_object())
              }
              Some(obj) => Activity::from_jobject(obj)
            }
            __cb(__a0)
            None
          }
        }
      } else if __sig ==
        "onActivitySaveInstanceState(Landroid/app/Activity;Landroid/os/Bundle;)V" &&
        __args.length() >= 2 {
        match on_activity_save_instance_state {
          None => None
          Some(__cb) => {
            let __a0 : Activity = match __args[0] {
              None => {
                @JniRuntime.abort_null()
                Activity::from_jobject(@JniRuntime.null_object())
              }
              Some(obj) => Activity::from_jobject(obj)
            }
            let __a1 : @AndroidOs.Bundle = match __args[1] {
              None => {
                @JniRuntime.abort_null()
                @AndroidOs.Bundle::from_jobject(@JniRuntime.null_object())
              }
              Some(obj) => @AndroidOs.Bundle::from_jobject(obj)
            }
            __cb(__a0, __a1)
            None
          }
        }
      } else if __sig == "onActivityDestroyed(Landroid/app/Activity;)V" &&
        __args.length() >= 1 {
        match on_activity_destroyed {
          None => None
          Some(__cb) => {
            let __a0 : Activity = match __args[0] {
              None => {
                @JniRuntime.abort_null()
                Activity::from_jobject(@JniRuntime.null_object())
              }
              Some(obj) => Activity::from_jobject(obj)
            }
            __cb(__a0)
            None
          }
        }
      } else {
        None
      }
    },
  )
  Application_ActivityLifecycleCallbacks::from_jobject(__proxy)
}
