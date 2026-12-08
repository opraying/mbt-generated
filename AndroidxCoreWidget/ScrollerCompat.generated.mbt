///|
/// Provides access to new `android.widget.Scroller Scroller` APIs when available.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/ScrollerCompat>
/// java: androidx.core.widget.ScrollerCompat
pub struct ScrollerCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ScrollerCompat with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ScrollerCompat with fn from_jobject(obj) {
  ScrollerCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for ScrollerCompat with fn static_class_name() {
  Some(b"androidx/core/widget/ScrollerCompat")
}

///|
pub impl Eq for ScrollerCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ScrollerCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ScrollerCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ScrollerCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ScrollerCompat with Eq::{equal, not_equal}

///|
pub extend ScrollerCompat with Hash::{hash_combine, hash}

///|
pub extend ScrollerCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for ScrollerCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ScrollerCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ScrollerCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsScrollerCompat {
  fn as_scroller_compat(Self) -> ScrollerCompat
}

///|
pub impl IsScrollerCompat for ScrollerCompat with fn as_scroller_compat(self) {
  self
}

///|
pub extend ScrollerCompat with IsScrollerCompat::{as_scroller_compat}

///|
pub impl @JavaLang.IsObject for ScrollerCompat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ScrollerCompat with @JavaLang.IsObject::{as_object}

///|
let m_scroller_compat__abort_animation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/ScrollerCompat", b"abortAnimation", b"()V", false,
)

///|
/// Stops the animation.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/ScrollerCompat#abortAnimation()>
pub fn ScrollerCompat::abort_animation(self : ScrollerCompat) -> Unit {
  m_scroller_compat__abort_animation.invoke_void_0(self.0)
}

///|
let m_scroller_compat__compute_scroll_offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/ScrollerCompat", b"computeScrollOffset", b"()Z", false,
)

///|
/// Call this when you want to know the new location.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/ScrollerCompat#computeScrollOffset()>
pub fn ScrollerCompat::compute_scroll_offset(self : ScrollerCompat) -> Bool {
  let value = m_scroller_compat__compute_scroll_offset.invoke_bool_0(self.0)
  value
}

///|
let m_scroller_compat__create : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/ScrollerCompat", b"create", b"(Landroid/content/Context;)Landroidx/core/widget/ScrollerCompat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/ScrollerCompat#create(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] ScrollerCompat::create(
  context : T,
) -> ScrollerCompat? {
  let value = m_scroller_compat__create.invoke_static_obj_obj(
    context.as_context().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(ScrollerCompat::from_jobject(obj))
  }
}

///|
let m_scroller_compat__create_interpolator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/ScrollerCompat", b"create", b"(Landroid/content/Context;Landroid/view/animation/Interpolator;)Landroidx/core/widget/ScrollerCompat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/ScrollerCompat#create(android.content.Context,%20android.view.animation.Interpolator)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T1 : @AndroidViewAnimation.IsInterpolator,
] ScrollerCompat::create_interpolator(
  context : T0,
  interpolator : T1,
) -> ScrollerCompat? {
  let args = m_scroller_compat__create_interpolator.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = interpolator.as_interpolator().as_jobject()
  args.set_obj(1, held1)
  let value = m_scroller_compat__create_interpolator.invoke_static_obj(args)
  m_scroller_compat__create_interpolator.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(ScrollerCompat::from_jobject(obj))
  }
}

///|
let m_scroller_compat__curr_velocity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/ScrollerCompat", b"getCurrVelocity", b"()F", false,
)

///|
/// Returns the current velocity on platform versions that support it.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/ScrollerCompat#getCurrVelocity()>
pub fn ScrollerCompat::curr_velocity(self : ScrollerCompat) -> Float {
  let value = m_scroller_compat__curr_velocity.invoke_f32_0(self.0)
  value
}

///|
let m_scroller_compat__curr_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/ScrollerCompat", b"getCurrX", b"()I", false,
)

///|
/// Returns the current X offset in the scroll.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/ScrollerCompat#getCurrX()>
pub fn ScrollerCompat::curr_x(self : ScrollerCompat) -> Int32 {
  let value = m_scroller_compat__curr_x.invoke_i32_0(self.0)
  value
}

