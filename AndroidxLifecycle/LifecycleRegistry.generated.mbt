///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LifecycleRegistry>
/// java: androidx.lifecycle.LifecycleRegistry
pub struct LifecycleRegistry(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LifecycleRegistry with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LifecycleRegistry with fn from_jobject(obj) {
  LifecycleRegistry(obj)
}

///|
pub impl @JniRuntime.JavaObject for LifecycleRegistry with fn static_class_name() {
  Some(b"androidx/lifecycle/LifecycleRegistry")
}

///|
pub impl Eq for LifecycleRegistry with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LifecycleRegistry with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LifecycleRegistry with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LifecycleRegistry with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LifecycleRegistry with Eq::{equal, not_equal}

///|
pub extend LifecycleRegistry with Hash::{hash_combine, hash}

///|
pub extend LifecycleRegistry with Show::{output, to_string}

///|
pub impl @debug.Debug for LifecycleRegistry with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LifecycleRegistry",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LifecycleRegistry with @debug.Debug::{to_repr}

///|
pub(open) trait IsLifecycleRegistry {
  fn as_lifecycle_registry(Self) -> LifecycleRegistry
}

///|
pub impl IsLifecycleRegistry for LifecycleRegistry with fn as_lifecycle_registry(
  self,
) {
  self
}

///|
pub extend LifecycleRegistry with IsLifecycleRegistry::{as_lifecycle_registry}

///|
pub impl IsLifecycle for LifecycleRegistry with fn as_lifecycle(self) {
  Lifecycle::from_jobject(self.0)
}

///|
pub extend LifecycleRegistry with IsLifecycle::{as_lifecycle}

///|
pub impl @JavaLang.IsObject for LifecycleRegistry with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LifecycleRegistry with @JavaLang.IsObject::{as_object}

///|
let f_lifecycle_registry__companion : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/lifecycle/LifecycleRegistry", b"Companion", b"Landroidx/lifecycle/LifecycleRegistry$Companion;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LifecycleRegistry#Companion>
pub fn LifecycleRegistry::get_companion() -> LifecycleRegistry_Companion {
  match f_lifecycle_registry__companion.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      LifecycleRegistry_Companion::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LifecycleRegistry_Companion::from_jobject(obj)
  }
}

///|
let m_lifecycle_registry__add_observer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/LifecycleRegistry", b"addObserver", b"(Landroidx/lifecycle/LifecycleObserver;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LifecycleRegistry#addObserver(androidx.lifecycle.LifecycleObserver)>
pub fn[T : IsLifecycleObserver] LifecycleRegistry::add_observer(
  self : LifecycleRegistry,
  observer : T,
) -> Unit {
  m_lifecycle_registry__add_observer.invoke_void_obj(
    self.0,
    observer.as_lifecycle_observer().as_jobject(),
  )
}

///|
let m_lifecycle_registry__create_unsafe : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/LifecycleRegistry", b"createUnsafe", b"(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleRegistry;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LifecycleRegistry#createUnsafe(androidx.lifecycle.LifecycleOwner)>
pub fn[T : IsLifecycleOwner] LifecycleRegistry::create_unsafe(
  owner : T,
) -> LifecycleRegistry {
  let value = m_lifecycle_registry__create_unsafe.invoke_static_obj_obj(
    owner.as_lifecycle_owner().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LifecycleRegistry::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LifecycleRegistry::from_jobject(obj)
  }
}

///|
let m_lifecycle_registry__current_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/LifecycleRegistry", b"getCurrentState", b"()Landroidx/lifecycle/Lifecycle$State;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LifecycleRegistry#getCurrentState()>
pub fn LifecycleRegistry::current_state(
  self : LifecycleRegistry,
) -> Lifecycle_State {
  let value = m_lifecycle_registry__current_state.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Lifecycle_State::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Lifecycle_State::from_jobject(obj)
  }
}

///|
let m_lifecycle_registry__current_state_flow : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/LifecycleRegistry", b"getCurrentStateFlow", b"()Lkotlinx/coroutines/flow/StateFlow;",
  false,
)

///|
/// signature: ()Lkotlinx/coroutines/flow/StateFlow<Landroidx/lifecycle/Lifecycle$State;>;
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LifecycleRegistry#getCurrentStateFlow()>
pub fn LifecycleRegistry::current_state_flow(
  self : LifecycleRegistry,
) -> @KotlinxCoroutinesFlow.StateFlow[Lifecycle_State] {
  let value = m_lifecycle_registry__current_state_flow.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @KotlinxCoroutinesFlow.StateFlow::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @KotlinxCoroutinesFlow.StateFlow::from_jobject(obj)
  }
}

