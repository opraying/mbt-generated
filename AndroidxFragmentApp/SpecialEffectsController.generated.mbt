///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/SpecialEffectsController>
/// java: androidx.fragment.app.SpecialEffectsController
pub struct SpecialEffectsController(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SpecialEffectsController with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SpecialEffectsController with fn from_jobject(
  obj,
) {
  SpecialEffectsController(obj)
}

///|
pub impl @JniRuntime.JavaObject for SpecialEffectsController with fn static_class_name() {
  Some(b"androidx/fragment/app/SpecialEffectsController")
}

///|
pub impl Eq for SpecialEffectsController with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SpecialEffectsController with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SpecialEffectsController with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SpecialEffectsController with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SpecialEffectsController with Eq::{equal, not_equal}

///|
pub extend SpecialEffectsController with Hash::{hash_combine, hash}

///|
pub extend SpecialEffectsController with Show::{output, to_string}

///|
pub impl @debug.Debug for SpecialEffectsController with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SpecialEffectsController",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SpecialEffectsController with @debug.Debug::{to_repr}

///|
pub(open) trait IsSpecialEffectsController {
  fn as_special_effects_controller(Self) -> SpecialEffectsController
}

///|
pub impl IsSpecialEffectsController for SpecialEffectsController with fn as_special_effects_controller(
  self,
) {
  self
}

///|
pub extend SpecialEffectsController with IsSpecialEffectsController::{
  as_special_effects_controller,
}

///|
pub impl @JavaLang.IsObject for SpecialEffectsController with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SpecialEffectsController with @JavaLang.IsObject::{as_object}

///|
let f_special_effects_controller__companion : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/fragment/app/SpecialEffectsController", b"Companion", b"Landroidx/fragment/app/SpecialEffectsController$Companion;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/SpecialEffectsController#Companion>
pub fn SpecialEffectsController::get_companion() -> SpecialEffectsController_Companion {
  match f_special_effects_controller__companion.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      SpecialEffectsController_Companion::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => SpecialEffectsController_Companion::from_jobject(obj)
  }
}

///|
let m_special_effects_controller__collect_effects : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/SpecialEffectsController", b"collectEffects", b"(Ljava/util/List;Z)V",
  false,
)

///|
/// signature: (Ljava/util/List<Landroidx/fragment/app/SpecialEffectsController$Operation;>;Z)V
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/SpecialEffectsController#collectEffects(java.util.List,%20boolean)>
pub fn[T : @JavaUtil.IsList] SpecialEffectsController::collect_effects(
  self : SpecialEffectsController,
  operations : T,
  isPop : Bool,
) -> Unit {
  let args = m_special_effects_controller__collect_effects.borrow_args(2)
  let held0 = operations.as_list().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, isPop)
  m_special_effects_controller__collect_effects.invoke_void(self.0, args)
  m_special_effects_controller__collect_effects.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_special_effects_controller__complete_back : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/SpecialEffectsController", b"completeBack", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/SpecialEffectsController#completeBack()>
pub fn SpecialEffectsController::complete_back(
  self : SpecialEffectsController,
) -> Unit {
  m_special_effects_controller__complete_back.invoke_void_0(self.0)
}

///|
let m_special_effects_controller__container : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/SpecialEffectsController", b"getContainer", b"()Landroid/view/ViewGroup;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/SpecialEffectsController#getContainer()>
pub fn SpecialEffectsController::container(
  self : SpecialEffectsController,
) -> @AndroidView.ViewGroup {
  let value = m_special_effects_controller__container.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidView.ViewGroup::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidView.ViewGroup::from_jobject(obj)
  }
}

///|
let m_special_effects_controller__execute_pending_operations : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/SpecialEffectsController", b"executePendingOperations",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/SpecialEffectsController#executePendingOperations()>
pub fn SpecialEffectsController::execute_pending_operations(
  self : SpecialEffectsController,
) -> Unit {
  m_special_effects_controller__execute_pending_operations.invoke_void_0(self.0)
}

///|
let m_special_effects_controller__force_complete_all_operations : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/SpecialEffectsController", b"forceCompleteAllOperations",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/SpecialEffectsController#forceCompleteAllOperations()>
pub fn SpecialEffectsController::force_complete_all_operations(
  self : SpecialEffectsController,
) -> Unit {
  m_special_effects_controller__force_complete_all_operations.invoke_void_0(
    self.0,
  )
}

