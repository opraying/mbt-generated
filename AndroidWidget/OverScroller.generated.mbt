///|
/// This class encapsulates scrolling with the ability to overshoot the bounds of a scrolling operation.
/// Docs: <https://developer.android.com/reference/android/widget/OverScroller>
/// java: android.widget.OverScroller
pub struct OverScroller(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for OverScroller with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for OverScroller with fn from_jobject(obj) {
  OverScroller(obj)
}

///|
pub impl @JniRuntime.JavaObject for OverScroller with fn static_class_name() {
  Some(b"android/widget/OverScroller")
}

///|
pub impl Eq for OverScroller with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for OverScroller with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for OverScroller with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend OverScroller with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend OverScroller with Eq::{equal, not_equal}

///|
pub extend OverScroller with Hash::{hash_combine, hash}

///|
pub extend OverScroller with Show::{output, to_string}

///|
pub impl @debug.Debug for OverScroller with fn to_repr(self) {
  @debug.Repr::opaque_("OverScroller", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend OverScroller with @debug.Debug::{to_repr}

///|
pub(open) trait IsOverScroller {
  fn as_over_scroller(Self) -> OverScroller
}

///|
pub impl IsOverScroller for OverScroller with fn as_over_scroller(self) {
  self
}

///|
pub extend OverScroller with IsOverScroller::{as_over_scroller}

///|
pub impl @JavaLang.IsObject for OverScroller with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend OverScroller with @JavaLang.IsObject::{as_object}

///|
let m_over_scroller__abort_animation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/OverScroller", b"abortAnimation", b"()V", false,
)

///|
/// Stops the animation.
/// Docs: <https://developer.android.com/reference/android/widget/OverScroller#abortAnimation()>
pub fn OverScroller::abort_animation(self : OverScroller) -> Unit {
  m_over_scroller__abort_animation.invoke_void_0(self.0)
}

///|
let m_over_scroller__compute_scroll_offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/OverScroller", b"computeScrollOffset", b"()Z", false,
)

///|
/// Call this when you want to know the new location.
/// Docs: <https://developer.android.com/reference/android/widget/OverScroller#computeScrollOffset()>
pub fn OverScroller::compute_scroll_offset(self : OverScroller) -> Bool {
  let value = m_over_scroller__compute_scroll_offset.invoke_bool_0(self.0)
  value
}

///|
let m_over_scroller__curr_velocity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/OverScroller", b"getCurrVelocity", b"()F", false,
)

///|
/// Returns the absolute value of the current velocity.
/// Docs: <https://developer.android.com/reference/android/widget/OverScroller#getCurrVelocity()>
pub fn OverScroller::curr_velocity(self : OverScroller) -> Float {
  let value = m_over_scroller__curr_velocity.invoke_f32_0(self.0)
  value
}

///|
let m_over_scroller__curr_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/OverScroller", b"getCurrX", b"()I", false,
)

///|
/// Returns the current X offset in the scroll.
/// Docs: <https://developer.android.com/reference/android/widget/OverScroller#getCurrX()>
pub fn OverScroller::curr_x(self : OverScroller) -> Int32 {
  let value = m_over_scroller__curr_x.invoke_i32_0(self.0)
  value
}

///|
let m_over_scroller__curr_y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/OverScroller", b"getCurrY", b"()I", false,
)

///|
/// Returns the current Y offset in the scroll.
/// Docs: <https://developer.android.com/reference/android/widget/OverScroller#getCurrY()>
pub fn OverScroller::curr_y(self : OverScroller) -> Int32 {
  let value = m_over_scroller__curr_y.invoke_i32_0(self.0)
  value
}

///|
let m_over_scroller__final_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/OverScroller", b"getFinalX", b"()I", false,
)

///|
/// Returns where the scroll will end.
/// Docs: <https://developer.android.com/reference/android/widget/OverScroller#getFinalX()>
pub fn OverScroller::final_x(self : OverScroller) -> Int32 {
  let value = m_over_scroller__final_x.invoke_i32_0(self.0)
  value
}

///|
let m_over_scroller__final_y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/OverScroller", b"getFinalY", b"()I", false,
)

///|
/// Returns where the scroll will end.
/// Docs: <https://developer.android.com/reference/android/widget/OverScroller#getFinalY()>
pub fn OverScroller::final_y(self : OverScroller) -> Int32 {
  let value = m_over_scroller__final_y.invoke_i32_0(self.0)
  value
}

