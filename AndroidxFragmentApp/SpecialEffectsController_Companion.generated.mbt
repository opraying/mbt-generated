/// Docs: <https://developer.android.com/reference/androidx/fragment/app/SpecialEffectsController.Companion>
/// java: androidx.fragment.app.SpecialEffectsController$Companion
pub struct SpecialEffectsController_Companion(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for SpecialEffectsController_Companion with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for SpecialEffectsController_Companion with from_jobject(obj) {
  SpecialEffectsController_Companion(obj)
}

pub impl @JniRuntime.JavaObject for SpecialEffectsController_Companion with static_class_name() {
  Some(b"androidx/fragment/app/SpecialEffectsController$Companion")
}

pub impl Eq for SpecialEffectsController_Companion with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for SpecialEffectsController_Companion with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for SpecialEffectsController_Companion with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend SpecialEffectsController_Companion with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend SpecialEffectsController_Companion with Eq::{equal, not_equal}

pub extend SpecialEffectsController_Companion with Hash::{hash_combine, hash}

pub extend SpecialEffectsController_Companion with Show::{output, to_string}

pub impl @debug.Debug for SpecialEffectsController_Companion with to_repr(self) {
  @debug.Repr::opaque_("SpecialEffectsController_Companion", @debug.Repr::literal(self.0.to_string()))
}

pub extend SpecialEffectsController_Companion with @debug.Debug::{to_repr}

pub(open) trait IsSpecialEffectsController_Companion {
  as_special_effects_controller_companion(Self) -> SpecialEffectsController_Companion
}

pub impl IsSpecialEffectsController_Companion for SpecialEffectsController_Companion with as_special_effects_controller_companion(self) {
  self
}

pub extend SpecialEffectsController_Companion with IsSpecialEffectsController_Companion::{as_special_effects_controller_companion}

pub impl @JavaLang.IsObject for SpecialEffectsController_Companion with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend SpecialEffectsController_Companion with @JavaLang.IsObject::{as_object}

let m_special_effects_controller_companion__get_or_create_controller : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/fragment/app/SpecialEffectsController$Companion", b"getOrCreateController", b"(Landroid/view/ViewGroup;Landroidx/fragment/app/FragmentManager;)Landroidx/fragment/app/SpecialEffectsController;", false)
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/SpecialEffectsController.Companion#getOrCreateController(android.view.ViewGroup,%20androidx.fragment.app.FragmentManager)>
pub fn[T0 : @AndroidView.IsViewGroup, T1 : IsFragmentManager] SpecialEffectsController_Companion::get_or_create_controller(self : SpecialEffectsController_Companion, container : T0, fragment_manager : T1) -> SpecialEffectsController {
  let args = m_special_effects_controller_companion__get_or_create_controller.borrow_args(2)
  let held0 = container.as_view_group().as_jobject()
  args.set_obj(0, held0)
  let held1 = fragment_manager.as_fragment_manager().as_jobject()
  args.set_obj(1, held1)
  let value = m_special_effects_controller_companion__get_or_create_controller.invoke_obj(self.0, args)
  m_special_effects_controller_companion__get_or_create_controller.release_args()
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

pub fn[T : @JniRuntime.JavaObject] SpecialEffectsController_Companion::cast(obj : T) -> SpecialEffectsController_Companion? {
  @JniRuntime.cast(obj.as_jobject())
}

