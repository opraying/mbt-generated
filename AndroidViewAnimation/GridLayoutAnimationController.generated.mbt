///|
/// Docs: <https://developer.android.com/reference/android/view/animation/GridLayoutAnimationController>
/// java: android.view.animation.GridLayoutAnimationController
pub struct GridLayoutAnimationController(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for GridLayoutAnimationController with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for GridLayoutAnimationController with fn from_jobject(
  obj,
) {
  GridLayoutAnimationController(obj)
}

///|
pub impl @JniRuntime.JavaObject for GridLayoutAnimationController with fn static_class_name() {
  Some(b"android/view/animation/GridLayoutAnimationController")
}

///|
pub impl Eq for GridLayoutAnimationController with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for GridLayoutAnimationController with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for GridLayoutAnimationController with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend GridLayoutAnimationController with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend GridLayoutAnimationController with Eq::{equal, not_equal}

///|
pub extend GridLayoutAnimationController with Hash::{hash_combine, hash}

///|
pub extend GridLayoutAnimationController with Show::{output, to_string}

///|
pub impl @debug.Debug for GridLayoutAnimationController with fn to_repr(self) {
  @debug.Repr::opaque_(
    "GridLayoutAnimationController",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend GridLayoutAnimationController with @debug.Debug::{to_repr}

///|
pub(open) trait IsGridLayoutAnimationController {
  fn as_grid_layout_animation_controller(Self) -> GridLayoutAnimationController
}

///|
pub impl IsGridLayoutAnimationController for GridLayoutAnimationController with fn as_grid_layout_animation_controller(
  self,
) {
  self
}

///|
pub extend GridLayoutAnimationController with IsGridLayoutAnimationController::{
  as_grid_layout_animation_controller,
}

///|
pub impl IsLayoutAnimationController for GridLayoutAnimationController with fn as_layout_animation_controller(
  self,
) {
  LayoutAnimationController::from_jobject(self.0)
}

///|
pub extend GridLayoutAnimationController with IsLayoutAnimationController::{
  as_layout_animation_controller,
}

///|
pub impl @JavaLang.IsObject for GridLayoutAnimationController with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend GridLayoutAnimationController with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/GridLayoutAnimationController#DIRECTION_BOTTOM_TO_TOP>
pub const GridLayoutAnimationController_DIRECTION_BOTTOM_TO_TOP : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/GridLayoutAnimationController#DIRECTION_HORIZONTAL_MASK>
pub const GridLayoutAnimationController_DIRECTION_HORIZONTAL_MASK : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/GridLayoutAnimationController#DIRECTION_LEFT_TO_RIGHT>
pub const GridLayoutAnimationController_DIRECTION_LEFT_TO_RIGHT : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/GridLayoutAnimationController#DIRECTION_RIGHT_TO_LEFT>
pub const GridLayoutAnimationController_DIRECTION_RIGHT_TO_LEFT : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/GridLayoutAnimationController#DIRECTION_TOP_TO_BOTTOM>
pub const GridLayoutAnimationController_DIRECTION_TOP_TO_BOTTOM : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/GridLayoutAnimationController#DIRECTION_VERTICAL_MASK>
pub const GridLayoutAnimationController_DIRECTION_VERTICAL_MASK : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/GridLayoutAnimationController#PRIORITY_COLUMN>
pub const GridLayoutAnimationController_PRIORITY_COLUMN : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/GridLayoutAnimationController#PRIORITY_NONE>
pub const GridLayoutAnimationController_PRIORITY_NONE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/GridLayoutAnimationController#PRIORITY_ROW>
pub const GridLayoutAnimationController_PRIORITY_ROW : Int32 = 2

///|
let m_grid_layout_animation_controller__column_delay : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/GridLayoutAnimationController", b"getColumnDelay", b"()F",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/GridLayoutAnimationController#getColumnDelay()>
pub fn GridLayoutAnimationController::column_delay(
  self : GridLayoutAnimationController,
) -> Float {
  let value = m_grid_layout_animation_controller__column_delay.invoke_f32_0(
    self.0,
  )
  value
}

///|
let m_grid_layout_animation_controller__direction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/GridLayoutAnimationController", b"getDirection", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/GridLayoutAnimationController#getDirection()>
pub fn GridLayoutAnimationController::direction(
  self : GridLayoutAnimationController,
) -> Int32 {
  let value = m_grid_layout_animation_controller__direction.invoke_i32_0(self.0)
  value
}

///|
let m_grid_layout_animation_controller__direction_priority : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/GridLayoutAnimationController", b"getDirectionPriority",
  b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/GridLayoutAnimationController#getDirectionPriority()>
pub fn GridLayoutAnimationController::direction_priority(
  self : GridLayoutAnimationController,
) -> Int32 {
  let value = m_grid_layout_animation_controller__direction_priority.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_grid_layout_animation_controller__get_delay_for_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/GridLayoutAnimationController", b"getDelayForView", b"(Landroid/view/View;)J",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/GridLayoutAnimationController#getDelayForView(android.view.View)>
pub fn[T : @AndroidView.IsView] GridLayoutAnimationController::get_delay_for_view(
  self : GridLayoutAnimationController,
  view : T,
) -> Int64 {
  let value = m_grid_layout_animation_controller__get_delay_for_view.invoke_i64_obj(
    self.0,
    view.as_view().as_jobject(),
  )
  value
}

///|
let m_grid_layout_animation_controller__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/GridLayoutAnimationController", b"<init>", b"(Landroid/view/animation/Animation;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/GridLayoutAnimationController#GridLayoutAnimationController(android.view.animation.Animation)>
pub fn[T : IsAnimation] GridLayoutAnimationController::new(
  animation : T,
) -> GridLayoutAnimationController {
  let made = m_grid_layout_animation_controller__new.invoke_new_obj(
    animation.as_animation().as_jobject(),
  )
  match made {
    Some(obj) => GridLayoutAnimationController::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      GridLayoutAnimationController::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_grid_layout_animation_controller__new_context_attribute_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/GridLayoutAnimationController", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/GridLayoutAnimationController#GridLayoutAnimationController(android.content.Context,%20android.util.AttributeSet)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] GridLayoutAnimationController::new_context_attribute_set(
  context : T0,
  attrs : T1,
) -> GridLayoutAnimationController {
  let args = m_grid_layout_animation_controller__new_context_attribute_set.borrow_args(
    2,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = attrs.as_attribute_set().as_jobject()
  args.set_obj(1, held1)
  let made = m_grid_layout_animation_controller__new_context_attribute_set.invoke_new(
    args,
  )
  m_grid_layout_animation_controller__new_context_attribute_set.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => GridLayoutAnimationController::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      GridLayoutAnimationController::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_grid_layout_animation_controller__new_float_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/GridLayoutAnimationController", b"<init>", b"(Landroid/view/animation/Animation;FF)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/GridLayoutAnimationController#GridLayoutAnimationController(android.view.animation.Animation,%20float,%20float)>
pub fn[T : IsAnimation] GridLayoutAnimationController::new_float_float(
  animation : T,
  column_delay : Float,
  row_delay : Float,
) -> GridLayoutAnimationController {
  let args = m_grid_layout_animation_controller__new_float_float.borrow_args(3)
  let held0 = animation.as_animation().as_jobject()
  args.set_obj(0, held0)
  args.set_f32(1, column_delay)
  args.set_f32(2, row_delay)
  let made = m_grid_layout_animation_controller__new_float_float.invoke_new(
    args,
  )
  m_grid_layout_animation_controller__new_float_float.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => GridLayoutAnimationController::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      GridLayoutAnimationController::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_grid_layout_animation_controller__row_delay : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/GridLayoutAnimationController", b"getRowDelay", b"()F",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/GridLayoutAnimationController#getRowDelay()>
pub fn GridLayoutAnimationController::row_delay(
  self : GridLayoutAnimationController,
) -> Float {
  let value = m_grid_layout_animation_controller__row_delay.invoke_f32_0(self.0)
  value
}

///|
let m_grid_layout_animation_controller__set_column_delay : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/GridLayoutAnimationController", b"setColumnDelay", b"(F)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/GridLayoutAnimationController#setColumnDelay(float)>
pub fn GridLayoutAnimationController::set_column_delay(
  self : GridLayoutAnimationController,
  column_delay : Float,
) -> Unit {
  m_grid_layout_animation_controller__set_column_delay.invoke_void_f32(
    self.0,
    column_delay,
  )
}

///|
let m_grid_layout_animation_controller__set_direction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/GridLayoutAnimationController", b"setDirection", b"(I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/GridLayoutAnimationController#setDirection(int)>
pub fn GridLayoutAnimationController::set_direction(
  self : GridLayoutAnimationController,
  direction : Int32,
) -> Unit {
  m_grid_layout_animation_controller__set_direction.invoke_void_i32(
    self.0,
    direction,
  )
}

///|
let m_grid_layout_animation_controller__set_direction_priority : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/GridLayoutAnimationController", b"setDirectionPriority",
  b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/GridLayoutAnimationController#setDirectionPriority(int)>
pub fn GridLayoutAnimationController::set_direction_priority(
  self : GridLayoutAnimationController,
  direction_priority : Int32,
) -> Unit {
  m_grid_layout_animation_controller__set_direction_priority.invoke_void_i32(
    self.0,
    direction_priority,
  )
}

///|
let m_grid_layout_animation_controller__set_row_delay : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/GridLayoutAnimationController", b"setRowDelay", b"(F)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/GridLayoutAnimationController#setRowDelay(float)>
pub fn GridLayoutAnimationController::set_row_delay(
  self : GridLayoutAnimationController,
  row_delay : Float,
) -> Unit {
  m_grid_layout_animation_controller__set_row_delay.invoke_void_f32(
    self.0,
    row_delay,
  )
}

///|
let m_grid_layout_animation_controller__will_overlap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/GridLayoutAnimationController", b"willOverlap", b"()Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/GridLayoutAnimationController#willOverlap()>
pub fn GridLayoutAnimationController::will_overlap(
  self : GridLayoutAnimationController,
) -> Bool {
  let value = m_grid_layout_animation_controller__will_overlap.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] GridLayoutAnimationController::cast(
  obj : T,
) -> GridLayoutAnimationController? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/LayoutAnimationController#getOrder()>
pub fn GridLayoutAnimationController::order(
  self : GridLayoutAnimationController,
) -> Int32 {
  self.as_layout_animation_controller().order()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/LayoutAnimationController#setOrder(int)>
pub fn GridLayoutAnimationController::set_order(
  self : GridLayoutAnimationController,
  order : Int32,
) -> Unit {
  self.as_layout_animation_controller().set_order(order)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/LayoutAnimationController#setAnimation(android.content.Context,%20int)>
pub fn[T : @AndroidContent.IsContext] GridLayoutAnimationController::set_animation_context_int(
  self : GridLayoutAnimationController,
  context : T,
  resource_id : Int32,
) -> Unit {
  self
  .as_layout_animation_controller()
  .set_animation_context_int(context, resource_id)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/LayoutAnimationController#setAnimation(android.view.animation.Animation)>
pub fn[T : IsAnimation] GridLayoutAnimationController::set_animation(
  self : GridLayoutAnimationController,
  animation : T,
) -> Unit {
  self.as_layout_animation_controller().set_animation(animation)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/LayoutAnimationController#getAnimation()>
pub fn GridLayoutAnimationController::animation(
  self : GridLayoutAnimationController,
) -> Animation? {
  self.as_layout_animation_controller().animation()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/LayoutAnimationController#setInterpolator(android.content.Context,%20int)>
pub fn[T : @AndroidContent.IsContext] GridLayoutAnimationController::set_interpolator_context_int(
  self : GridLayoutAnimationController,
  context : T,
  resource_id : Int32,
) -> Unit {
  self
  .as_layout_animation_controller()
  .set_interpolator_context_int(context, resource_id)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/LayoutAnimationController#setInterpolator(android.view.animation.Interpolator)>
pub fn[T : IsInterpolator] GridLayoutAnimationController::set_interpolator(
  self : GridLayoutAnimationController,
  interpolator : T,
) -> Unit {
  self.as_layout_animation_controller().set_interpolator(interpolator)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/LayoutAnimationController#getInterpolator()>
pub fn GridLayoutAnimationController::interpolator(
  self : GridLayoutAnimationController,
) -> Interpolator? {
  self.as_layout_animation_controller().interpolator()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/LayoutAnimationController#getDelay()>
pub fn GridLayoutAnimationController::delay(
  self : GridLayoutAnimationController,
) -> Float {
  self.as_layout_animation_controller().delay()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/LayoutAnimationController#setDelay(float)>
pub fn GridLayoutAnimationController::set_delay(
  self : GridLayoutAnimationController,
  delay : Float,
) -> Unit {
  self.as_layout_animation_controller().set_delay(delay)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/LayoutAnimationController#start()>
pub fn GridLayoutAnimationController::start(
  self : GridLayoutAnimationController,
) -> Unit {
  self.as_layout_animation_controller().start()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/LayoutAnimationController#getAnimationForView(android.view.View)>
pub fn[T : @AndroidView.IsView] GridLayoutAnimationController::get_animation_for_view(
  self : GridLayoutAnimationController,
  view : T,
) -> Animation? {
  self.as_layout_animation_controller().get_animation_for_view(view)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/LayoutAnimationController#isDone()>
pub fn GridLayoutAnimationController::is_done(
  self : GridLayoutAnimationController,
) -> Bool {
  self.as_layout_animation_controller().is_done()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/LayoutAnimationController#getTransformedIndex(android.view.animation.LayoutAnimationController.AnimationParameters)>
pub fn[T : IsLayoutAnimationController_AnimationParameters] GridLayoutAnimationController::get_transformed_index(
  self : GridLayoutAnimationController,
  params : T,
) -> Int32 {
  self.as_layout_animation_controller().get_transformed_index(params)
}