///|
let m_scroller_compat__curr_y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/ScrollerCompat", b"getCurrY", b"()I", false,
)

///|
/// Returns the current Y offset in the scroll.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/ScrollerCompat#getCurrY()>
pub fn ScrollerCompat::curr_y(self : ScrollerCompat) -> Int32 {
  let value = m_scroller_compat__curr_y.invoke_i32_0(self.0)
  value
}

///|
let m_scroller_compat__final_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/ScrollerCompat", b"getFinalX", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/ScrollerCompat#getFinalX()>
pub fn ScrollerCompat::final_x(self : ScrollerCompat) -> Int32 {
  let value = m_scroller_compat__final_x.invoke_i32_0(self.0)
  value
}

///|
let m_scroller_compat__final_y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/ScrollerCompat", b"getFinalY", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/ScrollerCompat#getFinalY()>
pub fn ScrollerCompat::final_y(self : ScrollerCompat) -> Int32 {
  let value = m_scroller_compat__final_y.invoke_i32_0(self.0)
  value
}

///|
let m_scroller_compat__fling : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/ScrollerCompat", b"fling", b"(IIIIIIII)V", false,
)

///|
/// Start scrolling based on a fling gesture.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/ScrollerCompat#fling(int,%20int,%20int,%20int,%20int,%20int,%20int,%20int)>
pub fn ScrollerCompat::fling(
  self : ScrollerCompat,
  start_x : Int32,
  start_y : Int32,
  velocity_x : Int32,
  velocity_y : Int32,
  min_x : Int32,
  max_x : Int32,
  min_y : Int32,
  max_y : Int32,
) -> Unit {
  let args = m_scroller_compat__fling.borrow_args(8)
  args.set_i32(0, start_x)
  args.set_i32(1, start_y)
  args.set_i32(2, velocity_x)
  args.set_i32(3, velocity_y)
  args.set_i32(4, min_x)
  args.set_i32(5, max_x)
  args.set_i32(6, min_y)
  args.set_i32(7, max_y)
  m_scroller_compat__fling.invoke_void(self.0, args)
  m_scroller_compat__fling.release_args()
}

///|
let m_scroller_compat__fling_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/ScrollerCompat", b"fling", b"(IIIIIIIIII)V", false,
)

///|
/// Start scrolling based on a fling gesture.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/ScrollerCompat#fling(int,%20int,%20int,%20int,%20int,%20int,%20int,%20int,%20int,%20int)>
pub fn ScrollerCompat::fling_int_int(
  self : ScrollerCompat,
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
  let args = m_scroller_compat__fling_int_int.borrow_args(10)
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
  m_scroller_compat__fling_int_int.invoke_void(self.0, args)
  m_scroller_compat__fling_int_int.release_args()
}

///|
let m_scroller_compat__is_finished : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/ScrollerCompat", b"isFinished", b"()Z", false,
)

///|
/// Returns whether the scroller has finished scrolling.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/ScrollerCompat#isFinished()>
pub fn ScrollerCompat::is_finished(self : ScrollerCompat) -> Bool {
  let value = m_scroller_compat__is_finished.invoke_bool_0(self.0)
  value
}

///|
let m_scroller_compat__is_over_scrolled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/ScrollerCompat", b"isOverScrolled", b"()Z", false,
)

///|
/// Returns whether the current Scroller is currently returning to a valid position.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/ScrollerCompat#isOverScrolled()>
pub fn ScrollerCompat::is_over_scrolled(self : ScrollerCompat) -> Bool {
  let value = m_scroller_compat__is_over_scrolled.invoke_bool_0(self.0)
  value
}

///|
let m_scroller_compat__notify_horizontal_edge_reached : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/ScrollerCompat", b"notifyHorizontalEdgeReached", b"(III)V",
  false,
)

