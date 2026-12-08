///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DefaultSpecialEffectsController.SpecialEffectsInfo>
/// java: androidx.fragment.app.DefaultSpecialEffectsController$SpecialEffectsInfo
pub struct DefaultSpecialEffectsController_SpecialEffectsInfo(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for DefaultSpecialEffectsController_SpecialEffectsInfo with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DefaultSpecialEffectsController_SpecialEffectsInfo with fn from_jobject(
  obj,
) {
  DefaultSpecialEffectsController_SpecialEffectsInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for DefaultSpecialEffectsController_SpecialEffectsInfo with fn static_class_name() {
  Some(
    b"androidx/fragment/app/DefaultSpecialEffectsController$SpecialEffectsInfo",
  )
}

///|
pub impl Eq for DefaultSpecialEffectsController_SpecialEffectsInfo with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for DefaultSpecialEffectsController_SpecialEffectsInfo with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DefaultSpecialEffectsController_SpecialEffectsInfo with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DefaultSpecialEffectsController_SpecialEffectsInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DefaultSpecialEffectsController_SpecialEffectsInfo with Eq::{
  equal,
  not_equal,
}

///|
pub extend DefaultSpecialEffectsController_SpecialEffectsInfo with Hash::{
  hash_combine,
  hash,
}

///|
pub extend DefaultSpecialEffectsController_SpecialEffectsInfo with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for DefaultSpecialEffectsController_SpecialEffectsInfo with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DefaultSpecialEffectsController_SpecialEffectsInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DefaultSpecialEffectsController_SpecialEffectsInfo with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsDefaultSpecialEffectsController_SpecialEffectsInfo {
  fn as_default_special_effects_controller_special_effects_info(Self) -> DefaultSpecialEffectsController_SpecialEffectsInfo
}

///|
pub impl IsDefaultSpecialEffectsController_SpecialEffectsInfo for DefaultSpecialEffectsController_SpecialEffectsInfo with fn as_default_special_effects_controller_special_effects_info(
  self,
) {
  self
}

///|
pub extend DefaultSpecialEffectsController_SpecialEffectsInfo with IsDefaultSpecialEffectsController_SpecialEffectsInfo::{
  as_default_special_effects_controller_special_effects_info,
}

///|
pub impl @JavaLang.IsObject for DefaultSpecialEffectsController_SpecialEffectsInfo with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DefaultSpecialEffectsController_SpecialEffectsInfo with @JavaLang.IsObject::{
  as_object,
}

///|
let m_default_special_effects_controller_special_effects_info__is_visibility_unchanged : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/DefaultSpecialEffectsController$SpecialEffectsInfo", b"isVisibilityUnchanged",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DefaultSpecialEffectsController.SpecialEffectsInfo#isVisibilityUnchanged()>
pub fn DefaultSpecialEffectsController_SpecialEffectsInfo::is_visibility_unchanged(
  self : DefaultSpecialEffectsController_SpecialEffectsInfo,
) -> Bool {
  let value = m_default_special_effects_controller_special_effects_info__is_visibility_unchanged.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_default_special_effects_controller_special_effects_info__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/DefaultSpecialEffectsController$SpecialEffectsInfo", b"<init>",
  b"(Landroidx/fragment/app/SpecialEffectsController$Operation;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DefaultSpecialEffectsController.SpecialEffectsInfo#SpecialEffectsInfo(androidx.fragment.app.SpecialEffectsController.Operation)>
pub fn[T : IsSpecialEffectsController_Operation] DefaultSpecialEffectsController_SpecialEffectsInfo::new(
  operation : T,
) -> DefaultSpecialEffectsController_SpecialEffectsInfo {
  let made = m_default_special_effects_controller_special_effects_info__new.invoke_new_obj(
    operation.as_special_effects_controller_operation().as_jobject(),
  )
  match made {
    Some(obj) =>
      DefaultSpecialEffectsController_SpecialEffectsInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DefaultSpecialEffectsController_SpecialEffectsInfo::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_default_special_effects_controller_special_effects_info__operation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/DefaultSpecialEffectsController$SpecialEffectsInfo", b"getOperation",
  b"()Landroidx/fragment/app/SpecialEffectsController$Operation;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DefaultSpecialEffectsController.SpecialEffectsInfo#getOperation()>
pub fn DefaultSpecialEffectsController_SpecialEffectsInfo::operation(
  self : DefaultSpecialEffectsController_SpecialEffectsInfo,
) -> SpecialEffectsController_Operation {
  let value = m_default_special_effects_controller_special_effects_info__operation.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      SpecialEffectsController_Operation::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => SpecialEffectsController_Operation::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DefaultSpecialEffectsController_SpecialEffectsInfo::cast(
  obj : T,
) -> DefaultSpecialEffectsController_SpecialEffectsInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
