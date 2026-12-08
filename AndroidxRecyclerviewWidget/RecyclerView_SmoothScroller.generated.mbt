///|
/// Base class for smooth scrolling.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.SmoothScroller>
/// java: androidx.recyclerview.widget.RecyclerView$SmoothScroller
pub struct RecyclerView_SmoothScroller(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RecyclerView_SmoothScroller with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RecyclerView_SmoothScroller with fn from_jobject(
  obj,
) {
  RecyclerView_SmoothScroller(obj)
}

///|
pub impl @JniRuntime.JavaObject for RecyclerView_SmoothScroller with fn static_class_name() {
  Some(b"androidx/recyclerview/widget/RecyclerView$SmoothScroller")
}

///|
pub impl Eq for RecyclerView_SmoothScroller with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RecyclerView_SmoothScroller with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RecyclerView_SmoothScroller with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RecyclerView_SmoothScroller with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RecyclerView_SmoothScroller with Eq::{equal, not_equal}

///|
pub extend RecyclerView_SmoothScroller with Hash::{hash_combine, hash}

///|
pub extend RecyclerView_SmoothScroller with Show::{output, to_string}

///|
pub impl @debug.Debug for RecyclerView_SmoothScroller with fn to_repr(self) {
  @debug.Repr::opaque_(
    "RecyclerView_SmoothScroller",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RecyclerView_SmoothScroller with @debug.Debug::{to_repr}

///|
pub(open) trait IsRecyclerView_SmoothScroller {
  fn as_recycler_view_smooth_scroller(Self) -> RecyclerView_SmoothScroller
}

///|
pub impl IsRecyclerView_SmoothScroller for RecyclerView_SmoothScroller with fn as_recycler_view_smooth_scroller(
  self,
) {
  self
}

///|
pub extend RecyclerView_SmoothScroller with IsRecyclerView_SmoothScroller::{
  as_recycler_view_smooth_scroller,
}

///|
pub impl @JavaLang.IsObject for RecyclerView_SmoothScroller with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RecyclerView_SmoothScroller with @JavaLang.IsObject::{as_object}

///|
let m_recycler_view_smooth_scroller__child_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$SmoothScroller", b"getChildCount",
  b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.SmoothScroller#getChildCount()>
pub fn RecyclerView_SmoothScroller::child_count(
  self : RecyclerView_SmoothScroller,
) -> Int32 {
  let value = m_recycler_view_smooth_scroller__child_count.invoke_i32_0(self.0)
  value
}

///|
let m_recycler_view_smooth_scroller__compute_scroll_vector_for_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$SmoothScroller", b"computeScrollVectorForPosition",
  b"(I)Landroid/graphics/PointF;", false,
)

///|
/// Compute the scroll vector for a given target position.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.SmoothScroller#computeScrollVectorForPosition(int)>
pub fn RecyclerView_SmoothScroller::compute_scroll_vector_for_position(
  self : RecyclerView_SmoothScroller,
  target_position : Int32,
) -> @AndroidGraphics.PointF? {
  let value = m_recycler_view_smooth_scroller__compute_scroll_vector_for_position.invoke_obj_i32(
    self.0,
    target_position,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.PointF::from_jobject(obj))
  }
}

///|
let m_recycler_view_smooth_scroller__find_view_by_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$SmoothScroller", b"findViewByPosition",
  b"(I)Landroid/view/View;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.SmoothScroller#findViewByPosition(int)>
pub fn RecyclerView_SmoothScroller::find_view_by_position(
  self : RecyclerView_SmoothScroller,
  position : Int32,
) -> @AndroidView.View? {
  let value = m_recycler_view_smooth_scroller__find_view_by_position.invoke_obj_i32(
    self.0,
    position,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
let m_recycler_view_smooth_scroller__get_child_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$SmoothScroller", b"getChildPosition",
  b"(Landroid/view/View;)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.SmoothScroller#getChildPosition(android.view.View)>
pub fn[T : @AndroidView.IsView] RecyclerView_SmoothScroller::get_child_position(
  self : RecyclerView_SmoothScroller,
  view : T,
) -> Int32 {
  let value = m_recycler_view_smooth_scroller__get_child_position.invoke_i32_obj(
    self.0,
    view.as_view().as_jobject(),
  )
  value
}

///|
let m_recycler_view_smooth_scroller__instant_scroll_to_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$SmoothScroller", b"instantScrollToPosition",
  b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.SmoothScroller#instantScrollToPosition(int)>
pub fn RecyclerView_SmoothScroller::instant_scroll_to_position(
  self : RecyclerView_SmoothScroller,
  position : Int32,
) -> Unit {
  m_recycler_view_smooth_scroller__instant_scroll_to_position.invoke_void_i32(
    self.0,
    position,
  )
}

///|
let m_recycler_view_smooth_scroller__is_pending_initial_run : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$SmoothScroller", b"isPendingInitialRun",
  b"()Z", false,
)

///|
/// Returns true if SmoothScroller has been started but has not received the first animation callback yet.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.SmoothScroller#isPendingInitialRun()>
pub fn RecyclerView_SmoothScroller::is_pending_initial_run(
  self : RecyclerView_SmoothScroller,
) -> Bool {
  let value = m_recycler_view_smooth_scroller__is_pending_initial_run.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_recycler_view_smooth_scroller__is_running : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$SmoothScroller", b"isRunning", b"()Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.SmoothScroller#isRunning()>
pub fn RecyclerView_SmoothScroller::is_running(
  self : RecyclerView_SmoothScroller,
) -> Bool {
  let value = m_recycler_view_smooth_scroller__is_running.invoke_bool_0(self.0)
  value
}

///|
let m_recycler_view_smooth_scroller__layout_manager : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$SmoothScroller", b"getLayoutManager",
  b"()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.SmoothScroller#getLayoutManager()>
pub fn RecyclerView_SmoothScroller::layout_manager(
  self : RecyclerView_SmoothScroller,
) -> RecyclerView_LayoutManager? {
  let value = m_recycler_view_smooth_scroller__layout_manager.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(RecyclerView_LayoutManager::from_jobject(obj))
  }
}

///|
let m_recycler_view_smooth_scroller__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$SmoothScroller", b"<init>", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.SmoothScroller#SmoothScroller()>
pub fn RecyclerView_SmoothScroller::new() -> RecyclerView_SmoothScroller {
  let made = m_recycler_view_smooth_scroller__new.invoke_new_0()
  match made {
    Some(obj) => RecyclerView_SmoothScroller::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RecyclerView_SmoothScroller::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_recycler_view_smooth_scroller__normalize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$SmoothScroller", b"normalize", b"(Landroid/graphics/PointF;)V",
  false,
)

///|
/// Normalizes the vector.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.SmoothScroller#normalize(android.graphics.PointF)>
pub fn[T : @AndroidGraphics.IsPointF] RecyclerView_SmoothScroller::normalize(
  self : RecyclerView_SmoothScroller,
  scroll_vector : T,
) -> Unit {
  m_recycler_view_smooth_scroller__normalize.invoke_void_obj(
    self.0,
    scroll_vector.as_point_f().as_jobject(),
  )
}

///|
let m_recycler_view_smooth_scroller__on_child_attached_to_window : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$SmoothScroller", b"onChildAttachedToWindow",
  b"(Landroid/view/View;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.SmoothScroller#onChildAttachedToWindow(android.view.View)>
pub fn[T : @AndroidView.IsView] RecyclerView_SmoothScroller::on_child_attached_to_window(
  self : RecyclerView_SmoothScroller,
  child : T,
) -> Unit {
  m_recycler_view_smooth_scroller__on_child_attached_to_window.invoke_void_obj(
    self.0,
    child.as_view().as_jobject(),
  )
}

///|
let m_recycler_view_smooth_scroller__on_seek_target_step : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$SmoothScroller", b"onSeekTargetStep",
  b"(IILandroidx/recyclerview/widget/RecyclerView$State;Landroidx/recyclerview/widget/RecyclerView$SmoothScroller$Action;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.SmoothScroller#onSeekTargetStep(int,%20int,%20androidx.recyclerview.widget.RecyclerView.State,%20androidx.recyclerview.widget.RecyclerView.SmoothScroller.Action)>
pub fn[T2 : IsRecyclerView_State, T3 : IsRecyclerView_SmoothScroller_Action] RecyclerView_SmoothScroller::on_seek_target_step(
  self : RecyclerView_SmoothScroller,
  dx : Int32,
  dy : Int32,
  state : T2,
  action : T3,
) -> Unit {
  let args = m_recycler_view_smooth_scroller__on_seek_target_step.borrow_args(4)
  args.set_i32(0, dx)
  args.set_i32(1, dy)
  let held2 = state.as_recycler_view_state().as_jobject()
  args.set_obj(2, held2)
  let held3 = action.as_recycler_view_smooth_scroller_action().as_jobject()
  args.set_obj(3, held3)
  m_recycler_view_smooth_scroller__on_seek_target_step.invoke_void(self.0, args)
  m_recycler_view_smooth_scroller__on_seek_target_step.release_args()
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
}

///|
let m_recycler_view_smooth_scroller__on_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$SmoothScroller", b"onStart", b"()V",
  false,
)

///|
/// Called when smooth scroll is started.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.SmoothScroller#onStart()>
pub fn RecyclerView_SmoothScroller::on_start(
  self : RecyclerView_SmoothScroller,
) -> Unit {
  m_recycler_view_smooth_scroller__on_start.invoke_void_0(self.0)
}

///|
let m_recycler_view_smooth_scroller__on_stop : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$SmoothScroller", b"onStop", b"()V",
  false,
)

///|
/// Called when smooth scroller is stopped.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.SmoothScroller#onStop()>
pub fn RecyclerView_SmoothScroller::on_stop(
  self : RecyclerView_SmoothScroller,
) -> Unit {
  m_recycler_view_smooth_scroller__on_stop.invoke_void_0(self.0)
}

///|
let m_recycler_view_smooth_scroller__on_target_found : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$SmoothScroller", b"onTargetFound",
  b"(Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView$State;Landroidx/recyclerview/widget/RecyclerView$SmoothScroller$Action;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.SmoothScroller#onTargetFound(android.view.View,%20androidx.recyclerview.widget.RecyclerView.State,%20androidx.recyclerview.widget.RecyclerView.SmoothScroller.Action)>
pub fn[
  T0 : @AndroidView.IsView,
  T1 : IsRecyclerView_State,
  T2 : IsRecyclerView_SmoothScroller_Action,
] RecyclerView_SmoothScroller::on_target_found(
  self : RecyclerView_SmoothScroller,
  targetView : T0,
  state : T1,
  action : T2,
) -> Unit {
  let args = m_recycler_view_smooth_scroller__on_target_found.borrow_args(3)
  let held0 = targetView.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = state.as_recycler_view_state().as_jobject()
  args.set_obj(1, held1)
  let held2 = action.as_recycler_view_smooth_scroller_action().as_jobject()
  args.set_obj(2, held2)
  m_recycler_view_smooth_scroller__on_target_found.invoke_void(self.0, args)
  m_recycler_view_smooth_scroller__on_target_found.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_recycler_view_smooth_scroller__set_target_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$SmoothScroller", b"setTargetPosition",
  b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.SmoothScroller#setTargetPosition(int)>
pub fn RecyclerView_SmoothScroller::set_target_position(
  self : RecyclerView_SmoothScroller,
  target_position : Int32,
) -> Unit {
  m_recycler_view_smooth_scroller__set_target_position.invoke_void_i32(
    self.0,
    target_position,
  )
}

///|
let m_recycler_view_smooth_scroller__stop : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$SmoothScroller", b"stop", b"()V", false,
)

///|
/// Stops running the SmoothScroller in each animation callback.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.SmoothScroller#stop()>
pub fn RecyclerView_SmoothScroller::stop(
  self : RecyclerView_SmoothScroller,
) -> Unit {
  m_recycler_view_smooth_scroller__stop.invoke_void_0(self.0)
}

///|
let m_recycler_view_smooth_scroller__target_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$SmoothScroller", b"getTargetPosition",
  b"()I", false,
)

///|
/// Returns the adapter position of the target item
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.SmoothScroller#getTargetPosition()>
pub fn RecyclerView_SmoothScroller::target_position(
  self : RecyclerView_SmoothScroller,
) -> Int32 {
  let value = m_recycler_view_smooth_scroller__target_position.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] RecyclerView_SmoothScroller::cast(
  obj : T,
) -> RecyclerView_SmoothScroller? {
  @JniRuntime.cast(obj.as_jobject())
}
