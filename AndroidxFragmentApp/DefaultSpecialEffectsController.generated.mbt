///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DefaultSpecialEffectsController>
/// java: androidx.fragment.app.DefaultSpecialEffectsController
pub struct DefaultSpecialEffectsController(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DefaultSpecialEffectsController with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DefaultSpecialEffectsController with fn from_jobject(
  obj,
) {
  DefaultSpecialEffectsController(obj)
}

///|
pub impl @JniRuntime.JavaObject for DefaultSpecialEffectsController with fn static_class_name() {
  Some(b"androidx/fragment/app/DefaultSpecialEffectsController")
}

///|
pub impl Eq for DefaultSpecialEffectsController with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DefaultSpecialEffectsController with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DefaultSpecialEffectsController with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DefaultSpecialEffectsController with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DefaultSpecialEffectsController with Eq::{equal, not_equal}

///|
pub extend DefaultSpecialEffectsController with Hash::{hash_combine, hash}

///|
pub extend DefaultSpecialEffectsController with Show::{output, to_string}

///|
pub impl @debug.Debug for DefaultSpecialEffectsController with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DefaultSpecialEffectsController",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DefaultSpecialEffectsController with @debug.Debug::{to_repr}

///|
pub(open) trait IsDefaultSpecialEffectsController {
  fn as_default_special_effects_controller(Self) -> DefaultSpecialEffectsController
}

///|
pub impl IsDefaultSpecialEffectsController for DefaultSpecialEffectsController with fn as_default_special_effects_controller(
  self,
) {
  self
}

///|
pub extend DefaultSpecialEffectsController with IsDefaultSpecialEffectsController::{
  as_default_special_effects_controller,
}

///|
pub impl IsSpecialEffectsController for DefaultSpecialEffectsController with fn as_special_effects_controller(
  self,
) {
  SpecialEffectsController::from_jobject(self.0)
}

///|
pub extend DefaultSpecialEffectsController with IsSpecialEffectsController::{
  as_special_effects_controller,
}

///|
pub impl @JavaLang.IsObject for DefaultSpecialEffectsController with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DefaultSpecialEffectsController with @JavaLang.IsObject::{as_object}

///|
let m_default_special_effects_controller__collect_effects : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/DefaultSpecialEffectsController", b"collectEffects", b"(Ljava/util/List;Z)V",
  false,
)

///|
/// signature: (Ljava/util/List<+Landroidx/fragment/app/SpecialEffectsController$Operation;>;Z)V
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DefaultSpecialEffectsController#collectEffects(java.util.List,%20boolean)>
pub fn[T : @JavaUtil.IsList] DefaultSpecialEffectsController::collect_effects(
  self : DefaultSpecialEffectsController,
  operations : T,
  is_pop : Bool,
) -> Unit {
  let args = m_default_special_effects_controller__collect_effects.borrow_args(
    2,
  )
  let held0 = operations.as_list().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, is_pop)
  m_default_special_effects_controller__collect_effects.invoke_void(
    self.0,
    args,
  )
  m_default_special_effects_controller__collect_effects.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_default_special_effects_controller__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/DefaultSpecialEffectsController", b"<init>", b"(Landroid/view/ViewGroup;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DefaultSpecialEffectsController#DefaultSpecialEffectsController(android.view.ViewGroup)>
pub fn[T : @AndroidView.IsViewGroup] DefaultSpecialEffectsController::new(
  container : T,
) -> DefaultSpecialEffectsController {
  let made = m_default_special_effects_controller__new.invoke_new_obj(
    container.as_view_group().as_jobject(),
  )
  match made {
    Some(obj) => DefaultSpecialEffectsController::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DefaultSpecialEffectsController::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DefaultSpecialEffectsController::cast(
  obj : T,
) -> DefaultSpecialEffectsController? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/SpecialEffectsController#getContainer()>
pub fn DefaultSpecialEffectsController::container(
  self : DefaultSpecialEffectsController,
) -> @AndroidView.ViewGroup {
  self.as_special_effects_controller().container()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/SpecialEffectsController#updateOperationDirection(boolean)>
pub fn DefaultSpecialEffectsController::update_operation_direction(
  self : DefaultSpecialEffectsController,
  is_pop : Bool,
) -> Unit {
  self.as_special_effects_controller().update_operation_direction(is_pop)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/SpecialEffectsController#markPostponedState()>
pub fn DefaultSpecialEffectsController::mark_postponed_state(
  self : DefaultSpecialEffectsController,
) -> Unit {
  self.as_special_effects_controller().mark_postponed_state()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/SpecialEffectsController#isPendingExecute()>
pub fn DefaultSpecialEffectsController::is_pending_execute(
  self : DefaultSpecialEffectsController,
) -> Bool {
  self.as_special_effects_controller().is_pending_execute()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/SpecialEffectsController#forcePostponedExecutePendingOperations()>
pub fn DefaultSpecialEffectsController::force_postponed_execute_pending_operations(
  self : DefaultSpecialEffectsController,
) -> Unit {
  self
  .as_special_effects_controller()
  .force_postponed_execute_pending_operations()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/SpecialEffectsController#executePendingOperations()>
pub fn DefaultSpecialEffectsController::execute_pending_operations(
  self : DefaultSpecialEffectsController,
) -> Unit {
  self.as_special_effects_controller().execute_pending_operations()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/SpecialEffectsController#forceCompleteAllOperations()>
pub fn DefaultSpecialEffectsController::force_complete_all_operations(
  self : DefaultSpecialEffectsController,
) -> Unit {
  self.as_special_effects_controller().force_complete_all_operations()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/SpecialEffectsController#processProgress(androidx.activity.BackEventCompat)>
pub fn[T : @AndroidxActivity.IsBackEventCompat] DefaultSpecialEffectsController::process_progress(
  self : DefaultSpecialEffectsController,
  back_event : T,
) -> Unit {
  self.as_special_effects_controller().process_progress(back_event)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/SpecialEffectsController#completeBack()>
pub fn DefaultSpecialEffectsController::complete_back(
  self : DefaultSpecialEffectsController,
) -> Unit {
  self.as_special_effects_controller().complete_back()
}
