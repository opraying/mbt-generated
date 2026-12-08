///|
/// Docs: <https://developer.android.com/reference/android/view/animation/LayoutAnimationController>
/// java: android.view.animation.LayoutAnimationController
pub struct LayoutAnimationController(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutAnimationController with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutAnimationController with fn from_jobject(
  obj,
) {
  LayoutAnimationController(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutAnimationController with fn static_class_name() {
  Some(b"android/view/animation/LayoutAnimationController")
}

///|
pub impl Eq for LayoutAnimationController with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutAnimationController with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutAnimationController with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutAnimationController with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutAnimationController with Eq::{equal, not_equal}

///|
pub extend LayoutAnimationController with Hash::{hash_combine, hash}

///|
pub extend LayoutAnimationController with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutAnimationController with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LayoutAnimationController",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutAnimationController with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutAnimationController {
  fn as_layout_animation_controller(Self) -> LayoutAnimationController
}

///|
pub impl IsLayoutAnimationController for LayoutAnimationController with fn as_layout_animation_controller(
  self,
) {
  self
}

///|
pub extend LayoutAnimationController with IsLayoutAnimationController::{
  as_layout_animation_controller,
}

///|
pub impl @JavaLang.IsObject for LayoutAnimationController with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LayoutAnimationController with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/LayoutAnimationController#ORDER_NORMAL>
pub const LayoutAnimationController_ORDER_NORMAL : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/LayoutAnimationController#ORDER_RANDOM>
pub const LayoutAnimationController_ORDER_RANDOM : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/LayoutAnimationController#ORDER_REVERSE>
pub const LayoutAnimationController_ORDER_REVERSE : Int32 = 1

///|
let f_layout_animation_controller__m_animation : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/animation/LayoutAnimationController", b"mAnimation", b"Landroid/view/animation/Animation;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/LayoutAnimationController#mAnimation>
pub fn LayoutAnimationController::get_m_animation(
  self : LayoutAnimationController,
) -> Animation? {
  match f_layout_animation_controller__m_animation.get_obj(self.0) {
    None => None
    Some(obj) => Some(Animation::from_jobject(obj))
  }
}

///|
pub fn LayoutAnimationController::set_m_animation(
  self : LayoutAnimationController,
  value : Animation,
) -> Unit {
  f_layout_animation_controller__m_animation.set_obj(
    self.0,
    Some(value.as_jobject()),
  )
}

///|
let f_layout_animation_controller__m_interpolator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/animation/LayoutAnimationController", b"mInterpolator", b"Landroid/view/animation/Interpolator;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/LayoutAnimationController#mInterpolator>
pub fn LayoutAnimationController::get_m_interpolator(
  self : LayoutAnimationController,
) -> Interpolator? {
  match f_layout_animation_controller__m_interpolator.get_obj(self.0) {
    None => None
    Some(obj) => Some(Interpolator::from_jobject(obj))
  }
}

///|
pub fn LayoutAnimationController::set_m_interpolator(
  self : LayoutAnimationController,
  value : Interpolator,
) -> Unit {
  f_layout_animation_controller__m_interpolator.set_obj(
    self.0,
    Some(value.as_jobject()),
  )
}

///|
let f_layout_animation_controller__m_randomizer : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/animation/LayoutAnimationController", b"mRandomizer", b"Ljava/util/Random;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/LayoutAnimationController#mRandomizer>
pub fn LayoutAnimationController::get_m_randomizer(
  self : LayoutAnimationController,
) -> @JavaUtil.Random? {
  match f_layout_animation_controller__m_randomizer.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JavaUtil.Random::from_jobject(obj))
  }
}

///|
pub fn LayoutAnimationController::set_m_randomizer(
  self : LayoutAnimationController,
  value : @JavaUtil.Random,
) -> Unit {
  f_layout_animation_controller__m_randomizer.set_obj(
    self.0,
    Some(value.as_jobject()),
  )
}

///|
let m_layout_animation_controller__animation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/LayoutAnimationController", b"getAnimation", b"()Landroid/view/animation/Animation;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/LayoutAnimationController#getAnimation()>
pub fn LayoutAnimationController::animation(
  self : LayoutAnimationController,
) -> Animation? {
  let value = m_layout_animation_controller__animation.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Animation::from_jobject(obj))
  }
}

