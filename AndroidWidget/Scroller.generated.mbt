///|
/// This class encapsulates scrolling.
/// Docs: <https://developer.android.com/reference/android/widget/Scroller>
/// java: android.widget.Scroller
pub struct Scroller(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Scroller with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Scroller with fn from_jobject(obj) {
  Scroller(obj)
}

///|
pub impl @JniRuntime.JavaObject for Scroller with fn static_class_name() {
  Some(b"android/widget/Scroller")
}

///|
pub impl Eq for Scroller with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Scroller with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Scroller with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Scroller with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Scroller with Eq::{equal, not_equal}

///|
pub extend Scroller with Hash::{hash_combine, hash}

///|
pub extend Scroller with Show::{output, to_string}

///|
pub impl @debug.Debug for Scroller with fn to_repr(self) {
  @debug.Repr::opaque_("Scroller", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Scroller with @debug.Debug::{to_repr}

///|
pub(open) trait IsScroller {
  fn as_scroller(Self) -> Scroller
}

///|
pub impl IsScroller for Scroller with fn as_scroller(self) {
  self
}

///|
pub extend Scroller with IsScroller::{as_scroller}

///|
pub impl @JavaLang.IsObject for Scroller with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Scroller with @JavaLang.IsObject::{as_object}

///|
let m_scroller__abort_animation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Scroller", b"abortAnimation", b"()V", false,
)

///|
/// Stops the animation.
/// Docs: <https://developer.android.com/reference/android/widget/Scroller#abortAnimation()>
pub fn Scroller::abort_animation(self : Scroller) -> Unit {
  m_scroller__abort_animation.invoke_void_0(self.0)
}

///|
let m_scroller__compute_scroll_offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Scroller", b"computeScrollOffset", b"()Z", false,
)

///|
/// Call this when you want to know the new location.
/// Docs: <https://developer.android.com/reference/android/widget/Scroller#computeScrollOffset()>
pub fn Scroller::compute_scroll_offset(self : Scroller) -> Bool {
  let value = m_scroller__compute_scroll_offset.invoke_bool_0(self.0)
  value
}

///|
let m_scroller__curr_velocity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Scroller", b"getCurrVelocity", b"()F", false,
)

///|
/// Returns the current velocity.
/// Docs: <https://developer.android.com/reference/android/widget/Scroller#getCurrVelocity()>
pub fn Scroller::curr_velocity(self : Scroller) -> Float {
  let value = m_scroller__curr_velocity.invoke_f32_0(self.0)
  value
}

///|
let m_scroller__curr_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Scroller", b"getCurrX", b"()I", false,
)

///|
/// Returns the current X offset in the scroll.
/// Docs: <https://developer.android.com/reference/android/widget/Scroller#getCurrX()>
pub fn Scroller::curr_x(self : Scroller) -> Int32 {
  let value = m_scroller__curr_x.invoke_i32_0(self.0)
  value
}

///|
let m_scroller__curr_y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Scroller", b"getCurrY", b"()I", false,
)

///|
/// Returns the current Y offset in the scroll.
/// Docs: <https://developer.android.com/reference/android/widget/Scroller#getCurrY()>
pub fn Scroller::curr_y(self : Scroller) -> Int32 {
  let value = m_scroller__curr_y.invoke_i32_0(self.0)
  value
}

///|
let m_scroller__duration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Scroller", b"getDuration", b"()I", false,
)

///|
/// Returns how long the scroll event will take, in milliseconds.
/// Docs: <https://developer.android.com/reference/android/widget/Scroller#getDuration()>
pub fn Scroller::duration(self : Scroller) -> Int32 {
  let value = m_scroller__duration.invoke_i32_0(self.0)
  value
}

///|
let m_scroller__extend_duration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Scroller", b"extendDuration", b"(I)V", false,
)

///|
/// Extend the scroll animation.
/// Docs: <https://developer.android.com/reference/android/widget/Scroller#extendDuration(int)>
pub fn Scroller::extend_duration(self : Scroller, extend_ : Int32) -> Unit {
  m_scroller__extend_duration.invoke_void_i32(self.0, extend_)
}

///|
let m_scroller__final_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Scroller", b"getFinalX", b"()I", false,
)

