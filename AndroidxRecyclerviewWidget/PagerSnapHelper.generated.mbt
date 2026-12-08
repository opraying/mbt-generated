///|
/// Implementation of the `SnapHelper` supporting pager style snapping in either vertical or horizontal orientation.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/PagerSnapHelper>
/// java: androidx.recyclerview.widget.PagerSnapHelper
pub struct PagerSnapHelper(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PagerSnapHelper with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PagerSnapHelper with fn from_jobject(obj) {
  PagerSnapHelper(obj)
}

///|
pub impl @JniRuntime.JavaObject for PagerSnapHelper with fn static_class_name() {
  Some(b"androidx/recyclerview/widget/PagerSnapHelper")
}

///|
pub impl Eq for PagerSnapHelper with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PagerSnapHelper with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PagerSnapHelper with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PagerSnapHelper with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PagerSnapHelper with Eq::{equal, not_equal}

///|
pub extend PagerSnapHelper with Hash::{hash_combine, hash}

///|
pub extend PagerSnapHelper with Show::{output, to_string}

///|
pub impl @debug.Debug for PagerSnapHelper with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PagerSnapHelper",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PagerSnapHelper with @debug.Debug::{to_repr}

///|
pub(open) trait IsPagerSnapHelper {
  fn as_pager_snap_helper(Self) -> PagerSnapHelper
}

///|
pub impl IsPagerSnapHelper for PagerSnapHelper with fn as_pager_snap_helper(
  self,
) {
  self
}

///|
pub extend PagerSnapHelper with IsPagerSnapHelper::{as_pager_snap_helper}

///|
pub impl IsRecyclerView_OnFlingListener for PagerSnapHelper with fn as_recycler_view_on_fling_listener(
  self,
) {
  RecyclerView_OnFlingListener::from_jobject(self.0)
}

///|
pub extend PagerSnapHelper with IsRecyclerView_OnFlingListener::{
  as_recycler_view_on_fling_listener,
}

///|
pub impl IsSnapHelper for PagerSnapHelper with fn as_snap_helper(self) {
  SnapHelper::from_jobject(self.0)
}

///|
pub extend PagerSnapHelper with IsSnapHelper::{as_snap_helper}

///|
pub impl @JavaLang.IsObject for PagerSnapHelper with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PagerSnapHelper with @JavaLang.IsObject::{as_object}

///|
let m_pager_snap_helper__calculate_distance_to_final_snap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/PagerSnapHelper", b"calculateDistanceToFinalSnap",
  b"(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;Landroid/view/View;)[I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/PagerSnapHelper#calculateDistanceToFinalSnap(androidx.recyclerview.widget.RecyclerView.LayoutManager,%20android.view.View)>
pub fn[T0 : IsRecyclerView_LayoutManager, T1 : @AndroidView.IsView] PagerSnapHelper::calculate_distance_to_final_snap(
  self : PagerSnapHelper,
  layout_manager : T0,
  target_view : T1,
) -> @JniRuntime.JIntArray? {
  let value = m_pager_snap_helper__calculate_distance_to_final_snap.invoke_obj_obj_obj(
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
let m_pager_snap_helper__create_scroller : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/PagerSnapHelper", b"createScroller", b"(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)Landroidx/recyclerview/widget/RecyclerView$SmoothScroller;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/PagerSnapHelper#createScroller(androidx.recyclerview.widget.RecyclerView.LayoutManager)>
pub fn[T : IsRecyclerView_LayoutManager] PagerSnapHelper::create_scroller(
  self : PagerSnapHelper,
  layout_manager : T,
) -> RecyclerView_SmoothScroller? {
  let value = m_pager_snap_helper__create_scroller.invoke_obj_obj(
    self.0,
    layout_manager.as_recycler_view_layout_manager().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(RecyclerView_SmoothScroller::from_jobject(obj))
  }
}

///|
let m_pager_snap_helper__find_snap_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/PagerSnapHelper", b"findSnapView", b"(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)Landroid/view/View;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/PagerSnapHelper#findSnapView(androidx.recyclerview.widget.RecyclerView.LayoutManager)>
pub fn[T : IsRecyclerView_LayoutManager] PagerSnapHelper::find_snap_view(
  self : PagerSnapHelper,
  layout_manager : T,
) -> @AndroidView.View? {
  let value = m_pager_snap_helper__find_snap_view.invoke_obj_obj(
    self.0,
    layout_manager.as_recycler_view_layout_manager().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
let m_pager_snap_helper__find_target_snap_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/PagerSnapHelper", b"findTargetSnapPosition", b"(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;II)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/PagerSnapHelper#findTargetSnapPosition(androidx.recyclerview.widget.RecyclerView.LayoutManager,%20int,%20int)>
pub fn[T : IsRecyclerView_LayoutManager] PagerSnapHelper::find_target_snap_position(
  self : PagerSnapHelper,
  layout_manager : T,
  velocity_x : Int32,
  velocity_y : Int32,
) -> Int32 {
  let args = m_pager_snap_helper__find_target_snap_position.borrow_args(3)
  let held0 = layout_manager.as_recycler_view_layout_manager().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, velocity_x)
  args.set_i32(2, velocity_y)
  let value = m_pager_snap_helper__find_target_snap_position.invoke_i32(
    self.0,
    args,
  )
  m_pager_snap_helper__find_target_snap_position.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_pager_snap_helper__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/PagerSnapHelper", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/PagerSnapHelper#PagerSnapHelper()>
pub fn PagerSnapHelper::new() -> PagerSnapHelper {
  let made = m_pager_snap_helper__new.invoke_new_0()
  match made {
    Some(obj) => PagerSnapHelper::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PagerSnapHelper::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] PagerSnapHelper::cast(
  obj : T,
) -> PagerSnapHelper? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SnapHelper#onFling(int,%20int)>
pub fn PagerSnapHelper::on_fling(
  self : PagerSnapHelper,
  velocity_x : Int32,
  velocity_y : Int32,
) -> Bool {
  self.as_snap_helper().on_fling(velocity_x, velocity_y)
}

///|
/// Attaches the `SnapHelper` to the provided RecyclerView, by calling `RecyclerView#setOnFlingListener(RecyclerView.OnFlingListener)`.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SnapHelper#attachToRecyclerView(androidx.recyclerview.widget.RecyclerView)>
pub fn[T : IsRecyclerView] PagerSnapHelper::attach_to_recycler_view(
  self : PagerSnapHelper,
  recycler_view : T?,
) -> Unit {
  self.as_snap_helper().attach_to_recycler_view(recycler_view)
}

///|
/// Calculated the estimated scroll distance in each direction given velocities on both axes.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SnapHelper#calculateScrollDistance(int,%20int)>
pub fn PagerSnapHelper::calculate_scroll_distance(
  self : PagerSnapHelper,
  velocity_x : Int32,
  velocity_y : Int32,
) -> @JniRuntime.JIntArray? {
  self.as_snap_helper().calculate_scroll_distance(velocity_x, velocity_y)
}

///|
/// Creates a scroller to be used in the snapping implementation.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SnapHelper#createSnapScroller(androidx.recyclerview.widget.RecyclerView.LayoutManager)>
pub fn[T : IsRecyclerView_LayoutManager] PagerSnapHelper::create_snap_scroller(
  self : PagerSnapHelper,
  layout_manager : T,
) -> LinearSmoothScroller? {
  self.as_snap_helper().create_snap_scroller(layout_manager)
}
