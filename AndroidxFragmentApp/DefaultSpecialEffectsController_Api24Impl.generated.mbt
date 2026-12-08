///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DefaultSpecialEffectsController.Api24Impl>
/// java: androidx.fragment.app.DefaultSpecialEffectsController$Api24Impl
pub struct DefaultSpecialEffectsController_Api24Impl(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DefaultSpecialEffectsController_Api24Impl with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DefaultSpecialEffectsController_Api24Impl with fn from_jobject(
  obj,
) {
  DefaultSpecialEffectsController_Api24Impl(obj)
}

///|
pub impl @JniRuntime.JavaObject for DefaultSpecialEffectsController_Api24Impl with fn static_class_name() {
  Some(b"androidx/fragment/app/DefaultSpecialEffectsController$Api24Impl")
}

///|
pub impl Eq for DefaultSpecialEffectsController_Api24Impl with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for DefaultSpecialEffectsController_Api24Impl with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DefaultSpecialEffectsController_Api24Impl with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DefaultSpecialEffectsController_Api24Impl with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DefaultSpecialEffectsController_Api24Impl with Eq::{equal, not_equal}

///|
pub extend DefaultSpecialEffectsController_Api24Impl with Hash::{
  hash_combine,
  hash,
}

///|
pub extend DefaultSpecialEffectsController_Api24Impl with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for DefaultSpecialEffectsController_Api24Impl with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DefaultSpecialEffectsController_Api24Impl",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DefaultSpecialEffectsController_Api24Impl with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsDefaultSpecialEffectsController_Api24Impl {
  fn as_default_special_effects_controller_api24impl(Self) -> DefaultSpecialEffectsController_Api24Impl
}

///|
pub impl IsDefaultSpecialEffectsController_Api24Impl for DefaultSpecialEffectsController_Api24Impl with fn as_default_special_effects_controller_api24impl(
  self,
) {
  self
}

///|
pub extend DefaultSpecialEffectsController_Api24Impl with IsDefaultSpecialEffectsController_Api24Impl::{
  as_default_special_effects_controller_api24impl,
}

///|
pub impl @JavaLang.IsObject for DefaultSpecialEffectsController_Api24Impl with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DefaultSpecialEffectsController_Api24Impl with @JavaLang.IsObject::{
  as_object,
}

///|
let f_default_special_effects_controller_api24impl__instance : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/fragment/app/DefaultSpecialEffectsController$Api24Impl", b"INSTANCE",
  b"Landroidx/fragment/app/DefaultSpecialEffectsController$Api24Impl;", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DefaultSpecialEffectsController.Api24Impl#INSTANCE>
pub fn DefaultSpecialEffectsController_Api24Impl::get_instance() -> DefaultSpecialEffectsController_Api24Impl {
  match
    f_default_special_effects_controller_api24impl__instance.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      DefaultSpecialEffectsController_Api24Impl::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => DefaultSpecialEffectsController_Api24Impl::from_jobject(obj)
  }
}

///|
let m_default_special_effects_controller_api24impl__total_duration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/DefaultSpecialEffectsController$Api24Impl", b"totalDuration",
  b"(Landroid/animation/AnimatorSet;)J", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DefaultSpecialEffectsController.Api24Impl#totalDuration(android.animation.AnimatorSet)>
pub fn[T : @AndroidAnimation.IsAnimatorSet] DefaultSpecialEffectsController_Api24Impl::total_duration(
  self : DefaultSpecialEffectsController_Api24Impl,
  animator_set : T,
) -> Int64 {
  let value = m_default_special_effects_controller_api24impl__total_duration.invoke_i64_obj(
    self.0,
    animator_set.as_animator_set().as_jobject(),
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] DefaultSpecialEffectsController_Api24Impl::cast(
  obj : T,
) -> DefaultSpecialEffectsController_Api24Impl? {
  @JniRuntime.cast(obj.as_jobject())
}
