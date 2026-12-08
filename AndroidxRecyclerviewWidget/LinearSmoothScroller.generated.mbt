///|
/// `RecyclerView.SmoothScroller` implementation which uses a `LinearInterpolator` until the target position becomes a child of the RecyclerView and then uses a `DecelerateInterpolator`
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearSmoothScroller>
/// java: androidx.recyclerview.widget.LinearSmoothScroller
pub struct LinearSmoothScroller(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LinearSmoothScroller with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LinearSmoothScroller with fn from_jobject(
  obj,
) {
  LinearSmoothScroller(obj)
}

///|
pub impl @JniRuntime.JavaObject for LinearSmoothScroller with fn static_class_name() {
  Some(b"androidx/recyclerview/widget/LinearSmoothScroller")
}

///|
pub impl Eq for LinearSmoothScroller with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LinearSmoothScroller with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LinearSmoothScroller with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LinearSmoothScroller with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LinearSmoothScroller with Eq::{equal, not_equal}

///|
pub extend LinearSmoothScroller with Hash::{hash_combine, hash}

///|
pub extend LinearSmoothScroller with Show::{output, to_string}

///|
pub impl @debug.Debug for LinearSmoothScroller with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LinearSmoothScroller",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LinearSmoothScroller with @debug.Debug::{to_repr}

///|
pub(open) trait IsLinearSmoothScroller {
  fn as_linear_smooth_scroller(Self) -> LinearSmoothScroller
}

///|
pub impl IsLinearSmoothScroller for LinearSmoothScroller with fn as_linear_smooth_scroller(
  self,
) {
  self
}

///|
pub extend LinearSmoothScroller with IsLinearSmoothScroller::{
  as_linear_smooth_scroller,
}

///|
pub impl IsRecyclerView_SmoothScroller for LinearSmoothScroller with fn as_recycler_view_smooth_scroller(
  self,
) {
  RecyclerView_SmoothScroller::from_jobject(self.0)
}

///|
pub extend LinearSmoothScroller with IsRecyclerView_SmoothScroller::{
  as_recycler_view_smooth_scroller,
}

///|
pub impl @JavaLang.IsObject for LinearSmoothScroller with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LinearSmoothScroller with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearSmoothScroller#SNAP_TO_ANY>
pub const LinearSmoothScroller_SNAP_TO_ANY : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearSmoothScroller#SNAP_TO_END>
pub const LinearSmoothScroller_SNAP_TO_END : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearSmoothScroller#SNAP_TO_START>
pub const LinearSmoothScroller_SNAP_TO_START : Int32 = -1

///|
let f_linear_smooth_scroller__m_decelerate_interpolator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/recyclerview/widget/LinearSmoothScroller", b"mDecelerateInterpolator",
  b"Landroid/view/animation/DecelerateInterpolator;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearSmoothScroller#mDecelerateInterpolator>
pub fn LinearSmoothScroller::get_m_decelerate_interpolator(
  self : LinearSmoothScroller,
) -> @AndroidViewAnimation.DecelerateInterpolator? {
  match f_linear_smooth_scroller__m_decelerate_interpolator.get_obj(self.0) {
    None => None
    Some(obj) =>
      Some(@AndroidViewAnimation.DecelerateInterpolator::from_jobject(obj))
  }
}

///|
let f_linear_smooth_scroller__m_interim_target_dx : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/recyclerview/widget/LinearSmoothScroller", b"mInterimTargetDx", b"I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearSmoothScroller#mInterimTargetDx>
pub fn LinearSmoothScroller::get_m_interim_target_dx(
  self : LinearSmoothScroller,
) -> Int32 {
  f_linear_smooth_scroller__m_interim_target_dx.get_i32(self.0)
}

///|
pub fn LinearSmoothScroller::set_m_interim_target_dx(
  self : LinearSmoothScroller,
  value : Int32,
) -> Unit {
  f_linear_smooth_scroller__m_interim_target_dx.set_i32(self.0, value)
}

///|
let f_linear_smooth_scroller__m_interim_target_dy : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/recyclerview/widget/LinearSmoothScroller", b"mInterimTargetDy", b"I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearSmoothScroller#mInterimTargetDy>
pub fn LinearSmoothScroller::get_m_interim_target_dy(
  self : LinearSmoothScroller,
) -> Int32 {
  f_linear_smooth_scroller__m_interim_target_dy.get_i32(self.0)
}

///|
pub fn LinearSmoothScroller::set_m_interim_target_dy(
  self : LinearSmoothScroller,
  value : Int32,
) -> Unit {
  f_linear_smooth_scroller__m_interim_target_dy.set_i32(self.0, value)
}

///|
let f_linear_smooth_scroller__m_linear_interpolator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/recyclerview/widget/LinearSmoothScroller", b"mLinearInterpolator", b"Landroid/view/animation/LinearInterpolator;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearSmoothScroller#mLinearInterpolator>
pub fn LinearSmoothScroller::get_m_linear_interpolator(
  self : LinearSmoothScroller,
) -> @AndroidViewAnimation.LinearInterpolator? {
  match f_linear_smooth_scroller__m_linear_interpolator.get_obj(self.0) {
    None => None
    Some(obj) =>
      Some(@AndroidViewAnimation.LinearInterpolator::from_jobject(obj))
  }
}

///|
let f_linear_smooth_scroller__m_target_vector : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/recyclerview/widget/LinearSmoothScroller", b"mTargetVector", b"Landroid/graphics/PointF;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearSmoothScroller#mTargetVector>
pub fn LinearSmoothScroller::get_m_target_vector(
  self : LinearSmoothScroller,
) -> @AndroidGraphics.PointF? {
  match f_linear_smooth_scroller__m_target_vector.get_obj(self.0) {
    None => None
    Some(obj) => Some(@AndroidGraphics.PointF::from_jobject(obj))
  }
}

///|
pub fn LinearSmoothScroller::set_m_target_vector(
  self : LinearSmoothScroller,
  value : @AndroidGraphics.PointF,
) -> Unit {
  f_linear_smooth_scroller__m_target_vector.set_obj(
    self.0,
    Some(value.as_jobject()),
  )
}

///|
let m_linear_smooth_scroller__calculate_dt_to_fit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/LinearSmoothScroller", b"calculateDtToFit", b"(IIIII)I",
  false,
)