///|
let m_layout_animation_controller__delay : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/LayoutAnimationController", b"getDelay", b"()F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/LayoutAnimationController#getDelay()>
pub fn LayoutAnimationController::delay(
  self : LayoutAnimationController,
) -> Float {
  let value = m_layout_animation_controller__delay.invoke_f32_0(self.0)
  value
}

///|
let m_layout_animation_controller__get_animation_for_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/LayoutAnimationController", b"getAnimationForView", b"(Landroid/view/View;)Landroid/view/animation/Animation;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/LayoutAnimationController#getAnimationForView(android.view.View)>
pub fn[T : @AndroidView.IsView] LayoutAnimationController::get_animation_for_view(
  self : LayoutAnimationController,
  view : T,
) -> Animation? {
  let value = m_layout_animation_controller__get_animation_for_view.invoke_obj_obj(
    self.0,
    view.as_view().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Animation::from_jobject(obj))
  }
}

///|
let m_layout_animation_controller__get_delay_for_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/LayoutAnimationController", b"getDelayForView", b"(Landroid/view/View;)J",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/LayoutAnimationController#getDelayForView(android.view.View)>
pub fn[T : @AndroidView.IsView] LayoutAnimationController::get_delay_for_view(
  self : LayoutAnimationController,
  view : T,
) -> Int64 {
  let value = m_layout_animation_controller__get_delay_for_view.invoke_i64_obj(
    self.0,
    view.as_view().as_jobject(),
  )
  value
}

///|
let m_layout_animation_controller__get_transformed_index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/LayoutAnimationController", b"getTransformedIndex", b"(Landroid/view/animation/LayoutAnimationController$AnimationParameters;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/LayoutAnimationController#getTransformedIndex(android.view.animation.LayoutAnimationController.AnimationParameters)>
pub fn[T : IsLayoutAnimationController_AnimationParameters] LayoutAnimationController::get_transformed_index(
  self : LayoutAnimationController,
  params : T,
) -> Int32 {
  let value = m_layout_animation_controller__get_transformed_index.invoke_i32_obj(
    self.0,
    params.as_layout_animation_controller_animation_parameters().as_jobject(),
  )
  value
}

///|
let m_layout_animation_controller__interpolator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/LayoutAnimationController", b"getInterpolator", b"()Landroid/view/animation/Interpolator;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/LayoutAnimationController#getInterpolator()>
pub fn LayoutAnimationController::interpolator(
  self : LayoutAnimationController,
) -> Interpolator? {
  let value = m_layout_animation_controller__interpolator.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Interpolator::from_jobject(obj))
  }
}

///|
let m_layout_animation_controller__is_done : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/LayoutAnimationController", b"isDone", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/LayoutAnimationController#isDone()>
pub fn LayoutAnimationController::is_done(
  self : LayoutAnimationController,
) -> Bool {
  let value = m_layout_animation_controller__is_done.invoke_bool_0(self.0)
  value
}

