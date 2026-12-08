///|
/// Builder for `LoadAction`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ActionBuilders.LoadAction.Builder>
/// java: androidx.wear.protolayout.ActionBuilders$LoadAction$Builder
pub struct ActionBuilders_LoadAction_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ActionBuilders_LoadAction_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActionBuilders_LoadAction_Builder with fn from_jobject(
  obj,
) {
  ActionBuilders_LoadAction_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActionBuilders_LoadAction_Builder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/ActionBuilders$LoadAction$Builder")
}

///|
pub impl Eq for ActionBuilders_LoadAction_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ActionBuilders_LoadAction_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActionBuilders_LoadAction_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActionBuilders_LoadAction_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActionBuilders_LoadAction_Builder with Eq::{equal, not_equal}

///|
pub extend ActionBuilders_LoadAction_Builder with Hash::{hash_combine, hash}

///|
pub extend ActionBuilders_LoadAction_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for ActionBuilders_LoadAction_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ActionBuilders_LoadAction_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActionBuilders_LoadAction_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsActionBuilders_LoadAction_Builder {
  fn as_action_builders_load_action_builder(Self) -> ActionBuilders_LoadAction_Builder
}

///|
pub impl IsActionBuilders_LoadAction_Builder for ActionBuilders_LoadAction_Builder with fn as_action_builders_load_action_builder(
  self,
) {
  self
}

///|
pub extend ActionBuilders_LoadAction_Builder with IsActionBuilders_LoadAction_Builder::{
  as_action_builders_load_action_builder,
}

///|
pub impl IsActionBuilders_Action_Builder for ActionBuilders_LoadAction_Builder with fn as_action_builders_action_builder(
  self,
) {
  ActionBuilders_Action_Builder::from_jobject(self.0)
}

///|
pub extend ActionBuilders_LoadAction_Builder with IsActionBuilders_Action_Builder::{
  as_action_builders_action_builder,
}

///|
pub impl @JavaLang.IsObject for ActionBuilders_LoadAction_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ActionBuilders_LoadAction_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_action_builders_load_action_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ActionBuilders$LoadAction$Builder", b"build", b"()Landroidx/wear/protolayout/ActionBuilders$LoadAction;",
  false,
)

///|
/// Builds an instance from accumulated values.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ActionBuilders.LoadAction.Builder#build()>
pub fn ActionBuilders_LoadAction_Builder::build(
  self : ActionBuilders_LoadAction_Builder,
) -> ActionBuilders_LoadAction {
  let value = m_action_builders_load_action_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ActionBuilders_LoadAction::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ActionBuilders_LoadAction::from_jobject(obj)
  }
}

///|
let m_action_builders_load_action_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ActionBuilders$LoadAction$Builder", b"<init>", b"()V",
  false,
)

///|
/// Creates an instance of `Builder`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ActionBuilders.LoadAction.Builder#Builder()>
pub fn ActionBuilders_LoadAction_Builder::new() -> ActionBuilders_LoadAction_Builder {
  let made = m_action_builders_load_action_builder__new.invoke_new_0()
  match made {
    Some(obj) => ActionBuilders_LoadAction_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ActionBuilders_LoadAction_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_action_builders_load_action_builder__set_request_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ActionBuilders$LoadAction$Builder", b"setRequestState",
  b"(Landroidx/wear/protolayout/StateBuilders$State;)Landroidx/wear/protolayout/ActionBuilders$LoadAction$Builder;",
  false,
)

///|
/// Sets the state to load the next layout with.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ActionBuilders.LoadAction.Builder#setRequestState(androidx.wear.protolayout.StateBuilders.State)>
pub fn[T : IsStateBuilders_State] ActionBuilders_LoadAction_Builder::set_request_state(
  self : ActionBuilders_LoadAction_Builder,
  request_state : T,
) -> ActionBuilders_LoadAction_Builder {
  let value = m_action_builders_load_action_builder__set_request_state.invoke_obj_obj(
    self.0,
    request_state.as_state_builders_state().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ActionBuilders_LoadAction_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ActionBuilders_LoadAction_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ActionBuilders_LoadAction_Builder::cast(
  obj : T,
) -> ActionBuilders_LoadAction_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
