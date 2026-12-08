///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LifecycleRegistry.ObserverWithState>
/// java: androidx.lifecycle.LifecycleRegistry$ObserverWithState
pub struct LifecycleRegistry_ObserverWithState(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LifecycleRegistry_ObserverWithState with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LifecycleRegistry_ObserverWithState with fn from_jobject(
  obj,
) {
  LifecycleRegistry_ObserverWithState(obj)
}

///|
pub impl @JniRuntime.JavaObject for LifecycleRegistry_ObserverWithState with fn static_class_name() {
  Some(b"androidx/lifecycle/LifecycleRegistry$ObserverWithState")
}

///|
pub impl Eq for LifecycleRegistry_ObserverWithState with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LifecycleRegistry_ObserverWithState with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LifecycleRegistry_ObserverWithState with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LifecycleRegistry_ObserverWithState with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LifecycleRegistry_ObserverWithState with Eq::{equal, not_equal}

///|
pub extend LifecycleRegistry_ObserverWithState with Hash::{hash_combine, hash}

///|
pub extend LifecycleRegistry_ObserverWithState with Show::{output, to_string}

///|
pub impl @debug.Debug for LifecycleRegistry_ObserverWithState with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LifecycleRegistry_ObserverWithState",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LifecycleRegistry_ObserverWithState with @debug.Debug::{to_repr}

///|
pub(open) trait IsLifecycleRegistry_ObserverWithState {
  fn as_lifecycle_registry_observer_with_state(Self) -> LifecycleRegistry_ObserverWithState
}

///|
pub impl IsLifecycleRegistry_ObserverWithState for LifecycleRegistry_ObserverWithState with fn as_lifecycle_registry_observer_with_state(
  self,
) {
  self
}

///|
pub extend LifecycleRegistry_ObserverWithState with IsLifecycleRegistry_ObserverWithState::{
  as_lifecycle_registry_observer_with_state,
}

///|
pub impl @JavaLang.IsObject for LifecycleRegistry_ObserverWithState with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LifecycleRegistry_ObserverWithState with @JavaLang.IsObject::{
  as_object,
}

///|
let m_lifecycle_registry_observer_with_state__dispatch_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/LifecycleRegistry$ObserverWithState", b"dispatchEvent", b"(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Lifecycle$Event;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LifecycleRegistry.ObserverWithState#dispatchEvent(androidx.lifecycle.LifecycleOwner,%20androidx.lifecycle.Lifecycle.Event)>
pub fn[T0 : IsLifecycleOwner, T1 : IsLifecycle_Event] LifecycleRegistry_ObserverWithState::dispatch_event(
  self : LifecycleRegistry_ObserverWithState,
  owner : T0?,
  event : T1,
) -> Unit {
  let held0 = match owner {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_lifecycle_owner().as_jobject()
  }
  m_lifecycle_registry_observer_with_state__dispatch_event.invoke_void_obj_obj(
    self.0,
    held0,
    event.as_lifecycle_event().as_jobject(),
  )
}

///|
let m_lifecycle_registry_observer_with_state__lifecycle_observer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/LifecycleRegistry$ObserverWithState", b"getLifecycleObserver",
  b"()Landroidx/lifecycle/LifecycleEventObserver;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LifecycleRegistry.ObserverWithState#getLifecycleObserver()>
pub fn LifecycleRegistry_ObserverWithState::lifecycle_observer(
  self : LifecycleRegistry_ObserverWithState,
) -> LifecycleEventObserver {
  let value = m_lifecycle_registry_observer_with_state__lifecycle_observer.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LifecycleEventObserver::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LifecycleEventObserver::from_jobject(obj)
  }
}

///|
let m_lifecycle_registry_observer_with_state__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/LifecycleRegistry$ObserverWithState", b"<init>", b"(Landroidx/lifecycle/LifecycleObserver;Landroidx/lifecycle/Lifecycle$State;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LifecycleRegistry.ObserverWithState#ObserverWithState(androidx.lifecycle.LifecycleObserver,%20androidx.lifecycle.Lifecycle.State)>
pub fn[T0 : IsLifecycleObserver, T1 : IsLifecycle_State] LifecycleRegistry_ObserverWithState::new(
  observer : T0?,
  initial_state : T1,
) -> LifecycleRegistry_ObserverWithState {
  let args = m_lifecycle_registry_observer_with_state__new.borrow_args(2)
  let held0 = match observer {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_lifecycle_observer().as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = initial_state.as_lifecycle_state().as_jobject()
  args.set_obj(1, held1)
  let made = m_lifecycle_registry_observer_with_state__new.invoke_new(args)
  m_lifecycle_registry_observer_with_state__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => LifecycleRegistry_ObserverWithState::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LifecycleRegistry_ObserverWithState::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_lifecycle_registry_observer_with_state__set_lifecycle_observer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/LifecycleRegistry$ObserverWithState", b"setLifecycleObserver",
  b"(Landroidx/lifecycle/LifecycleEventObserver;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LifecycleRegistry.ObserverWithState#setLifecycleObserver(androidx.lifecycle.LifecycleEventObserver)>
pub fn[T : IsLifecycleEventObserver] LifecycleRegistry_ObserverWithState::set_lifecycle_observer(
  self : LifecycleRegistry_ObserverWithState,
  arg0 : T,
) -> Unit {
  m_lifecycle_registry_observer_with_state__set_lifecycle_observer.invoke_void_obj(
    self.0,
    arg0.as_lifecycle_event_observer().as_jobject(),
  )
}

///|
let m_lifecycle_registry_observer_with_state__set_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/LifecycleRegistry$ObserverWithState", b"setState", b"(Landroidx/lifecycle/Lifecycle$State;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LifecycleRegistry.ObserverWithState#setState(androidx.lifecycle.Lifecycle.State)>
pub fn[T : IsLifecycle_State] LifecycleRegistry_ObserverWithState::set_state(
  self : LifecycleRegistry_ObserverWithState,
  arg0 : T,
) -> Unit {
  m_lifecycle_registry_observer_with_state__set_state.invoke_void_obj(
    self.0,
    arg0.as_lifecycle_state().as_jobject(),
  )
}

///|
let m_lifecycle_registry_observer_with_state__state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/LifecycleRegistry$ObserverWithState", b"getState", b"()Landroidx/lifecycle/Lifecycle$State;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LifecycleRegistry.ObserverWithState#getState()>
pub fn LifecycleRegistry_ObserverWithState::state(
  self : LifecycleRegistry_ObserverWithState,
) -> Lifecycle_State {
  let value = m_lifecycle_registry_observer_with_state__state.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Lifecycle_State::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Lifecycle_State::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] LifecycleRegistry_ObserverWithState::cast(
  obj : T,
) -> LifecycleRegistry_ObserverWithState? {
  @JniRuntime.cast(obj.as_jobject())
}
