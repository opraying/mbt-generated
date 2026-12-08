///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/SpecialEffectsController.Operation>
/// java: androidx.fragment.app.SpecialEffectsController$Operation
pub struct SpecialEffectsController_Operation(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SpecialEffectsController_Operation with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SpecialEffectsController_Operation with fn from_jobject(
  obj,
) {
  SpecialEffectsController_Operation(obj)
}

///|
pub impl @JniRuntime.JavaObject for SpecialEffectsController_Operation with fn static_class_name() {
  Some(b"androidx/fragment/app/SpecialEffectsController$Operation")
}

///|
pub impl Eq for SpecialEffectsController_Operation with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SpecialEffectsController_Operation with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SpecialEffectsController_Operation with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SpecialEffectsController_Operation with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SpecialEffectsController_Operation with Eq::{equal, not_equal}

///|
pub extend SpecialEffectsController_Operation with Hash::{hash_combine, hash}

///|
pub extend SpecialEffectsController_Operation with Show::{output, to_string}

///|
pub impl @debug.Debug for SpecialEffectsController_Operation with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "SpecialEffectsController_Operation",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SpecialEffectsController_Operation with @debug.Debug::{to_repr}

///|
pub(open) trait IsSpecialEffectsController_Operation {
  fn as_special_effects_controller_operation(Self) -> SpecialEffectsController_Operation
}

///|
pub impl IsSpecialEffectsController_Operation for SpecialEffectsController_Operation with fn as_special_effects_controller_operation(
  self,
) {
  self
}

///|
pub extend SpecialEffectsController_Operation with IsSpecialEffectsController_Operation::{
  as_special_effects_controller_operation,
}

///|
pub impl @JavaLang.IsObject for SpecialEffectsController_Operation with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SpecialEffectsController_Operation with @JavaLang.IsObject::{
  as_object,
}

///|
let m_special_effects_controller_operation__add_completion_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/SpecialEffectsController$Operation", b"addCompletionListener",
  b"(Ljava/lang/Runnable;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/SpecialEffectsController.Operation#addCompletionListener(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] SpecialEffectsController_Operation::add_completion_listener(
  self : SpecialEffectsController_Operation,
  listener : T,
) -> Unit {
  m_special_effects_controller_operation__add_completion_listener.invoke_void_obj(
    self.0,
    listener.as_runnable().as_jobject(),
  )
}

///|
let m_special_effects_controller_operation__add_effect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/SpecialEffectsController$Operation", b"addEffect", b"(Landroidx/fragment/app/SpecialEffectsController$Effect;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/SpecialEffectsController.Operation#addEffect(androidx.fragment.app.SpecialEffectsController.Effect)>
pub fn[T : IsSpecialEffectsController_Effect] SpecialEffectsController_Operation::add_effect(
  self : SpecialEffectsController_Operation,
  effect : T,
) -> Unit {
  m_special_effects_controller_operation__add_effect.invoke_void_obj(
    self.0,
    effect.as_special_effects_controller_effect().as_jobject(),
  )
}

///|
let m_special_effects_controller_operation__cancel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/SpecialEffectsController$Operation", b"cancel", b"(Landroid/view/ViewGroup;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/SpecialEffectsController.Operation#cancel(android.view.ViewGroup)>
pub fn[T : @AndroidView.IsViewGroup] SpecialEffectsController_Operation::cancel(
  self : SpecialEffectsController_Operation,
  container : T,
) -> Unit {
  m_special_effects_controller_operation__cancel.invoke_void_obj(
    self.0,
    container.as_view_group().as_jobject(),
  )
}

///|
let m_special_effects_controller_operation__complete_effect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/SpecialEffectsController$Operation", b"completeEffect",
  b"(Landroidx/fragment/app/SpecialEffectsController$Effect;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/SpecialEffectsController.Operation#completeEffect(androidx.fragment.app.SpecialEffectsController.Effect)>
pub fn[T : IsSpecialEffectsController_Effect] SpecialEffectsController_Operation::complete_effect(
  self : SpecialEffectsController_Operation,
  effect : T,
) -> Unit {
  m_special_effects_controller_operation__complete_effect.invoke_void_obj(
    self.0,
    effect.as_special_effects_controller_effect().as_jobject(),
  )
}

///|
let m_special_effects_controller_operation__final_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/SpecialEffectsController$Operation", b"getFinalState",
  b"()Landroidx/fragment/app/SpecialEffectsController$Operation$State;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/SpecialEffectsController.Operation#getFinalState()>
pub fn SpecialEffectsController_Operation::final_state(
  self : SpecialEffectsController_Operation,
) -> SpecialEffectsController_Operation_State {
  let value = m_special_effects_controller_operation__final_state.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      SpecialEffectsController_Operation_State::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => SpecialEffectsController_Operation_State::from_jobject(obj)
  }
}

///|
let m_special_effects_controller_operation__fragment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/SpecialEffectsController$Operation", b"getFragment", b"()Landroidx/fragment/app/Fragment;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/SpecialEffectsController.Operation#getFragment()>
pub fn SpecialEffectsController_Operation::fragment(
  self : SpecialEffectsController_Operation,
) -> Fragment {
  let value = m_special_effects_controller_operation__fragment.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Fragment::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Fragment::from_jobject(obj)
  }
}