///|
let m_over_scroller__fling : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/OverScroller", b"fling", b"(IIIIIIII)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/OverScroller#fling(int,%20int,%20int,%20int,%20int,%20int,%20int,%20int)>
pub fn OverScroller::fling(
  self : OverScroller,
  start_x : Int32,
  start_y : Int32,
  velocity_x : Int32,
  velocity_y : Int32,
  min_x : Int32,
  max_x : Int32,
  min_y : Int32,
  max_y : Int32,
) -> Unit {
  let args = m_over_scroller__fling.borrow_args(8)
  args.set_i32(0, start_x)
  args.set_i32(1, start_y)
  args.set_i32(2, velocity_x)
  args.set_i32(3, velocity_y)
  args.set_i32(4, min_x)
  args.set_i32(5, max_x)
  args.set_i32(6, min_y)
  args.set_i32(7, max_y)
  m_over_scroller__fling.invoke_void(self.0, args)
  m_over_scroller__fling.release_args()
}

///|
let m_over_scroller__fling_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/OverScroller", b"fling", b"(IIIIIIIIII)V", false,
)

///|
/// Start scrolling based on a fling gesture.
/// Docs: <https://developer.android.com/reference/android/widget/OverScroller#fling(int,%20int,%20int,%20int,%20int,%20int,%20int,%20int,%20int,%20int)>
pub fn OverScroller::fling_int_int(
  self : OverScroller,
  start_x : Int32,
  start_y : Int32,
  velocity_x : Int32,
  velocity_y : Int32,
  min_x : Int32,
  max_x : Int32,
  min_y : Int32,
  max_y : Int32,
  over_x : Int32,
  over_y : Int32,
) -> Unit {
  let args = m_over_scroller__fling_int_int.borrow_args(10)
  args.set_i32(0, start_x)
  args.set_i32(1, start_y)
  args.set_i32(2, velocity_x)
  args.set_i32(3, velocity_y)
  args.set_i32(4, min_x)
  args.set_i32(5, max_x)
  args.set_i32(6, min_y)
  args.set_i32(7, max_y)
  args.set_i32(8, over_x)
  args.set_i32(9, over_y)
  m_over_scroller__fling_int_int.invoke_void(self.0, args)
  m_over_scroller__fling_int_int.release_args()
}

///|
let m_over_scroller__force_finished : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/OverScroller", b"forceFinished", b"(Z)V", false,
)

///|
/// Force the finished field to a particular value.
/// Docs: <https://developer.android.com/reference/android/widget/OverScroller#forceFinished(boolean)>
pub fn OverScroller::force_finished(
  self : OverScroller,
  finished : Bool,
) -> Unit {
  m_over_scroller__force_finished.invoke_void_bool(self.0, finished)
}

///|
let m_over_scroller__is_finished : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/OverScroller", b"isFinished", b"()Z", false,
)

///|
/// Returns whether the scroller has finished scrolling.
/// Docs: <https://developer.android.com/reference/android/widget/OverScroller#isFinished()>
pub fn OverScroller::is_finished(self : OverScroller) -> Bool {
  let value = m_over_scroller__is_finished.invoke_bool_0(self.0)
  value
}

///|
let m_over_scroller__is_over_scrolled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/OverScroller", b"isOverScrolled", b"()Z", false,
)

///|
/// Returns whether the current Scroller is currently returning to a valid position.
/// Docs: <https://developer.android.com/reference/android/widget/OverScroller#isOverScrolled()>
pub fn OverScroller::is_over_scrolled(self : OverScroller) -> Bool {
  let value = m_over_scroller__is_over_scrolled.invoke_bool_0(self.0)
  value
}

///|
let m_over_scroller__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/OverScroller", b"<init>", b"(Landroid/content/Context;)V", false,
)

