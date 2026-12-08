///|
/// Base class for implementing application instrumentation code.
/// Docs: <https://developer.android.com/reference/android/app/Instrumentation>
/// java: android.app.Instrumentation
pub struct Instrumentation(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Instrumentation with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Instrumentation with fn from_jobject(obj) {
  Instrumentation(obj)
}

///|
pub impl @JniRuntime.JavaObject for Instrumentation with fn static_class_name() {
  Some(b"android/app/Instrumentation")
}

///|
pub impl Eq for Instrumentation with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Instrumentation with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Instrumentation with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Instrumentation with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Instrumentation with Eq::{equal, not_equal}

///|
pub extend Instrumentation with Hash::{hash_combine, hash}

///|
pub extend Instrumentation with Show::{output, to_string}

///|
pub impl @debug.Debug for Instrumentation with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Instrumentation",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Instrumentation with @debug.Debug::{to_repr}

///|
pub(open) trait IsInstrumentation {
  fn as_instrumentation(Self) -> Instrumentation
}

///|
pub impl IsInstrumentation for Instrumentation with fn as_instrumentation(self) {
  self
}

///|
pub extend Instrumentation with IsInstrumentation::{as_instrumentation}

///|
pub impl @JavaLang.IsObject for Instrumentation with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Instrumentation with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/app/Instrumentation#REPORT_KEY_IDENTIFIER>
pub const Instrumentation_REPORT_KEY_IDENTIFIER : String = "id"

///|
/// Docs: <https://developer.android.com/reference/android/app/Instrumentation#REPORT_KEY_STREAMRESULT>
pub const Instrumentation_REPORT_KEY_STREAMRESULT : String = "stream"

///|
let m_instrumentation__acquire_looper_manager : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Instrumentation", b"acquireLooperManager", b"(Landroid/os/Looper;)Landroid/os/TestLooperManager;",
  false,
)

///|
/// Takes control of the execution of messages on the specified looper until `TestLooperManager#release` is called.
/// Docs: <https://developer.android.com/reference/android/app/Instrumentation#acquireLooperManager(android.os.Looper)>
pub fn[T : @AndroidOs.IsLooper] Instrumentation::acquire_looper_manager(
  self : Instrumentation,
  looper : T,
) -> @AndroidOs.TestLooperManager? {
  let value = m_instrumentation__acquire_looper_manager.invoke_obj_obj(
    self.0,
    looper.as_looper().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.TestLooperManager::from_jobject(obj))
  }
}

///|
let m_instrumentation__add_monitor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Instrumentation", b"addMonitor", b"(Landroid/app/Instrumentation$ActivityMonitor;)V",
  false,
)

///|
/// Add a new `ActivityMonitor` that will be checked whenever an activity is started.
/// Docs: <https://developer.android.com/reference/android/app/Instrumentation#addMonitor(android.app.Instrumentation.ActivityMonitor)>
pub fn[T : IsInstrumentation_ActivityMonitor] Instrumentation::add_monitor(
  self : Instrumentation,
  monitor : T,
) -> Unit {
  m_instrumentation__add_monitor.invoke_void_obj(
    self.0,
    monitor.as_instrumentation_activity_monitor().as_jobject(),
  )
}

///|
let m_instrumentation__add_monitor_intent_filter_activity_result_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Instrumentation", b"addMonitor", b"(Landroid/content/IntentFilter;Landroid/app/Instrumentation$ActivityResult;Z)Landroid/app/Instrumentation$ActivityMonitor;",
  false,
)

///|
/// A convenience wrapper for `#addMonitor(ActivityMonitor)` that creates an intent filter matching `ActivityMonitor` for you and returns it.
/// Docs: <https://developer.android.com/reference/android/app/Instrumentation#addMonitor(android.content.IntentFilter,%20android.app.Instrumentation.ActivityResult,%20boolean)>
pub fn[
  T0 : @AndroidContent.IsIntentFilter,
  T1 : IsInstrumentation_ActivityResult,
] Instrumentation::add_monitor_intent_filter_activity_result_bool(
  self : Instrumentation,
  filter : T0,
  result : T1,
  block : Bool,
) -> Instrumentation_ActivityMonitor? {
  let args = m_instrumentation__add_monitor_intent_filter_activity_result_bool.borrow_args(
    3,
  )
  let held0 = filter.as_intent_filter().as_jobject()
  args.set_obj(0, held0)
  let held1 = result.as_instrumentation_activity_result().as_jobject()
  args.set_obj(1, held1)
  args.set_bool(2, block)
  let value = m_instrumentation__add_monitor_intent_filter_activity_result_bool.invoke_obj(
    self.0,
    args,
  )
  m_instrumentation__add_monitor_intent_filter_activity_result_bool.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(Instrumentation_ActivityMonitor::from_jobject(obj))
  }
}

///|
let m_instrumentation__add_monitor_string_activity_result_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Instrumentation", b"addMonitor", b"(Ljava/lang/String;Landroid/app/Instrumentation$ActivityResult;Z)Landroid/app/Instrumentation$ActivityMonitor;",
  false,
)

///|
/// A convenience wrapper for `#addMonitor(ActivityMonitor)` that creates a class matching `ActivityMonitor` for you and returns it.
/// Docs: <https://developer.android.com/reference/android/app/Instrumentation#addMonitor(java.lang.String,%20android.app.Instrumentation.ActivityResult,%20boolean)>
pub fn[T : IsInstrumentation_ActivityResult] Instrumentation::add_monitor_string_activity_result_bool(
  self : Instrumentation,
  cls : String,
  result : T,
  block : Bool,
) -> Instrumentation_ActivityMonitor? {
  let args = m_instrumentation__add_monitor_string_activity_result_bool.borrow_args(
    3,
  )
  args.set_string(0, cls)
  let held1 = result.as_instrumentation_activity_result().as_jobject()
  args.set_obj(1, held1)
  args.set_bool(2, block)
  let value = m_instrumentation__add_monitor_string_activity_result_bool.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_instrumentation__add_monitor_string_activity_result_bool.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(Instrumentation_ActivityMonitor::from_jobject(obj))
  }
}

///|
let m_instrumentation__add_results : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Instrumentation", b"addResults", b"(Landroid/os/Bundle;)V", false,
)

///|
/// Report some results in the middle of instrumentation execution.
/// Docs: <https://developer.android.com/reference/android/app/Instrumentation#addResults(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] Instrumentation::add_results(
  self : Instrumentation,
  results : T,
) -> Unit {
  m_instrumentation__add_results.invoke_void_obj(
    self.0,
    results.as_bundle().as_jobject(),
  )
}

///|
let m_instrumentation__alloc_counts : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Instrumentation", b"getAllocCounts", b"()Landroid/os/Bundle;", false,
)