///|
let m_lifecycle_registry__handle_lifecycle_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/LifecycleRegistry", b"handleLifecycleEvent", b"(Landroidx/lifecycle/Lifecycle$Event;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LifecycleRegistry#handleLifecycleEvent(androidx.lifecycle.Lifecycle.Event)>
pub fn[T : IsLifecycle_Event] LifecycleRegistry::handle_lifecycle_event(
  self : LifecycleRegistry,
  event : T,
) -> Unit {
  m_lifecycle_registry__handle_lifecycle_event.invoke_void_obj(
    self.0,
    event.as_lifecycle_event().as_jobject(),
  )
}

///|
let m_lifecycle_registry__mark_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/LifecycleRegistry", b"markState", b"(Landroidx/lifecycle/Lifecycle$State;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LifecycleRegistry#markState(androidx.lifecycle.Lifecycle.State)>
pub fn[T : IsLifecycle_State] LifecycleRegistry::mark_state(
  self : LifecycleRegistry,
  state : T,
) -> Unit {
  m_lifecycle_registry__mark_state.invoke_void_obj(
    self.0,
    state.as_lifecycle_state().as_jobject(),
  )
}

///|
let m_lifecycle_registry__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/LifecycleRegistry", b"<init>", b"(Landroidx/lifecycle/LifecycleOwner;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LifecycleRegistry#LifecycleRegistry(androidx.lifecycle.LifecycleOwner)>
pub fn[T : IsLifecycleOwner] LifecycleRegistry::new(
  provider : T,
) -> LifecycleRegistry {
  let made = m_lifecycle_registry__new.invoke_new_obj(
    provider.as_lifecycle_owner().as_jobject(),
  )
  match made {
    Some(obj) => LifecycleRegistry::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LifecycleRegistry::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_lifecycle_registry__observer_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/LifecycleRegistry", b"getObserverCount", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LifecycleRegistry#getObserverCount()>
pub fn LifecycleRegistry::observer_count(self : LifecycleRegistry) -> Int32 {
  let value = m_lifecycle_registry__observer_count.invoke_i32_0(self.0)
  value
}

///|
let m_lifecycle_registry__remove_observer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/LifecycleRegistry", b"removeObserver", b"(Landroidx/lifecycle/LifecycleObserver;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LifecycleRegistry#removeObserver(androidx.lifecycle.LifecycleObserver)>
pub fn[T : IsLifecycleObserver] LifecycleRegistry::remove_observer(
  self : LifecycleRegistry,
  observer : T,
) -> Unit {
  m_lifecycle_registry__remove_observer.invoke_void_obj(
    self.0,
    observer.as_lifecycle_observer().as_jobject(),
  )
}

///|
let m_lifecycle_registry__set_current_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/LifecycleRegistry", b"setCurrentState", b"(Landroidx/lifecycle/Lifecycle$State;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LifecycleRegistry#setCurrentState(androidx.lifecycle.Lifecycle.State)>
pub fn[T : IsLifecycle_State] LifecycleRegistry::set_current_state(
  self : LifecycleRegistry,
  state : T,
) -> Unit {
  m_lifecycle_registry__set_current_state.invoke_void_obj(
    self.0,
    state.as_lifecycle_state().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] LifecycleRegistry::cast(
  obj : T,
) -> LifecycleRegistry? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// signature: ()Landroidx/lifecycle/AtomicReference<Ljava/lang/Object;>;
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/Lifecycle#getInternalScopeRef()>
pub fn LifecycleRegistry::internal_scope_ref(
  self : LifecycleRegistry,
) -> AtomicReference[@JavaLang.Object] {
  self.as_lifecycle().internal_scope_ref()
}

///|
/// signature: (Landroidx/lifecycle/AtomicReference<Ljava/lang/Object;>;)V
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/Lifecycle#setInternalScopeRef(androidx.lifecycle.AtomicReference)>
pub fn[T : IsAtomicReference] LifecycleRegistry::set_internal_scope_ref(
  self : LifecycleRegistry,
  arg0 : T,
) -> Unit {
  self.as_lifecycle().set_internal_scope_ref(arg0)
}
