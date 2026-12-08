///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DefaultSpecialEffectsController.Api26Impl>
/// java: androidx.fragment.app.DefaultSpecialEffectsController$Api26Impl
pub struct DefaultSpecialEffectsController_Api26Impl(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DefaultSpecialEffectsController_Api26Impl with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DefaultSpecialEffectsController_Api26Impl with fn from_jobject(
  obj,
) {
  DefaultSpecialEffectsController_Api26Impl(obj)
}

///|
pub impl @JniRuntime.JavaObject for DefaultSpecialEffectsController_Api26Impl with fn static_class_name() {
  Some(b"androidx/fragment/app/DefaultSpecialEffectsController$Api26Impl")
}

///|
pub impl Eq for DefaultSpecialEffectsController_Api26Impl with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for DefaultSpecialEffectsController_Api26Impl with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DefaultSpecialEffectsController_Api26Impl with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DefaultSpecialEffectsController_Api26Impl with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DefaultSpecialEffectsController_Api26Impl with Eq::{equal, not_equal}

///|
pub extend DefaultSpecialEffectsController_Api26Impl with Hash::{
  hash_combine,
  hash,
}

///|
pub extend DefaultSpecialEffectsController_Api26Impl with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for DefaultSpecialEffectsController_Api26Impl with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DefaultSpecialEffectsController_Api26Impl",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DefaultSpecialEffectsController_Api26Impl with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsDefaultSpecialEffectsController_Api26Impl {
  fn as_default_special_effects_controller_api26impl(Self) -> DefaultSpecialEffectsController_Api26Impl
}

///|
pub impl IsDefaultSpecialEffectsController_Api26Impl for DefaultSpecialEffectsController_Api26Impl with fn as_default_special_effects_controller_api26impl(
  self,
) {
  self
}

///|
pub extend DefaultSpecialEffectsController_Api26Impl with IsDefaultSpecialEffectsController_Api26Impl::{
  as_default_special_effects_controller_api26impl,
}

///|
pub impl @JavaLang.IsObject for DefaultSpecialEffectsController_Api26Impl with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DefaultSpecialEffectsController_Api26Impl with @JavaLang.IsObject::{
  as_object,
}

///|
let f_default_special_effects_controller_api26impl__instance : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/fragment/app/DefaultSpecialEffectsController$Api26Impl", b"INSTANCE",
  b"Landroidx/fragment/app/DefaultSpecialEffectsController$Api26Impl;", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DefaultSpecialEffectsController.Api26Impl#INSTANCE>
pub fn DefaultSpecialEffectsController_Api26Impl::get_instance() -> DefaultSpecialEffectsController_Api26Impl {
  match
    f_default_special_effects_controller_api26impl__instance.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      DefaultSpecialEffectsController_Api26Impl::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => DefaultSpecialEffectsController_Api26Impl::from_jobject(obj)
  }
}

///|
let m_default_special_effects_controller_api26impl__reverse : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/DefaultSpecialEffectsController$Api26Impl", b"reverse",
  b"(Landroid/animation/AnimatorSet;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DefaultSpecialEffectsController.Api26Impl#reverse(android.animation.AnimatorSet)>
pub fn[T : @AndroidAnimation.IsAnimatorSet] DefaultSpecialEffectsController_Api26Impl::reverse(
  self : DefaultSpecialEffectsController_Api26Impl,
  animator_set : T,
) -> Unit {
  m_default_special_effects_controller_api26impl__reverse.invoke_void_obj(
    self.0,
    animator_set.as_animator_set().as_jobject(),
  )
}

///|
let m_default_special_effects_controller_api26impl__set_current_play_time : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/DefaultSpecialEffectsController$Api26Impl", b"setCurrentPlayTime",
  b"(Landroid/animation/AnimatorSet;J)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DefaultSpecialEffectsController.Api26Impl#setCurrentPlayTime(android.animation.AnimatorSet,%20long)>
pub fn[T : @AndroidAnimation.IsAnimatorSet] DefaultSpecialEffectsController_Api26Impl::set_current_play_time(
  self : DefaultSpecialEffectsController_Api26Impl,
  animator_set : T,
  time : Int64,
) -> Unit {
  let args = m_default_special_effects_controller_api26impl__set_current_play_time.borrow_args(
    2,
  )
  let held0 = animator_set.as_animator_set().as_jobject()
  args.set_obj(0, held0)
  args.set_i64(1, time)
  m_default_special_effects_controller_api26impl__set_current_play_time.invoke_void(
    self.0,
    args,
  )
  m_default_special_effects_controller_api26impl__set_current_play_time.release_args()
  @JniRuntime.keepalive(held0)
}

///|
pub fn[T : @JniRuntime.JavaObject] DefaultSpecialEffectsController_Api26Impl::cast(
  obj : T,
) -> DefaultSpecialEffectsController_Api26Impl? {
  @JniRuntime.cast(obj.as_jobject())
}
