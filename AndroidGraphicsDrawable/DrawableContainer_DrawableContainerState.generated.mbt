///|
/// A ConstantState that can contain several `Drawable`s.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer.DrawableContainerState>
/// java: android.graphics.drawable.DrawableContainer$DrawableContainerState
pub struct DrawableContainer_DrawableContainerState(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DrawableContainer_DrawableContainerState with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DrawableContainer_DrawableContainerState with fn from_jobject(
  obj,
) {
  DrawableContainer_DrawableContainerState(obj)
}

///|
pub impl @JniRuntime.JavaObject for DrawableContainer_DrawableContainerState with fn static_class_name() {
  Some(b"android/graphics/drawable/DrawableContainer$DrawableContainerState")
}

///|
pub impl Eq for DrawableContainer_DrawableContainerState with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for DrawableContainer_DrawableContainerState with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DrawableContainer_DrawableContainerState with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DrawableContainer_DrawableContainerState with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DrawableContainer_DrawableContainerState with Eq::{equal, not_equal}

///|
pub extend DrawableContainer_DrawableContainerState with Hash::{
  hash_combine,
  hash,
}

///|
pub extend DrawableContainer_DrawableContainerState with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for DrawableContainer_DrawableContainerState with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DrawableContainer_DrawableContainerState",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DrawableContainer_DrawableContainerState with @debug.Debug::{to_repr}

///|
pub(open) trait IsDrawableContainer_DrawableContainerState {
  fn as_drawable_container_drawable_container_state(Self) -> DrawableContainer_DrawableContainerState
}

///|
pub impl IsDrawableContainer_DrawableContainerState for DrawableContainer_DrawableContainerState with fn as_drawable_container_drawable_container_state(
  self,
) {
  self
}

///|
pub extend DrawableContainer_DrawableContainerState with IsDrawableContainer_DrawableContainerState::{
  as_drawable_container_drawable_container_state,
}

///|
pub impl IsDrawable_ConstantState for DrawableContainer_DrawableContainerState with fn as_drawable_constant_state(
  self,
) {
  Drawable_ConstantState::from_jobject(self.0)
}

///|
pub extend DrawableContainer_DrawableContainerState with IsDrawable_ConstantState::{
  as_drawable_constant_state,
}

///|
pub impl @JavaLang.IsObject for DrawableContainer_DrawableContainerState with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DrawableContainer_DrawableContainerState with @JavaLang.IsObject::{
  as_object,
}

///|
let m_drawable_container_drawable_container_state__add_child : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableContainer$DrawableContainerState", b"addChild",
  b"(Landroid/graphics/drawable/Drawable;)I", false,
)

///|
/// Adds the drawable to the end of the list of contained drawables.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer.DrawableContainerState#addChild(android.graphics.drawable.Drawable)>
pub fn[T : IsDrawable] DrawableContainer_DrawableContainerState::add_child(
  self : DrawableContainer_DrawableContainerState,
  dr : T,
) -> Int32 {
  let value = m_drawable_container_drawable_container_state__add_child.invoke_i32_obj(
    self.0,
    dr.as_drawable().as_jobject(),
  )
  value
}