///|
/// Creates an OverScroller with a viscous fluid scroll interpolator and flywheel.
/// Docs: <https://developer.android.com/reference/android/widget/OverScroller#OverScroller(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] OverScroller::new(
  context : T,
) -> OverScroller {
  let made = m_over_scroller__new.invoke_new_obj(
    context.as_context().as_jobject(),
  )
  match made {
    Some(obj) => OverScroller::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      OverScroller::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_over_scroller__new_interpolator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/OverScroller", b"<init>", b"(Landroid/content/Context;Landroid/view/animation/Interpolator;)V",
  false,
)

///|
/// Creates an OverScroller with flywheel enabled.
/// Docs: <https://developer.android.com/reference/android/widget/OverScroller#OverScroller(android.content.Context,%20android.view.animation.Interpolator)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T1 : @AndroidViewAnimation.IsInterpolator,
] OverScroller::new_interpolator(
  context : T0,
  interpolator : T1,
) -> OverScroller {
  let args = m_over_scroller__new_interpolator.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = interpolator.as_interpolator().as_jobject()
  args.set_obj(1, held1)
  let made = m_over_scroller__new_interpolator.invoke_new(args)
  m_over_scroller__new_interpolator.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => OverScroller::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      OverScroller::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_over_scroller__new_interpolator_float_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/OverScroller", b"<init>", b"(Landroid/content/Context;Landroid/view/animation/Interpolator;FF)V",
  false,
)

///|
/// Creates an OverScroller with flywheel enabled.
/// Docs: <https://developer.android.com/reference/android/widget/OverScroller#OverScroller(android.content.Context,%20android.view.animation.Interpolator,%20float,%20float)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T1 : @AndroidViewAnimation.IsInterpolator,
] OverScroller::new_interpolator_float_float(
  context : T0,
  interpolator : T1,
  bounce_coefficient_x : Float,
  bounce_coefficient_y : Float,
) -> OverScroller {
  let args = m_over_scroller__new_interpolator_float_float.borrow_args(4)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = interpolator.as_interpolator().as_jobject()
  args.set_obj(1, held1)
  args.set_f32(2, bounce_coefficient_x)
  args.set_f32(3, bounce_coefficient_y)
  let made = m_over_scroller__new_interpolator_float_float.invoke_new(args)
  m_over_scroller__new_interpolator_float_float.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => OverScroller::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      OverScroller::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_over_scroller__new_interpolator_float_float_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/OverScroller", b"<init>", b"(Landroid/content/Context;Landroid/view/animation/Interpolator;FFZ)V",
  false,
)

///|
/// Creates an OverScroller.
/// Docs: <https://developer.android.com/reference/android/widget/OverScroller#OverScroller(android.content.Context,%20android.view.animation.Interpolator,%20float,%20float,%20boolean)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T1 : @AndroidViewAnimation.IsInterpolator,
] OverScroller::new_interpolator_float_float_bool(
  context : T0,
  interpolator : T1,
  bounce_coefficient_x : Float,
  bounce_coefficient_y : Float,
  flywheel : Bool,
) -> OverScroller {
  let args = m_over_scroller__new_interpolator_float_float_bool.borrow_args(5)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = interpolator.as_interpolator().as_jobject()
  args.set_obj(1, held1)
  args.set_f32(2, bounce_coefficient_x)
  args.set_f32(3, bounce_coefficient_y)
  args.set_bool(4, flywheel)
  let made = m_over_scroller__new_interpolator_float_float_bool.invoke_new(args)
  m_over_scroller__new_interpolator_float_float_bool.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => OverScroller::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      OverScroller::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_over_scroller__notify_horizontal_edge_reached : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/OverScroller", b"notifyHorizontalEdgeReached", b"(III)V", false,
)

///|
/// Notify the scroller that we've reached a horizontal boundary.
/// Docs: <https://developer.android.com/reference/android/widget/OverScroller#notifyHorizontalEdgeReached(int,%20int,%20int)>
pub fn OverScroller::notify_horizontal_edge_reached(
  self : OverScroller,
  start_x : Int32,
  final_x : Int32,
  over_x : Int32,
) -> Unit {
  let args = m_over_scroller__notify_horizontal_edge_reached.borrow_args(3)
  args.set_i32(0, start_x)
  args.set_i32(1, final_x)
  args.set_i32(2, over_x)
  m_over_scroller__notify_horizontal_edge_reached.invoke_void(self.0, args)
  m_over_scroller__notify_horizontal_edge_reached.release_args()
}

///|
let m_over_scroller__notify_vertical_edge_reached : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/OverScroller", b"notifyVerticalEdgeReached", b"(III)V", false,
)