///|
/// Returns where the scroll will end.
/// Docs: <https://developer.android.com/reference/android/widget/Scroller#getFinalX()>
pub fn Scroller::final_x(self : Scroller) -> Int32 {
  let value = m_scroller__final_x.invoke_i32_0(self.0)
  value
}

///|
let m_scroller__final_y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Scroller", b"getFinalY", b"()I", false,
)

///|
/// Returns where the scroll will end.
/// Docs: <https://developer.android.com/reference/android/widget/Scroller#getFinalY()>
pub fn Scroller::final_y(self : Scroller) -> Int32 {
  let value = m_scroller__final_y.invoke_i32_0(self.0)
  value
}

///|
let m_scroller__fling : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Scroller", b"fling", b"(IIIIIIII)V", false,
)

///|
/// Start scrolling based on a fling gesture.
/// Docs: <https://developer.android.com/reference/android/widget/Scroller#fling(int,%20int,%20int,%20int,%20int,%20int,%20int,%20int)>
pub fn Scroller::fling(
  self : Scroller,
  start_x : Int32,
  start_y : Int32,
  velocity_x : Int32,
  velocity_y : Int32,
  min_x : Int32,
  max_x : Int32,
  min_y : Int32,
  max_y : Int32,
) -> Unit {
  let args = m_scroller__fling.borrow_args(8)
  args.set_i32(0, start_x)
  args.set_i32(1, start_y)
  args.set_i32(2, velocity_x)
  args.set_i32(3, velocity_y)
  args.set_i32(4, min_x)
  args.set_i32(5, max_x)
  args.set_i32(6, min_y)
  args.set_i32(7, max_y)
  m_scroller__fling.invoke_void(self.0, args)
  m_scroller__fling.release_args()
}

///|
let m_scroller__force_finished : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Scroller", b"forceFinished", b"(Z)V", false,
)

///|
/// Force the finished field to a particular value.
/// Docs: <https://developer.android.com/reference/android/widget/Scroller#forceFinished(boolean)>
pub fn Scroller::force_finished(self : Scroller, finished : Bool) -> Unit {
  m_scroller__force_finished.invoke_void_bool(self.0, finished)
}

///|
let m_scroller__is_finished : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Scroller", b"isFinished", b"()Z", false,
)

///|
/// Returns whether the scroller has finished scrolling.
/// Docs: <https://developer.android.com/reference/android/widget/Scroller#isFinished()>
pub fn Scroller::is_finished(self : Scroller) -> Bool {
  let value = m_scroller__is_finished.invoke_bool_0(self.0)
  value
}

///|
let m_scroller__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Scroller", b"<init>", b"(Landroid/content/Context;)V", false,
)

///|
/// Create a Scroller with the default duration and interpolator.
/// Docs: <https://developer.android.com/reference/android/widget/Scroller#Scroller(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] Scroller::new(context : T) -> Scroller {
  let made = m_scroller__new.invoke_new_obj(context.as_context().as_jobject())
  match made {
    Some(obj) => Scroller::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Scroller::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_scroller__new_interpolator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Scroller", b"<init>", b"(Landroid/content/Context;Landroid/view/animation/Interpolator;)V",
  false,
)

///|
/// Create a Scroller with the specified interpolator.
/// Docs: <https://developer.android.com/reference/android/widget/Scroller#Scroller(android.content.Context,%20android.view.animation.Interpolator)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T1 : @AndroidViewAnimation.IsInterpolator,
] Scroller::new_interpolator(
  context : T0,
  interpolator : T1,
) -> Scroller {
  let args = m_scroller__new_interpolator.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = interpolator.as_interpolator().as_jobject()
  args.set_obj(1, held1)
  let made = m_scroller__new_interpolator.invoke_new(args)
  m_scroller__new_interpolator.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => Scroller::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Scroller::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_scroller__new_interpolator_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Scroller", b"<init>", b"(Landroid/content/Context;Landroid/view/animation/Interpolator;Z)V",
  false,
)

///|
/// Create a Scroller with the specified interpolator.
/// Docs: <https://developer.android.com/reference/android/widget/Scroller#Scroller(android.content.Context,%20android.view.animation.Interpolator,%20boolean)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T1 : @AndroidViewAnimation.IsInterpolator,
] Scroller::new_interpolator_bool(
  context : T0,
  interpolator : T1,
  flywheel : Bool,
) -> Scroller {
  let args = m_scroller__new_interpolator_bool.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = interpolator.as_interpolator().as_jobject()
  args.set_obj(1, held1)
  args.set_bool(2, flywheel)
  let made = m_scroller__new_interpolator_bool.invoke_new(args)
  m_scroller__new_interpolator_bool.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => Scroller::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Scroller::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_scroller__set_final_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Scroller", b"setFinalX", b"(I)V", false,
)

