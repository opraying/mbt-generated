///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ImmLeaksCleaner>
/// java: androidx.activity.ImmLeaksCleaner
pub struct ImmLeaksCleaner(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ImmLeaksCleaner with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ImmLeaksCleaner with fn from_jobject(obj) {
  ImmLeaksCleaner(obj)
}

///|
pub impl @JniRuntime.JavaObject for ImmLeaksCleaner with fn static_class_name() {
  Some(b"androidx/activity/ImmLeaksCleaner")
}

///|
pub impl Eq for ImmLeaksCleaner with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ImmLeaksCleaner with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ImmLeaksCleaner with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ImmLeaksCleaner with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ImmLeaksCleaner with Eq::{equal, not_equal}

///|
pub extend ImmLeaksCleaner with Hash::{hash_combine, hash}

///|
pub extend ImmLeaksCleaner with Show::{output, to_string}

///|
pub impl @debug.Debug for ImmLeaksCleaner with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ImmLeaksCleaner",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ImmLeaksCleaner with @debug.Debug::{to_repr}

///|
pub(open) trait IsImmLeaksCleaner {
  fn as_imm_leaks_cleaner(Self) -> ImmLeaksCleaner
}

///|
pub impl IsImmLeaksCleaner for ImmLeaksCleaner with fn as_imm_leaks_cleaner(
  self,
) {
  self
}

///|
pub extend ImmLeaksCleaner with IsImmLeaksCleaner::{as_imm_leaks_cleaner}

///|
pub impl @AndroidxLifecycle.IsLifecycleEventObserver for ImmLeaksCleaner with fn as_lifecycle_event_observer(
  self,
) {
  @AndroidxLifecycle.LifecycleEventObserver::from_jobject(self.0)
}

///|
pub extend ImmLeaksCleaner with @AndroidxLifecycle.IsLifecycleEventObserver::{
  as_lifecycle_event_observer,
}

///|
pub impl @AndroidxLifecycle.IsLifecycleObserver for ImmLeaksCleaner with fn as_lifecycle_observer(
  self,
) {
  @AndroidxLifecycle.LifecycleObserver::from_jobject(self.0)
}

///|
pub extend ImmLeaksCleaner with @AndroidxLifecycle.IsLifecycleObserver::{
  as_lifecycle_observer,
}

///|
pub impl @JavaLang.IsObject for ImmLeaksCleaner with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ImmLeaksCleaner with @JavaLang.IsObject::{as_object}

///|
let f_imm_leaks_cleaner__companion : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/activity/ImmLeaksCleaner", b"Companion", b"Landroidx/activity/ImmLeaksCleaner$Companion;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ImmLeaksCleaner#Companion>
pub fn ImmLeaksCleaner::get_companion() -> ImmLeaksCleaner_Companion {
  match f_imm_leaks_cleaner__companion.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ImmLeaksCleaner_Companion::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ImmLeaksCleaner_Companion::from_jobject(obj)
  }
}

///|
let m_imm_leaks_cleaner__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ImmLeaksCleaner", b"<init>", b"(Landroid/app/Activity;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ImmLeaksCleaner#ImmLeaksCleaner(android.app.Activity)>
pub fn[T : @AndroidApp.IsActivity] ImmLeaksCleaner::new(
  activity : T,
) -> ImmLeaksCleaner {
  let made = m_imm_leaks_cleaner__new.invoke_new_obj(
    activity.as_activity().as_jobject(),
  )
  match made {
    Some(obj) => ImmLeaksCleaner::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ImmLeaksCleaner::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_imm_leaks_cleaner__on_state_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ImmLeaksCleaner", b"onStateChanged", b"(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Lifecycle$Event;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ImmLeaksCleaner#onStateChanged(androidx.lifecycle.LifecycleOwner,%20androidx.lifecycle.Lifecycle.Event)>
pub fn[
  T0 : @AndroidxLifecycle.IsLifecycleOwner,
  T1 : @AndroidxLifecycle.IsLifecycle_Event,
] ImmLeaksCleaner::on_state_changed(
  self : ImmLeaksCleaner,
  source : T0,
  event : T1,
) -> Unit {
  m_imm_leaks_cleaner__on_state_changed.invoke_void_obj_obj(
    self.0,
    source.as_lifecycle_owner().as_jobject(),
    event.as_lifecycle_event().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ImmLeaksCleaner::cast(
  obj : T,
) -> ImmLeaksCleaner? {
  @JniRuntime.cast(obj.as_jobject())
}