///|
let m_special_effects_controller_operation__is_awaiting_container_changes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/SpecialEffectsController$Operation", b"isAwaitingContainerChanges",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/SpecialEffectsController.Operation#isAwaitingContainerChanges()>
pub fn SpecialEffectsController_Operation::is_awaiting_container_changes(
  self : SpecialEffectsController_Operation,
) -> Bool {
  let value = m_special_effects_controller_operation__is_awaiting_container_changes.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_special_effects_controller_operation__is_canceled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/SpecialEffectsController$Operation", b"isCanceled", b"()Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/SpecialEffectsController.Operation#isCanceled()>
pub fn SpecialEffectsController_Operation::is_canceled(
  self : SpecialEffectsController_Operation,
) -> Bool {
  let value = m_special_effects_controller_operation__is_canceled.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_special_effects_controller_operation__is_complete : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/SpecialEffectsController$Operation", b"isComplete", b"()Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/SpecialEffectsController.Operation#isComplete()>
pub fn SpecialEffectsController_Operation::is_complete(
  self : SpecialEffectsController_Operation,
) -> Bool {
  let value = m_special_effects_controller_operation__is_complete.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_special_effects_controller_operation__is_seeking : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/SpecialEffectsController$Operation", b"isSeeking", b"()Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/SpecialEffectsController.Operation#isSeeking()>
pub fn SpecialEffectsController_Operation::is_seeking(
  self : SpecialEffectsController_Operation,
) -> Bool {
  let value = m_special_effects_controller_operation__is_seeking.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_special_effects_controller_operation__is_started : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/SpecialEffectsController$Operation", b"isStarted", b"()Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/SpecialEffectsController.Operation#isStarted()>
pub fn SpecialEffectsController_Operation::is_started(
  self : SpecialEffectsController_Operation,
) -> Bool {
  let value = m_special_effects_controller_operation__is_started.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_special_effects_controller_operation__lifecycle_impact : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/SpecialEffectsController$Operation", b"getLifecycleImpact",
  b"()Landroidx/fragment/app/SpecialEffectsController$Operation$LifecycleImpact;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/SpecialEffectsController.Operation#getLifecycleImpact()>
pub fn SpecialEffectsController_Operation::lifecycle_impact(
  self : SpecialEffectsController_Operation,
) -> SpecialEffectsController_Operation_LifecycleImpact {
  let value = m_special_effects_controller_operation__lifecycle_impact.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      SpecialEffectsController_Operation_LifecycleImpact::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      SpecialEffectsController_Operation_LifecycleImpact::from_jobject(obj)
  }
}

///|
let m_special_effects_controller_operation__merge_with : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/SpecialEffectsController$Operation", b"mergeWith", b"(Landroidx/fragment/app/SpecialEffectsController$Operation$State;Landroidx/fragment/app/SpecialEffectsController$Operation$LifecycleImpact;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/SpecialEffectsController.Operation#mergeWith(androidx.fragment.app.SpecialEffectsController.Operation.State,%20androidx.fragment.app.SpecialEffectsController.Operation.LifecycleImpact)>
pub fn[
  T0 : IsSpecialEffectsController_Operation_State,
  T1 : IsSpecialEffectsController_Operation_LifecycleImpact,
] SpecialEffectsController_Operation::merge_with(
  self : SpecialEffectsController_Operation,
  final_state : T0,
  lifecycle_impact : T1,
) -> Unit {
  m_special_effects_controller_operation__merge_with.invoke_void_obj_obj(
    self.0,
    final_state.as_special_effects_controller_operation_state().as_jobject(),
    lifecycle_impact
    .as_special_effects_controller_operation_lifecycle_impact()
    .as_jobject(),
  )
}

///|
let m_special_effects_controller_operation__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/SpecialEffectsController$Operation", b"<init>", b"(Landroidx/fragment/app/SpecialEffectsController$Operation$State;Landroidx/fragment/app/SpecialEffectsController$Operation$LifecycleImpact;Landroidx/fragment/app/Fragment;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/SpecialEffectsController.Operation#Operation(androidx.fragment.app.SpecialEffectsController.Operation.State,%20androidx.fragment.app.SpecialEffectsController.Operation.LifecycleImpact,%20androidx.fragment.app.Fragment)>
pub fn[
  T0 : IsSpecialEffectsController_Operation_State,
  T1 : IsSpecialEffectsController_Operation_LifecycleImpact,
  T2 : IsFragment,
] SpecialEffectsController_Operation::new(
  final_state : T0,
  lifecycle_impact : T1,
  fragment : T2,
) -> SpecialEffectsController_Operation {
  let args = m_special_effects_controller_operation__new.borrow_args(3)
  let held0 = final_state
    .as_special_effects_controller_operation_state()
    .as_jobject()
  args.set_obj(0, held0)
  let held1 = lifecycle_impact
    .as_special_effects_controller_operation_lifecycle_impact()
    .as_jobject()
  args.set_obj(1, held1)
  let held2 = fragment.as_fragment().as_jobject()
  args.set_obj(2, held2)
  let made = m_special_effects_controller_operation__new.invoke_new(args)
  m_special_effects_controller_operation__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => SpecialEffectsController_Operation::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SpecialEffectsController_Operation::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_special_effects_controller_operation__on_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/SpecialEffectsController$Operation", b"onStart", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/SpecialEffectsController.Operation#onStart()>
pub fn SpecialEffectsController_Operation::on_start(
  self : SpecialEffectsController_Operation,
) -> Unit {
  m_special_effects_controller_operation__on_start.invoke_void_0(self.0)
}

///|
let m_special_effects_controller_operation__set_awaiting_container_changes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/SpecialEffectsController$Operation", b"setAwaitingContainerChanges",
  b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/SpecialEffectsController.Operation#setAwaitingContainerChanges(boolean)>
pub fn SpecialEffectsController_Operation::set_awaiting_container_changes(
  self : SpecialEffectsController_Operation,
  arg0 : Bool,
) -> Unit {
  m_special_effects_controller_operation__set_awaiting_container_changes.invoke_void_bool(
    self.0,
    arg0,
  )
}

///|
let m_special_effects_controller_operation__set_final_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/SpecialEffectsController$Operation", b"setFinalState",
  b"(Landroidx/fragment/app/SpecialEffectsController$Operation$State;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/SpecialEffectsController.Operation#setFinalState(androidx.fragment.app.SpecialEffectsController.Operation.State)>
pub fn[T : IsSpecialEffectsController_Operation_State] SpecialEffectsController_Operation::set_final_state(
  self : SpecialEffectsController_Operation,
  arg0 : T,
) -> Unit {
  m_special_effects_controller_operation__set_final_state.invoke_void_obj(
    self.0,
    arg0.as_special_effects_controller_operation_state().as_jobject(),
  )
}

///|
let m_special_effects_controller_operation__set_lifecycle_impact : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/SpecialEffectsController$Operation", b"setLifecycleImpact",
  b"(Landroidx/fragment/app/SpecialEffectsController$Operation$LifecycleImpact;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/SpecialEffectsController.Operation#setLifecycleImpact(androidx.fragment.app.SpecialEffectsController.Operation.LifecycleImpact)>
pub fn[T : IsSpecialEffectsController_Operation_LifecycleImpact] SpecialEffectsController_Operation::set_lifecycle_impact(
  self : SpecialEffectsController_Operation,
  arg0 : T,
) -> Unit {
  m_special_effects_controller_operation__set_lifecycle_impact.invoke_void_obj(
    self.0,
    arg0.as_special_effects_controller_operation_lifecycle_impact().as_jobject(),
  )
}

///|
let m_special_effects_controller_operation__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/SpecialEffectsController$Operation", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/SpecialEffectsController.Operation#toString()>
pub fn SpecialEffectsController_Operation::to_string_(
  self : SpecialEffectsController_Operation,
) -> String {
  let value = m_special_effects_controller_operation__to_string_.invoke_string_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] SpecialEffectsController_Operation::cast(
  obj : T,
) -> SpecialEffectsController_Operation? {
  @JniRuntime.cast(obj.as_jobject())
}
