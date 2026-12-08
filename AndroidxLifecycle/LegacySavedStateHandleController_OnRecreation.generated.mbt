///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LegacySavedStateHandleController.OnRecreation>
/// java: androidx.lifecycle.LegacySavedStateHandleController$OnRecreation
pub struct LegacySavedStateHandleController_OnRecreation(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LegacySavedStateHandleController_OnRecreation with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LegacySavedStateHandleController_OnRecreation with fn from_jobject(
  obj,
) {
  LegacySavedStateHandleController_OnRecreation(obj)
}

///|
pub impl @JniRuntime.JavaObject for LegacySavedStateHandleController_OnRecreation with fn static_class_name() {
  Some(b"androidx/lifecycle/LegacySavedStateHandleController$OnRecreation")
}

///|
pub impl Eq for LegacySavedStateHandleController_OnRecreation with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for LegacySavedStateHandleController_OnRecreation with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LegacySavedStateHandleController_OnRecreation with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LegacySavedStateHandleController_OnRecreation with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LegacySavedStateHandleController_OnRecreation with Eq::{
  equal,
  not_equal,
}

///|
pub extend LegacySavedStateHandleController_OnRecreation with Hash::{
  hash_combine,
  hash,
}

///|
pub extend LegacySavedStateHandleController_OnRecreation with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for LegacySavedStateHandleController_OnRecreation with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LegacySavedStateHandleController_OnRecreation",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LegacySavedStateHandleController_OnRecreation with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsLegacySavedStateHandleController_OnRecreation {
  fn as_legacy_saved_state_handle_controller_on_recreation(Self) -> LegacySavedStateHandleController_OnRecreation
}

///|
pub impl IsLegacySavedStateHandleController_OnRecreation for LegacySavedStateHandleController_OnRecreation with fn as_legacy_saved_state_handle_controller_on_recreation(
  self,
) {
  self
}

///|
pub extend LegacySavedStateHandleController_OnRecreation with IsLegacySavedStateHandleController_OnRecreation::{
  as_legacy_saved_state_handle_controller_on_recreation,
}

///|
pub impl @AndroidxSavedstate.IsSavedStateRegistry_AutoRecreated for LegacySavedStateHandleController_OnRecreation with fn as_saved_state_registry_auto_recreated(
  self,
) {
  @AndroidxSavedstate.SavedStateRegistry_AutoRecreated::from_jobject(self.0)
}

///|
pub extend LegacySavedStateHandleController_OnRecreation with @AndroidxSavedstate.IsSavedStateRegistry_AutoRecreated::{
  as_saved_state_registry_auto_recreated,
}

///|
pub impl @JavaLang.IsObject for LegacySavedStateHandleController_OnRecreation with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LegacySavedStateHandleController_OnRecreation with @JavaLang.IsObject::{
  as_object,
}

///|
let m_legacy_saved_state_handle_controller_on_recreation__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/LegacySavedStateHandleController$OnRecreation", b"<init>",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LegacySavedStateHandleController.OnRecreation#OnRecreation()>
pub fn LegacySavedStateHandleController_OnRecreation::new() -> LegacySavedStateHandleController_OnRecreation {
  let made = m_legacy_saved_state_handle_controller_on_recreation__new.invoke_new_0()
  match made {
    Some(obj) =>
      LegacySavedStateHandleController_OnRecreation::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LegacySavedStateHandleController_OnRecreation::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_legacy_saved_state_handle_controller_on_recreation__on_recreated : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/LegacySavedStateHandleController$OnRecreation", b"onRecreated",
  b"(Landroidx/savedstate/SavedStateRegistryOwner;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LegacySavedStateHandleController.OnRecreation#onRecreated(androidx.savedstate.SavedStateRegistryOwner)>
pub fn[T : @AndroidxSavedstate.IsSavedStateRegistryOwner] LegacySavedStateHandleController_OnRecreation::on_recreated(
  self : LegacySavedStateHandleController_OnRecreation,
  owner : T,
) -> Unit {
  m_legacy_saved_state_handle_controller_on_recreation__on_recreated.invoke_void_obj(
    self.0,
    owner.as_saved_state_registry_owner().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] LegacySavedStateHandleController_OnRecreation::cast(
  obj : T,
) -> LegacySavedStateHandleController_OnRecreation? {
  @JniRuntime.cast(obj.as_jobject())
}
