///|
/// Docs: <https://developer.android.com/reference/android/view/animation/LayoutAnimationController.AnimationParameters>
/// java: android.view.animation.LayoutAnimationController$AnimationParameters
pub struct LayoutAnimationController_AnimationParameters(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutAnimationController_AnimationParameters with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutAnimationController_AnimationParameters with fn from_jobject(
  obj,
) {
  LayoutAnimationController_AnimationParameters(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutAnimationController_AnimationParameters with fn static_class_name() {
  Some(b"android/view/animation/LayoutAnimationController$AnimationParameters")
}

///|
pub impl Eq for LayoutAnimationController_AnimationParameters with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutAnimationController_AnimationParameters with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutAnimationController_AnimationParameters with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutAnimationController_AnimationParameters with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutAnimationController_AnimationParameters with Eq::{
  equal,
  not_equal,
}

///|
pub extend LayoutAnimationController_AnimationParameters with Hash::{
  hash_combine,
  hash,
}

///|
pub extend LayoutAnimationController_AnimationParameters with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for LayoutAnimationController_AnimationParameters with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LayoutAnimationController_AnimationParameters",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutAnimationController_AnimationParameters with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsLayoutAnimationController_AnimationParameters {
  fn as_layout_animation_controller_animation_parameters(Self) -> LayoutAnimationController_AnimationParameters
}

///|
pub impl IsLayoutAnimationController_AnimationParameters for LayoutAnimationController_AnimationParameters with fn as_layout_animation_controller_animation_parameters(
  self,
) {
  self
}

///|
pub extend LayoutAnimationController_AnimationParameters with IsLayoutAnimationController_AnimationParameters::{
  as_layout_animation_controller_animation_parameters,
}

///|
pub impl @JavaLang.IsObject for LayoutAnimationController_AnimationParameters with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LayoutAnimationController_AnimationParameters with @JavaLang.IsObject::{
  as_object,
}

///|
let f_layout_animation_controller_animation_parameters__count : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/animation/LayoutAnimationController$AnimationParameters", b"count",
  b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/LayoutAnimationController.AnimationParameters#count>
pub fn LayoutAnimationController_AnimationParameters::get_count(
  self : LayoutAnimationController_AnimationParameters,
) -> Int32 {
  f_layout_animation_controller_animation_parameters__count.get_i32(self.0)
}

///|
pub fn LayoutAnimationController_AnimationParameters::set_count(
  self : LayoutAnimationController_AnimationParameters,
  value : Int32,
) -> Unit {
  f_layout_animation_controller_animation_parameters__count.set_i32(
    self.0,
    value,
  )
}

///|
let f_layout_animation_controller_animation_parameters__index : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/animation/LayoutAnimationController$AnimationParameters", b"index",
  b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/LayoutAnimationController.AnimationParameters#index>
pub fn LayoutAnimationController_AnimationParameters::get_index(
  self : LayoutAnimationController_AnimationParameters,
) -> Int32 {
  f_layout_animation_controller_animation_parameters__index.get_i32(self.0)
}

///|
pub fn LayoutAnimationController_AnimationParameters::set_index(
  self : LayoutAnimationController_AnimationParameters,
  value : Int32,
) -> Unit {
  f_layout_animation_controller_animation_parameters__index.set_i32(
    self.0,
    value,
  )
}

///|
let m_layout_animation_controller_animation_parameters__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/LayoutAnimationController$AnimationParameters", b"<init>",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/LayoutAnimationController.AnimationParameters#AnimationParameters()>
pub fn LayoutAnimationController_AnimationParameters::new() -> LayoutAnimationController_AnimationParameters {
  let made = m_layout_animation_controller_animation_parameters__new.invoke_new_0()
  match made {
    Some(obj) =>
      LayoutAnimationController_AnimationParameters::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LayoutAnimationController_AnimationParameters::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] LayoutAnimationController_AnimationParameters::cast(
  obj : T,
) -> LayoutAnimationController_AnimationParameters? {
  @JniRuntime.cast(obj.as_jobject())
}
