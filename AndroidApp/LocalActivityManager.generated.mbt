///|
/// Helper class for managing multiple running embedded activities in the same process.
/// Docs: <https://developer.android.com/reference/android/app/LocalActivityManager>
/// java: android.app.LocalActivityManager
pub struct LocalActivityManager(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LocalActivityManager with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LocalActivityManager with fn from_jobject(
  obj,
) {
  LocalActivityManager(obj)
}

///|
pub impl @JniRuntime.JavaObject for LocalActivityManager with fn static_class_name() {
  Some(b"android/app/LocalActivityManager")
}

///|
pub impl Eq for LocalActivityManager with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LocalActivityManager with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LocalActivityManager with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LocalActivityManager with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LocalActivityManager with Eq::{equal, not_equal}

///|
pub extend LocalActivityManager with Hash::{hash_combine, hash}

///|
pub extend LocalActivityManager with Show::{output, to_string}

///|
pub impl @debug.Debug for LocalActivityManager with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LocalActivityManager",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LocalActivityManager with @debug.Debug::{to_repr}

///|
pub(open) trait IsLocalActivityManager {
  fn as_local_activity_manager(Self) -> LocalActivityManager
}

///|
pub impl IsLocalActivityManager for LocalActivityManager with fn as_local_activity_manager(
  self,
) {
  self
}

///|
pub extend LocalActivityManager with IsLocalActivityManager::{
  as_local_activity_manager,
}

///|
pub impl @JavaLang.IsObject for LocalActivityManager with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LocalActivityManager with @JavaLang.IsObject::{as_object}

///|
let m_local_activity_manager__current_activity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/LocalActivityManager", b"getCurrentActivity", b"()Landroid/app/Activity;",
  false,
)

///|
/// Retrieve the Activity that is currently running.
/// Docs: <https://developer.android.com/reference/android/app/LocalActivityManager#getCurrentActivity()>
pub fn LocalActivityManager::current_activity(
  self : LocalActivityManager,
) -> Activity? {
  let value = m_local_activity_manager__current_activity.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Activity::from_jobject(obj))
  }
}

///|
let m_local_activity_manager__current_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/LocalActivityManager", b"getCurrentId", b"()Ljava/lang/String;",
  false,
)

///|
/// Retrieve the ID of the activity that is currently running.
/// Docs: <https://developer.android.com/reference/android/app/LocalActivityManager#getCurrentId()>
pub fn LocalActivityManager::current_id(self : LocalActivityManager) -> String? {
  let value = m_local_activity_manager__current_id.invoke_string_0(self.0)
  value
}

///|
let m_local_activity_manager__destroy_activity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/LocalActivityManager", b"destroyActivity", b"(Ljava/lang/String;Z)Landroid/view/Window;",
  false,
)

///|
/// Destroy the activity associated with a particular id.
/// Docs: <https://developer.android.com/reference/android/app/LocalActivityManager#destroyActivity(java.lang.String,%20boolean)>
pub fn LocalActivityManager::destroy_activity(
  self : LocalActivityManager,
  id : String,
  finish : Bool,
) -> @AndroidView.Window? {
  let args = m_local_activity_manager__destroy_activity.borrow_args(2)
  args.set_string(0, id)
  args.set_bool(1, finish)
  let value = m_local_activity_manager__destroy_activity.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_local_activity_manager__destroy_activity.release_args()
  match value {
    None => None
    Some(obj) => Some(@AndroidView.Window::from_jobject(obj))
  }
}

///|
let m_local_activity_manager__dispatch_create : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/LocalActivityManager", b"dispatchCreate", b"(Landroid/os/Bundle;)V",
  false,
)

///|
/// Restore a state that was previously returned by `#saveInstanceState`.
/// Docs: <https://developer.android.com/reference/android/app/LocalActivityManager#dispatchCreate(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] LocalActivityManager::dispatch_create(
  self : LocalActivityManager,
  state : T,
) -> Unit {
  m_local_activity_manager__dispatch_create.invoke_void_obj(
    self.0,
    state.as_bundle().as_jobject(),
  )
}

///|
let m_local_activity_manager__dispatch_destroy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/LocalActivityManager", b"dispatchDestroy", b"(Z)V", false,
)

///|
/// Called by the container activity in its `Activity#onDestroy` so that LocalActivityManager can perform the corresponding action on the activities it holds.
/// Docs: <https://developer.android.com/reference/android/app/LocalActivityManager#dispatchDestroy(boolean)>
pub fn LocalActivityManager::dispatch_destroy(
  self : LocalActivityManager,
  finishing : Bool,
) -> Unit {
  m_local_activity_manager__dispatch_destroy.invoke_void_bool(self.0, finishing)
}

///|
let m_local_activity_manager__dispatch_pause : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/LocalActivityManager", b"dispatchPause", b"(Z)V", false,
)