///|
let m_drawable_container_drawable_container_state__can_apply_theme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableContainer$DrawableContainerState", b"canApplyTheme",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer.DrawableContainerState#canApplyTheme()>
pub fn DrawableContainer_DrawableContainerState::can_apply_theme(
  self : DrawableContainer_DrawableContainerState,
) -> Bool {
  let value = m_drawable_container_drawable_container_state__can_apply_theme.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_drawable_container_drawable_container_state__can_constant_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableContainer$DrawableContainerState", b"canConstantState",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer.DrawableContainerState#canConstantState()>
pub fn DrawableContainer_DrawableContainerState::can_constant_state(
  self : DrawableContainer_DrawableContainerState,
) -> Bool {
  let value = m_drawable_container_drawable_container_state__can_constant_state.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_drawable_container_drawable_container_state__changing_configurations : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableContainer$DrawableContainerState", b"getChangingConfigurations",
  b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer.DrawableContainerState#getChangingConfigurations()>
pub fn DrawableContainer_DrawableContainerState::changing_configurations(
  self : DrawableContainer_DrawableContainerState,
) -> Int32 {
  let value = m_drawable_container_drawable_container_state__changing_configurations.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_drawable_container_drawable_container_state__child_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableContainer$DrawableContainerState", b"getChildCount",
  b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer.DrawableContainerState#getChildCount()>
pub fn DrawableContainer_DrawableContainerState::child_count(
  self : DrawableContainer_DrawableContainerState,
) -> Int32 {
  let value = m_drawable_container_drawable_container_state__child_count.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_drawable_container_drawable_container_state__children : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableContainer$DrawableContainerState", b"getChildren",
  b"()[Landroid/graphics/drawable/Drawable;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer.DrawableContainerState#getChildren()>
pub fn DrawableContainer_DrawableContainerState::children(
  self : DrawableContainer_DrawableContainerState,
) -> @JniRuntime.JObjectArray[Drawable]? {
  let value = m_drawable_container_drawable_container_state__children.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_drawable_container_drawable_container_state__compute_constant_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableContainer$DrawableContainerState", b"computeConstantSize",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer.DrawableContainerState#computeConstantSize()>
pub fn DrawableContainer_DrawableContainerState::compute_constant_size(
  self : DrawableContainer_DrawableContainerState,
) -> Unit {
  m_drawable_container_drawable_container_state__compute_constant_size.invoke_void_0(
    self.0,
  )
}

///|
let m_drawable_container_drawable_container_state__constant_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableContainer$DrawableContainerState", b"getConstantHeight",
  b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer.DrawableContainerState#getConstantHeight()>
pub fn DrawableContainer_DrawableContainerState::constant_height(
  self : DrawableContainer_DrawableContainerState,
) -> Int32 {
  let value = m_drawable_container_drawable_container_state__constant_height.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_drawable_container_drawable_container_state__constant_minimum_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableContainer$DrawableContainerState", b"getConstantMinimumHeight",
  b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer.DrawableContainerState#getConstantMinimumHeight()>
pub fn DrawableContainer_DrawableContainerState::constant_minimum_height(
  self : DrawableContainer_DrawableContainerState,
) -> Int32 {
  let value = m_drawable_container_drawable_container_state__constant_minimum_height.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_drawable_container_drawable_container_state__constant_minimum_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableContainer$DrawableContainerState", b"getConstantMinimumWidth",
  b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer.DrawableContainerState#getConstantMinimumWidth()>
pub fn DrawableContainer_DrawableContainerState::constant_minimum_width(
  self : DrawableContainer_DrawableContainerState,
) -> Int32 {
  let value = m_drawable_container_drawable_container_state__constant_minimum_width.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_drawable_container_drawable_container_state__constant_padding : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableContainer$DrawableContainerState", b"getConstantPadding",
  b"()Landroid/graphics/Rect;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer.DrawableContainerState#getConstantPadding()>
pub fn DrawableContainer_DrawableContainerState::constant_padding(
  self : DrawableContainer_DrawableContainerState,
) -> @AndroidGraphics.Rect? {
  let value = m_drawable_container_drawable_container_state__constant_padding.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Rect::from_jobject(obj))
  }
}

///|
let m_drawable_container_drawable_container_state__constant_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableContainer$DrawableContainerState", b"getConstantWidth",
  b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer.DrawableContainerState#getConstantWidth()>
pub fn DrawableContainer_DrawableContainerState::constant_width(
  self : DrawableContainer_DrawableContainerState,
) -> Int32 {
  let value = m_drawable_container_drawable_container_state__constant_width.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_drawable_container_drawable_container_state__enter_fade_duration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableContainer$DrawableContainerState", b"getEnterFadeDuration",
  b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer.DrawableContainerState#getEnterFadeDuration()>
pub fn DrawableContainer_DrawableContainerState::enter_fade_duration(
  self : DrawableContainer_DrawableContainerState,
) -> Int32 {
  let value = m_drawable_container_drawable_container_state__enter_fade_duration.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_drawable_container_drawable_container_state__exit_fade_duration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableContainer$DrawableContainerState", b"getExitFadeDuration",
  b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer.DrawableContainerState#getExitFadeDuration()>
pub fn DrawableContainer_DrawableContainerState::exit_fade_duration(
  self : DrawableContainer_DrawableContainerState,
) -> Int32 {
  let value = m_drawable_container_drawable_container_state__exit_fade_duration.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_drawable_container_drawable_container_state__get_child : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableContainer$DrawableContainerState", b"getChild",
  b"(I)Landroid/graphics/drawable/Drawable;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer.DrawableContainerState#getChild(int)>
pub fn DrawableContainer_DrawableContainerState::get_child(
  self : DrawableContainer_DrawableContainerState,
  index : Int32,
) -> Drawable? {
  let value = m_drawable_container_drawable_container_state__get_child.invoke_obj_i32(
    self.0,
    index,
  )
  match value {
    None => None
    Some(obj) => Some(Drawable::from_jobject(obj))
  }
}

///|
let m_drawable_container_drawable_container_state__grow_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableContainer$DrawableContainerState", b"growArray",
  b"(II)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer.DrawableContainerState#growArray(int,%20int)>
pub fn DrawableContainer_DrawableContainerState::grow_array(
  self : DrawableContainer_DrawableContainerState,
  old_size : Int32,
  new_size : Int32,
) -> Unit {
  m_drawable_container_drawable_container_state__grow_array.invoke_void_i32_i32(
    self.0,
    old_size,
    new_size,
  )
}

///|
let m_drawable_container_drawable_container_state__is_constant_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableContainer$DrawableContainerState", b"isConstantSize",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer.DrawableContainerState#isConstantSize()>
pub fn DrawableContainer_DrawableContainerState::is_constant_size(
  self : DrawableContainer_DrawableContainerState,
) -> Bool {
  let value = m_drawable_container_drawable_container_state__is_constant_size.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_drawable_container_drawable_container_state__is_stateful : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableContainer$DrawableContainerState", b"isStateful",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer.DrawableContainerState#isStateful()>
pub fn DrawableContainer_DrawableContainerState::is_stateful(
  self : DrawableContainer_DrawableContainerState,
) -> Bool {
  let value = m_drawable_container_drawable_container_state__is_stateful.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_drawable_container_drawable_container_state__opacity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableContainer$DrawableContainerState", b"getOpacity",
  b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer.DrawableContainerState#getOpacity()>
pub fn DrawableContainer_DrawableContainerState::opacity(
  self : DrawableContainer_DrawableContainerState,
) -> Int32 {
  let value = m_drawable_container_drawable_container_state__opacity.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_drawable_container_drawable_container_state__set_constant_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableContainer$DrawableContainerState", b"setConstantSize",
  b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer.DrawableContainerState#setConstantSize(boolean)>
pub fn DrawableContainer_DrawableContainerState::set_constant_size(
  self : DrawableContainer_DrawableContainerState,
  constant : Bool,
) -> Unit {
  m_drawable_container_drawable_container_state__set_constant_size.invoke_void_bool(
    self.0,
    constant,
  )
}

///|
let m_drawable_container_drawable_container_state__set_enter_fade_duration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableContainer$DrawableContainerState", b"setEnterFadeDuration",
  b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer.DrawableContainerState#setEnterFadeDuration(int)>
pub fn DrawableContainer_DrawableContainerState::set_enter_fade_duration(
  self : DrawableContainer_DrawableContainerState,
  duration : Int32,
) -> Unit {
  m_drawable_container_drawable_container_state__set_enter_fade_duration.invoke_void_i32(
    self.0,
    duration,
  )
}

///|
let m_drawable_container_drawable_container_state__set_exit_fade_duration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableContainer$DrawableContainerState", b"setExitFadeDuration",
  b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer.DrawableContainerState#setExitFadeDuration(int)>
pub fn DrawableContainer_DrawableContainerState::set_exit_fade_duration(
  self : DrawableContainer_DrawableContainerState,
  duration : Int32,
) -> Unit {
  m_drawable_container_drawable_container_state__set_exit_fade_duration.invoke_void_i32(
    self.0,
    duration,
  )
}

///|
let m_drawable_container_drawable_container_state__set_variable_padding : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/DrawableContainer$DrawableContainerState", b"setVariablePadding",
  b"(Z)V", false,
)

///|
/// A boolean value indicating whether to use the maximum padding value of all frames in the set (false), or to use the padding value of the frame being shown (true).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer.DrawableContainerState#setVariablePadding(boolean)>
pub fn DrawableContainer_DrawableContainerState::set_variable_padding(
  self : DrawableContainer_DrawableContainerState,
  variable : Bool,
) -> Unit {
  m_drawable_container_drawable_container_state__set_variable_padding.invoke_void_bool(
    self.0,
    variable,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] DrawableContainer_DrawableContainerState::cast(
  obj : T,
) -> DrawableContainer_DrawableContainerState? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Creates a new Drawable instance from its constant state.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable.ConstantState#newDrawable()>
pub fn DrawableContainer_DrawableContainerState::new_drawable(
  self : DrawableContainer_DrawableContainerState,
) -> Drawable {
  self.as_drawable_constant_state().new_drawable()
}

///|
/// Creates a new Drawable instance from its constant state using the specified resources.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable.ConstantState#newDrawable(android.content.res.Resources)>
pub fn[T : @AndroidContentRes.IsResources] DrawableContainer_DrawableContainerState::new_drawable_resources(
  self : DrawableContainer_DrawableContainerState,
  res : T?,
) -> Drawable {
  self.as_drawable_constant_state().new_drawable_resources(res)
}

///|
/// Creates a new Drawable instance from its constant state using the specified resources and theme.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable.ConstantState#newDrawable(android.content.res.Resources,%20android.content.res.Resources.Theme)>
pub fn[
  T0 : @AndroidContentRes.IsResources,
  T1 : @AndroidContentRes.IsResources_Theme,
] DrawableContainer_DrawableContainerState::new_drawable_resources_theme(
  self : DrawableContainer_DrawableContainerState,
  res : T0?,
  theme : T1?,
) -> Drawable {
  self.as_drawable_constant_state().new_drawable_resources_theme(res, theme)
}