///|
/// Returns a bundle with the current results from the allocation counting.
/// Docs: <https://developer.android.com/reference/android/app/Instrumentation#getAllocCounts()>
pub fn Instrumentation::alloc_counts(
  self : Instrumentation,
) -> @AndroidOs.Bundle? {
  let value = m_instrumentation__alloc_counts.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Bundle::from_jobject(obj))
  }
}

///|
let m_instrumentation__binder_counts : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Instrumentation", b"getBinderCounts", b"()Landroid/os/Bundle;", false,
)

///|
/// Returns a bundle with the counts for various binder counts for this process.
/// Docs: <https://developer.android.com/reference/android/app/Instrumentation#getBinderCounts()>
pub fn Instrumentation::binder_counts(
  self : Instrumentation,
) -> @AndroidOs.Bundle? {
  let value = m_instrumentation__binder_counts.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Bundle::from_jobject(obj))
  }
}

///|
let m_instrumentation__call_activity_on_create : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Instrumentation", b"callActivityOnCreate", b"(Landroid/app/Activity;Landroid/os/Bundle;)V",
  false,
)

///|
/// Perform calling of an activity's `Activity#onCreate` method.
/// Docs: <https://developer.android.com/reference/android/app/Instrumentation#callActivityOnCreate(android.app.Activity,%20android.os.Bundle)>
pub fn[T0 : IsActivity, T1 : @AndroidOs.IsBundle] Instrumentation::call_activity_on_create(
  self : Instrumentation,
  activity : T0,
  icicle : T1,
) -> Unit {
  m_instrumentation__call_activity_on_create.invoke_void_obj_obj(
    self.0,
    activity.as_activity().as_jobject(),
    icicle.as_bundle().as_jobject(),
  )
}

///|
let m_instrumentation__call_activity_on_create_persistable_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Instrumentation", b"callActivityOnCreate", b"(Landroid/app/Activity;Landroid/os/Bundle;Landroid/os/PersistableBundle;)V",
  false,
)

///|
/// Perform calling of an activity's `Activity#onCreate` method.
/// Docs: <https://developer.android.com/reference/android/app/Instrumentation#callActivityOnCreate(android.app.Activity,%20android.os.Bundle,%20android.os.PersistableBundle)>
pub fn[
  T0 : IsActivity,
  T1 : @AndroidOs.IsBundle,
  T2 : @AndroidOs.IsPersistableBundle,
] Instrumentation::call_activity_on_create_persistable_bundle(
  self : Instrumentation,
  activity : T0,
  icicle : T1,
  persistent_state : T2,
) -> Unit {
  let args = m_instrumentation__call_activity_on_create_persistable_bundle.borrow_args(
    3,
  )
  let held0 = activity.as_activity().as_jobject()
  args.set_obj(0, held0)
  let held1 = icicle.as_bundle().as_jobject()
  args.set_obj(1, held1)
  let held2 = persistent_state.as_persistable_bundle().as_jobject()
  args.set_obj(2, held2)
  m_instrumentation__call_activity_on_create_persistable_bundle.invoke_void(
    self.0,
    args,
  )
  m_instrumentation__call_activity_on_create_persistable_bundle.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_instrumentation__call_activity_on_destroy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Instrumentation", b"callActivityOnDestroy", b"(Landroid/app/Activity;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Instrumentation#callActivityOnDestroy(android.app.Activity)>
pub fn[T : IsActivity] Instrumentation::call_activity_on_destroy(
  self : Instrumentation,
  activity : T,
) -> Unit {
  m_instrumentation__call_activity_on_destroy.invoke_void_obj(
    self.0,
    activity.as_activity().as_jobject(),
  )
}

///|
let m_instrumentation__call_activity_on_new_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Instrumentation", b"callActivityOnNewIntent", b"(Landroid/app/Activity;Landroid/content/Intent;)V",
  false,
)

///|
/// Perform calling of an activity's `Activity#onNewIntent` method.
/// Docs: <https://developer.android.com/reference/android/app/Instrumentation#callActivityOnNewIntent(android.app.Activity,%20android.content.Intent)>
pub fn[T0 : IsActivity, T1 : @AndroidContent.IsIntent] Instrumentation::call_activity_on_new_intent(
  self : Instrumentation,
  activity : T0,
  intent : T1,
) -> Unit {
  m_instrumentation__call_activity_on_new_intent.invoke_void_obj_obj(
    self.0,
    activity.as_activity().as_jobject(),
    intent.as_intent().as_jobject(),
  )
}

///|
let m_instrumentation__call_activity_on_new_intent_component_caller : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Instrumentation", b"callActivityOnNewIntent", b"(Landroid/app/Activity;Landroid/content/Intent;Landroid/app/ComponentCaller;)V",
  false,
)

///|
/// Same as `#callActivityOnNewIntent(Activity, Intent)`, but with an extra parameter for the `ComponentCaller` instance associated with the app that sent the intent.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Instrumentation#callActivityOnNewIntent(android.app.Activity,%20android.content.Intent,%20android.app.ComponentCaller)>
pub fn[T0 : IsActivity, T1 : @AndroidContent.IsIntent, T2 : IsComponentCaller] Instrumentation::call_activity_on_new_intent_component_caller(
  self : Instrumentation,
  activity : T0,
  intent : T1,
  caller : T2,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_instrumentation__call_activity_on_new_intent_component_caller.borrow_args(
    3,
  )
  let held0 = activity.as_activity().as_jobject()
  args.set_obj(0, held0)
  let held1 = intent.as_intent().as_jobject()
  args.set_obj(1, held1)
  let held2 = caller.as_component_caller().as_jobject()
  args.set_obj(2, held2)
  m_instrumentation__call_activity_on_new_intent_component_caller.invoke_void(
    self.0,
    args,
  )
  m_instrumentation__call_activity_on_new_intent_component_caller.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
pub fn Instrumentation::call_activity_on_new_intent_component_caller_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_instrumentation__call_activity_on_pause : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Instrumentation", b"callActivityOnPause", b"(Landroid/app/Activity;)V",
  false,
)

///|
/// Perform calling of an activity's `Activity#onPause` method.
/// Docs: <https://developer.android.com/reference/android/app/Instrumentation#callActivityOnPause(android.app.Activity)>
pub fn[T : IsActivity] Instrumentation::call_activity_on_pause(
  self : Instrumentation,
  activity : T,
) -> Unit {
  m_instrumentation__call_activity_on_pause.invoke_void_obj(
    self.0,
    activity.as_activity().as_jobject(),
  )
}

///|
let m_instrumentation__call_activity_on_picture_in_picture_requested : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Instrumentation", b"callActivityOnPictureInPictureRequested", b"(Landroid/app/Activity;)V",
  false,
)

///|
/// Perform calling of an activity's `Activity#onPictureInPictureRequested` method.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Instrumentation#callActivityOnPictureInPictureRequested(android.app.Activity)>
pub fn[T : IsActivity] Instrumentation::call_activity_on_picture_in_picture_requested(
  self : Instrumentation,
  activity : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_instrumentation__call_activity_on_picture_in_picture_requested.invoke_void_obj(
    self.0,
    activity.as_activity().as_jobject(),
  )
}