///|
/// Notify the scroller that we've reached a vertical boundary.
/// Docs: <https://developer.android.com/reference/android/widget/OverScroller#notifyVerticalEdgeReached(int,%20int,%20int)>
pub fn OverScroller::notify_vertical_edge_reached(
  self : OverScroller,
  start_y : Int32,
  final_y : Int32,
  over_y : Int32,
) -> Unit {
  let args = m_over_scroller__notify_vertical_edge_reached.borrow_args(3)
  args.set_i32(0, start_y)
  args.set_i32(1, final_y)
  args.set_i32(2, over_y)
  m_over_scroller__notify_vertical_edge_reached.invoke_void(self.0, args)
  m_over_scroller__notify_vertical_edge_reached.release_args()
}

///|
let m_over_scroller__set_friction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/OverScroller", b"setFriction", b"(F)V", false,
)

///|
/// The amount of friction applied to flings.
/// Docs: <https://developer.android.com/reference/android/widget/OverScroller#setFriction(float)>
pub fn OverScroller::set_friction(
  self : OverScroller,
  friction : Float,
) -> Unit {
  m_over_scroller__set_friction.invoke_void_f32(self.0, friction)
}

///|
let m_over_scroller__spring_back : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/OverScroller", b"springBack", b"(IIIIII)Z", false,
)

///|
/// Call this when you want to 'spring back' into a valid coordinate range.
/// Docs: <https://developer.android.com/reference/android/widget/OverScroller#springBack(int,%20int,%20int,%20int,%20int,%20int)>
pub fn OverScroller::spring_back(
  self : OverScroller,
  start_x : Int32,
  start_y : Int32,
  min_x : Int32,
  max_x : Int32,
  min_y : Int32,
  max_y : Int32,
) -> Bool {
  let args = m_over_scroller__spring_back.borrow_args(6)
  args.set_i32(0, start_x)
  args.set_i32(1, start_y)
  args.set_i32(2, min_x)
  args.set_i32(3, max_x)
  args.set_i32(4, min_y)
  args.set_i32(5, max_y)
  let value = m_over_scroller__spring_back.invoke_bool(self.0, args)
  m_over_scroller__spring_back.release_args()
  value
}

///|
let m_over_scroller__start_scroll : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/OverScroller", b"startScroll", b"(IIII)V", false,
)

///|
/// Start scrolling by providing a starting point and the distance to travel.
/// Docs: <https://developer.android.com/reference/android/widget/OverScroller#startScroll(int,%20int,%20int,%20int)>
pub fn OverScroller::start_scroll(
  self : OverScroller,
  start_x : Int32,
  start_y : Int32,
  dx : Int32,
  dy : Int32,
) -> Unit {
  m_over_scroller__start_scroll.invoke_void_i32_i32_i32_i32(
    self.0,
    start_x,
    start_y,
    dx,
    dy,
  )
}

///|
let m_over_scroller__start_scroll_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/OverScroller", b"startScroll", b"(IIIII)V", false,
)

///|
/// Start scrolling by providing a starting point and the distance to travel.
/// Docs: <https://developer.android.com/reference/android/widget/OverScroller#startScroll(int,%20int,%20int,%20int,%20int)>
pub fn OverScroller::start_scroll_int(
  self : OverScroller,
  start_x : Int32,
  start_y : Int32,
  dx : Int32,
  dy : Int32,
  duration : Int32,
) -> Unit {
  let args = m_over_scroller__start_scroll_int.borrow_args(5)
  args.set_i32(0, start_x)
  args.set_i32(1, start_y)
  args.set_i32(2, dx)
  args.set_i32(3, dy)
  args.set_i32(4, duration)
  m_over_scroller__start_scroll_int.invoke_void(self.0, args)
  m_over_scroller__start_scroll_int.release_args()
}

///|
let m_over_scroller__start_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/OverScroller", b"getStartX", b"()I", false,
)

///|
/// Returns the start X offset in the scroll.
/// Docs: <https://developer.android.com/reference/android/widget/OverScroller#getStartX()>
pub fn OverScroller::start_x(self : OverScroller) -> Int32 {
  let value = m_over_scroller__start_x.invoke_i32_0(self.0)
  value
}

///|
let m_over_scroller__start_y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/OverScroller", b"getStartY", b"()I", false,
)

///|
/// Returns the start Y offset in the scroll.
/// Docs: <https://developer.android.com/reference/android/widget/OverScroller#getStartY()>
pub fn OverScroller::start_y(self : OverScroller) -> Int32 {
  let value = m_over_scroller__start_y.invoke_i32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] OverScroller::cast(obj : T) -> OverScroller? {
  @JniRuntime.cast(obj.as_jobject())
}
