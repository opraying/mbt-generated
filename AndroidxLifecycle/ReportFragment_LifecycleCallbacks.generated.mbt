///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ReportFragment.LifecycleCallbacks>
/// java: androidx.lifecycle.ReportFragment$LifecycleCallbacks
pub struct ReportFragment_LifecycleCallbacks(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ReportFragment_LifecycleCallbacks with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ReportFragment_LifecycleCallbacks with fn from_jobject(
  obj,
) {
  ReportFragment_LifecycleCallbacks(obj)
}

///|
pub impl @JniRuntime.JavaObject for ReportFragment_LifecycleCallbacks with fn static_class_name() {
  Some(b"androidx/lifecycle/ReportFragment$LifecycleCallbacks")
}

///|
pub impl Eq for ReportFragment_LifecycleCallbacks with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ReportFragment_LifecycleCallbacks with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ReportFragment_LifecycleCallbacks with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ReportFragment_LifecycleCallbacks with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ReportFragment_LifecycleCallbacks with Eq::{equal, not_equal}

///|
pub extend ReportFragment_LifecycleCallbacks with Hash::{hash_combine, hash}

///|
pub extend ReportFragment_LifecycleCallbacks with Show::{output, to_string}

///|
pub impl @debug.Debug for ReportFragment_LifecycleCallbacks with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ReportFragment_LifecycleCallbacks",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ReportFragment_LifecycleCallbacks with @debug.Debug::{to_repr}

///|
pub(open) trait IsReportFragment_LifecycleCallbacks {
  fn as_report_fragment_lifecycle_callbacks(Self) -> ReportFragment_LifecycleCallbacks
}

///|
pub impl IsReportFragment_LifecycleCallbacks for ReportFragment_LifecycleCallbacks with fn as_report_fragment_lifecycle_callbacks(
  self,
) {
  self
}

///|
pub extend ReportFragment_LifecycleCallbacks with IsReportFragment_LifecycleCallbacks::{
  as_report_fragment_lifecycle_callbacks,
}

///|
pub impl @AndroidApp.IsApplication_ActivityLifecycleCallbacks for ReportFragment_LifecycleCallbacks with fn as_application_activity_lifecycle_callbacks(
  self,
) {
  @AndroidApp.Application_ActivityLifecycleCallbacks::from_jobject(self.0)
}

///|
pub extend ReportFragment_LifecycleCallbacks with @AndroidApp.IsApplication_ActivityLifecycleCallbacks::{
  as_application_activity_lifecycle_callbacks,
}

///|
pub impl @JavaLang.IsObject for ReportFragment_LifecycleCallbacks with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ReportFragment_LifecycleCallbacks with @JavaLang.IsObject::{
  as_object,
}

///|
let f_report_fragment_lifecycle_callbacks__companion : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/lifecycle/ReportFragment$LifecycleCallbacks", b"Companion", b"Landroidx/lifecycle/ReportFragment$LifecycleCallbacks$Companion;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ReportFragment.LifecycleCallbacks#Companion>
pub fn ReportFragment_LifecycleCallbacks::get_companion() -> ReportFragment_LifecycleCallbacks_Companion {
  match f_report_fragment_lifecycle_callbacks__companion.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ReportFragment_LifecycleCallbacks_Companion::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ReportFragment_LifecycleCallbacks_Companion::from_jobject(obj)
  }
}

