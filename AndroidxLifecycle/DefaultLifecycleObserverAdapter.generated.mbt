///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/DefaultLifecycleObserverAdapter>
/// java: androidx.lifecycle.DefaultLifecycleObserverAdapter
pub struct DefaultLifecycleObserverAdapter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DefaultLifecycleObserverAdapter with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DefaultLifecycleObserverAdapter with fn from_jobject(
  obj,
) {
  DefaultLifecycleObserverAdapter(obj)
}

///|
pub impl @JniRuntime.JavaObject for DefaultLifecycleObserverAdapter with fn static_class_name() {
  Some(b"androidx/lifecycle/DefaultLifecycleObserverAdapter")
}

///|
pub impl Eq for DefaultLifecycleObserverAdapter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DefaultLifecycleObserverAdapter with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DefaultLifecycleObserverAdapter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DefaultLifecycleObserverAdapter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DefaultLifecycleObserverAdapter with Eq::{equal, not_equal}

///|
pub extend DefaultLifecycleObserverAdapter with Hash::{hash_combine, hash}

///|
pub extend DefaultLifecycleObserverAdapter with Show::{output, to_string}

///|
pub impl @debug.Debug for DefaultLifecycleObserverAdapter with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DefaultLifecycleObserverAdapter",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DefaultLifecycleObserverAdapter with @debug.Debug::{to_repr}

///|
pub(open) trait IsDefaultLifecycleObserverAdapter {
  fn as_default_lifecycle_observer_adapter(Self) -> DefaultLifecycleObserverAdapter
}

///|
pub impl IsDefaultLifecycleObserverAdapter for DefaultLifecycleObserverAdapter with fn as_default_lifecycle_observer_adapter(
  self,
) {
  self
}

///|
pub extend DefaultLifecycleObserverAdapter with IsDefaultLifecycleObserverAdapter::{
  as_default_lifecycle_observer_adapter,
}

///|
pub impl IsLifecycleEventObserver for DefaultLifecycleObserverAdapter with fn as_lifecycle_event_observer(
  self,
) {
  LifecycleEventObserver::from_jobject(self.0)
}

///|
pub extend DefaultLifecycleObserverAdapter with IsLifecycleEventObserver::{
  as_lifecycle_event_observer,
}

///|
pub impl IsLifecycleObserver for DefaultLifecycleObserverAdapter with fn as_lifecycle_observer(
  self,
) {
  LifecycleObserver::from_jobject(self.0)
}

///|
pub extend DefaultLifecycleObserverAdapter with IsLifecycleObserver::{
  as_lifecycle_observer,
}

///|
pub impl @JavaLang.IsObject for DefaultLifecycleObserverAdapter with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DefaultLifecycleObserverAdapter with @JavaLang.IsObject::{as_object}

///|
let m_default_lifecycle_observer_adapter__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/DefaultLifecycleObserverAdapter", b"<init>", b"(Landroidx/lifecycle/DefaultLifecycleObserver;Landroidx/lifecycle/LifecycleEventObserver;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/DefaultLifecycleObserverAdapter#DefaultLifecycleObserverAdapter(androidx.lifecycle.DefaultLifecycleObserver,%20androidx.lifecycle.LifecycleEventObserver)>
pub fn[T0 : IsDefaultLifecycleObserver, T1 : IsLifecycleEventObserver] DefaultLifecycleObserverAdapter::new(
  default_lifecycle_observer : T0,
  lifecycle_event_observer : T1?,
) -> DefaultLifecycleObserverAdapter {
  let args = m_default_lifecycle_observer_adapter__new.borrow_args(2)
  let held0 = default_lifecycle_observer
    .as_default_lifecycle_observer()
    .as_jobject()
  args.set_obj(0, held0)
  let held1 = match lifecycle_event_observer {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_lifecycle_event_observer().as_jobject()
  }
  args.set_obj(1, held1)
  let made = m_default_lifecycle_observer_adapter__new.invoke_new(args)
  m_default_lifecycle_observer_adapter__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => DefaultLifecycleObserverAdapter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DefaultLifecycleObserverAdapter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_default_lifecycle_observer_adapter__on_state_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/DefaultLifecycleObserverAdapter", b"onStateChanged", b"(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Lifecycle$Event;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/DefaultLifecycleObserverAdapter#onStateChanged(androidx.lifecycle.LifecycleOwner,%20androidx.lifecycle.Lifecycle.Event)>
pub fn[T0 : IsLifecycleOwner, T1 : IsLifecycle_Event] DefaultLifecycleObserverAdapter::on_state_changed(
  self : DefaultLifecycleObserverAdapter,
  source : T0,
  event : T1,
) -> Unit {
  m_default_lifecycle_observer_adapter__on_state_changed.invoke_void_obj_obj(
    self.0,
    source.as_lifecycle_owner().as_jobject(),
    event.as_lifecycle_event().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] DefaultLifecycleObserverAdapter::cast(
  obj : T,
) -> DefaultLifecycleObserverAdapter? {
  @JniRuntime.cast(obj.as_jobject())
}
