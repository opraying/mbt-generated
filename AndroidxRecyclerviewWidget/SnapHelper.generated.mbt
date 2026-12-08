///|
/// Class intended to support snapping for a `RecyclerView`.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SnapHelper>
/// java: androidx.recyclerview.widget.SnapHelper
pub struct SnapHelper(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SnapHelper with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SnapHelper with fn from_jobject(obj) {
  SnapHelper(obj)
}

///|
pub impl @JniRuntime.JavaObject for SnapHelper with fn static_class_name() {
  Some(b"androidx/recyclerview/widget/SnapHelper")
}

///|
pub impl Eq for SnapHelper with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SnapHelper with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SnapHelper with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SnapHelper with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SnapHelper with Eq::{equal, not_equal}

///|
pub extend SnapHelper with Hash::{hash_combine, hash}

///|
pub extend SnapHelper with Show::{output, to_string}

///|
pub impl @debug.Debug for SnapHelper with fn to_repr(self) {
  @debug.Repr::opaque_("SnapHelper", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend SnapHelper with @debug.Debug::{to_repr}

///|
pub(open) trait IsSnapHelper {
  fn as_snap_helper(Self) -> SnapHelper
}

///|
pub impl IsSnapHelper for SnapHelper with fn as_snap_helper(self) {
  self
}

///|
pub extend SnapHelper with IsSnapHelper::{as_snap_helper}

///|
pub impl IsRecyclerView_OnFlingListener for SnapHelper with fn as_recycler_view_on_fling_listener(
  self,
) {
  RecyclerView_OnFlingListener::from_jobject(self.0)
}

///|
pub extend SnapHelper with IsRecyclerView_OnFlingListener::{
  as_recycler_view_on_fling_listener,
}

///|
pub impl @JavaLang.IsObject for SnapHelper with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SnapHelper with @JavaLang.IsObject::{as_object}

///|
let m_snap_helper__attach_to_recycler_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/SnapHelper", b"attachToRecyclerView", b"(Landroidx/recyclerview/widget/RecyclerView;)V",
  false,
)

///|
/// Attaches the `SnapHelper` to the provided RecyclerView, by calling `RecyclerView#setOnFlingListener(RecyclerView.OnFlingListener)`.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SnapHelper#attachToRecyclerView(androidx.recyclerview.widget.RecyclerView)>
pub fn[T : IsRecyclerView] SnapHelper::attach_to_recycler_view(
  self : SnapHelper,
  recycler_view : T?,
) -> Unit {
  let held0 = match recycler_view {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_recycler_view().as_jobject()
  }
  m_snap_helper__attach_to_recycler_view.invoke_void_obj(self.0, held0)
}

///|
let m_snap_helper__calculate_distance_to_final_snap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/SnapHelper", b"calculateDistanceToFinalSnap", b"(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;Landroid/view/View;)[I",
  false,
)

///|
/// Override this method to snap to a particular point within the target view or the container view on any axis.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SnapHelper#calculateDistanceToFinalSnap(androidx.recyclerview.widget.RecyclerView.LayoutManager,%20android.view.View)>
pub fn[T0 : IsRecyclerView_LayoutManager, T1 : @AndroidView.IsView] SnapHelper::calculate_distance_to_final_snap(
  self : SnapHelper,
  layout_manager : T0,
  target_view : T1,
) -> @JniRuntime.JIntArray? {
  let value = m_snap_helper__calculate_distance_to_final_snap.invoke_obj_obj_obj(
    self.0,
    layout_manager.as_recycler_view_layout_manager().as_jobject(),
    target_view.as_view().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

///|
let m_snap_helper__calculate_scroll_distance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/SnapHelper", b"calculateScrollDistance", b"(II)[I",
  false,
)

///|
/// Calculated the estimated scroll distance in each direction given velocities on both axes.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SnapHelper#calculateScrollDistance(int,%20int)>
pub fn SnapHelper::calculate_scroll_distance(
  self : SnapHelper,
  velocity_x : Int32,
  velocity_y : Int32,
) -> @JniRuntime.JIntArray? {
  let value = m_snap_helper__calculate_scroll_distance.invoke_obj_i32_i32(
    self.0,
    velocity_x,
    velocity_y,
  )
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

///|
let m_snap_helper__create_scroller : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/SnapHelper", b"createScroller", b"(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)Landroidx/recyclerview/widget/RecyclerView$SmoothScroller;",
  false,
)

///|
/// Creates a scroller to be used in the snapping implementation.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SnapHelper#createScroller(androidx.recyclerview.widget.RecyclerView.LayoutManager)>
pub fn[T : IsRecyclerView_LayoutManager] SnapHelper::create_scroller(
  self : SnapHelper,
  layout_manager : T,
) -> RecyclerView_SmoothScroller? {
  let value = m_snap_helper__create_scroller.invoke_obj_obj(
    self.0,
    layout_manager.as_recycler_view_layout_manager().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(RecyclerView_SmoothScroller::from_jobject(obj))
  }
}

///|
let m_snap_helper__create_snap_scroller : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/SnapHelper", b"createSnapScroller", b"(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)Landroidx/recyclerview/widget/LinearSmoothScroller;",
  false,
)

///|
/// Creates a scroller to be used in the snapping implementation.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SnapHelper#createSnapScroller(androidx.recyclerview.widget.RecyclerView.LayoutManager)>
pub fn[T : IsRecyclerView_LayoutManager] SnapHelper::create_snap_scroller(
  self : SnapHelper,
  layout_manager : T,
) -> LinearSmoothScroller? {
  let value = m_snap_helper__create_snap_scroller.invoke_obj_obj(
    self.0,
    layout_manager.as_recycler_view_layout_manager().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(LinearSmoothScroller::from_jobject(obj))
  }
}

///|
let m_snap_helper__find_snap_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/SnapHelper", b"findSnapView", b"(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)Landroid/view/View;",
  false,
)

///|
/// Override this method to provide a particular target view for snapping.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SnapHelper#findSnapView(androidx.recyclerview.widget.RecyclerView.LayoutManager)>
pub fn[T : IsRecyclerView_LayoutManager] SnapHelper::find_snap_view(
  self : SnapHelper,
  layout_manager : T,
) -> @AndroidView.View? {
  let value = m_snap_helper__find_snap_view.invoke_obj_obj(
    self.0,
    layout_manager.as_recycler_view_layout_manager().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
let m_snap_helper__find_target_snap_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/SnapHelper", b"findTargetSnapPosition", b"(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;II)I",
  false,
)

///|
/// Override to provide a particular adapter target position for snapping.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SnapHelper#findTargetSnapPosition(androidx.recyclerview.widget.RecyclerView.LayoutManager,%20int,%20int)>
pub fn[T : IsRecyclerView_LayoutManager] SnapHelper::find_target_snap_position(
  self : SnapHelper,
  layout_manager : T,
  velocity_x : Int32,
  velocity_y : Int32,
) -> Int32 {
  let args = m_snap_helper__find_target_snap_position.borrow_args(3)
  let held0 = layout_manager.as_recycler_view_layout_manager().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, velocity_x)
  args.set_i32(2, velocity_y)
  let value = m_snap_helper__find_target_snap_position.invoke_i32(self.0, args)
  m_snap_helper__find_target_snap_position.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_snap_helper__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/SnapHelper", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SnapHelper#SnapHelper()>
pub fn SnapHelper::new() -> SnapHelper {
  let made = m_snap_helper__new.invoke_new_0()
  match made {
    Some(obj) => SnapHelper::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SnapHelper::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_snap_helper__on_fling : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/SnapHelper", b"onFling", b"(II)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SnapHelper#onFling(int,%20int)>
pub fn SnapHelper::on_fling(
  self : SnapHelper,
  velocity_x : Int32,
  velocity_y : Int32,
) -> Bool {
  let args = m_snap_helper__on_fling.borrow_args(2)
  args.set_i32(0, velocity_x)
  args.set_i32(1, velocity_y)
  let value = m_snap_helper__on_fling.invoke_bool(self.0, args)
  m_snap_helper__on_fling.release_args()
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] SnapHelper::cast(obj : T) -> SnapHelper? {
  @JniRuntime.cast(obj.as_jobject())
}