///|
let m_special_effects_controller__force_postponed_execute_pending_operations : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/SpecialEffectsController", b"forcePostponedExecutePendingOperations",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/SpecialEffectsController#forcePostponedExecutePendingOperations()>
pub fn SpecialEffectsController::force_postponed_execute_pending_operations(
  self : SpecialEffectsController,
) -> Unit {
  m_special_effects_controller__force_postponed_execute_pending_operations.invoke_void_0(
    self.0,
  )
}

///|
let m_special_effects_controller__get_or_create_controller : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/SpecialEffectsController", b"getOrCreateController", b"(Landroid/view/ViewGroup;Landroidx/fragment/app/FragmentManager;)Landroidx/fragment/app/SpecialEffectsController;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/SpecialEffectsController#getOrCreateController(android.view.ViewGroup,%20androidx.fragment.app.FragmentManager)>
pub fn[T0 : @AndroidView.IsViewGroup, T1 : IsFragmentManager] SpecialEffectsController::get_or_create_controller(
  container : T0,
  fragment_manager : T1,
) -> SpecialEffectsController {
  let args = m_special_effects_controller__get_or_create_controller.borrow_args(
    2,
  )
  let held0 = container.as_view_group().as_jobject()
  args.set_obj(0, held0)
  let held1 = fragment_manager.as_fragment_manager().as_jobject()
  args.set_obj(1, held1)
  let value = m_special_effects_controller__get_or_create_controller.invoke_static_obj(
    args,
  )
  m_special_effects_controller__get_or_create_controller.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      SpecialEffectsController::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SpecialEffectsController::from_jobject(obj)
  }
}

///|
let m_special_effects_controller__is_pending_execute : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/SpecialEffectsController", b"isPendingExecute", b"()Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/SpecialEffectsController#isPendingExecute()>
pub fn SpecialEffectsController::is_pending_execute(
  self : SpecialEffectsController,
) -> Bool {
  let value = m_special_effects_controller__is_pending_execute.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_special_effects_controller__mark_postponed_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/SpecialEffectsController", b"markPostponedState", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/SpecialEffectsController#markPostponedState()>
pub fn SpecialEffectsController::mark_postponed_state(
  self : SpecialEffectsController,
) -> Unit {
  m_special_effects_controller__mark_postponed_state.invoke_void_0(self.0)
}

///|
let m_special_effects_controller__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/SpecialEffectsController", b"<init>", b"(Landroid/view/ViewGroup;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/SpecialEffectsController#SpecialEffectsController(android.view.ViewGroup)>
pub fn[T : @AndroidView.IsViewGroup] SpecialEffectsController::new(
  container : T,
) -> SpecialEffectsController {
  let made = m_special_effects_controller__new.invoke_new_obj(
    container.as_view_group().as_jobject(),
  )
  match made {
    Some(obj) => SpecialEffectsController::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SpecialEffectsController::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_special_effects_controller__process_progress : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/SpecialEffectsController", b"processProgress", b"(Landroidx/activity/BackEventCompat;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/SpecialEffectsController#processProgress(androidx.activity.BackEventCompat)>
pub fn[T : @AndroidxActivity.IsBackEventCompat] SpecialEffectsController::process_progress(
  self : SpecialEffectsController,
  back_event : T,
) -> Unit {
  m_special_effects_controller__process_progress.invoke_void_obj(
    self.0,
    back_event.as_back_event_compat().as_jobject(),
  )
}

///|
let m_special_effects_controller__update_operation_direction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/SpecialEffectsController", b"updateOperationDirection",
  b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/SpecialEffectsController#updateOperationDirection(boolean)>
pub fn SpecialEffectsController::update_operation_direction(
  self : SpecialEffectsController,
  is_pop : Bool,
) -> Unit {
  m_special_effects_controller__update_operation_direction.invoke_void_bool(
    self.0,
    is_pop,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] SpecialEffectsController::cast(
  obj : T,
) -> SpecialEffectsController? {
  @JniRuntime.cast(obj.as_jobject())
}