///|
pub fn Instrumentation::call_activity_on_picture_in_picture_requested_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_instrumentation__call_activity_on_post_create : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Instrumentation", b"callActivityOnPostCreate", b"(Landroid/app/Activity;Landroid/os/Bundle;)V",
  false,
)

///|
/// Perform calling of an activity's `Activity#onPostCreate` method.
/// Docs: <https://developer.android.com/reference/android/app/Instrumentation#callActivityOnPostCreate(android.app.Activity,%20android.os.Bundle)>
pub fn[T0 : IsActivity, T1 : @AndroidOs.IsBundle] Instrumentation::call_activity_on_post_create(
  self : Instrumentation,
  activity : T0,
  saved_instance_state : T1?,
) -> Unit {
  let held1 = match saved_instance_state {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  m_instrumentation__call_activity_on_post_create.invoke_void_obj_obj(
    self.0,
    activity.as_activity().as_jobject(),
    held1,
  )
}

///|
let m_instrumentation__call_activity_on_post_create_persistable_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Instrumentation", b"callActivityOnPostCreate", b"(Landroid/app/Activity;Landroid/os/Bundle;Landroid/os/PersistableBundle;)V",
  false,
)

///|
/// Perform calling of an activity's `Activity#onPostCreate` method.
/// Docs: <https://developer.android.com/reference/android/app/Instrumentation#callActivityOnPostCreate(android.app.Activity,%20android.os.Bundle,%20android.os.PersistableBundle)>
pub fn[
  T0 : IsActivity,
  T1 : @AndroidOs.IsBundle,
  T2 : @AndroidOs.IsPersistableBundle,
] Instrumentation::call_activity_on_post_create_persistable_bundle(
  self : Instrumentation,
  activity : T0,
  saved_instance_state : T1?,
  persistent_state : T2?,
) -> Unit {
  let args = m_instrumentation__call_activity_on_post_create_persistable_bundle.borrow_args(
    3,
  )
  let held0 = activity.as_activity().as_jobject()
  args.set_obj(0, held0)
  let held1 = match saved_instance_state {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = match persistent_state {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_persistable_bundle().as_jobject()
  }
  args.set_obj(2, held2)
  m_instrumentation__call_activity_on_post_create_persistable_bundle.invoke_void(
    self.0,
    args,
  )
  m_instrumentation__call_activity_on_post_create_persistable_bundle.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_instrumentation__call_activity_on_restart : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Instrumentation", b"callActivityOnRestart", b"(Landroid/app/Activity;)V",
  false,
)

///|
/// Perform calling of an activity's `Activity#onRestart` method.
/// Docs: <https://developer.android.com/reference/android/app/Instrumentation#callActivityOnRestart(android.app.Activity)>
pub fn[T : IsActivity] Instrumentation::call_activity_on_restart(
  self : Instrumentation,
  activity : T,
) -> Unit {
  m_instrumentation__call_activity_on_restart.invoke_void_obj(
    self.0,
    activity.as_activity().as_jobject(),
  )
}

///|
let m_instrumentation__call_activity_on_restore_instance_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Instrumentation", b"callActivityOnRestoreInstanceState", b"(Landroid/app/Activity;Landroid/os/Bundle;)V",
  false,
)

///|
/// Perform calling of an activity's `Activity#onRestoreInstanceState` method.
/// Docs: <https://developer.android.com/reference/android/app/Instrumentation#callActivityOnRestoreInstanceState(android.app.Activity,%20android.os.Bundle)>
pub fn[T0 : IsActivity, T1 : @AndroidOs.IsBundle] Instrumentation::call_activity_on_restore_instance_state(
  self : Instrumentation,
  activity : T0,
  saved_instance_state : T1,
) -> Unit {
  m_instrumentation__call_activity_on_restore_instance_state.invoke_void_obj_obj(
    self.0,
    activity.as_activity().as_jobject(),
    saved_instance_state.as_bundle().as_jobject(),
  )
}

///|
let m_instrumentation__call_activity_on_restore_instance_state_persistable_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Instrumentation", b"callActivityOnRestoreInstanceState", b"(Landroid/app/Activity;Landroid/os/Bundle;Landroid/os/PersistableBundle;)V",
  false,
)

///|
/// Perform calling of an activity's `Activity#onRestoreInstanceState` method.
/// Docs: <https://developer.android.com/reference/android/app/Instrumentation#callActivityOnRestoreInstanceState(android.app.Activity,%20android.os.Bundle,%20android.os.PersistableBundle)>
pub fn[
  T0 : IsActivity,
  T1 : @AndroidOs.IsBundle,
  T2 : @AndroidOs.IsPersistableBundle,
] Instrumentation::call_activity_on_restore_instance_state_persistable_bundle(
  self : Instrumentation,
  activity : T0,
  saved_instance_state : T1?,
  persistent_state : T2?,
) -> Unit {
  let args = m_instrumentation__call_activity_on_restore_instance_state_persistable_bundle.borrow_args(
    3,
  )
  let held0 = activity.as_activity().as_jobject()
  args.set_obj(0, held0)
  let held1 = match saved_instance_state {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = match persistent_state {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_persistable_bundle().as_jobject()
  }
  args.set_obj(2, held2)
  m_instrumentation__call_activity_on_restore_instance_state_persistable_bundle.invoke_void(
    self.0,
    args,
  )
  m_instrumentation__call_activity_on_restore_instance_state_persistable_bundle.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_instrumentation__call_activity_on_resume : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Instrumentation", b"callActivityOnResume", b"(Landroid/app/Activity;)V",
  false,
)

///|
/// Perform calling of an activity's `Activity#onResume` method.
/// Docs: <https://developer.android.com/reference/android/app/Instrumentation#callActivityOnResume(android.app.Activity)>
pub fn[T : IsActivity] Instrumentation::call_activity_on_resume(
  self : Instrumentation,
  activity : T,
) -> Unit {
  m_instrumentation__call_activity_on_resume.invoke_void_obj(
    self.0,
    activity.as_activity().as_jobject(),
  )
}

///|
let m_instrumentation__call_activity_on_save_instance_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Instrumentation", b"callActivityOnSaveInstanceState", b"(Landroid/app/Activity;Landroid/os/Bundle;)V",
  false,
)

///|
/// Perform calling of an activity's `Activity#onSaveInstanceState` method.
/// Docs: <https://developer.android.com/reference/android/app/Instrumentation#callActivityOnSaveInstanceState(android.app.Activity,%20android.os.Bundle)>
pub fn[T0 : IsActivity, T1 : @AndroidOs.IsBundle] Instrumentation::call_activity_on_save_instance_state(
  self : Instrumentation,
  activity : T0,
  out_state : T1,
) -> Unit {
  m_instrumentation__call_activity_on_save_instance_state.invoke_void_obj_obj(
    self.0,
    activity.as_activity().as_jobject(),
    out_state.as_bundle().as_jobject(),
  )
}