///|
/// Helper method for `#calculateDxToMakeVisible(android.view.View, int)` and `#calculateDyToMakeVisible(android.view.View, int)`
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearSmoothScroller#calculateDtToFit(int,%20int,%20int,%20int,%20int)>
pub fn LinearSmoothScroller::calculate_dt_to_fit(
  self : LinearSmoothScroller,
  view_start : Int32,
  view_end : Int32,
  box_start : Int32,
  box_end : Int32,
  snap_preference : Int32,
) -> Int32 {
  let args = m_linear_smooth_scroller__calculate_dt_to_fit.borrow_args(5)
  args.set_i32(0, view_start)
  args.set_i32(1, view_end)
  args.set_i32(2, box_start)
  args.set_i32(3, box_end)
  args.set_i32(4, snap_preference)
  let value = m_linear_smooth_scroller__calculate_dt_to_fit.invoke_i32(
    self.0,
    args,
  )
  m_linear_smooth_scroller__calculate_dt_to_fit.release_args()
  value
}

///|
let m_linear_smooth_scroller__calculate_dx_to_make_visible : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/LinearSmoothScroller", b"calculateDxToMakeVisible",
  b"(Landroid/view/View;I)I", false,
)

///|
/// Calculates the horizontal scroll amount necessary to make the given view fully visible inside the RecyclerView.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearSmoothScroller#calculateDxToMakeVisible(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] LinearSmoothScroller::calculate_dx_to_make_visible(
  self : LinearSmoothScroller,
  view : T,
  snap_preference : Int32,
) -> Int32 {
  let value = m_linear_smooth_scroller__calculate_dx_to_make_visible.invoke_i32_obj_i32(
    self.0,
    view.as_view().as_jobject(),
    snap_preference,
  )
  value
}

///|
let m_linear_smooth_scroller__calculate_dy_to_make_visible : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/LinearSmoothScroller", b"calculateDyToMakeVisible",
  b"(Landroid/view/View;I)I", false,
)