///|
let m_report_fragment_lifecycle_callbacks__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/ReportFragment$LifecycleCallbacks", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ReportFragment.LifecycleCallbacks#LifecycleCallbacks()>
pub fn ReportFragment_LifecycleCallbacks::new() -> ReportFragment_LifecycleCallbacks {
  let made = m_report_fragment_lifecycle_callbacks__new.invoke_new_0()
  match made {
    Some(obj) => ReportFragment_LifecycleCallbacks::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ReportFragment_LifecycleCallbacks::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_report_fragment_lifecycle_callbacks__on_activity_created : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/ReportFragment$LifecycleCallbacks", b"onActivityCreated",
  b"(Landroid/app/Activity;Landroid/os/Bundle;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ReportFragment.LifecycleCallbacks#onActivityCreated(android.app.Activity,%20android.os.Bundle)>
pub fn[T0 : @AndroidApp.IsActivity, T1 : @AndroidOs.IsBundle] ReportFragment_LifecycleCallbacks::on_activity_created(
  self : ReportFragment_LifecycleCallbacks,
  activity : T0,
  bundle : T1?,
) -> Unit {
  let held1 = match bundle {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  m_report_fragment_lifecycle_callbacks__on_activity_created.invoke_void_obj_obj(
    self.0,
    activity.as_activity().as_jobject(),
    held1,
  )
}

///|
let m_report_fragment_lifecycle_callbacks__on_activity_destroyed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/ReportFragment$LifecycleCallbacks", b"onActivityDestroyed",
  b"(Landroid/app/Activity;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ReportFragment.LifecycleCallbacks#onActivityDestroyed(android.app.Activity)>
pub fn[T : @AndroidApp.IsActivity] ReportFragment_LifecycleCallbacks::on_activity_destroyed(
  self : ReportFragment_LifecycleCallbacks,
  activity : T,
) -> Unit {
  m_report_fragment_lifecycle_callbacks__on_activity_destroyed.invoke_void_obj(
    self.0,
    activity.as_activity().as_jobject(),
  )
}

///|
let m_report_fragment_lifecycle_callbacks__on_activity_paused : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/ReportFragment$LifecycleCallbacks", b"onActivityPaused", b"(Landroid/app/Activity;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ReportFragment.LifecycleCallbacks#onActivityPaused(android.app.Activity)>
pub fn[T : @AndroidApp.IsActivity] ReportFragment_LifecycleCallbacks::on_activity_paused(
  self : ReportFragment_LifecycleCallbacks,
  activity : T,
) -> Unit {
  m_report_fragment_lifecycle_callbacks__on_activity_paused.invoke_void_obj(
    self.0,
    activity.as_activity().as_jobject(),
  )
}

///|
let m_report_fragment_lifecycle_callbacks__on_activity_post_created : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/ReportFragment$LifecycleCallbacks", b"onActivityPostCreated",
  b"(Landroid/app/Activity;Landroid/os/Bundle;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ReportFragment.LifecycleCallbacks#onActivityPostCreated(android.app.Activity,%20android.os.Bundle)>
pub fn[T0 : @AndroidApp.IsActivity, T1 : @AndroidOs.IsBundle] ReportFragment_LifecycleCallbacks::on_activity_post_created(
  self : ReportFragment_LifecycleCallbacks,
  activity : T0,
  saved_instance_state : T1?,
) -> Unit {
  let held1 = match saved_instance_state {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  m_report_fragment_lifecycle_callbacks__on_activity_post_created.invoke_void_obj_obj(
    self.0,
    activity.as_activity().as_jobject(),
    held1,
  )
}

///|
let m_report_fragment_lifecycle_callbacks__on_activity_post_resumed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/ReportFragment$LifecycleCallbacks", b"onActivityPostResumed",
  b"(Landroid/app/Activity;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ReportFragment.LifecycleCallbacks#onActivityPostResumed(android.app.Activity)>
pub fn[T : @AndroidApp.IsActivity] ReportFragment_LifecycleCallbacks::on_activity_post_resumed(
  self : ReportFragment_LifecycleCallbacks,
  activity : T,
) -> Unit {
  m_report_fragment_lifecycle_callbacks__on_activity_post_resumed.invoke_void_obj(
    self.0,
    activity.as_activity().as_jobject(),
  )
}

///|
let m_report_fragment_lifecycle_callbacks__on_activity_post_started : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/ReportFragment$LifecycleCallbacks", b"onActivityPostStarted",
  b"(Landroid/app/Activity;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ReportFragment.LifecycleCallbacks#onActivityPostStarted(android.app.Activity)>
pub fn[T : @AndroidApp.IsActivity] ReportFragment_LifecycleCallbacks::on_activity_post_started(
  self : ReportFragment_LifecycleCallbacks,
  activity : T,
) -> Unit {
  m_report_fragment_lifecycle_callbacks__on_activity_post_started.invoke_void_obj(
    self.0,
    activity.as_activity().as_jobject(),
  )
}

///|
let m_report_fragment_lifecycle_callbacks__on_activity_pre_destroyed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/ReportFragment$LifecycleCallbacks", b"onActivityPreDestroyed",
  b"(Landroid/app/Activity;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ReportFragment.LifecycleCallbacks#onActivityPreDestroyed(android.app.Activity)>
pub fn[T : @AndroidApp.IsActivity] ReportFragment_LifecycleCallbacks::on_activity_pre_destroyed(
  self : ReportFragment_LifecycleCallbacks,
  activity : T,
) -> Unit {
  m_report_fragment_lifecycle_callbacks__on_activity_pre_destroyed.invoke_void_obj(
    self.0,
    activity.as_activity().as_jobject(),
  )
}

///|
let m_report_fragment_lifecycle_callbacks__on_activity_pre_paused : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/ReportFragment$LifecycleCallbacks", b"onActivityPrePaused",
  b"(Landroid/app/Activity;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ReportFragment.LifecycleCallbacks#onActivityPrePaused(android.app.Activity)>
pub fn[T : @AndroidApp.IsActivity] ReportFragment_LifecycleCallbacks::on_activity_pre_paused(
  self : ReportFragment_LifecycleCallbacks,
  activity : T,
) -> Unit {
  m_report_fragment_lifecycle_callbacks__on_activity_pre_paused.invoke_void_obj(
    self.0,
    activity.as_activity().as_jobject(),
  )
}

///|
let m_report_fragment_lifecycle_callbacks__on_activity_pre_stopped : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/ReportFragment$LifecycleCallbacks", b"onActivityPreStopped",
  b"(Landroid/app/Activity;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ReportFragment.LifecycleCallbacks#onActivityPreStopped(android.app.Activity)>
pub fn[T : @AndroidApp.IsActivity] ReportFragment_LifecycleCallbacks::on_activity_pre_stopped(
  self : ReportFragment_LifecycleCallbacks,
  activity : T,
) -> Unit {
  m_report_fragment_lifecycle_callbacks__on_activity_pre_stopped.invoke_void_obj(
    self.0,
    activity.as_activity().as_jobject(),
  )
}

///|
let m_report_fragment_lifecycle_callbacks__on_activity_resumed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/ReportFragment$LifecycleCallbacks", b"onActivityResumed",
  b"(Landroid/app/Activity;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ReportFragment.LifecycleCallbacks#onActivityResumed(android.app.Activity)>
pub fn[T : @AndroidApp.IsActivity] ReportFragment_LifecycleCallbacks::on_activity_resumed(
  self : ReportFragment_LifecycleCallbacks,
  activity : T,
) -> Unit {
  m_report_fragment_lifecycle_callbacks__on_activity_resumed.invoke_void_obj(
    self.0,
    activity.as_activity().as_jobject(),
  )
}

///|
let m_report_fragment_lifecycle_callbacks__on_activity_save_instance_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/ReportFragment$LifecycleCallbacks", b"onActivitySaveInstanceState",
  b"(Landroid/app/Activity;Landroid/os/Bundle;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ReportFragment.LifecycleCallbacks#onActivitySaveInstanceState(android.app.Activity,%20android.os.Bundle)>
pub fn[T0 : @AndroidApp.IsActivity, T1 : @AndroidOs.IsBundle] ReportFragment_LifecycleCallbacks::on_activity_save_instance_state(
  self : ReportFragment_LifecycleCallbacks,
  activity : T0,
  bundle : T1,
) -> Unit {
  m_report_fragment_lifecycle_callbacks__on_activity_save_instance_state.invoke_void_obj_obj(
    self.0,
    activity.as_activity().as_jobject(),
    bundle.as_bundle().as_jobject(),
  )
}

///|
let m_report_fragment_lifecycle_callbacks__on_activity_started : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/ReportFragment$LifecycleCallbacks", b"onActivityStarted",
  b"(Landroid/app/Activity;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ReportFragment.LifecycleCallbacks#onActivityStarted(android.app.Activity)>
pub fn[T : @AndroidApp.IsActivity] ReportFragment_LifecycleCallbacks::on_activity_started(
  self : ReportFragment_LifecycleCallbacks,
  activity : T,
) -> Unit {
  m_report_fragment_lifecycle_callbacks__on_activity_started.invoke_void_obj(
    self.0,
    activity.as_activity().as_jobject(),
  )
}

///|
let m_report_fragment_lifecycle_callbacks__on_activity_stopped : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/ReportFragment$LifecycleCallbacks", b"onActivityStopped",
  b"(Landroid/app/Activity;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ReportFragment.LifecycleCallbacks#onActivityStopped(android.app.Activity)>
pub fn[T : @AndroidApp.IsActivity] ReportFragment_LifecycleCallbacks::on_activity_stopped(
  self : ReportFragment_LifecycleCallbacks,
  activity : T,
) -> Unit {
  m_report_fragment_lifecycle_callbacks__on_activity_stopped.invoke_void_obj(
    self.0,
    activity.as_activity().as_jobject(),
  )
}

///|
let m_report_fragment_lifecycle_callbacks__register_in : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/ReportFragment$LifecycleCallbacks", b"registerIn", b"(Landroid/app/Activity;)V",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ReportFragment.LifecycleCallbacks#registerIn(android.app.Activity)>
pub fn[T : @AndroidApp.IsActivity] ReportFragment_LifecycleCallbacks::register_in(
  activity : T,
) -> Unit {
  m_report_fragment_lifecycle_callbacks__register_in.invoke_static_void_obj(
    activity.as_activity().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ReportFragment_LifecycleCallbacks::cast(
  obj : T,
) -> ReportFragment_LifecycleCallbacks? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Called as the first step of the Activity being created.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Application.ActivityLifecycleCallbacks#onActivityPreCreated(android.app.Activity,%20android.os.Bundle)>
pub fn[T0 : @AndroidApp.IsActivity, T1 : @AndroidOs.IsBundle] ReportFragment_LifecycleCallbacks::on_activity_pre_created(
  self : ReportFragment_LifecycleCallbacks,
  activity : T0,
  saved_instance_state : T1?,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_application_activity_lifecycle_callbacks()
  .on_activity_pre_created(activity, saved_instance_state)
}

///|
/// Called as the first step of the Activity being started.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Application.ActivityLifecycleCallbacks#onActivityPreStarted(android.app.Activity)>
pub fn[T : @AndroidApp.IsActivity] ReportFragment_LifecycleCallbacks::on_activity_pre_started(
  self : ReportFragment_LifecycleCallbacks,
  activity : T,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_application_activity_lifecycle_callbacks()
  .on_activity_pre_started(activity)
}

///|
/// Called as the first step of the Activity being resumed.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Application.ActivityLifecycleCallbacks#onActivityPreResumed(android.app.Activity)>
pub fn[T : @AndroidApp.IsActivity] ReportFragment_LifecycleCallbacks::on_activity_pre_resumed(
  self : ReportFragment_LifecycleCallbacks,
  activity : T,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_application_activity_lifecycle_callbacks()
  .on_activity_pre_resumed(activity)
}

///|
/// Called as the last step of the Activity being paused.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Application.ActivityLifecycleCallbacks#onActivityPostPaused(android.app.Activity)>
pub fn[T : @AndroidApp.IsActivity] ReportFragment_LifecycleCallbacks::on_activity_post_paused(
  self : ReportFragment_LifecycleCallbacks,
  activity : T,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_application_activity_lifecycle_callbacks()
  .on_activity_post_paused(activity)
}

///|
/// Called as the last step of the Activity being stopped.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Application.ActivityLifecycleCallbacks#onActivityPostStopped(android.app.Activity)>
pub fn[T : @AndroidApp.IsActivity] ReportFragment_LifecycleCallbacks::on_activity_post_stopped(
  self : ReportFragment_LifecycleCallbacks,
  activity : T,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_application_activity_lifecycle_callbacks()
  .on_activity_post_stopped(activity)
}

///|
/// Called as the first step of the Activity saving its instance state.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Application.ActivityLifecycleCallbacks#onActivityPreSaveInstanceState(android.app.Activity,%20android.os.Bundle)>
pub fn[T0 : @AndroidApp.IsActivity, T1 : @AndroidOs.IsBundle] ReportFragment_LifecycleCallbacks::on_activity_pre_save_instance_state(
  self : ReportFragment_LifecycleCallbacks,
  activity : T0,
  out_state : T1,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_application_activity_lifecycle_callbacks()
  .on_activity_pre_save_instance_state(activity, out_state)
}

///|
/// Called as the last step of the Activity saving its instance state.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Application.ActivityLifecycleCallbacks#onActivityPostSaveInstanceState(android.app.Activity,%20android.os.Bundle)>
pub fn[T0 : @AndroidApp.IsActivity, T1 : @AndroidOs.IsBundle] ReportFragment_LifecycleCallbacks::on_activity_post_save_instance_state(
  self : ReportFragment_LifecycleCallbacks,
  activity : T0,
  out_state : T1,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_application_activity_lifecycle_callbacks()
  .on_activity_post_save_instance_state(activity, out_state)
}

///|
/// Called as the last step of the Activity being destroyed.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Application.ActivityLifecycleCallbacks#onActivityPostDestroyed(android.app.Activity)>
pub fn[T : @AndroidApp.IsActivity] ReportFragment_LifecycleCallbacks::on_activity_post_destroyed(
  self : ReportFragment_LifecycleCallbacks,
  activity : T,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_application_activity_lifecycle_callbacks()
  .on_activity_post_destroyed(activity)
}