///|
let m_instrumentation__call_activity_on_save_instance_state_persistable_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Instrumentation", b"callActivityOnSaveInstanceState", b"(Landroid/app/Activity;Landroid/os/Bundle;Landroid/os/PersistableBundle;)V",
  false,
)

///|
/// Perform calling of an activity's `Activity#onSaveInstanceState` method.
/// Docs: <https://developer.android.com/reference/android/app/Instrumentation#callActivityOnSaveInstanceState(android.app.Activity,%20android.os.Bundle,%20android.os.PersistableBundle)>
pub fn[
  T0 : IsActivity,
  T1 : @AndroidOs.IsBundle,
  T2 : @AndroidOs.IsPersistableBundle,
] Instrumentation::call_activity_on_save_instance_state_persistable_bundle(
  self : Instrumentation,
  activity : T0,
  out_state : T1,
  out_persistent_state : T2,
) -> Unit {
  let args = m_instrumentation__call_activity_on_save_instance_state_persistable_bundle.borrow_args(
    3,
  )
  let held0 = activity.as_activity().as_jobject()
  args.set_obj(0, held0)
  let held1 = out_state.as_bundle().as_jobject()
  args.set_obj(1, held1)
  let held2 = out_persistent_state.as_persistable_bundle().as_jobject()
  args.set_obj(2, held2)
  m_instrumentation__call_activity_on_save_instance_state_persistable_bundle.invoke_void(
    self.0,
    args,
  )
  m_instrumentation__call_activity_on_save_instance_state_persistable_bundle.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_instrumentation__call_activity_on_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Instrumentation", b"callActivityOnStart", b"(Landroid/app/Activity;)V",
  false,
)

///|
/// Perform calling of an activity's `Activity#onStart` method.
/// Docs: <https://developer.android.com/reference/android/app/Instrumentation#callActivityOnStart(android.app.Activity)>
pub fn[T : IsActivity] Instrumentation::call_activity_on_start(
  self : Instrumentation,
  activity : T,
) -> Unit {
  m_instrumentation__call_activity_on_start.invoke_void_obj(
    self.0,
    activity.as_activity().as_jobject(),
  )
}

///|
let m_instrumentation__call_activity_on_stop : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Instrumentation", b"callActivityOnStop", b"(Landroid/app/Activity;)V",
  false,
)

///|
/// Perform calling of an activity's `Activity#onStop` method.
/// Docs: <https://developer.android.com/reference/android/app/Instrumentation#callActivityOnStop(android.app.Activity)>
pub fn[T : IsActivity] Instrumentation::call_activity_on_stop(
  self : Instrumentation,
  activity : T,
) -> Unit {
  m_instrumentation__call_activity_on_stop.invoke_void_obj(
    self.0,
    activity.as_activity().as_jobject(),
  )
}

///|
let m_instrumentation__call_activity_on_user_leaving : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Instrumentation", b"callActivityOnUserLeaving", b"(Landroid/app/Activity;)V",
  false,
)

///|
/// Perform calling of an activity's `Activity#onUserLeaveHint` method.
/// Docs: <https://developer.android.com/reference/android/app/Instrumentation#callActivityOnUserLeaving(android.app.Activity)>
pub fn[T : IsActivity] Instrumentation::call_activity_on_user_leaving(
  self : Instrumentation,
  activity : T,
) -> Unit {
  m_instrumentation__call_activity_on_user_leaving.invoke_void_obj(
    self.0,
    activity.as_activity().as_jobject(),
  )
}

///|
let m_instrumentation__call_application_on_create : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Instrumentation", b"callApplicationOnCreate", b"(Landroid/app/Application;)V",
  false,
)

///|
/// Perform calling of the application's `Application#onCreate` method.
/// Docs: <https://developer.android.com/reference/android/app/Instrumentation#callApplicationOnCreate(android.app.Application)>
pub fn[T : IsApplication] Instrumentation::call_application_on_create(
  self : Instrumentation,
  app : T,
) -> Unit {
  m_instrumentation__call_application_on_create.invoke_void_obj(
    self.0,
    app.as_application().as_jobject(),
  )
}

///|
let m_instrumentation__check_monitor_hit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Instrumentation", b"checkMonitorHit", b"(Landroid/app/Instrumentation$ActivityMonitor;I)Z",
  false,
)

///|
/// Test whether an existing `ActivityMonitor` has been hit.
/// Docs: <https://developer.android.com/reference/android/app/Instrumentation#checkMonitorHit(android.app.Instrumentation.ActivityMonitor,%20int)>
pub fn[T : IsInstrumentation_ActivityMonitor] Instrumentation::check_monitor_hit(
  self : Instrumentation,
  monitor : T,
  min_hits : Int32,
) -> Bool {
  let args = m_instrumentation__check_monitor_hit.borrow_args(2)
  let held0 = monitor.as_instrumentation_activity_monitor().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, min_hits)
  let value = m_instrumentation__check_monitor_hit.invoke_bool(self.0, args)
  m_instrumentation__check_monitor_hit.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_instrumentation__component_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Instrumentation", b"getComponentName", b"()Landroid/content/ComponentName;",
  false,
)

///|
/// Returns complete component name of this instrumentation.
/// Docs: <https://developer.android.com/reference/android/app/Instrumentation#getComponentName()>
pub fn Instrumentation::component_name(
  self : Instrumentation,
) -> @AndroidContent.ComponentName? {
  let value = m_instrumentation__component_name.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.ComponentName::from_jobject(obj))
  }
}

///|
let m_instrumentation__context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Instrumentation", b"getContext", b"()Landroid/content/Context;",
  false,
)

///|
/// Return the Context of this instrumentation's package.
/// Docs: <https://developer.android.com/reference/android/app/Instrumentation#getContext()>
pub fn Instrumentation::context(
  self : Instrumentation,
) -> @AndroidContent.Context? {
  let value = m_instrumentation__context.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.Context::from_jobject(obj))
  }
}

///|
let m_instrumentation__end_performance_snapshot : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Instrumentation", b"endPerformanceSnapshot", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Instrumentation#endPerformanceSnapshot()>
pub fn Instrumentation::end_performance_snapshot(
  self : Instrumentation,
) -> Unit {
  m_instrumentation__end_performance_snapshot.invoke_void_0(self.0)
}

///|
let m_instrumentation__finish : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Instrumentation", b"finish", b"(ILandroid/os/Bundle;)V", false,
)

