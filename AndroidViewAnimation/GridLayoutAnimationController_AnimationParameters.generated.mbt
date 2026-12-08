///|
/// Docs: <https://developer.android.com/reference/android/view/animation/GridLayoutAnimationController.AnimationParameters>
/// java: android.view.animation.GridLayoutAnimationController$AnimationParameters
pub struct GridLayoutAnimationController_AnimationParameters(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for GridLayoutAnimationController_AnimationParameters with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for GridLayoutAnimationController_AnimationParameters with fn from_jobject(
  obj,
) {
  GridLayoutAnimationController_AnimationParameters(obj)
}

///|
pub impl @JniRuntime.JavaObject for GridLayoutAnimationController_AnimationParameters with fn static_class_name() {
  Some(
    b"android/view/animation/GridLayoutAnimationController$AnimationParameters",
  )
}

///|
pub impl Eq for GridLayoutAnimationController_AnimationParameters with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for GridLayoutAnimationController_AnimationParameters with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for GridLayoutAnimationController_AnimationParameters with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend GridLayoutAnimationController_AnimationParameters with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend GridLayoutAnimationController_AnimationParameters with Eq::{
  equal,
  not_equal,
}

///|
pub extend GridLayoutAnimationController_AnimationParameters with Hash::{
  hash_combine,
  hash,
}

///|
pub extend GridLayoutAnimationController_AnimationParameters with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for GridLayoutAnimationController_AnimationParameters with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "GridLayoutAnimationController_AnimationParameters",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend GridLayoutAnimationController_AnimationParameters with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsGridLayoutAnimationController_AnimationParameters {
  fn as_grid_layout_animation_controller_animation_parameters(Self) -> GridLayoutAnimationController_AnimationParameters
}

///|
pub impl IsGridLayoutAnimationController_AnimationParameters for GridLayoutAnimationController_AnimationParameters with fn as_grid_layout_animation_controller_animation_parameters(
  self,
) {
  self
}

///|
pub extend GridLayoutAnimationController_AnimationParameters with IsGridLayoutAnimationController_AnimationParameters::{
  as_grid_layout_animation_controller_animation_parameters,
}

///|
pub impl IsLayoutAnimationController_AnimationParameters for GridLayoutAnimationController_AnimationParameters with fn as_layout_animation_controller_animation_parameters(
  self,
) {
  LayoutAnimationController_AnimationParameters::from_jobject(self.0)
}

///|
pub extend GridLayoutAnimationController_AnimationParameters with IsLayoutAnimationController_AnimationParameters::{
  as_layout_animation_controller_animation_parameters,
}

///|
pub impl @JavaLang.IsObject for GridLayoutAnimationController_AnimationParameters with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend GridLayoutAnimationController_AnimationParameters with @JavaLang.IsObject::{
  as_object,
}

///|
let f_grid_layout_animation_controller_animation_parameters__column : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/animation/GridLayoutAnimationController$AnimationParameters", b"column",
  b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/GridLayoutAnimationController.AnimationParameters#column>
pub fn GridLayoutAnimationController_AnimationParameters::get_column(
  self : GridLayoutAnimationController_AnimationParameters,
) -> Int32 {
  f_grid_layout_animation_controller_animation_parameters__column.get_i32(
    self.0,
  )
}

///|
pub fn GridLayoutAnimationController_AnimationParameters::set_column(
  self : GridLayoutAnimationController_AnimationParameters,
  value : Int32,
) -> Unit {
  f_grid_layout_animation_controller_animation_parameters__column.set_i32(
    self.0,
    value,
  )
}

///|
let f_grid_layout_animation_controller_animation_parameters__columns_count : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/animation/GridLayoutAnimationController$AnimationParameters", b"columnsCount",
  b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/GridLayoutAnimationController.AnimationParameters#columnsCount>
pub fn GridLayoutAnimationController_AnimationParameters::get_columns_count(
  self : GridLayoutAnimationController_AnimationParameters,
) -> Int32 {
  f_grid_layout_animation_controller_animation_parameters__columns_count.get_i32(
    self.0,
  )
}

///|
pub fn GridLayoutAnimationController_AnimationParameters::set_columns_count(
  self : GridLayoutAnimationController_AnimationParameters,
  value : Int32,
) -> Unit {
  f_grid_layout_animation_controller_animation_parameters__columns_count.set_i32(
    self.0,
    value,
  )
}

///|
let f_grid_layout_animation_controller_animation_parameters__row : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/animation/GridLayoutAnimationController$AnimationParameters", b"row",
  b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/GridLayoutAnimationController.AnimationParameters#row>
pub fn GridLayoutAnimationController_AnimationParameters::get_row(
  self : GridLayoutAnimationController_AnimationParameters,
) -> Int32 {
  f_grid_layout_animation_controller_animation_parameters__row.get_i32(self.0)
}

///|
pub fn GridLayoutAnimationController_AnimationParameters::set_row(
  self : GridLayoutAnimationController_AnimationParameters,
  value : Int32,
) -> Unit {
  f_grid_layout_animation_controller_animation_parameters__row.set_i32(
    self.0,
    value,
  )
}

///|
let f_grid_layout_animation_controller_animation_parameters__rows_count : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/animation/GridLayoutAnimationController$AnimationParameters", b"rowsCount",
  b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/GridLayoutAnimationController.AnimationParameters#rowsCount>
pub fn GridLayoutAnimationController_AnimationParameters::get_rows_count(
  self : GridLayoutAnimationController_AnimationParameters,
) -> Int32 {
  f_grid_layout_animation_controller_animation_parameters__rows_count.get_i32(
    self.0,
  )
}

///|
pub fn GridLayoutAnimationController_AnimationParameters::set_rows_count(
  self : GridLayoutAnimationController_AnimationParameters,
  value : Int32,
) -> Unit {
  f_grid_layout_animation_controller_animation_parameters__rows_count.set_i32(
    self.0,
    value,
  )
}

///|
let m_grid_layout_animation_controller_animation_parameters__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/GridLayoutAnimationController$AnimationParameters", b"<init>",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/GridLayoutAnimationController.AnimationParameters#AnimationParameters()>
pub fn GridLayoutAnimationController_AnimationParameters::new() -> GridLayoutAnimationController_AnimationParameters {
  let made = m_grid_layout_animation_controller_animation_parameters__new.invoke_new_0()
  match made {
    Some(obj) =>
      GridLayoutAnimationController_AnimationParameters::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      GridLayoutAnimationController_AnimationParameters::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] GridLayoutAnimationController_AnimationParameters::cast(
  obj : T,
) -> GridLayoutAnimationController_AnimationParameters? {
  @JniRuntime.cast(obj.as_jobject())
}