///|
/// Calculates the vertical scroll amount necessary to make the given view fully visible inside the RecyclerView.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearSmoothScroller#calculateDyToMakeVisible(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] LinearSmoothScroller::calculate_dy_to_make_visible(
  self : LinearSmoothScroller,
  view : T,
  snap_preference : Int32,
) -> Int32 {
  let value = m_linear_smooth_scroller__calculate_dy_to_make_visible.invoke_i32_obj_i32(
    self.0,
    view.as_view().as_jobject(),
    snap_preference,
  )
  value
}

///|
let m_linear_smooth_scroller__calculate_speed_per_pixel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/LinearSmoothScroller", b"calculateSpeedPerPixel",
  b"(Landroid/util/DisplayMetrics;)F", false,
)

///|
/// Calculates the scroll speed.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearSmoothScroller#calculateSpeedPerPixel(android.util.DisplayMetrics)>
pub fn[T : @AndroidUtil.IsDisplayMetrics] LinearSmoothScroller::calculate_speed_per_pixel(
  self : LinearSmoothScroller,
  display_metrics : T,
) -> Float {
  let args = m_linear_smooth_scroller__calculate_speed_per_pixel.borrow_args(1)
  let held0 = display_metrics.as_display_metrics().as_jobject()
  args.set_obj(0, held0)
  let value = m_linear_smooth_scroller__calculate_speed_per_pixel.invoke_f32(
    self.0,
    args,
  )
  m_linear_smooth_scroller__calculate_speed_per_pixel.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_linear_smooth_scroller__calculate_time_for_deceleration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/LinearSmoothScroller", b"calculateTimeForDeceleration",
  b"(I)I", false,
)

///|
/// Calculates the time for deceleration so that transition from LinearInterpolator to DecelerateInterpolator looks smooth.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearSmoothScroller#calculateTimeForDeceleration(int)>
pub fn LinearSmoothScroller::calculate_time_for_deceleration(
  self : LinearSmoothScroller,
  dx : Int32,
) -> Int32 {
  let value = m_linear_smooth_scroller__calculate_time_for_deceleration.invoke_i32_i32(
    self.0,
    dx,
  )
  value
}

///|
let m_linear_smooth_scroller__calculate_time_for_scrolling : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/LinearSmoothScroller", b"calculateTimeForScrolling",
  b"(I)I", false,
)

///|
/// Calculates the time it should take to scroll the given distance (in pixels)
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearSmoothScroller#calculateTimeForScrolling(int)>
pub fn LinearSmoothScroller::calculate_time_for_scrolling(
  self : LinearSmoothScroller,
  dx : Int32,
) -> Int32 {
  let value = m_linear_smooth_scroller__calculate_time_for_scrolling.invoke_i32_i32(
    self.0,
    dx,
  )
  value
}

///|
let m_linear_smooth_scroller__horizontal_snap_preference : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/LinearSmoothScroller", b"getHorizontalSnapPreference",
  b"()I", false,
)