///|
/// Terminate instrumentation of the application.
/// Docs: <https://developer.android.com/reference/android/app/Instrumentation#finish(int,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] Instrumentation::finish(
  self : Instrumentation,
  result_code : Int32,
  results : T,
) -> Unit {
  m_instrumentation__finish.invoke_void_i32_obj(
    self.0,
    result_code,
    results.as_bundle().as_jobject(),
  )
}

///|
let m_instrumentation__get_ui_automation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Instrumentation", b"getUiAutomation", b"(I)Landroid/app/UiAutomation;",
  false,
)

///|
/// Gets the `UiAutomation` instance with flags set.
/// Docs: <https://developer.android.com/reference/android/app/Instrumentation#getUiAutomation(int)>
pub fn Instrumentation::get_ui_automation(
  self : Instrumentation,
  flags : Int32,
) -> UiAutomation? {
  let value = m_instrumentation__get_ui_automation.invoke_obj_i32(self.0, flags)
  match value {
    None => None
    Some(obj) => Some(UiAutomation::from_jobject(obj))
  }
}

///|
let m_instrumentation__invoke_context_menu_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Instrumentation", b"invokeContextMenuAction", b"(Landroid/app/Activity;II)Z",
  false,
)

///|
/// Show the context menu for the currently focused view and executes a particular context menu item.
/// Docs: <https://developer.android.com/reference/android/app/Instrumentation#invokeContextMenuAction(android.app.Activity,%20int,%20int)>
pub fn[T : IsActivity] Instrumentation::invoke_context_menu_action(
  self : Instrumentation,
  target_activity : T,
  id : Int32,
  flag : Int32,
) -> Bool {
  let args = m_instrumentation__invoke_context_menu_action.borrow_args(3)
  let held0 = target_activity.as_activity().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, id)
  args.set_i32(2, flag)
  let value = m_instrumentation__invoke_context_menu_action.invoke_bool(
    self.0,
    args,
  )
  m_instrumentation__invoke_context_menu_action.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_instrumentation__invoke_menu_action_sync : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Instrumentation", b"invokeMenuActionSync", b"(Landroid/app/Activity;II)Z",
  false,
)

///|
/// Execute a particular menu item.
/// Docs: <https://developer.android.com/reference/android/app/Instrumentation#invokeMenuActionSync(android.app.Activity,%20int,%20int)>
pub fn[T : IsActivity] Instrumentation::invoke_menu_action_sync(
  self : Instrumentation,
  target_activity : T,
  id : Int32,
  flag : Int32,
) -> Bool {
  let args = m_instrumentation__invoke_menu_action_sync.borrow_args(3)
  let held0 = target_activity.as_activity().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, id)
  args.set_i32(2, flag)
  let value = m_instrumentation__invoke_menu_action_sync.invoke_bool(
    self.0,
    args,
  )
  m_instrumentation__invoke_menu_action_sync.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_instrumentation__is_profiling : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Instrumentation", b"isProfiling", b"()Z", false,
)

///|
/// Check whether this instrumentation was started with profiling enabled.
/// Docs: <https://developer.android.com/reference/android/app/Instrumentation#isProfiling()>
pub fn Instrumentation::is_profiling(self : Instrumentation) -> Bool {
  let value = m_instrumentation__is_profiling.invoke_bool_0(self.0)
  value
}

///|
let m_instrumentation__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Instrumentation", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Instrumentation#Instrumentation()>
pub fn Instrumentation::new() -> Instrumentation {
  let made = m_instrumentation__new.invoke_new_0()
  match made {
    Some(obj) => Instrumentation::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Instrumentation::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_instrumentation__new_activity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Instrumentation", b"newActivity", b"(Ljava/lang/ClassLoader;Ljava/lang/String;Landroid/content/Intent;)Landroid/app/Activity;",
  false,
)

///|
/// Perform instantiation of the process's `Activity` object.
/// Docs: <https://developer.android.com/reference/android/app/Instrumentation#newActivity(java.lang.ClassLoader,%20java.lang.String,%20android.content.Intent)>
pub fn[T0 : @JavaLang.IsClassLoader, T2 : @AndroidContent.IsIntent] Instrumentation::new_activity(
  self : Instrumentation,
  cl : T0,
  class_name : String,
  intent : T2,
) -> Activity? raise @JniRuntime.JniError {
  let args = m_instrumentation__new_activity.borrow_args(3)
  let held0 = cl.as_class_loader().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, class_name)
  let held2 = intent.as_intent().as_jobject()
  args.set_obj(2, held2)
  let value = m_instrumentation__new_activity.invoke_obj(self.0, args)
  args.drop_locals()
  m_instrumentation__new_activity.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(Activity::from_jobject(obj))
  }
}

///|
let m_instrumentation__new_activity_class_context_i_binder_application_intent_activity_info_char_sequence_activity_string_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Instrumentation", b"newActivity", b"(Ljava/lang/Class;Landroid/content/Context;Landroid/os/IBinder;Landroid/app/Application;Landroid/content/Intent;Landroid/content/pm/ActivityInfo;Ljava/lang/CharSequence;Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Object;)Landroid/app/Activity;",
  false,
)

///|
/// Perform instantiation of an `Activity` object.
/// signature: (Ljava/lang/Class<*>;Landroid/content/Context;Landroid/os/IBinder;Landroid/app/Application;Landroid/content/Intent;Landroid/content/pm/ActivityInfo;Ljava/lang/CharSequence;Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Object;)Landroid/app/Activity;
/// Docs: <https://developer.android.com/reference/android/app/Instrumentation#newActivity(java.lang.Class,%20android.content.Context,%20android.os.IBinder,%20android.app.Application,%20android.content.Intent,%20android.content.pm.ActivityInfo,%20java.lang.CharSequence,%20android.app.Activity,%20java.lang.String,%20java.lang.Object)>
pub fn[
  T0 : @JavaLang.IsClass,
  T1 : @AndroidContent.IsContext,
  T2 : @AndroidOs.IsIBinder,
  T3 : IsApplication,
  T4 : @AndroidContent.IsIntent,
  T5 : @AndroidContentPm.IsActivityInfo,
  T6 : @JavaLang.ToCharSequence,
  T7 : IsActivity,
  T9 : @JavaLang.IsObject,
] Instrumentation::new_activity_class_context_i_binder_application_intent_activity_info_char_sequence_activity_string_object(
  self : Instrumentation,
  clazz : T0,
  context : T1,
  token : T2,
  application : T3,
  intent : T4,
  info : T5,
  title : T6,
  parent : T7,
  id : String,
  last_non_configuration_instance : T9,
) -> Activity? raise @JniRuntime.JniError {
  let args = m_instrumentation__new_activity_class_context_i_binder_application_intent_activity_info_char_sequence_activity_string_object.borrow_args(
    10,
  )
  let held0 = clazz.as_class().as_jobject()
  args.set_obj(0, held0)
  let held1 = context.as_context().as_jobject()
  args.set_obj(1, held1)
  let held2 = token.as_i_binder().as_jobject()
  args.set_obj(2, held2)
  let held3 = application.as_application().as_jobject()
  args.set_obj(3, held3)
  let held4 = intent.as_intent().as_jobject()
  args.set_obj(4, held4)
  let held5 = info.as_activity_info().as_jobject()
  args.set_obj(5, held5)
  let held6 = title.to_char_sequence()
  args.set_obj(6, held6)
  let held7 = parent.as_activity().as_jobject()
  args.set_obj(7, held7)
  args.set_string(8, id)
  let held9 = last_non_configuration_instance.as_object().as_jobject()
  args.set_obj(9, held9)
  let value = m_instrumentation__new_activity_class_context_i_binder_application_intent_activity_info_char_sequence_activity_string_object.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_instrumentation__new_activity_class_context_i_binder_application_intent_activity_info_char_sequence_activity_string_object.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
  @JniRuntime.keepalive(held6)
  @JniRuntime.keepalive(held7)
  @JniRuntime.keepalive(held9)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(Activity::from_jobject(obj))
  }
}

