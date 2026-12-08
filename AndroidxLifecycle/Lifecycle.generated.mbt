///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/Lifecycle>
/// java: androidx.lifecycle.Lifecycle
pub struct Lifecycle(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Lifecycle with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Lifecycle with fn from_jobject(obj) {
  Lifecycle(obj)
}

///|
pub impl @JniRuntime.JavaObject for Lifecycle with fn static_class_name() {
  Some(b"androidx/lifecycle/Lifecycle")
}

///|
pub impl Eq for Lifecycle with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Lifecycle with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Lifecycle with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Lifecycle with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Lifecycle with Eq::{equal, not_equal}

///|
pub extend Lifecycle with Hash::{hash_combine, hash}

///|
pub extend Lifecycle with Show::{output, to_string}

///|
pub impl @debug.Debug for Lifecycle with fn to_repr(self) {
  @debug.Repr::opaque_("Lifecycle", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Lifecycle with @debug.Debug::{to_repr}

///|
pub(open) trait IsLifecycle {
  fn as_lifecycle(Self) -> Lifecycle
}

///|
pub impl IsLifecycle for Lifecycle with fn as_lifecycle(self) {
  self
}

///|
pub extend Lifecycle with IsLifecycle::{as_lifecycle}

///|
pub impl @JavaLang.IsObject for Lifecycle with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Lifecycle with @JavaLang.IsObject::{as_object}

///|
let m_lifecycle__add_observer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/Lifecycle", b"addObserver", b"(Landroidx/lifecycle/LifecycleObserver;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/Lifecycle#addObserver(androidx.lifecycle.LifecycleObserver)>
pub fn[T : IsLifecycleObserver] Lifecycle::add_observer(
  self : Lifecycle,
  observer : T,
) -> Unit {
  m_lifecycle__add_observer.invoke_void_obj(
    self.0,
    observer.as_lifecycle_observer().as_jobject(),
  )
}

///|
let m_lifecycle__current_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/Lifecycle", b"getCurrentState", b"()Landroidx/lifecycle/Lifecycle$State;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/Lifecycle#getCurrentState()>
pub fn Lifecycle::current_state(self : Lifecycle) -> Lifecycle_State {
  let value = m_lifecycle__current_state.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Lifecycle_State::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Lifecycle_State::from_jobject(obj)
  }
}

///|
let m_lifecycle__current_state_flow : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/Lifecycle", b"getCurrentStateFlow", b"()Lkotlinx/coroutines/flow/StateFlow;",
  false,
)

///|
/// signature: ()Lkotlinx/coroutines/flow/StateFlow<Landroidx/lifecycle/Lifecycle$State;>;
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/Lifecycle#getCurrentStateFlow()>
pub fn Lifecycle::current_state_flow(
  self : Lifecycle,
) -> @KotlinxCoroutinesFlow.StateFlow[Lifecycle_State] {
  let value = m_lifecycle__current_state_flow.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @KotlinxCoroutinesFlow.StateFlow::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @KotlinxCoroutinesFlow.StateFlow::from_jobject(obj)
  }
}

///|
let m_lifecycle__internal_scope_ref : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/Lifecycle", b"getInternalScopeRef", b"()Landroidx/lifecycle/AtomicReference;",
  false,
)

///|
/// signature: ()Landroidx/lifecycle/AtomicReference<Ljava/lang/Object;>;
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/Lifecycle#getInternalScopeRef()>
pub fn Lifecycle::internal_scope_ref(
  self : Lifecycle,
) -> AtomicReference[@JavaLang.Object] {
  let value = m_lifecycle__internal_scope_ref.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      AtomicReference::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AtomicReference::from_jobject(obj)
  }
}

///|
let m_lifecycle__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/Lifecycle", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/Lifecycle#Lifecycle()>
pub fn Lifecycle::new() -> Lifecycle {
  let made = m_lifecycle__new.invoke_new_0()
  match made {
    Some(obj) => Lifecycle::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Lifecycle::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_lifecycle__remove_observer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/Lifecycle", b"removeObserver", b"(Landroidx/lifecycle/LifecycleObserver;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/Lifecycle#removeObserver(androidx.lifecycle.LifecycleObserver)>
pub fn[T : IsLifecycleObserver] Lifecycle::remove_observer(
  self : Lifecycle,
  observer : T,
) -> Unit {
  m_lifecycle__remove_observer.invoke_void_obj(
    self.0,
    observer.as_lifecycle_observer().as_jobject(),
  )
}

///|
let m_lifecycle__set_internal_scope_ref : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/Lifecycle", b"setInternalScopeRef", b"(Landroidx/lifecycle/AtomicReference;)V",
  false,
)

///|
/// signature: (Landroidx/lifecycle/AtomicReference<Ljava/lang/Object;>;)V
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/Lifecycle#setInternalScopeRef(androidx.lifecycle.AtomicReference)>
pub fn[T : IsAtomicReference] Lifecycle::set_internal_scope_ref(
  self : Lifecycle,
  arg0 : T,
) -> Unit {
  m_lifecycle__set_internal_scope_ref.invoke_void_obj(
    self.0,
    arg0.as_atomic_reference().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] Lifecycle::cast(obj : T) -> Lifecycle? {
  @JniRuntime.cast(obj.as_jobject())
}