///|
/// When scrolling towards a child view, this method defines whether we should align the left or the right edge of the child with the parent RecyclerView.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearSmoothScroller#getHorizontalSnapPreference()>
pub fn LinearSmoothScroller::horizontal_snap_preference(
  self : LinearSmoothScroller,
) -> Int32 {
  let value = m_linear_smooth_scroller__horizontal_snap_preference.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_linear_smooth_scroller__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/LinearSmoothScroller", b"<init>", b"(Landroid/content/Context;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearSmoothScroller#LinearSmoothScroller(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] LinearSmoothScroller::new(
  context : T,
) -> LinearSmoothScroller {
  let made = m_linear_smooth_scroller__new.invoke_new_obj(
    context.as_context().as_jobject(),
  )
  match made {
    Some(obj) => LinearSmoothScroller::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LinearSmoothScroller::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_linear_smooth_scroller__on_seek_target_step : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/LinearSmoothScroller", b"onSeekTargetStep", b"(IILandroidx/recyclerview/widget/RecyclerView$State;Landroidx/recyclerview/widget/RecyclerView$SmoothScroller$Action;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearSmoothScroller#onSeekTargetStep(int,%20int,%20androidx.recyclerview.widget.RecyclerView.State,%20androidx.recyclerview.widget.RecyclerView.SmoothScroller.Action)>
pub fn[T2 : IsRecyclerView_State, T3 : IsRecyclerView_SmoothScroller_Action] LinearSmoothScroller::on_seek_target_step(
  self : LinearSmoothScroller,
  dx : Int32,
  dy : Int32,
  state : T2,
  action : T3,
) -> Unit {
  let args = m_linear_smooth_scroller__on_seek_target_step.borrow_args(4)
  args.set_i32(0, dx)
  args.set_i32(1, dy)
  let held2 = state.as_recycler_view_state().as_jobject()
  args.set_obj(2, held2)
  let held3 = action.as_recycler_view_smooth_scroller_action().as_jobject()
  args.set_obj(3, held3)
  m_linear_smooth_scroller__on_seek_target_step.invoke_void(self.0, args)
  m_linear_smooth_scroller__on_seek_target_step.release_args()
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
}

///|
let m_linear_smooth_scroller__on_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/LinearSmoothScroller", b"onStart", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearSmoothScroller#onStart()>
pub fn LinearSmoothScroller::on_start(self : LinearSmoothScroller) -> Unit {
  m_linear_smooth_scroller__on_start.invoke_void_0(self.0)
}

///|
let m_linear_smooth_scroller__on_stop : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/LinearSmoothScroller", b"onStop", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearSmoothScroller#onStop()>
pub fn LinearSmoothScroller::on_stop(self : LinearSmoothScroller) -> Unit {
  m_linear_smooth_scroller__on_stop.invoke_void_0(self.0)
}

///|
let m_linear_smooth_scroller__on_target_found : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/LinearSmoothScroller", b"onTargetFound", b"(Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView$State;Landroidx/recyclerview/widget/RecyclerView$SmoothScroller$Action;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearSmoothScroller#onTargetFound(android.view.View,%20androidx.recyclerview.widget.RecyclerView.State,%20androidx.recyclerview.widget.RecyclerView.SmoothScroller.Action)>
pub fn[
  T0 : @AndroidView.IsView,
  T1 : IsRecyclerView_State,
  T2 : IsRecyclerView_SmoothScroller_Action,
] LinearSmoothScroller::on_target_found(
  self : LinearSmoothScroller,
  target_view : T0,
  state : T1,
  action : T2,
) -> Unit {
  let args = m_linear_smooth_scroller__on_target_found.borrow_args(3)
  let held0 = target_view.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = state.as_recycler_view_state().as_jobject()
  args.set_obj(1, held1)
  let held2 = action.as_recycler_view_smooth_scroller_action().as_jobject()
  args.set_obj(2, held2)
  m_linear_smooth_scroller__on_target_found.invoke_void(self.0, args)
  m_linear_smooth_scroller__on_target_found.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_linear_smooth_scroller__update_action_for_interim_target : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/LinearSmoothScroller", b"updateActionForInterimTarget",
  b"(Landroidx/recyclerview/widget/RecyclerView$SmoothScroller$Action;)V", false,
)

///|
/// When the target scroll position is not a child of the RecyclerView, this method calculates a direction vector towards that child and triggers a smooth scroll.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearSmoothScroller#updateActionForInterimTarget(androidx.recyclerview.widget.RecyclerView.SmoothScroller.Action)>
pub fn[T : IsRecyclerView_SmoothScroller_Action] LinearSmoothScroller::update_action_for_interim_target(
  self : LinearSmoothScroller,
  action : T,
) -> Unit {
  m_linear_smooth_scroller__update_action_for_interim_target.invoke_void_obj(
    self.0,
    action.as_recycler_view_smooth_scroller_action().as_jobject(),
  )
}

///|
let m_linear_smooth_scroller__vertical_snap_preference : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/LinearSmoothScroller", b"getVerticalSnapPreference",
  b"()I", false,
)

///|
/// When scrolling towards a child view, this method defines whether we should align the top or the bottom edge of the child with the parent RecyclerView.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearSmoothScroller#getVerticalSnapPreference()>
pub fn LinearSmoothScroller::vertical_snap_preference(
  self : LinearSmoothScroller,
) -> Int32 {
  let value = m_linear_smooth_scroller__vertical_snap_preference.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] LinearSmoothScroller::cast(
  obj : T,
) -> LinearSmoothScroller? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.SmoothScroller#setTargetPosition(int)>
pub fn LinearSmoothScroller::set_target_position(
  self : LinearSmoothScroller,
  target_position : Int32,
) -> Unit {
  self.as_recycler_view_smooth_scroller().set_target_position(target_position)
}

///|
/// Compute the scroll vector for a given target position.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.SmoothScroller#computeScrollVectorForPosition(int)>
pub fn LinearSmoothScroller::compute_scroll_vector_for_position(
  self : LinearSmoothScroller,
  target_position : Int32,
) -> @AndroidGraphics.PointF? {
  self
  .as_recycler_view_smooth_scroller()
  .compute_scroll_vector_for_position(target_position)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.SmoothScroller#getLayoutManager()>
pub fn LinearSmoothScroller::layout_manager(
  self : LinearSmoothScroller,
) -> RecyclerView_LayoutManager? {
  self.as_recycler_view_smooth_scroller().layout_manager()
}

///|
/// Stops running the SmoothScroller in each animation callback.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.SmoothScroller#stop()>
pub fn LinearSmoothScroller::stop(self : LinearSmoothScroller) -> Unit {
  self.as_recycler_view_smooth_scroller().stop()
}

///|
/// Returns true if SmoothScroller has been started but has not received the first animation callback yet.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.SmoothScroller#isPendingInitialRun()>
pub fn LinearSmoothScroller::is_pending_initial_run(
  self : LinearSmoothScroller,
) -> Bool {
  self.as_recycler_view_smooth_scroller().is_pending_initial_run()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.SmoothScroller#isRunning()>
pub fn LinearSmoothScroller::is_running(self : LinearSmoothScroller) -> Bool {
  self.as_recycler_view_smooth_scroller().is_running()
}

///|
/// Returns the adapter position of the target item
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.SmoothScroller#getTargetPosition()>
pub fn LinearSmoothScroller::target_position(
  self : LinearSmoothScroller,
) -> Int32 {
  self.as_recycler_view_smooth_scroller().target_position()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.SmoothScroller#getChildPosition(android.view.View)>
pub fn[T : @AndroidView.IsView] LinearSmoothScroller::get_child_position(
  self : LinearSmoothScroller,
  view : T,
) -> Int32 {
  self.as_recycler_view_smooth_scroller().get_child_position(view)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.SmoothScroller#getChildCount()>
pub fn LinearSmoothScroller::child_count(self : LinearSmoothScroller) -> Int32 {
  self.as_recycler_view_smooth_scroller().child_count()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.SmoothScroller#findViewByPosition(int)>
pub fn LinearSmoothScroller::find_view_by_position(
  self : LinearSmoothScroller,
  position : Int32,
) -> @AndroidView.View? {
  self.as_recycler_view_smooth_scroller().find_view_by_position(position)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.SmoothScroller#instantScrollToPosition(int)>
pub fn LinearSmoothScroller::instant_scroll_to_position(
  self : LinearSmoothScroller,
  position : Int32,
) -> Unit {
  self.as_recycler_view_smooth_scroller().instant_scroll_to_position(position)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.SmoothScroller#onChildAttachedToWindow(android.view.View)>
pub fn[T : @AndroidView.IsView] LinearSmoothScroller::on_child_attached_to_window(
  self : LinearSmoothScroller,
  child : T,
) -> Unit {
  self.as_recycler_view_smooth_scroller().on_child_attached_to_window(child)
}

///|
/// Normalizes the vector.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.SmoothScroller#normalize(android.graphics.PointF)>
pub fn[T : @AndroidGraphics.IsPointF] LinearSmoothScroller::normalize(
  self : LinearSmoothScroller,
  scroll_vector : T,
) -> Unit {
  self.as_recycler_view_smooth_scroller().normalize(scroll_vector)
}