///|
/// Called by the container activity in its `Activity#onPause` so that LocalActivityManager can perform the corresponding action on the activities it holds.
/// Docs: <https://developer.android.com/reference/android/app/LocalActivityManager#dispatchPause(boolean)>
pub fn LocalActivityManager::dispatch_pause(
  self : LocalActivityManager,
  finishing : Bool,
) -> Unit {
  m_local_activity_manager__dispatch_pause.invoke_void_bool(self.0, finishing)
}

///|
let m_local_activity_manager__dispatch_resume : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/LocalActivityManager", b"dispatchResume", b"()V", false,
)

///|
/// Called by the container activity in its `Activity#onResume` so that LocalActivityManager can perform the corresponding action on the activities it holds.
/// Docs: <https://developer.android.com/reference/android/app/LocalActivityManager#dispatchResume()>
pub fn LocalActivityManager::dispatch_resume(
  self : LocalActivityManager,
) -> Unit {
  m_local_activity_manager__dispatch_resume.invoke_void_0(self.0)
}

///|
let m_local_activity_manager__dispatch_stop : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/LocalActivityManager", b"dispatchStop", b"()V", false,
)

///|
/// Called by the container activity in its `Activity#onStop` so that LocalActivityManager can perform the corresponding action on the activities it holds.
/// Docs: <https://developer.android.com/reference/android/app/LocalActivityManager#dispatchStop()>
pub fn LocalActivityManager::dispatch_stop(self : LocalActivityManager) -> Unit {
  m_local_activity_manager__dispatch_stop.invoke_void_0(self.0)
}

///|
let m_local_activity_manager__get_activity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/LocalActivityManager", b"getActivity", b"(Ljava/lang/String;)Landroid/app/Activity;",
  false,
)

///|
/// Return the Activity object associated with a string ID.
/// Docs: <https://developer.android.com/reference/android/app/LocalActivityManager#getActivity(java.lang.String)>
pub fn LocalActivityManager::get_activity(
  self : LocalActivityManager,
  id : String,
) -> Activity? {
  let args = m_local_activity_manager__get_activity.borrow_args(1)
  args.set_string(0, id)
  let value = m_local_activity_manager__get_activity.invoke_obj(self.0, args)
  args.drop_locals()
  m_local_activity_manager__get_activity.release_args()
  match value {
    None => None
    Some(obj) => Some(Activity::from_jobject(obj))
  }
}

///|
let m_local_activity_manager__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/LocalActivityManager", b"<init>", b"(Landroid/app/Activity;Z)V",
  false,
)

///|
/// Create a new LocalActivityManager for holding activities running within the given parent.
/// Docs: <https://developer.android.com/reference/android/app/LocalActivityManager#LocalActivityManager(android.app.Activity,%20boolean)>
pub fn[T : IsActivity] LocalActivityManager::new(
  parent : T,
  single_mode : Bool,
) -> LocalActivityManager {
  let args = m_local_activity_manager__new.borrow_args(2)
  let held0 = parent.as_activity().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, single_mode)
  let made = m_local_activity_manager__new.invoke_new(args)
  m_local_activity_manager__new.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => LocalActivityManager::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LocalActivityManager::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_local_activity_manager__remove_all_activities : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/LocalActivityManager", b"removeAllActivities", b"()V", false,
)

///|
/// Remove all activities from this LocalActivityManager, performing an `Activity#onDestroy` on any that are currently instantiated.
/// Docs: <https://developer.android.com/reference/android/app/LocalActivityManager#removeAllActivities()>
pub fn LocalActivityManager::remove_all_activities(
  self : LocalActivityManager,
) -> Unit {
  m_local_activity_manager__remove_all_activities.invoke_void_0(self.0)
}

///|
let m_local_activity_manager__save_instance_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/LocalActivityManager", b"saveInstanceState", b"()Landroid/os/Bundle;",
  false,
)

///|
/// Retrieve the state of all activities known by the group.
/// Docs: <https://developer.android.com/reference/android/app/LocalActivityManager#saveInstanceState()>
pub fn LocalActivityManager::save_instance_state(
  self : LocalActivityManager,
) -> @AndroidOs.Bundle? {
  let value = m_local_activity_manager__save_instance_state.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Bundle::from_jobject(obj))
  }
}

///|
let m_local_activity_manager__start_activity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/LocalActivityManager", b"startActivity", b"(Ljava/lang/String;Landroid/content/Intent;)Landroid/view/Window;",
  false,
)

///|
/// Start a new activity running in the group.
/// Docs: <https://developer.android.com/reference/android/app/LocalActivityManager#startActivity(java.lang.String,%20android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] LocalActivityManager::start_activity(
  self : LocalActivityManager,
  id : String,
  intent : T,
) -> @AndroidView.Window? {
  let args = m_local_activity_manager__start_activity.borrow_args(2)
  args.set_string(0, id)
  let held1 = intent.as_intent().as_jobject()
  args.set_obj(1, held1)
  let value = m_local_activity_manager__start_activity.invoke_obj(self.0, args)
  args.drop_locals()
  m_local_activity_manager__start_activity.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.Window::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] LocalActivityManager::cast(
  obj : T,
) -> LocalActivityManager? {
  @JniRuntime.cast(obj.as_jobject())
}