///|
let m_instrumentation__new_application : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Instrumentation", b"newApplication", b"(Ljava/lang/Class;Landroid/content/Context;)Landroid/app/Application;",
  true,
)

///|
/// Perform instantiation of the process's `Application` object.
/// signature: (Ljava/lang/Class<*>;Landroid/content/Context;)Landroid/app/Application;
/// Docs: <https://developer.android.com/reference/android/app/Instrumentation#newApplication(java.lang.Class,%20android.content.Context)>
pub fn[T0 : @JavaLang.IsClass, T1 : @AndroidContent.IsContext] Instrumentation::new_application(
  clazz : T0,
  context : T1,
) -> Application? raise @JniRuntime.JniError {
  let args = m_instrumentation__new_application.borrow_args(2)
  let held0 = clazz.as_class().as_jobject()
  args.set_obj(0, held0)
  let held1 = context.as_context().as_jobject()
  args.set_obj(1, held1)
  let value = m_instrumentation__new_application.invoke_static_obj(args)
  m_instrumentation__new_application.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(Application::from_jobject(obj))
  }
}

///|
let m_instrumentation__new_application_class_loader_string_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Instrumentation", b"newApplication", b"(Ljava/lang/ClassLoader;Ljava/lang/String;Landroid/content/Context;)Landroid/app/Application;",
  false,
)

///|
/// Perform instantiation of the process's `Application` object.
/// Docs: <https://developer.android.com/reference/android/app/Instrumentation#newApplication(java.lang.ClassLoader,%20java.lang.String,%20android.content.Context)>
pub fn[T0 : @JavaLang.IsClassLoader, T2 : @AndroidContent.IsContext] Instrumentation::new_application_class_loader_string_context(
  self : Instrumentation,
  cl : T0,
  class_name : String,
  context : T2,
) -> Application? raise @JniRuntime.JniError {
  let args = m_instrumentation__new_application_class_loader_string_context.borrow_args(
    3,
  )
  let held0 = cl.as_class_loader().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, class_name)
  let held2 = context.as_context().as_jobject()
  args.set_obj(2, held2)
  let value = m_instrumentation__new_application_class_loader_string_context.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_instrumentation__new_application_class_loader_string_context.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(Application::from_jobject(obj))
  }
}

///|
let m_instrumentation__on_create : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Instrumentation", b"onCreate", b"(Landroid/os/Bundle;)V", false,
)

///|
/// Called when the instrumentation is starting, before any application code has been loaded.
/// Docs: <https://developer.android.com/reference/android/app/Instrumentation#onCreate(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] Instrumentation::on_create(
  self : Instrumentation,
  arguments : T,
) -> Unit {
  m_instrumentation__on_create.invoke_void_obj(
    self.0,
    arguments.as_bundle().as_jobject(),
  )
}

///|
let m_instrumentation__on_destroy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Instrumentation", b"onDestroy", b"()V", false,
)

///|
/// Called when the instrumented application is stopping, after all of the normal application cleanup has occurred.
/// Docs: <https://developer.android.com/reference/android/app/Instrumentation#onDestroy()>
pub fn Instrumentation::on_destroy(self : Instrumentation) -> Unit {
  m_instrumentation__on_destroy.invoke_void_0(self.0)
}

///|
let m_instrumentation__on_exception : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Instrumentation", b"onException", b"(Ljava/lang/Object;Ljava/lang/Throwable;)Z",
  false,
)

///|
/// This is called whenever the system captures an unhandled exception that was thrown by the application.
/// Docs: <https://developer.android.com/reference/android/app/Instrumentation#onException(java.lang.Object,%20java.lang.Throwable)>
pub fn[T0 : @JavaLang.IsObject, T1 : @JavaLang.IsThrowable] Instrumentation::on_exception(
  self : Instrumentation,
  obj : T0,
  e : T1,
) -> Bool {
  let args = m_instrumentation__on_exception.borrow_args(2)
  let held0 = obj.as_object().as_jobject()
  args.set_obj(0, held0)
  let held1 = e.as_throwable().as_jobject()
  args.set_obj(1, held1)
  let value = m_instrumentation__on_exception.invoke_bool(self.0, args)
  m_instrumentation__on_exception.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_instrumentation__on_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Instrumentation", b"onStart", b"()V", false,
)

///|
/// Method where the instrumentation thread enters execution.
/// Docs: <https://developer.android.com/reference/android/app/Instrumentation#onStart()>
pub fn Instrumentation::on_start(self : Instrumentation) -> Unit {
  m_instrumentation__on_start.invoke_void_0(self.0)
}

///|
let m_instrumentation__process_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Instrumentation", b"getProcessName", b"()Ljava/lang/String;", false,
)

///|
/// Return the name of the process this instrumentation is running in.
/// Docs: <https://developer.android.com/reference/android/app/Instrumentation#getProcessName()>
pub fn Instrumentation::process_name(self : Instrumentation) -> String? {
  let value = m_instrumentation__process_name.invoke_string_0(self.0)
  value
}

///|
let m_instrumentation__remove_monitor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Instrumentation", b"removeMonitor", b"(Landroid/app/Instrumentation$ActivityMonitor;)V",
  false,
)

///|
/// Remove an `ActivityMonitor` that was previously added with `#addMonitor`.
/// Docs: <https://developer.android.com/reference/android/app/Instrumentation#removeMonitor(android.app.Instrumentation.ActivityMonitor)>
pub fn[T : IsInstrumentation_ActivityMonitor] Instrumentation::remove_monitor(
  self : Instrumentation,
  monitor : T,
) -> Unit {
  m_instrumentation__remove_monitor.invoke_void_obj(
    self.0,
    monitor.as_instrumentation_activity_monitor().as_jobject(),
  )
}

///|
let m_instrumentation__reset_in_touch_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Instrumentation", b"resetInTouchMode", b"()V", false,
)