///|
let m_layout_animation_controller__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/LayoutAnimationController", b"<init>", b"(Landroid/view/animation/Animation;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/LayoutAnimationController#LayoutAnimationController(android.view.animation.Animation)>
pub fn[T : IsAnimation] LayoutAnimationController::new(
  animation : T,
) -> LayoutAnimationController {
  let made = m_layout_animation_controller__new.invoke_new_obj(
    animation.as_animation().as_jobject(),
  )
  match made {
    Some(obj) => LayoutAnimationController::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LayoutAnimationController::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_layout_animation_controller__new_context_attribute_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/LayoutAnimationController", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/LayoutAnimationController#LayoutAnimationController(android.content.Context,%20android.util.AttributeSet)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] LayoutAnimationController::new_context_attribute_set(
  context : T0,
  attrs : T1,
) -> LayoutAnimationController {
  let args = m_layout_animation_controller__new_context_attribute_set.borrow_args(
    2,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = attrs.as_attribute_set().as_jobject()
  args.set_obj(1, held1)
  let made = m_layout_animation_controller__new_context_attribute_set.invoke_new(
    args,
  )
  m_layout_animation_controller__new_context_attribute_set.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => LayoutAnimationController::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LayoutAnimationController::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_layout_animation_controller__new_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/LayoutAnimationController", b"<init>", b"(Landroid/view/animation/Animation;F)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/LayoutAnimationController#LayoutAnimationController(android.view.animation.Animation,%20float)>
pub fn[T : IsAnimation] LayoutAnimationController::new_float(
  animation : T,
  delay : Float,
) -> LayoutAnimationController {
  let args = m_layout_animation_controller__new_float.borrow_args(2)
  let held0 = animation.as_animation().as_jobject()
  args.set_obj(0, held0)
  args.set_f32(1, delay)
  let made = m_layout_animation_controller__new_float.invoke_new(args)
  m_layout_animation_controller__new_float.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => LayoutAnimationController::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LayoutAnimationController::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_layout_animation_controller__order : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/LayoutAnimationController", b"getOrder", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/LayoutAnimationController#getOrder()>
pub fn LayoutAnimationController::order(
  self : LayoutAnimationController,
) -> Int32 {
  let value = m_layout_animation_controller__order.invoke_i32_0(self.0)
  value
}

///|
let m_layout_animation_controller__set_animation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/LayoutAnimationController", b"setAnimation", b"(Landroid/view/animation/Animation;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/LayoutAnimationController#setAnimation(android.view.animation.Animation)>
pub fn[T : IsAnimation] LayoutAnimationController::set_animation(
  self : LayoutAnimationController,
  animation : T,
) -> Unit {
  m_layout_animation_controller__set_animation.invoke_void_obj(
    self.0,
    animation.as_animation().as_jobject(),
  )
}

///|
let m_layout_animation_controller__set_animation_context_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/LayoutAnimationController", b"setAnimation", b"(Landroid/content/Context;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/LayoutAnimationController#setAnimation(android.content.Context,%20int)>
pub fn[T : @AndroidContent.IsContext] LayoutAnimationController::set_animation_context_int(
  self : LayoutAnimationController,
  context : T,
  resource_id : Int32,
) -> Unit {
  m_layout_animation_controller__set_animation_context_int.invoke_void_obj_i32(
    self.0,
    context.as_context().as_jobject(),
    resource_id,
  )
}

///|
let m_layout_animation_controller__set_delay : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/LayoutAnimationController", b"setDelay", b"(F)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/LayoutAnimationController#setDelay(float)>
pub fn LayoutAnimationController::set_delay(
  self : LayoutAnimationController,
  delay : Float,
) -> Unit {
  m_layout_animation_controller__set_delay.invoke_void_f32(self.0, delay)
}

///|
let m_layout_animation_controller__set_interpolator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/LayoutAnimationController", b"setInterpolator", b"(Landroid/view/animation/Interpolator;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/LayoutAnimationController#setInterpolator(android.view.animation.Interpolator)>
pub fn[T : IsInterpolator] LayoutAnimationController::set_interpolator(
  self : LayoutAnimationController,
  interpolator : T,
) -> Unit {
  m_layout_animation_controller__set_interpolator.invoke_void_obj(
    self.0,
    interpolator.as_interpolator().as_jobject(),
  )
}

///|
let m_layout_animation_controller__set_interpolator_context_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/LayoutAnimationController", b"setInterpolator", b"(Landroid/content/Context;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/LayoutAnimationController#setInterpolator(android.content.Context,%20int)>
pub fn[T : @AndroidContent.IsContext] LayoutAnimationController::set_interpolator_context_int(
  self : LayoutAnimationController,
  context : T,
  resource_id : Int32,
) -> Unit {
  m_layout_animation_controller__set_interpolator_context_int.invoke_void_obj_i32(
    self.0,
    context.as_context().as_jobject(),
    resource_id,
  )
}

///|
let m_layout_animation_controller__set_order : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/LayoutAnimationController", b"setOrder", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/LayoutAnimationController#setOrder(int)>
pub fn LayoutAnimationController::set_order(
  self : LayoutAnimationController,
  order : Int32,
) -> Unit {
  m_layout_animation_controller__set_order.invoke_void_i32(self.0, order)
}

///|
let m_layout_animation_controller__start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/LayoutAnimationController", b"start", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/LayoutAnimationController#start()>
pub fn LayoutAnimationController::start(
  self : LayoutAnimationController,
) -> Unit {
  m_layout_animation_controller__start.invoke_void_0(self.0)
}

///|
let m_layout_animation_controller__will_overlap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/LayoutAnimationController", b"willOverlap", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/LayoutAnimationController#willOverlap()>
pub fn LayoutAnimationController::will_overlap(
  self : LayoutAnimationController,
) -> Bool {
  let value = m_layout_animation_controller__will_overlap.invoke_bool_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] LayoutAnimationController::cast(
  obj : T,
) -> LayoutAnimationController? {
  @JniRuntime.cast(obj.as_jobject())
}
