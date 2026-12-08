///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/SavedStateHandleAttacher>
/// java: androidx.lifecycle.SavedStateHandleAttacher
pub struct SavedStateHandleAttacher(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SavedStateHandleAttacher with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SavedStateHandleAttacher with fn from_jobject(
  obj,
) {
  SavedStateHandleAttacher(obj)
}

///|
pub impl @JniRuntime.JavaObject for SavedStateHandleAttacher with fn static_class_name() {
  Some(b"androidx/lifecycle/SavedStateHandleAttacher")
}

///|
pub impl Eq for SavedStateHandleAttacher with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SavedStateHandleAttacher with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SavedStateHandleAttacher with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SavedStateHandleAttacher with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SavedStateHandleAttacher with Eq::{equal, not_equal}

///|
pub extend SavedStateHandleAttacher with Hash::{hash_combine, hash}

///|
pub extend SavedStateHandleAttacher with Show::{output, to_string}

///|
pub impl @debug.Debug for SavedStateHandleAttacher with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SavedStateHandleAttacher",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SavedStateHandleAttacher with @debug.Debug::{to_repr}

///|
pub(open) trait IsSavedStateHandleAttacher {
  fn as_saved_state_handle_attacher(Self) -> SavedStateHandleAttacher
}

///|
pub impl IsSavedStateHandleAttacher for SavedStateHandleAttacher with fn as_saved_state_handle_attacher(
  self,
) {
  self
}

///|
pub extend SavedStateHandleAttacher with IsSavedStateHandleAttacher::{
  as_saved_state_handle_attacher,
}

///|
pub impl IsLifecycleEventObserver for SavedStateHandleAttacher with fn as_lifecycle_event_observer(
  self,
) {
  LifecycleEventObserver::from_jobject(self.0)
}

///|
pub extend SavedStateHandleAttacher with IsLifecycleEventObserver::{
  as_lifecycle_event_observer,
}

///|
pub impl IsLifecycleObserver for SavedStateHandleAttacher with fn as_lifecycle_observer(
  self,
) {
  LifecycleObserver::from_jobject(self.0)
}

///|
pub extend SavedStateHandleAttacher with IsLifecycleObserver::{
  as_lifecycle_observer,
}

///|
pub impl @JavaLang.IsObject for SavedStateHandleAttacher with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SavedStateHandleAttacher with @JavaLang.IsObject::{as_object}

///|
let m_saved_state_handle_attacher__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/SavedStateHandleAttacher", b"<init>", b"(Landroidx/lifecycle/SavedStateHandlesProvider;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/SavedStateHandleAttacher#SavedStateHandleAttacher(androidx.lifecycle.SavedStateHandlesProvider)>
pub fn[T : IsSavedStateHandlesProvider] SavedStateHandleAttacher::new(
  provider : T,
) -> SavedStateHandleAttacher {
  let made = m_saved_state_handle_attacher__new.invoke_new_obj(
    provider.as_saved_state_handles_provider().as_jobject(),
  )
  match made {
    Some(obj) => SavedStateHandleAttacher::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SavedStateHandleAttacher::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_saved_state_handle_attacher__on_state_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/SavedStateHandleAttacher", b"onStateChanged", b"(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Lifecycle$Event;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/SavedStateHandleAttacher#onStateChanged(androidx.lifecycle.LifecycleOwner,%20androidx.lifecycle.Lifecycle.Event)>
pub fn[T0 : IsLifecycleOwner, T1 : IsLifecycle_Event] SavedStateHandleAttacher::on_state_changed(
  self : SavedStateHandleAttacher,
  source : T0,
  event : T1,
) -> Unit {
  m_saved_state_handle_attacher__on_state_changed.invoke_void_obj_obj(
    self.0,
    source.as_lifecycle_owner().as_jobject(),
    event.as_lifecycle_event().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] SavedStateHandleAttacher::cast(
  obj : T,
) -> SavedStateHandleAttacher? {
  @JniRuntime.cast(obj.as_jobject())
}