///|
/// Resets the `#setInTouchMode touch mode` to the device default.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Instrumentation#resetInTouchMode()>
pub fn Instrumentation::reset_in_touch_mode(
  self : Instrumentation,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_instrumentation__reset_in_touch_mode.invoke_void_0(self.0)
}

///|
pub fn Instrumentation::reset_in_touch_mode_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_instrumentation__run_on_main_sync : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Instrumentation", b"runOnMainSync", b"(Ljava/lang/Runnable;)V", false,
)

///|
/// Execute a call on the application's main thread, blocking until it is complete.
/// Docs: <https://developer.android.com/reference/android/app/Instrumentation#runOnMainSync(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] Instrumentation::run_on_main_sync(
  self : Instrumentation,
  runner : T,
) -> Unit {
  m_instrumentation__run_on_main_sync.invoke_void_obj(
    self.0,
    runner.as_runnable().as_jobject(),
  )
}

///|
let m_instrumentation__send_character_sync : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Instrumentation", b"sendCharacterSync", b"(I)V", false,
)

///|
/// Sends up and down key events with the given key code to the currently focused window, and waits for it to be processed.
/// Docs: <https://developer.android.com/reference/android/app/Instrumentation#sendCharacterSync(int)>
pub fn Instrumentation::send_character_sync(
  self : Instrumentation,
  key_code : Int32,
) -> Unit {
  m_instrumentation__send_character_sync.invoke_void_i32(self.0, key_code)
}

///|
let m_instrumentation__send_key_down_up_sync : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Instrumentation", b"sendKeyDownUpSync", b"(I)V", false,
)

///|
/// Sends up and down key events with the given key code to the currently focused window, and waits for it to be processed.
/// Docs: <https://developer.android.com/reference/android/app/Instrumentation#sendKeyDownUpSync(int)>
pub fn Instrumentation::send_key_down_up_sync(
  self : Instrumentation,
  key_code : Int32,
) -> Unit {
  m_instrumentation__send_key_down_up_sync.invoke_void_i32(self.0, key_code)
}

///|
let m_instrumentation__send_key_sync : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Instrumentation", b"sendKeySync", b"(Landroid/view/KeyEvent;)V",
  false,
)

///|
/// Sends a key event to the currently focused window, and waits for it to be processed.
/// Docs: <https://developer.android.com/reference/android/app/Instrumentation#sendKeySync(android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] Instrumentation::send_key_sync(
  self : Instrumentation,
  event : T,
) -> Unit {
  m_instrumentation__send_key_sync.invoke_void_obj(
    self.0,
    event.as_key_event().as_jobject(),
  )
}

///|
let m_instrumentation__send_pointer_sync : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Instrumentation", b"sendPointerSync", b"(Landroid/view/MotionEvent;)V",
  false,
)

///|
/// Dispatches a pointer event into a window owned by the instrumented application, and waits for it to be processed.
/// Docs: <https://developer.android.com/reference/android/app/Instrumentation#sendPointerSync(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] Instrumentation::send_pointer_sync(
  self : Instrumentation,
  event : T,
) -> Unit {
  m_instrumentation__send_pointer_sync.invoke_void_obj(
    self.0,
    event.as_motion_event().as_jobject(),
  )
}

///|
let m_instrumentation__send_status : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Instrumentation", b"sendStatus", b"(ILandroid/os/Bundle;)V", false,
)

///|
/// Provide a status report about the application.
/// Docs: <https://developer.android.com/reference/android/app/Instrumentation#sendStatus(int,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] Instrumentation::send_status(
  self : Instrumentation,
  result_code : Int32,
  results : T,
) -> Unit {
  m_instrumentation__send_status.invoke_void_i32_obj(
    self.0,
    result_code,
    results.as_bundle().as_jobject(),
  )
}

///|
let m_instrumentation__send_string_sync : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Instrumentation", b"sendStringSync", b"(Ljava/lang/String;)V", false,
)

///|
/// Sends the key events that result in the given text being typed into the currently focused window, and waits for it to be processed.
/// Docs: <https://developer.android.com/reference/android/app/Instrumentation#sendStringSync(java.lang.String)>
pub fn Instrumentation::send_string_sync(
  self : Instrumentation,
  text : String,
) -> Unit {
  let args = m_instrumentation__send_string_sync.borrow_args(1)
  args.set_string(0, text)
  m_instrumentation__send_string_sync.invoke_void(self.0, args)
  args.drop_locals()
  m_instrumentation__send_string_sync.release_args()
}

///|
let m_instrumentation__send_trackball_event_sync : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Instrumentation", b"sendTrackballEventSync", b"(Landroid/view/MotionEvent;)V",
  false,
)

///|
/// Dispatches a trackball event into the currently focused window, and waits for it to be processed.
/// Docs: <https://developer.android.com/reference/android/app/Instrumentation#sendTrackballEventSync(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] Instrumentation::send_trackball_event_sync(
  self : Instrumentation,
  event : T,
) -> Unit {
  m_instrumentation__send_trackball_event_sync.invoke_void_obj(
    self.0,
    event.as_motion_event().as_jobject(),
  )
}

///|
let m_instrumentation__set_automatic_performance_snapshots : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Instrumentation", b"setAutomaticPerformanceSnapshots", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Instrumentation#setAutomaticPerformanceSnapshots()>
pub fn Instrumentation::set_automatic_performance_snapshots(
  self : Instrumentation,
) -> Unit {
  m_instrumentation__set_automatic_performance_snapshots.invoke_void_0(self.0)
}

///|
let m_instrumentation__set_in_touch_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Instrumentation", b"setInTouchMode", b"(Z)V", false,
)

///|
/// Force the global system in or out of touch mode.
/// Docs: <https://developer.android.com/reference/android/app/Instrumentation#setInTouchMode(boolean)>
pub fn Instrumentation::set_in_touch_mode(
  self : Instrumentation,
  in_touch : Bool,
) -> Unit {
  m_instrumentation__set_in_touch_mode.invoke_void_bool(self.0, in_touch)
}

///|
let m_instrumentation__start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Instrumentation", b"start", b"()V", false,
)

///|
/// Create and start a new thread in which to run instrumentation.
/// Docs: <https://developer.android.com/reference/android/app/Instrumentation#start()>
pub fn Instrumentation::start(self : Instrumentation) -> Unit {
  m_instrumentation__start.invoke_void_0(self.0)
}

///|
let m_instrumentation__start_activity_sync : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Instrumentation", b"startActivitySync", b"(Landroid/content/Intent;)Landroid/app/Activity;",
  false,
)

///|
/// Start a new activity and wait for it to begin running before returning.
/// Docs: <https://developer.android.com/reference/android/app/Instrumentation#startActivitySync(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] Instrumentation::start_activity_sync(
  self : Instrumentation,
  intent : T,
) -> Activity? {
  let value = m_instrumentation__start_activity_sync.invoke_obj_obj(
    self.0,
    intent.as_intent().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Activity::from_jobject(obj))
  }
}

