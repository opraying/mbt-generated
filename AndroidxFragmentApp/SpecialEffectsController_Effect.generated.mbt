///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/SpecialEffectsController.Effect>
/// java: androidx.fragment.app.SpecialEffectsController$Effect
pub struct SpecialEffectsController_Effect(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SpecialEffectsController_Effect with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SpecialEffectsController_Effect with fn from_jobject(
  obj,
) {
  SpecialEffectsController_Effect(obj)
}

///|
pub impl @JniRuntime.JavaObject for SpecialEffectsController_Effect with fn static_class_name() {
  Some(b"androidx/fragment/app/SpecialEffectsController$Effect")
}

///|
pub impl Eq for SpecialEffectsController_Effect with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SpecialEffectsController_Effect with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SpecialEffectsController_Effect with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SpecialEffectsController_Effect with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SpecialEffectsController_Effect with Eq::{equal, not_equal}

///|
pub extend SpecialEffectsController_Effect with Hash::{hash_combine, hash}

///|
pub extend SpecialEffectsController_Effect with Show::{output, to_string}

///|
pub impl @debug.Debug for SpecialEffectsController_Effect with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SpecialEffectsController_Effect",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SpecialEffectsController_Effect with @debug.Debug::{to_repr}

///|
pub(open) trait IsSpecialEffectsController_Effect {
  fn as_special_effects_controller_effect(Self) -> SpecialEffectsController_Effect
}

///|
pub impl IsSpecialEffectsController_Effect for SpecialEffectsController_Effect with fn as_special_effects_controller_effect(
  self,
) {
  self
}

///|
pub extend SpecialEffectsController_Effect with IsSpecialEffectsController_Effect::{
  as_special_effects_controller_effect,
}

///|
pub impl @JavaLang.IsObject for SpecialEffectsController_Effect with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SpecialEffectsController_Effect with @JavaLang.IsObject::{as_object}

///|
let m_special_effects_controller_effect__cancel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/SpecialEffectsController$Effect", b"cancel", b"(Landroid/view/ViewGroup;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/SpecialEffectsController.Effect#cancel(android.view.ViewGroup)>
pub fn[T : @AndroidView.IsViewGroup] SpecialEffectsController_Effect::cancel(
  self : SpecialEffectsController_Effect,
  container : T,
) -> Unit {
  m_special_effects_controller_effect__cancel.invoke_void_obj(
    self.0,
    container.as_view_group().as_jobject(),
  )
}

///|
let m_special_effects_controller_effect__is_seeking_supported : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/SpecialEffectsController$Effect", b"isSeekingSupported",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/SpecialEffectsController.Effect#isSeekingSupported()>
pub fn SpecialEffectsController_Effect::is_seeking_supported(
  self : SpecialEffectsController_Effect,
) -> Bool {
  let value = m_special_effects_controller_effect__is_seeking_supported.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_special_effects_controller_effect__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/SpecialEffectsController$Effect", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/SpecialEffectsController.Effect#Effect()>
pub fn SpecialEffectsController_Effect::new() -> SpecialEffectsController_Effect {
  let made = m_special_effects_controller_effect__new.invoke_new_0()
  match made {
    Some(obj) => SpecialEffectsController_Effect::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SpecialEffectsController_Effect::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_special_effects_controller_effect__on_cancel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/SpecialEffectsController$Effect", b"onCancel", b"(Landroid/view/ViewGroup;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/SpecialEffectsController.Effect#onCancel(android.view.ViewGroup)>
pub fn[T : @AndroidView.IsViewGroup] SpecialEffectsController_Effect::on_cancel(
  self : SpecialEffectsController_Effect,
  container : T,
) -> Unit {
  m_special_effects_controller_effect__on_cancel.invoke_void_obj(
    self.0,
    container.as_view_group().as_jobject(),
  )
}

///|
let m_special_effects_controller_effect__on_commit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/SpecialEffectsController$Effect", b"onCommit", b"(Landroid/view/ViewGroup;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/SpecialEffectsController.Effect#onCommit(android.view.ViewGroup)>
pub fn[T : @AndroidView.IsViewGroup] SpecialEffectsController_Effect::on_commit(
  self : SpecialEffectsController_Effect,
  container : T,
) -> Unit {
  m_special_effects_controller_effect__on_commit.invoke_void_obj(
    self.0,
    container.as_view_group().as_jobject(),
  )
}

///|
let m_special_effects_controller_effect__on_progress : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/SpecialEffectsController$Effect", b"onProgress", b"(Landroidx/activity/BackEventCompat;Landroid/view/ViewGroup;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/SpecialEffectsController.Effect#onProgress(androidx.activity.BackEventCompat,%20android.view.ViewGroup)>
pub fn[T0 : @AndroidxActivity.IsBackEventCompat, T1 : @AndroidView.IsViewGroup] SpecialEffectsController_Effect::on_progress(
  self : SpecialEffectsController_Effect,
  back_event : T0,
  container : T1,
) -> Unit {
  m_special_effects_controller_effect__on_progress.invoke_void_obj_obj(
    self.0,
    back_event.as_back_event_compat().as_jobject(),
    container.as_view_group().as_jobject(),
  )
}

///|
let m_special_effects_controller_effect__on_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/SpecialEffectsController$Effect", b"onStart", b"(Landroid/view/ViewGroup;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/SpecialEffectsController.Effect#onStart(android.view.ViewGroup)>
pub fn[T : @AndroidView.IsViewGroup] SpecialEffectsController_Effect::on_start(
  self : SpecialEffectsController_Effect,
  container : T,
) -> Unit {
  m_special_effects_controller_effect__on_start.invoke_void_obj(
    self.0,
    container.as_view_group().as_jobject(),
  )
}

///|
let m_special_effects_controller_effect__perform_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/SpecialEffectsController$Effect", b"performStart", b"(Landroid/view/ViewGroup;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/SpecialEffectsController.Effect#performStart(android.view.ViewGroup)>
pub fn[T : @AndroidView.IsViewGroup] SpecialEffectsController_Effect::perform_start(
  self : SpecialEffectsController_Effect,
  container : T,
) -> Unit {
  m_special_effects_controller_effect__perform_start.invoke_void_obj(
    self.0,
    container.as_view_group().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] SpecialEffectsController_Effect::cast(
  obj : T,
) -> SpecialEffectsController_Effect? {
  @JniRuntime.cast(obj.as_jobject())
}
