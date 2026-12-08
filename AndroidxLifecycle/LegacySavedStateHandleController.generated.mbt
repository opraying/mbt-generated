///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LegacySavedStateHandleController>
/// java: androidx.lifecycle.LegacySavedStateHandleController
pub struct LegacySavedStateHandleController(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LegacySavedStateHandleController with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LegacySavedStateHandleController with fn from_jobject(
  obj,
) {
  LegacySavedStateHandleController(obj)
}

///|
pub impl @JniRuntime.JavaObject for LegacySavedStateHandleController with fn static_class_name() {
  Some(b"androidx/lifecycle/LegacySavedStateHandleController")
}

///|
pub impl Eq for LegacySavedStateHandleController with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LegacySavedStateHandleController with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LegacySavedStateHandleController with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LegacySavedStateHandleController with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LegacySavedStateHandleController with Eq::{equal, not_equal}

///|
pub extend LegacySavedStateHandleController with Hash::{hash_combine, hash}

///|
pub extend LegacySavedStateHandleController with Show::{output, to_string}

///|
pub impl @debug.Debug for LegacySavedStateHandleController with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LegacySavedStateHandleController",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LegacySavedStateHandleController with @debug.Debug::{to_repr}

///|
pub(open) trait IsLegacySavedStateHandleController {
  fn as_legacy_saved_state_handle_controller(Self) -> LegacySavedStateHandleController
}

///|
pub impl IsLegacySavedStateHandleController for LegacySavedStateHandleController with fn as_legacy_saved_state_handle_controller(
  self,
) {
  self
}

///|
pub extend LegacySavedStateHandleController with IsLegacySavedStateHandleController::{
  as_legacy_saved_state_handle_controller,
}

///|
pub impl @JavaLang.IsObject for LegacySavedStateHandleController with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LegacySavedStateHandleController with @JavaLang.IsObject::{as_object}

///|
let f_legacy_saved_state_handle_controller__instance : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/lifecycle/LegacySavedStateHandleController", b"INSTANCE", b"Landroidx/lifecycle/LegacySavedStateHandleController;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LegacySavedStateHandleController#INSTANCE>
pub fn LegacySavedStateHandleController::get_instance() -> LegacySavedStateHandleController {
  match f_legacy_saved_state_handle_controller__instance.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      LegacySavedStateHandleController::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LegacySavedStateHandleController::from_jobject(obj)
  }
}

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LegacySavedStateHandleController#TAG_SAVED_STATE_HANDLE_CONTROLLER>
pub const LegacySavedStateHandleController_TAG_SAVED_STATE_HANDLE_CONTROLLER : String = "androidx.lifecycle.savedstate.vm.tag"

///|
let m_legacy_saved_state_handle_controller__attach_handle_if_needed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/LegacySavedStateHandleController", b"attachHandleIfNeeded",
  b"(Landroidx/lifecycle/ViewModel;Landroidx/savedstate/SavedStateRegistry;Landroidx/lifecycle/Lifecycle;)V",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LegacySavedStateHandleController#attachHandleIfNeeded(androidx.lifecycle.ViewModel,%20androidx.savedstate.SavedStateRegistry,%20androidx.lifecycle.Lifecycle)>
pub fn[
  T0 : IsViewModel,
  T1 : @AndroidxSavedstate.IsSavedStateRegistry,
  T2 : IsLifecycle,
] LegacySavedStateHandleController::attach_handle_if_needed(
  view_model : T0,
  registry : T1,
  lifecycle : T2,
) -> Unit {
  let args = m_legacy_saved_state_handle_controller__attach_handle_if_needed.borrow_args(
    3,
  )
  let held0 = view_model.as_view_model().as_jobject()
  args.set_obj(0, held0)
  let held1 = registry.as_saved_state_registry().as_jobject()
  args.set_obj(1, held1)
  let held2 = lifecycle.as_lifecycle().as_jobject()
  args.set_obj(2, held2)
  m_legacy_saved_state_handle_controller__attach_handle_if_needed.invoke_static_void(
    args,
  )
  m_legacy_saved_state_handle_controller__attach_handle_if_needed.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_legacy_saved_state_handle_controller__create : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/LegacySavedStateHandleController", b"create", b"(Landroidx/savedstate/SavedStateRegistry;Landroidx/lifecycle/Lifecycle;Ljava/lang/String;Landroid/os/Bundle;)Landroidx/lifecycle/SavedStateHandleController;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LegacySavedStateHandleController#create(androidx.savedstate.SavedStateRegistry,%20androidx.lifecycle.Lifecycle,%20java.lang.String,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidxSavedstate.IsSavedStateRegistry,
  T1 : IsLifecycle,
  T3 : @AndroidOs.IsBundle,
] LegacySavedStateHandleController::create(
  registry : T0,
  lifecycle : T1,
  key : String?,
  default_args : T3?,
) -> SavedStateHandleController {
  let args = m_legacy_saved_state_handle_controller__create.borrow_args(4)
  let held0 = registry.as_saved_state_registry().as_jobject()
  args.set_obj(0, held0)
  let held1 = lifecycle.as_lifecycle().as_jobject()
  args.set_obj(1, held1)
  args.set_string_opt(2, key)
  let held3 = match default_args {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(3, held3)
  let value = m_legacy_saved_state_handle_controller__create.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_legacy_saved_state_handle_controller__create.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  match value {
    None => {
      @JniRuntime.abort_null()
      SavedStateHandleController::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SavedStateHandleController::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] LegacySavedStateHandleController::cast(
  obj : T,
) -> LegacySavedStateHandleController? {
  @JniRuntime.cast(obj.as_jobject())
}