///|
/// Sets the final position (X) for this scroller.
/// Docs: <https://developer.android.com/reference/android/widget/Scroller#setFinalX(int)>
pub fn Scroller::set_final_x(self : Scroller, new_x : Int32) -> Unit {
  m_scroller__set_final_x.invoke_void_i32(self.0, new_x)
}

///|
let m_scroller__set_final_y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Scroller", b"setFinalY", b"(I)V", false,
)

///|
/// Sets the final position (Y) for this scroller.
/// Docs: <https://developer.android.com/reference/android/widget/Scroller#setFinalY(int)>
pub fn Scroller::set_final_y(self : Scroller, new_y : Int32) -> Unit {
  m_scroller__set_final_y.invoke_void_i32(self.0, new_y)
}

///|
let m_scroller__set_friction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Scroller", b"setFriction", b"(F)V", false,
)

///|
/// The amount of friction applied to flings.
/// Docs: <https://developer.android.com/reference/android/widget/Scroller#setFriction(float)>
pub fn Scroller::set_friction(self : Scroller, friction : Float) -> Unit {
  m_scroller__set_friction.invoke_void_f32(self.0, friction)
}

///|
let m_scroller__start_scroll : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Scroller", b"startScroll", b"(IIII)V", false,
)

///|
/// Start scrolling by providing a starting point and the distance to travel.
/// Docs: <https://developer.android.com/reference/android/widget/Scroller#startScroll(int,%20int,%20int,%20int)>
pub fn Scroller::start_scroll(
  self : Scroller,
  start_x : Int32,
  start_y : Int32,
  dx : Int32,
  dy : Int32,
) -> Unit {
  m_scroller__start_scroll.invoke_void_i32_i32_i32_i32(
    self.0,
    start_x,
    start_y,
    dx,
    dy,
  )
}

///|
let m_scroller__start_scroll_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Scroller", b"startScroll", b"(IIIII)V", false,
)

///|
/// Start scrolling by providing a starting point, the distance to travel, and the duration of the scroll.
/// Docs: <https://developer.android.com/reference/android/widget/Scroller#startScroll(int,%20int,%20int,%20int,%20int)>
pub fn Scroller::start_scroll_int(
  self : Scroller,
  start_x : Int32,
  start_y : Int32,
  dx : Int32,
  dy : Int32,
  duration : Int32,
) -> Unit {
  let args = m_scroller__start_scroll_int.borrow_args(5)
  args.set_i32(0, start_x)
  args.set_i32(1, start_y)
  args.set_i32(2, dx)
  args.set_i32(3, dy)
  args.set_i32(4, duration)
  m_scroller__start_scroll_int.invoke_void(self.0, args)
  m_scroller__start_scroll_int.release_args()
}

///|
let m_scroller__start_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Scroller", b"getStartX", b"()I", false,
)

///|
/// Returns the start X offset in the scroll.
/// Docs: <https://developer.android.com/reference/android/widget/Scroller#getStartX()>
pub fn Scroller::start_x(self : Scroller) -> Int32 {
  let value = m_scroller__start_x.invoke_i32_0(self.0)
  value
}

///|
let m_scroller__start_y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Scroller", b"getStartY", b"()I", false,
)

///|
/// Returns the start Y offset in the scroll.
/// Docs: <https://developer.android.com/reference/android/widget/Scroller#getStartY()>
pub fn Scroller::start_y(self : Scroller) -> Int32 {
  let value = m_scroller__start_y.invoke_i32_0(self.0)
  value
}

///|
let m_scroller__time_passed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Scroller", b"timePassed", b"()I", false,
)

///|
/// Returns the time elapsed since the beginning of the scrolling.
/// Docs: <https://developer.android.com/reference/android/widget/Scroller#timePassed()>
pub fn Scroller::time_passed(self : Scroller) -> Int32 {
  let value = m_scroller__time_passed.invoke_i32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] Scroller::cast(obj : T) -> Scroller? {
  @JniRuntime.cast(obj.as_jobject())
}
