///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/SpecialEffectsController.Operation.State.Companion>
/// java: androidx.fragment.app.SpecialEffectsController$Operation$State$Companion
pub struct SpecialEffectsController_Operation_State_Companion(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for SpecialEffectsController_Operation_State_Companion with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SpecialEffectsController_Operation_State_Companion with fn from_jobject(
  obj,
) {
  SpecialEffectsController_Operation_State_Companion(obj)
}

///|
pub impl @JniRuntime.JavaObject for SpecialEffectsController_Operation_State_Companion with fn static_class_name() {
  Some(
    b"androidx/fragment/app/SpecialEffectsController$Operation$State$Companion",
  )
}

///|
pub impl Eq for SpecialEffectsController_Operation_State_Companion with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for SpecialEffectsController_Operation_State_Companion with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SpecialEffectsController_Operation_State_Companion with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SpecialEffectsController_Operation_State_Companion with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SpecialEffectsController_Operation_State_Companion with Eq::{
  equal,
  not_equal,
}

///|
pub extend SpecialEffectsController_Operation_State_Companion with Hash::{
  hash_combine,
  hash,
}

///|
pub extend SpecialEffectsController_Operation_State_Companion with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for SpecialEffectsController_Operation_State_Companion with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "SpecialEffectsController_Operation_State_Companion",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SpecialEffectsController_Operation_State_Companion with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsSpecialEffectsController_Operation_State_Companion {
  fn as_special_effects_controller_operation_state_companion(Self) -> SpecialEffectsController_Operation_State_Companion
}

///|
pub impl IsSpecialEffectsController_Operation_State_Companion for SpecialEffectsController_Operation_State_Companion with fn as_special_effects_controller_operation_state_companion(
  self,
) {
  self
}

///|
pub extend SpecialEffectsController_Operation_State_Companion with IsSpecialEffectsController_Operation_State_Companion::{
  as_special_effects_controller_operation_state_companion,
}

///|
pub impl @JavaLang.IsObject for SpecialEffectsController_Operation_State_Companion with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SpecialEffectsController_Operation_State_Companion with @JavaLang.IsObject::{
  as_object,
}

///|
let m_special_effects_controller_operation_state_companion__as_operation_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/SpecialEffectsController$Operation$State$Companion", b"asOperationState",
  b"(Landroid/view/View;)Landroidx/fragment/app/SpecialEffectsController$Operation$State;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/SpecialEffectsController.Operation.State.Companion#asOperationState(android.view.View)>
pub fn[T : @AndroidView.IsView] SpecialEffectsController_Operation_State_Companion::as_operation_state(
  self : SpecialEffectsController_Operation_State_Companion,
  receiver : T,
) -> SpecialEffectsController_Operation_State {
  let value = m_special_effects_controller_operation_state_companion__as_operation_state.invoke_obj_obj(
    self.0,
    receiver.as_view().as_jobject(),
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
let m_special_effects_controller_operation_state_companion__from : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/SpecialEffectsController$Operation$State$Companion", b"from",
  b"(I)Landroidx/fragment/app/SpecialEffectsController$Operation$State;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/SpecialEffectsController.Operation.State.Companion#from(int)>
pub fn SpecialEffectsController_Operation_State_Companion::from(
  self : SpecialEffectsController_Operation_State_Companion,
  visibility : Int32,
) -> SpecialEffectsController_Operation_State {
  let value = m_special_effects_controller_operation_state_companion__from.invoke_obj_i32(
    self.0,
    visibility,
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
pub fn[T : @JniRuntime.JavaObject] SpecialEffectsController_Operation_State_Companion::cast(
  obj : T,
) -> SpecialEffectsController_Operation_State_Companion? {
  @JniRuntime.cast(obj.as_jobject())
}