///|
let m_instrumentation__start_activity_sync_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Instrumentation", b"startActivitySync", b"(Landroid/content/Intent;Landroid/os/Bundle;)Landroid/app/Activity;",
  false,
)

///|
/// Start a new activity and wait for it to begin running before returning.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Instrumentation#startActivitySync(android.content.Intent,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidOs.IsBundle] Instrumentation::start_activity_sync_bundle(
  self : Instrumentation,
  intent : T0,
  options : T1?,
) -> Activity raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let held1 = match options {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  let value = m_instrumentation__start_activity_sync_bundle.invoke_obj_obj_obj(
    self.0,
    intent.as_intent().as_jobject(),
    held1,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Activity::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Activity::from_jobject(obj)
  }
}

///|
pub fn Instrumentation::start_activity_sync_bundle_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_instrumentation__start_alloc_counting : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Instrumentation", b"startAllocCounting", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Instrumentation#startAllocCounting()>
pub fn Instrumentation::start_alloc_counting(self : Instrumentation) -> Unit {
  m_instrumentation__start_alloc_counting.invoke_void_0(self.0)
}

///|
let m_instrumentation__start_performance_snapshot : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Instrumentation", b"startPerformanceSnapshot", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Instrumentation#startPerformanceSnapshot()>
pub fn Instrumentation::start_performance_snapshot(
  self : Instrumentation,
) -> Unit {
  m_instrumentation__start_performance_snapshot.invoke_void_0(self.0)
}

///|
let m_instrumentation__start_profiling : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Instrumentation", b"startProfiling", b"()V", false,
)

///|
/// This method will start profiling if isProfiling() returns true.
/// Docs: <https://developer.android.com/reference/android/app/Instrumentation#startProfiling()>
pub fn Instrumentation::start_profiling(self : Instrumentation) -> Unit {
  m_instrumentation__start_profiling.invoke_void_0(self.0)
}

///|
let m_instrumentation__stop_alloc_counting : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Instrumentation", b"stopAllocCounting", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Instrumentation#stopAllocCounting()>
pub fn Instrumentation::stop_alloc_counting(self : Instrumentation) -> Unit {
  m_instrumentation__stop_alloc_counting.invoke_void_0(self.0)
}

///|
let m_instrumentation__stop_profiling : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Instrumentation", b"stopProfiling", b"()V", false,
)

///|
/// Stops profiling if isProfiling() returns true.
/// Docs: <https://developer.android.com/reference/android/app/Instrumentation#stopProfiling()>
pub fn Instrumentation::stop_profiling(self : Instrumentation) -> Unit {
  m_instrumentation__stop_profiling.invoke_void_0(self.0)
}

///|
let m_instrumentation__target_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Instrumentation", b"getTargetContext", b"()Landroid/content/Context;",
  false,
)

///|
/// Return a Context for the target application being instrumented.
/// Docs: <https://developer.android.com/reference/android/app/Instrumentation#getTargetContext()>
pub fn Instrumentation::target_context(
  self : Instrumentation,
) -> @AndroidContent.Context? {
  let value = m_instrumentation__target_context.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.Context::from_jobject(obj))
  }
}

///|
let m_instrumentation__ui_automation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Instrumentation", b"getUiAutomation", b"()Landroid/app/UiAutomation;",
  false,
)

///|
/// Gets the `UiAutomation` instance with no flags set.
/// Docs: <https://developer.android.com/reference/android/app/Instrumentation#getUiAutomation()>
pub fn Instrumentation::ui_automation(self : Instrumentation) -> UiAutomation? {
  let value = m_instrumentation__ui_automation.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(UiAutomation::from_jobject(obj))
  }
}

///|
let m_instrumentation__wait_for_idle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Instrumentation", b"waitForIdle", b"(Ljava/lang/Runnable;)V", false,
)

///|
/// Schedule a callback for when the application's main thread goes idle (has no more events to process).
/// Docs: <https://developer.android.com/reference/android/app/Instrumentation#waitForIdle(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] Instrumentation::wait_for_idle(
  self : Instrumentation,
  recipient : T,
) -> Unit {
  m_instrumentation__wait_for_idle.invoke_void_obj(
    self.0,
    recipient.as_runnable().as_jobject(),
  )
}

///|
let m_instrumentation__wait_for_idle_sync : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Instrumentation", b"waitForIdleSync", b"()V", false,
)

///|
/// Synchronously wait for the application to be idle.
/// Docs: <https://developer.android.com/reference/android/app/Instrumentation#waitForIdleSync()>
pub fn Instrumentation::wait_for_idle_sync(self : Instrumentation) -> Unit {
  m_instrumentation__wait_for_idle_sync.invoke_void_0(self.0)
}

///|
let m_instrumentation__wait_for_monitor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Instrumentation", b"waitForMonitor", b"(Landroid/app/Instrumentation$ActivityMonitor;)Landroid/app/Activity;",
  false,
)

///|
/// Wait for an existing `ActivityMonitor` to be hit.
/// Docs: <https://developer.android.com/reference/android/app/Instrumentation#waitForMonitor(android.app.Instrumentation.ActivityMonitor)>
pub fn[T : IsInstrumentation_ActivityMonitor] Instrumentation::wait_for_monitor(
  self : Instrumentation,
  monitor : T,
) -> Activity? {
  let value = m_instrumentation__wait_for_monitor.invoke_obj_obj(
    self.0,
    monitor.as_instrumentation_activity_monitor().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Activity::from_jobject(obj))
  }
}

///|
let m_instrumentation__wait_for_monitor_with_timeout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Instrumentation", b"waitForMonitorWithTimeout", b"(Landroid/app/Instrumentation$ActivityMonitor;J)Landroid/app/Activity;",
  false,
)

///|
/// Wait for an existing `ActivityMonitor` to be hit till the timeout expires.
/// Docs: <https://developer.android.com/reference/android/app/Instrumentation#waitForMonitorWithTimeout(android.app.Instrumentation.ActivityMonitor,%20long)>
pub fn[T : IsInstrumentation_ActivityMonitor] Instrumentation::wait_for_monitor_with_timeout(
  self : Instrumentation,
  monitor : T,
  time_out : Int64,
) -> Activity? {
  let args = m_instrumentation__wait_for_monitor_with_timeout.borrow_args(2)
  let held0 = monitor.as_instrumentation_activity_monitor().as_jobject()
  args.set_obj(0, held0)
  args.set_i64(1, time_out)
  let value = m_instrumentation__wait_for_monitor_with_timeout.invoke_obj(
    self.0,
    args,
  )
  m_instrumentation__wait_for_monitor_with_timeout.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(Activity::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Instrumentation::cast(
  obj : T,
) -> Instrumentation? {
  @JniRuntime.cast(obj.as_jobject())
}