///|
/// Notify the scroller that we've reached a horizontal boundary.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/ScrollerCompat#notifyHorizontalEdgeReached(int,%20int,%20int)>
pub fn ScrollerCompat::notify_horizontal_edge_reached(
  self : ScrollerCompat,
  start_x : Int32,
  final_x : Int32,
  over_x : Int32,
) -> Unit {
  let args = m_scroller_compat__notify_horizontal_edge_reached.borrow_args(3)
  args.set_i32(0, start_x)
  args.set_i32(1, final_x)
  args.set_i32(2, over_x)
  m_scroller_compat__notify_horizontal_edge_reached.invoke_void(self.0, args)
  m_scroller_compat__notify_horizontal_edge_reached.release_args()
}

///|
let m_scroller_compat__notify_vertical_edge_reached : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/ScrollerCompat", b"notifyVerticalEdgeReached", b"(III)V",
  false,
)

///|
/// Notify the scroller that we've reached a vertical boundary.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/ScrollerCompat#notifyVerticalEdgeReached(int,%20int,%20int)>
pub fn ScrollerCompat::notify_vertical_edge_reached(
  self : ScrollerCompat,
  start_y : Int32,
  final_y : Int32,
  over_y : Int32,
) -> Unit {
  let args = m_scroller_compat__notify_vertical_edge_reached.borrow_args(3)
  args.set_i32(0, start_y)
  args.set_i32(1, final_y)
  args.set_i32(2, over_y)
  m_scroller_compat__notify_vertical_edge_reached.invoke_void(self.0, args)
  m_scroller_compat__notify_vertical_edge_reached.release_args()
}

///|
let m_scroller_compat__spring_back : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/ScrollerCompat", b"springBack", b"(IIIIII)Z", false,
)

///|
/// Call this when you want to 'spring back' into a valid coordinate range.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/ScrollerCompat#springBack(int,%20int,%20int,%20int,%20int,%20int)>
pub fn ScrollerCompat::spring_back(
  self : ScrollerCompat,
  start_x : Int32,
  start_y : Int32,
  min_x : Int32,
  max_x : Int32,
  min_y : Int32,
  max_y : Int32,
) -> Bool {
  let args = m_scroller_compat__spring_back.borrow_args(6)
  args.set_i32(0, start_x)
  args.set_i32(1, start_y)
  args.set_i32(2, min_x)
  args.set_i32(3, max_x)
  args.set_i32(4, min_y)
  args.set_i32(5, max_y)
  let value = m_scroller_compat__spring_back.invoke_bool(self.0, args)
  m_scroller_compat__spring_back.release_args()
  value
}

///|
let m_scroller_compat__start_scroll : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/ScrollerCompat", b"startScroll", b"(IIII)V", false,
)

///|
/// Start scrolling by providing a starting point and the distance to travel.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/ScrollerCompat#startScroll(int,%20int,%20int,%20int)>
pub fn ScrollerCompat::start_scroll(
  self : ScrollerCompat,
  start_x : Int32,
  start_y : Int32,
  dx : Int32,
  dy : Int32,
) -> Unit {
  m_scroller_compat__start_scroll.invoke_void_i32_i32_i32_i32(
    self.0,
    start_x,
    start_y,
    dx,
    dy,
  )
}

///|
let m_scroller_compat__start_scroll_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/ScrollerCompat", b"startScroll", b"(IIIII)V", false,
)

///|
/// Start scrolling by providing a starting point and the distance to travel.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/ScrollerCompat#startScroll(int,%20int,%20int,%20int,%20int)>
pub fn ScrollerCompat::start_scroll_int(
  self : ScrollerCompat,
  start_x : Int32,
  start_y : Int32,
  dx : Int32,
  dy : Int32,
  duration : Int32,
) -> Unit {
  let args = m_scroller_compat__start_scroll_int.borrow_args(5)
  args.set_i32(0, start_x)
  args.set_i32(1, start_y)
  args.set_i32(2, dx)
  args.set_i32(3, dy)
  args.set_i32(4, duration)
  m_scroller_compat__start_scroll_int.invoke_void(self.0, args)
  m_scroller_compat__start_scroll_int.release_args()
}

///|
pub fn[T : @JniRuntime.JavaObject] ScrollerCompat::cast(
  obj : T,
) -> ScrollerCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
