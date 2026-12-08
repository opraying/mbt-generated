///|
/// A LayoutManager is responsible for measuring and positioning item views within a RecyclerView as well as determining the policy for when to recycle item views that are no longer visible
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager>
/// java: androidx.recyclerview.widget.RecyclerView$LayoutManager
pub struct RecyclerView_LayoutManager(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RecyclerView_LayoutManager with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RecyclerView_LayoutManager with fn from_jobject(
  obj,
) {
  RecyclerView_LayoutManager(obj)
}

///|
pub impl @JniRuntime.JavaObject for RecyclerView_LayoutManager with fn static_class_name() {
  Some(b"androidx/recyclerview/widget/RecyclerView$LayoutManager")
}

///|
pub impl Eq for RecyclerView_LayoutManager with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RecyclerView_LayoutManager with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RecyclerView_LayoutManager with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RecyclerView_LayoutManager with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RecyclerView_LayoutManager with Eq::{equal, not_equal}

///|
pub extend RecyclerView_LayoutManager with Hash::{hash_combine, hash}

///|
pub extend RecyclerView_LayoutManager with Show::{output, to_string}

///|
pub impl @debug.Debug for RecyclerView_LayoutManager with fn to_repr(self) {
  @debug.Repr::opaque_(
    "RecyclerView_LayoutManager",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RecyclerView_LayoutManager with @debug.Debug::{to_repr}

///|
pub(open) trait IsRecyclerView_LayoutManager {
  fn as_recycler_view_layout_manager(Self) -> RecyclerView_LayoutManager
}

///|
pub impl IsRecyclerView_LayoutManager for RecyclerView_LayoutManager with fn as_recycler_view_layout_manager(
  self,
) {
  self
}

///|
pub extend RecyclerView_LayoutManager with IsRecyclerView_LayoutManager::{
  as_recycler_view_layout_manager,
}

///|
pub impl @JavaLang.IsObject for RecyclerView_LayoutManager with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RecyclerView_LayoutManager with @JavaLang.IsObject::{as_object}

///|
let m_recycler_view_layout_manager__add_disappearing_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"addDisappearingView",
  b"(Landroid/view/View;)V", false,
)

///|
/// To be called only during `#onLayoutChildren(Recycler, State)` to add a view to the layout that is known to be going away, either because it has been `Adapter#notifyItemRemoved(int) removed`
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#addDisappearingView(android.view.View)>
pub fn[T : @AndroidView.IsView] RecyclerView_LayoutManager::add_disappearing_view(
  self : RecyclerView_LayoutManager,
  child : T,
) -> Unit {
  m_recycler_view_layout_manager__add_disappearing_view.invoke_void_obj(
    self.0,
    child.as_view().as_jobject(),
  )
}

///|
let m_recycler_view_layout_manager__add_disappearing_view_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"addDisappearingView",
  b"(Landroid/view/View;I)V", false,
)

///|
/// To be called only during `#onLayoutChildren(Recycler, State)` to add a view to the layout that is known to be going away, either because it has been `Adapter#notifyItemRemoved(int) removed`
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#addDisappearingView(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] RecyclerView_LayoutManager::add_disappearing_view_int(
  self : RecyclerView_LayoutManager,
  child : T,
  index : Int32,
) -> Unit {
  m_recycler_view_layout_manager__add_disappearing_view_int.invoke_void_obj_i32(
    self.0,
    child.as_view().as_jobject(),
    index,
  )
}

///|
let m_recycler_view_layout_manager__add_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"addView", b"(Landroid/view/View;)V",
  false,
)

///|
/// Add a view to the currently attached RecyclerView if needed.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#addView(android.view.View)>
pub fn[T : @AndroidView.IsView] RecyclerView_LayoutManager::add_view(
  self : RecyclerView_LayoutManager,
  child : T,
) -> Unit {
  m_recycler_view_layout_manager__add_view.invoke_void_obj(
    self.0,
    child.as_view().as_jobject(),
  )
}

///|
let m_recycler_view_layout_manager__add_view_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"addView", b"(Landroid/view/View;I)V",
  false,
)

///|
/// Add a view to the currently attached RecyclerView if needed.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#addView(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] RecyclerView_LayoutManager::add_view_int(
  self : RecyclerView_LayoutManager,
  child : T,
  index : Int32,
) -> Unit {
  m_recycler_view_layout_manager__add_view_int.invoke_void_obj_i32(
    self.0,
    child.as_view().as_jobject(),
    index,
  )
}

///|
let m_recycler_view_layout_manager__assert_in_layout_or_scroll : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"assertInLayoutOrScroll",
  b"(Ljava/lang/String;)V", false,
)

///|
/// Checks if RecyclerView is in the middle of a layout or scroll and throws an `IllegalStateException` if it is not.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#assertInLayoutOrScroll(java.lang.String)>
pub fn RecyclerView_LayoutManager::assert_in_layout_or_scroll(
  self : RecyclerView_LayoutManager,
  message : String,
) -> Unit {
  let args = m_recycler_view_layout_manager__assert_in_layout_or_scroll.borrow_args(
    1,
  )
  args.set_string(0, message)
  m_recycler_view_layout_manager__assert_in_layout_or_scroll.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_recycler_view_layout_manager__assert_in_layout_or_scroll.release_args()
}

///|
let m_recycler_view_layout_manager__assert_not_in_layout_or_scroll : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"assertNotInLayoutOrScroll",
  b"(Ljava/lang/String;)V", false,
)

///|
/// Checks if RecyclerView is in the middle of a layout or scroll and throws an `IllegalStateException` if it is.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#assertNotInLayoutOrScroll(java.lang.String)>
pub fn RecyclerView_LayoutManager::assert_not_in_layout_or_scroll(
  self : RecyclerView_LayoutManager,
  message : String,
) -> Unit {
  let args = m_recycler_view_layout_manager__assert_not_in_layout_or_scroll.borrow_args(
    1,
  )
  args.set_string(0, message)
  m_recycler_view_layout_manager__assert_not_in_layout_or_scroll.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_recycler_view_layout_manager__assert_not_in_layout_or_scroll.release_args()
}

///|
let m_recycler_view_layout_manager__attach_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"attachView", b"(Landroid/view/View;)V",
  false,
)

///|
/// Reattach a previously `#detachView(android.view.View) detached` view.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#attachView(android.view.View)>
pub fn[T : @AndroidView.IsView] RecyclerView_LayoutManager::attach_view(
  self : RecyclerView_LayoutManager,
  child : T,
) -> Unit {
  m_recycler_view_layout_manager__attach_view.invoke_void_obj(
    self.0,
    child.as_view().as_jobject(),
  )
}

///|
let m_recycler_view_layout_manager__attach_view_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"attachView", b"(Landroid/view/View;I)V",
  false,
)

///|
/// Reattach a previously `#detachView(android.view.View) detached` view.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#attachView(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] RecyclerView_LayoutManager::attach_view_int(
  self : RecyclerView_LayoutManager,
  child : T,
  index : Int32,
) -> Unit {
  m_recycler_view_layout_manager__attach_view_int.invoke_void_obj_i32(
    self.0,
    child.as_view().as_jobject(),
    index,
  )
}

///|
let m_recycler_view_layout_manager__attach_view_int_layout_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"attachView", b"(Landroid/view/View;ILandroidx/recyclerview/widget/RecyclerView$LayoutParams;)V",
  false,
)

///|
/// Reattach a previously `#detachView(android.view.View) detached` view.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#attachView(android.view.View,%20int,%20androidx.recyclerview.widget.RecyclerView.LayoutParams)>
pub fn[T0 : @AndroidView.IsView, T2 : IsRecyclerView_LayoutParams] RecyclerView_LayoutManager::attach_view_int_layout_params(
  self : RecyclerView_LayoutManager,
  child : T0,
  index : Int32,
  lp : T2,
) -> Unit {
  let args = m_recycler_view_layout_manager__attach_view_int_layout_params.borrow_args(
    3,
  )
  let held0 = child.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, index)
  let held2 = lp.as_recycler_view_layout_params().as_jobject()
  args.set_obj(2, held2)
  m_recycler_view_layout_manager__attach_view_int_layout_params.invoke_void(
    self.0,
    args,
  )
  m_recycler_view_layout_manager__attach_view_int_layout_params.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
}

///|
let m_recycler_view_layout_manager__baseline : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"getBaseline", b"()I",
  false,
)

///|
/// Returns offset of the RecyclerView's text baseline from the its top boundary.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getBaseline()>
pub fn RecyclerView_LayoutManager::baseline(
  self : RecyclerView_LayoutManager,
) -> Int32 {
  let value = m_recycler_view_layout_manager__baseline.invoke_i32_0(self.0)
  value
}

///|
let m_recycler_view_layout_manager__calculate_item_decorations_for_child : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"calculateItemDecorationsForChild",
  b"(Landroid/view/View;Landroid/graphics/Rect;)V", false,
)

///|
/// Calculates the item decor insets applied to the given child and updates the provided Rect instance with the inset values.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#calculateItemDecorationsForChild(android.view.View,%20android.graphics.Rect)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidGraphics.IsRect] RecyclerView_LayoutManager::calculate_item_decorations_for_child(
  self : RecyclerView_LayoutManager,
  child : T0,
  out_rect : T1,
) -> Unit {
  m_recycler_view_layout_manager__calculate_item_decorations_for_child.invoke_void_obj_obj(
    self.0,
    child.as_view().as_jobject(),
    out_rect.as_rect().as_jobject(),
  )
}

///|
let m_recycler_view_layout_manager__can_scroll_horizontally : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"canScrollHorizontally",
  b"()Z", false,
)

///|
/// Query if horizontal scrolling is currently supported.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#canScrollHorizontally()>
pub fn RecyclerView_LayoutManager::can_scroll_horizontally(
  self : RecyclerView_LayoutManager,
) -> Bool {
  let value = m_recycler_view_layout_manager__can_scroll_horizontally.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_recycler_view_layout_manager__can_scroll_vertically : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"canScrollVertically",
  b"()Z", false,
)

///|
/// Query if vertical scrolling is currently supported.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#canScrollVertically()>
pub fn RecyclerView_LayoutManager::can_scroll_vertically(
  self : RecyclerView_LayoutManager,
) -> Bool {
  let value = m_recycler_view_layout_manager__can_scroll_vertically.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_recycler_view_layout_manager__check_layout_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"checkLayoutParams",
  b"(Landroidx/recyclerview/widget/RecyclerView$LayoutParams;)Z", false,
)

///|
/// Determines the validity of the supplied LayoutParams object.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#checkLayoutParams(androidx.recyclerview.widget.RecyclerView.LayoutParams)>
pub fn[T : IsRecyclerView_LayoutParams] RecyclerView_LayoutManager::check_layout_params(
  self : RecyclerView_LayoutManager,
  lp : T,
) -> Bool {
  let value = m_recycler_view_layout_manager__check_layout_params.invoke_bool_obj(
    self.0,
    lp.as_recycler_view_layout_params().as_jobject(),
  )
  value
}

///|
let m_recycler_view_layout_manager__child_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"getChildCount", b"()I",
  false,
)

///|
/// Return the current number of child views attached to the parent RecyclerView.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getChildCount()>
pub fn RecyclerView_LayoutManager::child_count(
  self : RecyclerView_LayoutManager,
) -> Int32 {
  let value = m_recycler_view_layout_manager__child_count.invoke_i32_0(self.0)
  value
}

///|
let m_recycler_view_layout_manager__choose_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"chooseSize", b"(III)I",
  true,
)

///|
/// Chooses a size from the given specs and parameters that is closest to the desired size and also complies with the spec.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#chooseSize(int,%20int,%20int)>
pub fn RecyclerView_LayoutManager::choose_size(
  spec : Int32,
  desired : Int32,
  min : Int32,
) -> Int32 {
  let args = m_recycler_view_layout_manager__choose_size.borrow_args(3)
  args.set_i32(0, spec)
  args.set_i32(1, desired)
  args.set_i32(2, min)
  let value = m_recycler_view_layout_manager__choose_size.invoke_static_i32(
    args,
  )
  m_recycler_view_layout_manager__choose_size.release_args()
  value
}

///|
let m_recycler_view_layout_manager__clip_to_padding : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"getClipToPadding",
  b"()Z", false,
)

///|
/// Check if the RecyclerView is configured to clip child views to its padding.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getClipToPadding()>
pub fn RecyclerView_LayoutManager::clip_to_padding(
  self : RecyclerView_LayoutManager,
) -> Bool {
  let value = m_recycler_view_layout_manager__clip_to_padding.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_recycler_view_layout_manager__collect_adjacent_prefetch_positions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"collectAdjacentPrefetchPositions",
  b"(IILandroidx/recyclerview/widget/RecyclerView$State;Landroidx/recyclerview/widget/RecyclerView$LayoutManager$LayoutPrefetchRegistry;)V",
  false,
)

///|
/// Gather all positions from the LayoutManager to be prefetched, given specified momentum.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#collectAdjacentPrefetchPositions(int,%20int,%20androidx.recyclerview.widget.RecyclerView.State,%20androidx.recyclerview.widget.RecyclerView.LayoutManager.LayoutPrefetchRegistry)>
pub fn[
  T2 : IsRecyclerView_State,
  T3 : IsRecyclerView_LayoutManager_LayoutPrefetchRegistry,
] RecyclerView_LayoutManager::collect_adjacent_prefetch_positions(
  self : RecyclerView_LayoutManager,
  dx : Int32,
  dy : Int32,
  state : T2,
  layout_prefetch_registry : T3,
) -> Unit {
  let args = m_recycler_view_layout_manager__collect_adjacent_prefetch_positions.borrow_args(
    4,
  )
  args.set_i32(0, dx)
  args.set_i32(1, dy)
  let held2 = state.as_recycler_view_state().as_jobject()
  args.set_obj(2, held2)
  let held3 = layout_prefetch_registry
    .as_recycler_view_layout_manager_layout_prefetch_registry()
    .as_jobject()
  args.set_obj(3, held3)
  m_recycler_view_layout_manager__collect_adjacent_prefetch_positions.invoke_void(
    self.0,
    args,
  )
  m_recycler_view_layout_manager__collect_adjacent_prefetch_positions.release_args()
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
}

///|
let m_recycler_view_layout_manager__collect_initial_prefetch_positions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"collectInitialPrefetchPositions",
  b"(ILandroidx/recyclerview/widget/RecyclerView$LayoutManager$LayoutPrefetchRegistry;)V",
  false,
)

///|
/// Gather all positions from the LayoutManager to be prefetched in preperation for its RecyclerView to come on screen, due to the movement of another, containing RecyclerView.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#collectInitialPrefetchPositions(int,%20androidx.recyclerview.widget.RecyclerView.LayoutManager.LayoutPrefetchRegistry)>
pub fn[T : IsRecyclerView_LayoutManager_LayoutPrefetchRegistry] RecyclerView_LayoutManager::collect_initial_prefetch_positions(
  self : RecyclerView_LayoutManager,
  adapter_item_count : Int32,
  layout_prefetch_registry : T,
) -> Unit {
  m_recycler_view_layout_manager__collect_initial_prefetch_positions.invoke_void_i32_obj(
    self.0,
    adapter_item_count,
    layout_prefetch_registry
    .as_recycler_view_layout_manager_layout_prefetch_registry()
    .as_jobject(),
  )
}

///|
let m_recycler_view_layout_manager__compute_horizontal_scroll_extent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"computeHorizontalScrollExtent",
  b"(Landroidx/recyclerview/widget/RecyclerView$State;)I", false,
)

///|
/// Override this method if you want to support scroll bars.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#computeHorizontalScrollExtent(androidx.recyclerview.widget.RecyclerView.State)>
pub fn[T : IsRecyclerView_State] RecyclerView_LayoutManager::compute_horizontal_scroll_extent(
  self : RecyclerView_LayoutManager,
  state : T,
) -> Int32 {
  let value = m_recycler_view_layout_manager__compute_horizontal_scroll_extent.invoke_i32_obj(
    self.0,
    state.as_recycler_view_state().as_jobject(),
  )
  value
}

///|
let m_recycler_view_layout_manager__compute_horizontal_scroll_offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"computeHorizontalScrollOffset",
  b"(Landroidx/recyclerview/widget/RecyclerView$State;)I", false,
)

///|
/// Override this method if you want to support scroll bars.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#computeHorizontalScrollOffset(androidx.recyclerview.widget.RecyclerView.State)>
pub fn[T : IsRecyclerView_State] RecyclerView_LayoutManager::compute_horizontal_scroll_offset(
  self : RecyclerView_LayoutManager,
  state : T,
) -> Int32 {
  let value = m_recycler_view_layout_manager__compute_horizontal_scroll_offset.invoke_i32_obj(
    self.0,
    state.as_recycler_view_state().as_jobject(),
  )
  value
}

///|
let m_recycler_view_layout_manager__compute_horizontal_scroll_range : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"computeHorizontalScrollRange",
  b"(Landroidx/recyclerview/widget/RecyclerView$State;)I", false,
)

///|
/// Override this method if you want to support scroll bars.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#computeHorizontalScrollRange(androidx.recyclerview.widget.RecyclerView.State)>
pub fn[T : IsRecyclerView_State] RecyclerView_LayoutManager::compute_horizontal_scroll_range(
  self : RecyclerView_LayoutManager,
  state : T,
) -> Int32 {
  let value = m_recycler_view_layout_manager__compute_horizontal_scroll_range.invoke_i32_obj(
    self.0,
    state.as_recycler_view_state().as_jobject(),
  )
  value
}

///|
let m_recycler_view_layout_manager__compute_vertical_scroll_extent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"computeVerticalScrollExtent",
  b"(Landroidx/recyclerview/widget/RecyclerView$State;)I", false,
)

///|
/// Override this method if you want to support scroll bars.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#computeVerticalScrollExtent(androidx.recyclerview.widget.RecyclerView.State)>
pub fn[T : IsRecyclerView_State] RecyclerView_LayoutManager::compute_vertical_scroll_extent(
  self : RecyclerView_LayoutManager,
  state : T,
) -> Int32 {
  let value = m_recycler_view_layout_manager__compute_vertical_scroll_extent.invoke_i32_obj(
    self.0,
    state.as_recycler_view_state().as_jobject(),
  )
  value
}

///|
let m_recycler_view_layout_manager__compute_vertical_scroll_offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"computeVerticalScrollOffset",
  b"(Landroidx/recyclerview/widget/RecyclerView$State;)I", false,
)

///|
/// Override this method if you want to support scroll bars.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#computeVerticalScrollOffset(androidx.recyclerview.widget.RecyclerView.State)>
pub fn[T : IsRecyclerView_State] RecyclerView_LayoutManager::compute_vertical_scroll_offset(
  self : RecyclerView_LayoutManager,
  state : T,
) -> Int32 {
  let value = m_recycler_view_layout_manager__compute_vertical_scroll_offset.invoke_i32_obj(
    self.0,
    state.as_recycler_view_state().as_jobject(),
  )
  value
}

///|
let m_recycler_view_layout_manager__compute_vertical_scroll_range : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"computeVerticalScrollRange",
  b"(Landroidx/recyclerview/widget/RecyclerView$State;)I", false,
)

///|
/// Override this method if you want to support scroll bars.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#computeVerticalScrollRange(androidx.recyclerview.widget.RecyclerView.State)>
pub fn[T : IsRecyclerView_State] RecyclerView_LayoutManager::compute_vertical_scroll_range(
  self : RecyclerView_LayoutManager,
  state : T,
) -> Int32 {
  let value = m_recycler_view_layout_manager__compute_vertical_scroll_range.invoke_i32_obj(
    self.0,
    state.as_recycler_view_state().as_jobject(),
  )
  value
}

///|
let m_recycler_view_layout_manager__detach_and_scrap_attached_views : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"detachAndScrapAttachedViews",
  b"(Landroidx/recyclerview/widget/RecyclerView$Recycler;)V", false,
)

///|
/// Temporarily detach and scrap all currently attached child views.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#detachAndScrapAttachedViews(androidx.recyclerview.widget.RecyclerView.Recycler)>
pub fn[T : IsRecyclerView_Recycler] RecyclerView_LayoutManager::detach_and_scrap_attached_views(
  self : RecyclerView_LayoutManager,
  recycler : T,
) -> Unit {
  m_recycler_view_layout_manager__detach_and_scrap_attached_views.invoke_void_obj(
    self.0,
    recycler.as_recycler_view_recycler().as_jobject(),
  )
}

///|
let m_recycler_view_layout_manager__detach_and_scrap_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"detachAndScrapView",
  b"(Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView$Recycler;)V",
  false,
)

///|
/// Detach a child view and add it to a `Recycler Recycler's` scrap heap.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#detachAndScrapView(android.view.View,%20androidx.recyclerview.widget.RecyclerView.Recycler)>
pub fn[T0 : @AndroidView.IsView, T1 : IsRecyclerView_Recycler] RecyclerView_LayoutManager::detach_and_scrap_view(
  self : RecyclerView_LayoutManager,
  child : T0,
  recycler : T1,
) -> Unit {
  m_recycler_view_layout_manager__detach_and_scrap_view.invoke_void_obj_obj(
    self.0,
    child.as_view().as_jobject(),
    recycler.as_recycler_view_recycler().as_jobject(),
  )
}

///|
let m_recycler_view_layout_manager__detach_and_scrap_view_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"detachAndScrapViewAt",
  b"(ILandroidx/recyclerview/widget/RecyclerView$Recycler;)V", false,
)

///|
/// Detach a child view and add it to a `Recycler Recycler's` scrap heap.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#detachAndScrapViewAt(int,%20androidx.recyclerview.widget.RecyclerView.Recycler)>
pub fn[T : IsRecyclerView_Recycler] RecyclerView_LayoutManager::detach_and_scrap_view_at(
  self : RecyclerView_LayoutManager,
  index : Int32,
  recycler : T,
) -> Unit {
  m_recycler_view_layout_manager__detach_and_scrap_view_at.invoke_void_i32_obj(
    self.0,
    index,
    recycler.as_recycler_view_recycler().as_jobject(),
  )
}

///|
let m_recycler_view_layout_manager__detach_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"detachView", b"(Landroid/view/View;)V",
  false,
)

///|
/// Temporarily detach a child view.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#detachView(android.view.View)>
pub fn[T : @AndroidView.IsView] RecyclerView_LayoutManager::detach_view(
  self : RecyclerView_LayoutManager,
  child : T,
) -> Unit {
  m_recycler_view_layout_manager__detach_view.invoke_void_obj(
    self.0,
    child.as_view().as_jobject(),
  )
}

///|
let m_recycler_view_layout_manager__detach_view_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"detachViewAt", b"(I)V",
  false,
)

///|
/// Temporarily detach a child view.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#detachViewAt(int)>
pub fn RecyclerView_LayoutManager::detach_view_at(
  self : RecyclerView_LayoutManager,
  index : Int32,
) -> Unit {
  m_recycler_view_layout_manager__detach_view_at.invoke_void_i32(self.0, index)
}

///|
let m_recycler_view_layout_manager__end_animation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"endAnimation", b"(Landroid/view/View;)V",
  false,
)

///|
/// Ends all animations on the view created by the `ItemAnimator`.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#endAnimation(android.view.View)>
pub fn[T : @AndroidView.IsView] RecyclerView_LayoutManager::end_animation(
  self : RecyclerView_LayoutManager,
  view : T,
) -> Unit {
  m_recycler_view_layout_manager__end_animation.invoke_void_obj(
    self.0,
    view.as_view().as_jobject(),
  )
}

///|
let m_recycler_view_layout_manager__find_containing_item_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"findContainingItemView",
  b"(Landroid/view/View;)Landroid/view/View;", false,
)

///|
/// Traverses the ancestors of the given view and returns the item view that contains it and also a direct child of the LayoutManager.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#findContainingItemView(android.view.View)>
pub fn[T : @AndroidView.IsView] RecyclerView_LayoutManager::find_containing_item_view(
  self : RecyclerView_LayoutManager,
  view : T,
) -> @AndroidView.View? {
  let value = m_recycler_view_layout_manager__find_containing_item_view.invoke_obj_obj(
    self.0,
    view.as_view().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
let m_recycler_view_layout_manager__find_view_by_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"findViewByPosition",
  b"(I)Landroid/view/View;", false,
)

///|
/// Finds the view which represents the given adapter position.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#findViewByPosition(int)>
pub fn RecyclerView_LayoutManager::find_view_by_position(
  self : RecyclerView_LayoutManager,
  position : Int32,
) -> @AndroidView.View? {
  let value = m_recycler_view_layout_manager__find_view_by_position.invoke_obj_i32(
    self.0,
    position,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
let m_recycler_view_layout_manager__focused_child : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"getFocusedChild",
  b"()Landroid/view/View;", false,
)

///|
/// Returns the item View which has or contains focus.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getFocusedChild()>
pub fn RecyclerView_LayoutManager::focused_child(
  self : RecyclerView_LayoutManager,
) -> @AndroidView.View? {
  let value = m_recycler_view_layout_manager__focused_child.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
let m_recycler_view_layout_manager__generate_default_layout_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"generateDefaultLayoutParams",
  b"()Landroidx/recyclerview/widget/RecyclerView$LayoutParams;", false,
)

///|
/// Create a default LayoutParams object for a child of the RecyclerView.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#generateDefaultLayoutParams()>
pub fn RecyclerView_LayoutManager::generate_default_layout_params(
  self : RecyclerView_LayoutManager,
) -> RecyclerView_LayoutParams? {
  let value = m_recycler_view_layout_manager__generate_default_layout_params.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(RecyclerView_LayoutParams::from_jobject(obj))
  }
}

///|
let m_recycler_view_layout_manager__generate_layout_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"generateLayoutParams",
  b"(Landroid/view/ViewGroup$LayoutParams;)Landroidx/recyclerview/widget/RecyclerView$LayoutParams;",
  false,
)

///|
/// Create a LayoutParams object suitable for this LayoutManager, copying relevant values from the supplied LayoutParams object if possible.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#generateLayoutParams(android.view.ViewGroup.LayoutParams)>
pub fn[T : @AndroidView.IsViewGroup_LayoutParams] RecyclerView_LayoutManager::generate_layout_params(
  self : RecyclerView_LayoutManager,
  lp : T,
) -> RecyclerView_LayoutParams? {
  let value = m_recycler_view_layout_manager__generate_layout_params.invoke_obj_obj(
    self.0,
    lp.as_view_group_layout_params().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(RecyclerView_LayoutParams::from_jobject(obj))
  }
}

///|
let m_recycler_view_layout_manager__generate_layout_params_context_attribute_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"generateLayoutParams",
  b"(Landroid/content/Context;Landroid/util/AttributeSet;)Landroidx/recyclerview/widget/RecyclerView$LayoutParams;",
  false,
)

///|
/// Create a LayoutParams object suitable for this LayoutManager from an inflated layout resource.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#generateLayoutParams(android.content.Context,%20android.util.AttributeSet)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] RecyclerView_LayoutManager::generate_layout_params_context_attribute_set(
  self : RecyclerView_LayoutManager,
  c : T0,
  attrs : T1,
) -> RecyclerView_LayoutParams? {
  let value = m_recycler_view_layout_manager__generate_layout_params_context_attribute_set.invoke_obj_obj_obj(
    self.0,
    c.as_context().as_jobject(),
    attrs.as_attribute_set().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(RecyclerView_LayoutParams::from_jobject(obj))
  }
}

///|
let m_recycler_view_layout_manager__get_bottom_decoration_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"getBottomDecorationHeight",
  b"(Landroid/view/View;)I", false,
)

///|
/// Returns the total height of item decorations applied to child's bottom.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getBottomDecorationHeight(android.view.View)>
pub fn[T : @AndroidView.IsView] RecyclerView_LayoutManager::get_bottom_decoration_height(
  self : RecyclerView_LayoutManager,
  child : T,
) -> Int32 {
  let value = m_recycler_view_layout_manager__get_bottom_decoration_height.invoke_i32_obj(
    self.0,
    child.as_view().as_jobject(),
  )
  value
}

///|
let m_recycler_view_layout_manager__get_child_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"getChildAt", b"(I)Landroid/view/View;",
  false,
)

///|
/// Return the child view at the given index
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getChildAt(int)>
pub fn RecyclerView_LayoutManager::get_child_at(
  self : RecyclerView_LayoutManager,
  index : Int32,
) -> @AndroidView.View? {
  let value = m_recycler_view_layout_manager__get_child_at.invoke_obj_i32(
    self.0,
    index,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
let m_recycler_view_layout_manager__get_child_measure_spec : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"getChildMeasureSpec",
  b"(IIIZ)I", true,
)

///|
/// Calculate a MeasureSpec value for measuring a child view in one dimension.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getChildMeasureSpec(int,%20int,%20int,%20boolean)>
pub fn RecyclerView_LayoutManager::get_child_measure_spec(
  parent_size : Int32,
  padding : Int32,
  child_dimension : Int32,
  can_scroll : Bool,
) -> Int32 {
  let args = m_recycler_view_layout_manager__get_child_measure_spec.borrow_args(
    4,
  )
  args.set_i32(0, parent_size)
  args.set_i32(1, padding)
  args.set_i32(2, child_dimension)
  args.set_bool(3, can_scroll)
  let value = m_recycler_view_layout_manager__get_child_measure_spec.invoke_static_i32(
    args,
  )
  m_recycler_view_layout_manager__get_child_measure_spec.release_args()
  value
}

///|
let m_recycler_view_layout_manager__get_child_measure_spec_int_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"getChildMeasureSpec",
  b"(IIIIZ)I", true,
)

///|
/// Calculate a MeasureSpec value for measuring a child view in one dimension.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getChildMeasureSpec(int,%20int,%20int,%20int,%20boolean)>
pub fn RecyclerView_LayoutManager::get_child_measure_spec_int_bool(
  parent_size : Int32,
  parent_mode : Int32,
  padding : Int32,
  child_dimension : Int32,
  can_scroll : Bool,
) -> Int32 {
  let args = m_recycler_view_layout_manager__get_child_measure_spec_int_bool.borrow_args(
    5,
  )
  args.set_i32(0, parent_size)
  args.set_i32(1, parent_mode)
  args.set_i32(2, padding)
  args.set_i32(3, child_dimension)
  args.set_bool(4, can_scroll)
  let value = m_recycler_view_layout_manager__get_child_measure_spec_int_bool.invoke_static_i32(
    args,
  )
  m_recycler_view_layout_manager__get_child_measure_spec_int_bool.release_args()
  value
}

///|
let m_recycler_view_layout_manager__get_column_count_for_accessibility : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"getColumnCountForAccessibility",
  b"(Landroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;)I",
  false,
)

///|
/// Returns the number of columns for accessibility.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getColumnCountForAccessibility(androidx.recyclerview.widget.RecyclerView.Recycler,%20androidx.recyclerview.widget.RecyclerView.State)>
pub fn[T0 : IsRecyclerView_Recycler, T1 : IsRecyclerView_State] RecyclerView_LayoutManager::get_column_count_for_accessibility(
  self : RecyclerView_LayoutManager,
  recycler : T0,
  state : T1,
) -> Int32 {
  let args = m_recycler_view_layout_manager__get_column_count_for_accessibility.borrow_args(
    2,
  )
  let held0 = recycler.as_recycler_view_recycler().as_jobject()
  args.set_obj(0, held0)
  let held1 = state.as_recycler_view_state().as_jobject()
  args.set_obj(1, held1)
  let value = m_recycler_view_layout_manager__get_column_count_for_accessibility.invoke_i32(
    self.0,
    args,
  )
  m_recycler_view_layout_manager__get_column_count_for_accessibility.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_recycler_view_layout_manager__get_decorated_bottom : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"getDecoratedBottom",
  b"(Landroid/view/View;)I", false,
)

///|
/// Returns the bottom edge of the given child view within its parent, offset by any applied `ItemDecoration ItemDecorations`.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getDecoratedBottom(android.view.View)>
pub fn[T : @AndroidView.IsView] RecyclerView_LayoutManager::get_decorated_bottom(
  self : RecyclerView_LayoutManager,
  child : T,
) -> Int32 {
  let value = m_recycler_view_layout_manager__get_decorated_bottom.invoke_i32_obj(
    self.0,
    child.as_view().as_jobject(),
  )
  value
}

///|
let m_recycler_view_layout_manager__get_decorated_bounds_with_margins : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"getDecoratedBoundsWithMargins",
  b"(Landroid/view/View;Landroid/graphics/Rect;)V", false,
)

///|
/// Returns the bounds of the view including its decoration and margins.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getDecoratedBoundsWithMargins(android.view.View,%20android.graphics.Rect)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidGraphics.IsRect] RecyclerView_LayoutManager::get_decorated_bounds_with_margins(
  self : RecyclerView_LayoutManager,
  view : T0,
  out_bounds : T1,
) -> Unit {
  m_recycler_view_layout_manager__get_decorated_bounds_with_margins.invoke_void_obj_obj(
    self.0,
    view.as_view().as_jobject(),
    out_bounds.as_rect().as_jobject(),
  )
}

///|
let m_recycler_view_layout_manager__get_decorated_left : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"getDecoratedLeft",
  b"(Landroid/view/View;)I", false,
)

///|
/// Returns the left edge of the given child view within its parent, offset by any applied `ItemDecoration ItemDecorations`.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getDecoratedLeft(android.view.View)>
pub fn[T : @AndroidView.IsView] RecyclerView_LayoutManager::get_decorated_left(
  self : RecyclerView_LayoutManager,
  child : T,
) -> Int32 {
  let value = m_recycler_view_layout_manager__get_decorated_left.invoke_i32_obj(
    self.0,
    child.as_view().as_jobject(),
  )
  value
}

///|
let m_recycler_view_layout_manager__get_decorated_measured_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"getDecoratedMeasuredHeight",
  b"(Landroid/view/View;)I", false,
)

///|
/// Returns the measured height of the given child, plus the additional size of any insets applied by `ItemDecoration ItemDecorations`.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getDecoratedMeasuredHeight(android.view.View)>
pub fn[T : @AndroidView.IsView] RecyclerView_LayoutManager::get_decorated_measured_height(
  self : RecyclerView_LayoutManager,
  child : T,
) -> Int32 {
  let value = m_recycler_view_layout_manager__get_decorated_measured_height.invoke_i32_obj(
    self.0,
    child.as_view().as_jobject(),
  )
  value
}

///|
let m_recycler_view_layout_manager__get_decorated_measured_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"getDecoratedMeasuredWidth",
  b"(Landroid/view/View;)I", false,
)

///|
/// Returns the measured width of the given child, plus the additional size of any insets applied by `ItemDecoration ItemDecorations`.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getDecoratedMeasuredWidth(android.view.View)>
pub fn[T : @AndroidView.IsView] RecyclerView_LayoutManager::get_decorated_measured_width(
  self : RecyclerView_LayoutManager,
  child : T,
) -> Int32 {
  let value = m_recycler_view_layout_manager__get_decorated_measured_width.invoke_i32_obj(
    self.0,
    child.as_view().as_jobject(),
  )
  value
}

///|
let m_recycler_view_layout_manager__get_decorated_right : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"getDecoratedRight",
  b"(Landroid/view/View;)I", false,
)

///|
/// Returns the right edge of the given child view within its parent, offset by any applied `ItemDecoration ItemDecorations`.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getDecoratedRight(android.view.View)>
pub fn[T : @AndroidView.IsView] RecyclerView_LayoutManager::get_decorated_right(
  self : RecyclerView_LayoutManager,
  child : T,
) -> Int32 {
  let value = m_recycler_view_layout_manager__get_decorated_right.invoke_i32_obj(
    self.0,
    child.as_view().as_jobject(),
  )
  value
}

///|
let m_recycler_view_layout_manager__get_decorated_top : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"getDecoratedTop",
  b"(Landroid/view/View;)I", false,
)

///|
/// Returns the top edge of the given child view within its parent, offset by any applied `ItemDecoration ItemDecorations`.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getDecoratedTop(android.view.View)>
pub fn[T : @AndroidView.IsView] RecyclerView_LayoutManager::get_decorated_top(
  self : RecyclerView_LayoutManager,
  child : T,
) -> Int32 {
  let value = m_recycler_view_layout_manager__get_decorated_top.invoke_i32_obj(
    self.0,
    child.as_view().as_jobject(),
  )
  value
}

///|
let m_recycler_view_layout_manager__get_item_view_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"getItemViewType",
  b"(Landroid/view/View;)I", false,
)

///|
/// Returns the View type defined by the adapter.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getItemViewType(android.view.View)>
pub fn[T : @AndroidView.IsView] RecyclerView_LayoutManager::get_item_view_type(
  self : RecyclerView_LayoutManager,
  view : T,
) -> Int32 {
  let value = m_recycler_view_layout_manager__get_item_view_type.invoke_i32_obj(
    self.0,
    view.as_view().as_jobject(),
  )
  value
}

///|
let m_recycler_view_layout_manager__get_left_decoration_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"getLeftDecorationWidth",
  b"(Landroid/view/View;)I", false,
)

///|
/// Returns the total width of item decorations applied to child's left.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getLeftDecorationWidth(android.view.View)>
pub fn[T : @AndroidView.IsView] RecyclerView_LayoutManager::get_left_decoration_width(
  self : RecyclerView_LayoutManager,
  child : T,
) -> Int32 {
  let value = m_recycler_view_layout_manager__get_left_decoration_width.invoke_i32_obj(
    self.0,
    child.as_view().as_jobject(),
  )
  value
}

///|
let m_recycler_view_layout_manager__get_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"getPosition", b"(Landroid/view/View;)I",
  false,
)

///|
/// Returns the adapter position of the item represented by the given View.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getPosition(android.view.View)>
pub fn[T : @AndroidView.IsView] RecyclerView_LayoutManager::get_position(
  self : RecyclerView_LayoutManager,
  view : T,
) -> Int32 {
  let value = m_recycler_view_layout_manager__get_position.invoke_i32_obj(
    self.0,
    view.as_view().as_jobject(),
  )
  value
}

///|
let m_recycler_view_layout_manager__get_properties : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"getProperties", b"(Landroid/content/Context;Landroid/util/AttributeSet;II)Landroidx/recyclerview/widget/RecyclerView$LayoutManager$Properties;",
  true,
)

///|
/// Parse the xml attributes to get the most common properties used by layout managers.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getProperties(android.content.Context,%20android.util.AttributeSet,%20int,%20int)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] RecyclerView_LayoutManager::get_properties(
  context : T0,
  attrs : T1?,
  def_style_attr : Int32,
  def_style_res : Int32,
) -> RecyclerView_LayoutManager_Properties? {
  let args = m_recycler_view_layout_manager__get_properties.borrow_args(4)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = match attrs {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_attribute_set().as_jobject()
  }
  args.set_obj(1, held1)
  args.set_i32(2, def_style_attr)
  args.set_i32(3, def_style_res)
  let value = m_recycler_view_layout_manager__get_properties.invoke_static_obj(
    args,
  )
  m_recycler_view_layout_manager__get_properties.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(RecyclerView_LayoutManager_Properties::from_jobject(obj))
  }
}

///|
let m_recycler_view_layout_manager__get_right_decoration_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"getRightDecorationWidth",
  b"(Landroid/view/View;)I", false,
)

///|
/// Returns the total width of item decorations applied to child's right.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getRightDecorationWidth(android.view.View)>
pub fn[T : @AndroidView.IsView] RecyclerView_LayoutManager::get_right_decoration_width(
  self : RecyclerView_LayoutManager,
  child : T,
) -> Int32 {
  let value = m_recycler_view_layout_manager__get_right_decoration_width.invoke_i32_obj(
    self.0,
    child.as_view().as_jobject(),
  )
  value
}

///|
let m_recycler_view_layout_manager__get_row_count_for_accessibility : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"getRowCountForAccessibility",
  b"(Landroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;)I",
  false,
)

///|
/// Returns the number of rows for accessibility.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getRowCountForAccessibility(androidx.recyclerview.widget.RecyclerView.Recycler,%20androidx.recyclerview.widget.RecyclerView.State)>
pub fn[T0 : IsRecyclerView_Recycler, T1 : IsRecyclerView_State] RecyclerView_LayoutManager::get_row_count_for_accessibility(
  self : RecyclerView_LayoutManager,
  recycler : T0,
  state : T1,
) -> Int32 {
  let args = m_recycler_view_layout_manager__get_row_count_for_accessibility.borrow_args(
    2,
  )
  let held0 = recycler.as_recycler_view_recycler().as_jobject()
  args.set_obj(0, held0)
  let held1 = state.as_recycler_view_state().as_jobject()
  args.set_obj(1, held1)
  let value = m_recycler_view_layout_manager__get_row_count_for_accessibility.invoke_i32(
    self.0,
    args,
  )
  m_recycler_view_layout_manager__get_row_count_for_accessibility.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_recycler_view_layout_manager__get_selection_mode_for_accessibility : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"getSelectionModeForAccessibility",
  b"(Landroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;)I",
  false,
)

///|
/// Returns the selection mode for accessibility.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getSelectionModeForAccessibility(androidx.recyclerview.widget.RecyclerView.Recycler,%20androidx.recyclerview.widget.RecyclerView.State)>
pub fn[T0 : IsRecyclerView_Recycler, T1 : IsRecyclerView_State] RecyclerView_LayoutManager::get_selection_mode_for_accessibility(
  self : RecyclerView_LayoutManager,
  recycler : T0,
  state : T1,
) -> Int32 {
  let args = m_recycler_view_layout_manager__get_selection_mode_for_accessibility.borrow_args(
    2,
  )
  let held0 = recycler.as_recycler_view_recycler().as_jobject()
  args.set_obj(0, held0)
  let held1 = state.as_recycler_view_state().as_jobject()
  args.set_obj(1, held1)
  let value = m_recycler_view_layout_manager__get_selection_mode_for_accessibility.invoke_i32(
    self.0,
    args,
  )
  m_recycler_view_layout_manager__get_selection_mode_for_accessibility.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_recycler_view_layout_manager__get_top_decoration_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"getTopDecorationHeight",
  b"(Landroid/view/View;)I", false,
)

///|
/// Returns the total height of item decorations applied to child's top.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getTopDecorationHeight(android.view.View)>
pub fn[T : @AndroidView.IsView] RecyclerView_LayoutManager::get_top_decoration_height(
  self : RecyclerView_LayoutManager,
  child : T,
) -> Int32 {
  let value = m_recycler_view_layout_manager__get_top_decoration_height.invoke_i32_obj(
    self.0,
    child.as_view().as_jobject(),
  )
  value
}

///|
let m_recycler_view_layout_manager__get_transformed_bounding_box : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"getTransformedBoundingBox",
  b"(Landroid/view/View;ZLandroid/graphics/Rect;)V", false,
)

///|
/// Calculates the bounding box of the View while taking into account its matrix changes (translation, scale etc) with respect to the RecyclerView.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getTransformedBoundingBox(android.view.View,%20boolean,%20android.graphics.Rect)>
pub fn[T0 : @AndroidView.IsView, T2 : @AndroidGraphics.IsRect] RecyclerView_LayoutManager::get_transformed_bounding_box(
  self : RecyclerView_LayoutManager,
  child : T0,
  include_decor_insets : Bool,
  out : T2,
) -> Unit {
  let args = m_recycler_view_layout_manager__get_transformed_bounding_box.borrow_args(
    3,
  )
  let held0 = child.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, include_decor_insets)
  let held2 = out.as_rect().as_jobject()
  args.set_obj(2, held2)
  m_recycler_view_layout_manager__get_transformed_bounding_box.invoke_void(
    self.0,
    args,
  )
  m_recycler_view_layout_manager__get_transformed_bounding_box.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
}

///|
let m_recycler_view_layout_manager__has_focus : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"hasFocus", b"()Z",
  false,
)

///|
/// Returns true if the RecyclerView this LayoutManager is bound to has or contains focus.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#hasFocus()>
pub fn RecyclerView_LayoutManager::has_focus(
  self : RecyclerView_LayoutManager,
) -> Bool {
  let value = m_recycler_view_layout_manager__has_focus.invoke_bool_0(self.0)
  value
}

///|
let m_recycler_view_layout_manager__height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"getHeight", b"()I",
  false,
)

///|
/// Returns the height that is currently relevant to the LayoutManager.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getHeight()>
pub fn RecyclerView_LayoutManager::height(
  self : RecyclerView_LayoutManager,
) -> Int32 {
  let value = m_recycler_view_layout_manager__height.invoke_i32_0(self.0)
  value
}

///|
let m_recycler_view_layout_manager__height_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"getHeightMode", b"()I",
  false,
)

///|
/// Return the height measurement spec mode that is currently relevant to the LayoutManager.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getHeightMode()>
pub fn RecyclerView_LayoutManager::height_mode(
  self : RecyclerView_LayoutManager,
) -> Int32 {
  let value = m_recycler_view_layout_manager__height_mode.invoke_i32_0(self.0)
  value
}

///|
let m_recycler_view_layout_manager__ignore_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"ignoreView", b"(Landroid/view/View;)V",
  false,
)

///|
/// Flags a view so that it will not be scrapped or recycled.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#ignoreView(android.view.View)>
pub fn[T : @AndroidView.IsView] RecyclerView_LayoutManager::ignore_view(
  self : RecyclerView_LayoutManager,
  view : T,
) -> Unit {
  m_recycler_view_layout_manager__ignore_view.invoke_void_obj(
    self.0,
    view.as_view().as_jobject(),
  )
}

///|
let m_recycler_view_layout_manager__is_attached_to_window : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"isAttachedToWindow",
  b"()Z", false,
)

///|
/// Returns whether LayoutManager is currently attached to a RecyclerView which is attached to a window.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#isAttachedToWindow()>
pub fn RecyclerView_LayoutManager::is_attached_to_window(
  self : RecyclerView_LayoutManager,
) -> Bool {
  let value = m_recycler_view_layout_manager__is_attached_to_window.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_recycler_view_layout_manager__is_auto_measure_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"isAutoMeasureEnabled",
  b"()Z", false,
)

///|
/// Returns whether the measuring pass of layout should use the AutoMeasure mechanism of `RecyclerView` or if it should be done by the LayoutManager's implementation of `LayoutManager#onMeasure(Recycler, State, int, int)`.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#isAutoMeasureEnabled()>
pub fn RecyclerView_LayoutManager::is_auto_measure_enabled(
  self : RecyclerView_LayoutManager,
) -> Bool {
  let value = m_recycler_view_layout_manager__is_auto_measure_enabled.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_recycler_view_layout_manager__is_focused : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"isFocused", b"()Z",
  false,
)

///|
/// Returns true if the RecyclerView this LayoutManager is bound to has focus.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#isFocused()>
pub fn RecyclerView_LayoutManager::is_focused(
  self : RecyclerView_LayoutManager,
) -> Bool {
  let value = m_recycler_view_layout_manager__is_focused.invoke_bool_0(self.0)
  value
}

///|
let m_recycler_view_layout_manager__is_item_prefetch_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"isItemPrefetchEnabled",
  b"()Z", false,
)

///|
/// Sets whether the LayoutManager should be queried for views outside of its viewport while the UI thread is idle between frames.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#isItemPrefetchEnabled()>
pub fn RecyclerView_LayoutManager::is_item_prefetch_enabled(
  self : RecyclerView_LayoutManager,
) -> Bool {
  let value = m_recycler_view_layout_manager__is_item_prefetch_enabled.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_recycler_view_layout_manager__is_layout_hierarchical : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"isLayoutHierarchical",
  b"(Landroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;)Z",
  false,
)

///|
/// Returns whether layout is hierarchical or not to be used for accessibility.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#isLayoutHierarchical(androidx.recyclerview.widget.RecyclerView.Recycler,%20androidx.recyclerview.widget.RecyclerView.State)>
pub fn[T0 : IsRecyclerView_Recycler, T1 : IsRecyclerView_State] RecyclerView_LayoutManager::is_layout_hierarchical(
  self : RecyclerView_LayoutManager,
  recycler : T0,
  state : T1,
) -> Bool {
  let args = m_recycler_view_layout_manager__is_layout_hierarchical.borrow_args(
    2,
  )
  let held0 = recycler.as_recycler_view_recycler().as_jobject()
  args.set_obj(0, held0)
  let held1 = state.as_recycler_view_state().as_jobject()
  args.set_obj(1, held1)
  let value = m_recycler_view_layout_manager__is_layout_hierarchical.invoke_bool(
    self.0,
    args,
  )
  m_recycler_view_layout_manager__is_layout_hierarchical.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_recycler_view_layout_manager__is_layout_reversed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"isLayoutReversed",
  b"()Z", false,
)

///|
/// Query if the layout is in reverse order.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#isLayoutReversed()>
pub fn RecyclerView_LayoutManager::is_layout_reversed(
  self : RecyclerView_LayoutManager,
) -> Bool {
  let value = m_recycler_view_layout_manager__is_layout_reversed.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_recycler_view_layout_manager__is_measurement_cache_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"isMeasurementCacheEnabled",
  b"()Z", false,
)

///|
/// In addition to the View Framework's measurement cache, RecyclerView uses its own additional measurement cache for its children to avoid re-measuring them when not necessary.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#isMeasurementCacheEnabled()>
pub fn RecyclerView_LayoutManager::is_measurement_cache_enabled(
  self : RecyclerView_LayoutManager,
) -> Bool {
  let value = m_recycler_view_layout_manager__is_measurement_cache_enabled.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_recycler_view_layout_manager__is_smooth_scrolling : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"isSmoothScrolling",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#isSmoothScrolling()>
pub fn RecyclerView_LayoutManager::is_smooth_scrolling(
  self : RecyclerView_LayoutManager,
) -> Bool {
  let value = m_recycler_view_layout_manager__is_smooth_scrolling.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_recycler_view_layout_manager__is_view_partially_visible : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"isViewPartiallyVisible",
  b"(Landroid/view/View;ZZ)Z", false,
)

///|
/// Returns whether the given child view is partially or fully visible within the padded bounded area of RecyclerView, depending on the input parameters.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#isViewPartiallyVisible(android.view.View,%20boolean,%20boolean)>
pub fn[T : @AndroidView.IsView] RecyclerView_LayoutManager::is_view_partially_visible(
  self : RecyclerView_LayoutManager,
  child : T,
  completely_visible : Bool,
  accept_end_point_inclusion : Bool,
) -> Bool {
  let args = m_recycler_view_layout_manager__is_view_partially_visible.borrow_args(
    3,
  )
  let held0 = child.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, completely_visible)
  args.set_bool(2, accept_end_point_inclusion)
  let value = m_recycler_view_layout_manager__is_view_partially_visible.invoke_bool(
    self.0,
    args,
  )
  m_recycler_view_layout_manager__is_view_partially_visible.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_recycler_view_layout_manager__item_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"getItemCount", b"()I",
  false,
)

///|
/// Returns the number of items in the adapter bound to the parent RecyclerView.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getItemCount()>
pub fn RecyclerView_LayoutManager::item_count(
  self : RecyclerView_LayoutManager,
) -> Int32 {
  let value = m_recycler_view_layout_manager__item_count.invoke_i32_0(self.0)
  value
}

///|
let m_recycler_view_layout_manager__layout_decorated : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"layoutDecorated",
  b"(Landroid/view/View;IIII)V", false,
)

///|
/// Lay out the given child view within the RecyclerView using coordinates that include any current `ItemDecoration ItemDecorations`.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#layoutDecorated(android.view.View,%20int,%20int,%20int,%20int)>
pub fn[T : @AndroidView.IsView] RecyclerView_LayoutManager::layout_decorated(
  self : RecyclerView_LayoutManager,
  child : T,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit {
  let args = m_recycler_view_layout_manager__layout_decorated.borrow_args(5)
  let held0 = child.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, left)
  args.set_i32(2, top)
  args.set_i32(3, right)
  args.set_i32(4, bottom)
  m_recycler_view_layout_manager__layout_decorated.invoke_void(self.0, args)
  m_recycler_view_layout_manager__layout_decorated.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_recycler_view_layout_manager__layout_decorated_with_margins : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"layoutDecoratedWithMargins",
  b"(Landroid/view/View;IIII)V", false,
)

///|
/// Lay out the given child view within the RecyclerView using coordinates that include any current `ItemDecoration ItemDecorations` and margins.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#layoutDecoratedWithMargins(android.view.View,%20int,%20int,%20int,%20int)>
pub fn[T : @AndroidView.IsView] RecyclerView_LayoutManager::layout_decorated_with_margins(
  self : RecyclerView_LayoutManager,
  child : T,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit {
  let args = m_recycler_view_layout_manager__layout_decorated_with_margins.borrow_args(
    5,
  )
  let held0 = child.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, left)
  args.set_i32(2, top)
  args.set_i32(3, right)
  args.set_i32(4, bottom)
  m_recycler_view_layout_manager__layout_decorated_with_margins.invoke_void(
    self.0,
    args,
  )
  m_recycler_view_layout_manager__layout_decorated_with_margins.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_recycler_view_layout_manager__layout_direction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"getLayoutDirection",
  b"()I", false,
)

///|
/// Returns the resolved layout direction for this RecyclerView.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getLayoutDirection()>
pub fn RecyclerView_LayoutManager::layout_direction(
  self : RecyclerView_LayoutManager,
) -> Int32 {
  let value = m_recycler_view_layout_manager__layout_direction.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_recycler_view_layout_manager__measure_child : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"measureChild", b"(Landroid/view/View;II)V",
  false,
)

///|
/// Measure a child view using standard measurement policy, taking the padding of the parent RecyclerView and any added item decorations into account.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#measureChild(android.view.View,%20int,%20int)>
pub fn[T : @AndroidView.IsView] RecyclerView_LayoutManager::measure_child(
  self : RecyclerView_LayoutManager,
  child : T,
  width_used : Int32,
  height_used : Int32,
) -> Unit {
  m_recycler_view_layout_manager__measure_child.invoke_void_obj_i32_i32(
    self.0,
    child.as_view().as_jobject(),
    width_used,
    height_used,
  )
}

///|
let m_recycler_view_layout_manager__measure_child_with_margins : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"measureChildWithMargins",
  b"(Landroid/view/View;II)V", false,
)

///|
/// Measure a child view using standard measurement policy, taking the padding of the parent RecyclerView, any added item decorations and the child margins into account.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#measureChildWithMargins(android.view.View,%20int,%20int)>
pub fn[T : @AndroidView.IsView] RecyclerView_LayoutManager::measure_child_with_margins(
  self : RecyclerView_LayoutManager,
  child : T,
  width_used : Int32,
  height_used : Int32,
) -> Unit {
  m_recycler_view_layout_manager__measure_child_with_margins.invoke_void_obj_i32_i32(
    self.0,
    child.as_view().as_jobject(),
    width_used,
    height_used,
  )
}

///|
let m_recycler_view_layout_manager__minimum_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"getMinimumHeight",
  b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getMinimumHeight()>
pub fn RecyclerView_LayoutManager::minimum_height(
  self : RecyclerView_LayoutManager,
) -> Int32 {
  let value = m_recycler_view_layout_manager__minimum_height.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_recycler_view_layout_manager__minimum_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"getMinimumWidth",
  b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getMinimumWidth()>
pub fn RecyclerView_LayoutManager::minimum_width(
  self : RecyclerView_LayoutManager,
) -> Int32 {
  let value = m_recycler_view_layout_manager__minimum_width.invoke_i32_0(self.0)
  value
}

///|
let m_recycler_view_layout_manager__move_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"moveView", b"(II)V",
  false,
)

///|
/// Moves a View from one position to another.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#moveView(int,%20int)>
pub fn RecyclerView_LayoutManager::move_view(
  self : RecyclerView_LayoutManager,
  from_index : Int32,
  to_index : Int32,
) -> Unit {
  m_recycler_view_layout_manager__move_view.invoke_void_i32_i32(
    self.0,
    from_index,
    to_index,
  )
}

///|
let m_recycler_view_layout_manager__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"<init>", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#LayoutManager()>
pub fn RecyclerView_LayoutManager::new() -> RecyclerView_LayoutManager {
  let made = m_recycler_view_layout_manager__new.invoke_new_0()
  match made {
    Some(obj) => RecyclerView_LayoutManager::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RecyclerView_LayoutManager::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_recycler_view_layout_manager__offset_children_horizontal : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"offsetChildrenHorizontal",
  b"(I)V", false,
)

///|
/// Offset all child views attached to the parent RecyclerView by dx pixels along the horizontal axis.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#offsetChildrenHorizontal(int)>
pub fn RecyclerView_LayoutManager::offset_children_horizontal(
  self : RecyclerView_LayoutManager,
  dx : Int32,
) -> Unit {
  m_recycler_view_layout_manager__offset_children_horizontal.invoke_void_i32(
    self.0,
    dx,
  )
}

///|
let m_recycler_view_layout_manager__offset_children_vertical : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"offsetChildrenVertical",
  b"(I)V", false,
)

///|
/// Offset all child views attached to the parent RecyclerView by dy pixels along the vertical axis.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#offsetChildrenVertical(int)>
pub fn RecyclerView_LayoutManager::offset_children_vertical(
  self : RecyclerView_LayoutManager,
  dy : Int32,
) -> Unit {
  m_recycler_view_layout_manager__offset_children_vertical.invoke_void_i32(
    self.0,
    dy,
  )
}

///|
let m_recycler_view_layout_manager__on_adapter_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"onAdapterChanged",
  b"(Landroidx/recyclerview/widget/RecyclerView$Adapter;Landroidx/recyclerview/widget/RecyclerView$Adapter;)V",
  false,
)

///|
/// Called if the RecyclerView this LayoutManager is bound to has a different adapter set via `RecyclerView#setAdapter(Adapter)` or `RecyclerView#swapAdapter(Adapter, boolean)`.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#onAdapterChanged(androidx.recyclerview.widget.RecyclerView.Adapter,%20androidx.recyclerview.widget.RecyclerView.Adapter)>
pub fn[T0 : IsRecyclerView_Adapter, T1 : IsRecyclerView_Adapter] RecyclerView_LayoutManager::on_adapter_changed(
  self : RecyclerView_LayoutManager,
  old_adapter : T0?,
  new_adapter : T1?,
) -> Unit {
  let held0 = match old_adapter {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_recycler_view_adapter().as_jobject()
  }
  let held1 = match new_adapter {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_recycler_view_adapter().as_jobject()
  }
  m_recycler_view_layout_manager__on_adapter_changed.invoke_void_obj_obj(
    self.0,
    held0,
    held1,
  )
}

///|
let m_recycler_view_layout_manager__on_add_focusables : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"onAddFocusables",
  b"(Landroidx/recyclerview/widget/RecyclerView;Ljava/util/ArrayList;II)Z", false,
)

///|
/// Called to populate focusable views within the RecyclerView.
/// signature: (Landroidx/recyclerview/widget/RecyclerView;Ljava/util/ArrayList<Landroid/view/View;>;II)Z
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#onAddFocusables(androidx.recyclerview.widget.RecyclerView,%20java.util.ArrayList,%20int,%20int)>
pub fn[T0 : IsRecyclerView, T1 : @JavaUtil.IsArrayList] RecyclerView_LayoutManager::on_add_focusables(
  self : RecyclerView_LayoutManager,
  recycler_view : T0,
  views : T1,
  direction : Int32,
  focusable_mode : Int32,
) -> Bool {
  let args = m_recycler_view_layout_manager__on_add_focusables.borrow_args(4)
  let held0 = recycler_view.as_recycler_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = views.as_array_list().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, direction)
  args.set_i32(3, focusable_mode)
  let value = m_recycler_view_layout_manager__on_add_focusables.invoke_bool(
    self.0,
    args,
  )
  m_recycler_view_layout_manager__on_add_focusables.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_recycler_view_layout_manager__on_attached_to_window : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"onAttachedToWindow",
  b"(Landroidx/recyclerview/widget/RecyclerView;)V", false,
)

///|
/// Called when this LayoutManager is both attached to a RecyclerView and that RecyclerView is attached to a window.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#onAttachedToWindow(androidx.recyclerview.widget.RecyclerView)>
pub fn[T : IsRecyclerView] RecyclerView_LayoutManager::on_attached_to_window(
  self : RecyclerView_LayoutManager,
  view : T,
) -> Unit {
  m_recycler_view_layout_manager__on_attached_to_window.invoke_void_obj(
    self.0,
    view.as_recycler_view().as_jobject(),
  )
}

///|
let m_recycler_view_layout_manager__on_detached_from_window : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"onDetachedFromWindow",
  b"(Landroidx/recyclerview/widget/RecyclerView;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#onDetachedFromWindow(androidx.recyclerview.widget.RecyclerView)>
pub fn[T : IsRecyclerView] RecyclerView_LayoutManager::on_detached_from_window(
  self : RecyclerView_LayoutManager,
  view : T,
) -> Unit {
  m_recycler_view_layout_manager__on_detached_from_window.invoke_void_obj(
    self.0,
    view.as_recycler_view().as_jobject(),
  )
}

///|
let m_recycler_view_layout_manager__on_detached_from_window_recycler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"onDetachedFromWindow",
  b"(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$Recycler;)V",
  false,
)

///|
/// Called when this LayoutManager is detached from its parent RecyclerView or when its parent RecyclerView is detached from its window.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#onDetachedFromWindow(androidx.recyclerview.widget.RecyclerView,%20androidx.recyclerview.widget.RecyclerView.Recycler)>
pub fn[T0 : IsRecyclerView, T1 : IsRecyclerView_Recycler] RecyclerView_LayoutManager::on_detached_from_window_recycler(
  self : RecyclerView_LayoutManager,
  view : T0,
  recycler : T1,
) -> Unit {
  m_recycler_view_layout_manager__on_detached_from_window_recycler.invoke_void_obj_obj(
    self.0,
    view.as_recycler_view().as_jobject(),
    recycler.as_recycler_view_recycler().as_jobject(),
  )
}

///|
let m_recycler_view_layout_manager__on_focus_search_failed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"onFocusSearchFailed",
  b"(Landroid/view/View;ILandroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;)Landroid/view/View;",
  false,
)

///|
/// Called when searching for a focusable view in the given direction has failed for the current content of the RecyclerView.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#onFocusSearchFailed(android.view.View,%20int,%20androidx.recyclerview.widget.RecyclerView.Recycler,%20androidx.recyclerview.widget.RecyclerView.State)>
pub fn[
  T0 : @AndroidView.IsView,
  T2 : IsRecyclerView_Recycler,
  T3 : IsRecyclerView_State,
] RecyclerView_LayoutManager::on_focus_search_failed(
  self : RecyclerView_LayoutManager,
  focused : T0,
  direction : Int32,
  recycler : T2,
  state : T3,
) -> @AndroidView.View? {
  let args = m_recycler_view_layout_manager__on_focus_search_failed.borrow_args(
    4,
  )
  let held0 = focused.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, direction)
  let held2 = recycler.as_recycler_view_recycler().as_jobject()
  args.set_obj(2, held2)
  let held3 = state.as_recycler_view_state().as_jobject()
  args.set_obj(3, held3)
  let value = m_recycler_view_layout_manager__on_focus_search_failed.invoke_obj(
    self.0,
    args,
  )
  m_recycler_view_layout_manager__on_focus_search_failed.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
let m_recycler_view_layout_manager__on_initialize_accessibility_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"onInitializeAccessibilityEvent",
  b"(Landroid/view/accessibility/AccessibilityEvent;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#onInitializeAccessibilityEvent(android.view.accessibility.AccessibilityEvent)>
pub fn[T : @AndroidViewAccessibility.IsAccessibilityEvent] RecyclerView_LayoutManager::on_initialize_accessibility_event(
  self : RecyclerView_LayoutManager,
  event : T,
) -> Unit {
  m_recycler_view_layout_manager__on_initialize_accessibility_event.invoke_void_obj(
    self.0,
    event.as_accessibility_event().as_jobject(),
  )
}

///|
let m_recycler_view_layout_manager__on_initialize_accessibility_event_recycler_state_accessibility_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"onInitializeAccessibilityEvent",
  b"(Landroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;Landroid/view/accessibility/AccessibilityEvent;)V",
  false,
)

///|
/// Called by the accessibility delegate to initialize an accessibility event.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#onInitializeAccessibilityEvent(androidx.recyclerview.widget.RecyclerView.Recycler,%20androidx.recyclerview.widget.RecyclerView.State,%20android.view.accessibility.AccessibilityEvent)>
pub fn[
  T0 : IsRecyclerView_Recycler,
  T1 : IsRecyclerView_State,
  T2 : @AndroidViewAccessibility.IsAccessibilityEvent,
] RecyclerView_LayoutManager::on_initialize_accessibility_event_recycler_state_accessibility_event(
  self : RecyclerView_LayoutManager,
  recycler : T0,
  state : T1,
  event : T2,
) -> Unit {
  let args = m_recycler_view_layout_manager__on_initialize_accessibility_event_recycler_state_accessibility_event.borrow_args(
    3,
  )
  let held0 = recycler.as_recycler_view_recycler().as_jobject()
  args.set_obj(0, held0)
  let held1 = state.as_recycler_view_state().as_jobject()
  args.set_obj(1, held1)
  let held2 = event.as_accessibility_event().as_jobject()
  args.set_obj(2, held2)
  m_recycler_view_layout_manager__on_initialize_accessibility_event_recycler_state_accessibility_event.invoke_void(
    self.0,
    args,
  )
  m_recycler_view_layout_manager__on_initialize_accessibility_event_recycler_state_accessibility_event.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_recycler_view_layout_manager__on_initialize_accessibility_node_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"onInitializeAccessibilityNodeInfo",
  b"(Landroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;)V",
  false,
)

///|
/// Called by the AccessibilityDelegate when the information about the current layout should be populated.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#onInitializeAccessibilityNodeInfo(androidx.recyclerview.widget.RecyclerView.Recycler,%20androidx.recyclerview.widget.RecyclerView.State,%20androidx.core.view.accessibility.AccessibilityNodeInfoCompat)>
pub fn[
  T0 : IsRecyclerView_Recycler,
  T1 : IsRecyclerView_State,
  T2 : @AndroidxCoreViewAccessibility.IsAccessibilityNodeInfoCompat,
] RecyclerView_LayoutManager::on_initialize_accessibility_node_info(
  self : RecyclerView_LayoutManager,
  recycler : T0,
  state : T1,
  info : T2,
) -> Unit {
  let args = m_recycler_view_layout_manager__on_initialize_accessibility_node_info.borrow_args(
    3,
  )
  let held0 = recycler.as_recycler_view_recycler().as_jobject()
  args.set_obj(0, held0)
  let held1 = state.as_recycler_view_state().as_jobject()
  args.set_obj(1, held1)
  let held2 = info.as_accessibility_node_info_compat().as_jobject()
  args.set_obj(2, held2)
  m_recycler_view_layout_manager__on_initialize_accessibility_node_info.invoke_void(
    self.0,
    args,
  )
  m_recycler_view_layout_manager__on_initialize_accessibility_node_info.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_recycler_view_layout_manager__on_initialize_accessibility_node_info_for_item : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"onInitializeAccessibilityNodeInfoForItem",
  b"(Landroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;Landroid/view/View;Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;)V",
  false,
)

///|
/// Called by the AccessibilityDelegate when the accessibility information for a specific item should be populated.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#onInitializeAccessibilityNodeInfoForItem(androidx.recyclerview.widget.RecyclerView.Recycler,%20androidx.recyclerview.widget.RecyclerView.State,%20android.view.View,%20androidx.core.view.accessibility.AccessibilityNodeInfoCompat)>
pub fn[
  T0 : IsRecyclerView_Recycler,
  T1 : IsRecyclerView_State,
  T2 : @AndroidView.IsView,
  T3 : @AndroidxCoreViewAccessibility.IsAccessibilityNodeInfoCompat,
] RecyclerView_LayoutManager::on_initialize_accessibility_node_info_for_item(
  self : RecyclerView_LayoutManager,
  recycler : T0,
  state : T1,
  host : T2,
  info : T3,
) -> Unit {
  let args = m_recycler_view_layout_manager__on_initialize_accessibility_node_info_for_item.borrow_args(
    4,
  )
  let held0 = recycler.as_recycler_view_recycler().as_jobject()
  args.set_obj(0, held0)
  let held1 = state.as_recycler_view_state().as_jobject()
  args.set_obj(1, held1)
  let held2 = host.as_view().as_jobject()
  args.set_obj(2, held2)
  let held3 = info.as_accessibility_node_info_compat().as_jobject()
  args.set_obj(3, held3)
  m_recycler_view_layout_manager__on_initialize_accessibility_node_info_for_item.invoke_void(
    self.0,
    args,
  )
  m_recycler_view_layout_manager__on_initialize_accessibility_node_info_for_item.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
}

///|
let m_recycler_view_layout_manager__on_intercept_focus_search : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"onInterceptFocusSearch",
  b"(Landroid/view/View;I)Landroid/view/View;", false,
)

///|
/// This method gives a LayoutManager an opportunity to intercept the initial focus search before the default behavior of `FocusFinder` is used.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#onInterceptFocusSearch(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] RecyclerView_LayoutManager::on_intercept_focus_search(
  self : RecyclerView_LayoutManager,
  focused : T,
  direction : Int32,
) -> @AndroidView.View? {
  let args = m_recycler_view_layout_manager__on_intercept_focus_search.borrow_args(
    2,
  )
  let held0 = focused.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, direction)
  let value = m_recycler_view_layout_manager__on_intercept_focus_search.invoke_obj(
    self.0,
    args,
  )
  m_recycler_view_layout_manager__on_intercept_focus_search.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
let m_recycler_view_layout_manager__on_items_added : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"onItemsAdded", b"(Landroidx/recyclerview/widget/RecyclerView;II)V",
  false,
)

///|
/// Called when items have been added to the adapter.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#onItemsAdded(androidx.recyclerview.widget.RecyclerView,%20int,%20int)>
pub fn[T : IsRecyclerView] RecyclerView_LayoutManager::on_items_added(
  self : RecyclerView_LayoutManager,
  recycler_view : T,
  position_start : Int32,
  item_count : Int32,
) -> Unit {
  m_recycler_view_layout_manager__on_items_added.invoke_void_obj_i32_i32(
    self.0,
    recycler_view.as_recycler_view().as_jobject(),
    position_start,
    item_count,
  )
}

///|
let m_recycler_view_layout_manager__on_items_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"onItemsChanged",
  b"(Landroidx/recyclerview/widget/RecyclerView;)V", false,
)

///|
/// Called in response to a call to `Adapter#notifyDataSetChanged()` or `RecyclerView#swapAdapter(Adapter, boolean)` ()} and signals that the the entire data set has changed.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#onItemsChanged(androidx.recyclerview.widget.RecyclerView)>
pub fn[T : IsRecyclerView] RecyclerView_LayoutManager::on_items_changed(
  self : RecyclerView_LayoutManager,
  recycler_view : T,
) -> Unit {
  m_recycler_view_layout_manager__on_items_changed.invoke_void_obj(
    self.0,
    recycler_view.as_recycler_view().as_jobject(),
  )
}

///|
let m_recycler_view_layout_manager__on_items_moved : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"onItemsMoved", b"(Landroidx/recyclerview/widget/RecyclerView;III)V",
  false,
)

///|
/// Called when an item is moved withing the adapter.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#onItemsMoved(androidx.recyclerview.widget.RecyclerView,%20int,%20int,%20int)>
pub fn[T : IsRecyclerView] RecyclerView_LayoutManager::on_items_moved(
  self : RecyclerView_LayoutManager,
  recycler_view : T,
  from : Int32,
  to : Int32,
  item_count : Int32,
) -> Unit {
  let args = m_recycler_view_layout_manager__on_items_moved.borrow_args(4)
  let held0 = recycler_view.as_recycler_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, from)
  args.set_i32(2, to)
  args.set_i32(3, item_count)
  m_recycler_view_layout_manager__on_items_moved.invoke_void(self.0, args)
  m_recycler_view_layout_manager__on_items_moved.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_recycler_view_layout_manager__on_items_removed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"onItemsRemoved",
  b"(Landroidx/recyclerview/widget/RecyclerView;II)V", false,
)

///|
/// Called when items have been removed from the adapter.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#onItemsRemoved(androidx.recyclerview.widget.RecyclerView,%20int,%20int)>
pub fn[T : IsRecyclerView] RecyclerView_LayoutManager::on_items_removed(
  self : RecyclerView_LayoutManager,
  recycler_view : T,
  position_start : Int32,
  item_count : Int32,
) -> Unit {
  m_recycler_view_layout_manager__on_items_removed.invoke_void_obj_i32_i32(
    self.0,
    recycler_view.as_recycler_view().as_jobject(),
    position_start,
    item_count,
  )
}

///|
let m_recycler_view_layout_manager__on_items_updated : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"onItemsUpdated",
  b"(Landroidx/recyclerview/widget/RecyclerView;II)V", false,
)

///|
/// Called when items have been changed in the adapter.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#onItemsUpdated(androidx.recyclerview.widget.RecyclerView,%20int,%20int)>
pub fn[T : IsRecyclerView] RecyclerView_LayoutManager::on_items_updated(
  self : RecyclerView_LayoutManager,
  recycler_view : T,
  position_start : Int32,
  item_count : Int32,
) -> Unit {
  m_recycler_view_layout_manager__on_items_updated.invoke_void_obj_i32_i32(
    self.0,
    recycler_view.as_recycler_view().as_jobject(),
    position_start,
    item_count,
  )
}

///|
let m_recycler_view_layout_manager__on_items_updated_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"onItemsUpdated",
  b"(Landroidx/recyclerview/widget/RecyclerView;IILjava/lang/Object;)V", false,
)

///|
/// Called when items have been changed in the adapter and with optional payload.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#onItemsUpdated(androidx.recyclerview.widget.RecyclerView,%20int,%20int,%20java.lang.Object)>
pub fn[T0 : IsRecyclerView, T3 : @JavaLang.IsObject] RecyclerView_LayoutManager::on_items_updated_object(
  self : RecyclerView_LayoutManager,
  recycler_view : T0,
  position_start : Int32,
  item_count : Int32,
  payload : T3?,
) -> Unit {
  let args = m_recycler_view_layout_manager__on_items_updated_object.borrow_args(
    4,
  )
  let held0 = recycler_view.as_recycler_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, position_start)
  args.set_i32(2, item_count)
  let held3 = match payload {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  args.set_obj(3, held3)
  m_recycler_view_layout_manager__on_items_updated_object.invoke_void(
    self.0,
    args,
  )
  m_recycler_view_layout_manager__on_items_updated_object.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
}

///|
let m_recycler_view_layout_manager__on_layout_children : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"onLayoutChildren",
  b"(Landroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;)V",
  false,
)

///|
/// Lay out all relevant child views from the given adapter.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#onLayoutChildren(androidx.recyclerview.widget.RecyclerView.Recycler,%20androidx.recyclerview.widget.RecyclerView.State)>
pub fn[T0 : IsRecyclerView_Recycler, T1 : IsRecyclerView_State] RecyclerView_LayoutManager::on_layout_children(
  self : RecyclerView_LayoutManager,
  recycler : T0,
  state : T1,
) -> Unit {
  m_recycler_view_layout_manager__on_layout_children.invoke_void_obj_obj(
    self.0,
    recycler.as_recycler_view_recycler().as_jobject(),
    state.as_recycler_view_state().as_jobject(),
  )
}

///|
let m_recycler_view_layout_manager__on_layout_completed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"onLayoutCompleted",
  b"(Landroidx/recyclerview/widget/RecyclerView$State;)V", false,
)

///|
/// Called after a full layout calculation is finished.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#onLayoutCompleted(androidx.recyclerview.widget.RecyclerView.State)>
pub fn[T : IsRecyclerView_State] RecyclerView_LayoutManager::on_layout_completed(
  self : RecyclerView_LayoutManager,
  state : T,
) -> Unit {
  m_recycler_view_layout_manager__on_layout_completed.invoke_void_obj(
    self.0,
    state.as_recycler_view_state().as_jobject(),
  )
}

///|
let m_recycler_view_layout_manager__on_measure : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"onMeasure", b"(Landroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;II)V",
  false,
)

///|
/// Measure the attached RecyclerView.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#onMeasure(androidx.recyclerview.widget.RecyclerView.Recycler,%20androidx.recyclerview.widget.RecyclerView.State,%20int,%20int)>
pub fn[T0 : IsRecyclerView_Recycler, T1 : IsRecyclerView_State] RecyclerView_LayoutManager::on_measure(
  self : RecyclerView_LayoutManager,
  recycler : T0,
  state : T1,
  width_spec : Int32,
  height_spec : Int32,
) -> Unit {
  let args = m_recycler_view_layout_manager__on_measure.borrow_args(4)
  let held0 = recycler.as_recycler_view_recycler().as_jobject()
  args.set_obj(0, held0)
  let held1 = state.as_recycler_view_state().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, width_spec)
  args.set_i32(3, height_spec)
  m_recycler_view_layout_manager__on_measure.invoke_void(self.0, args)
  m_recycler_view_layout_manager__on_measure.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_recycler_view_layout_manager__on_request_child_focus : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"onRequestChildFocus",
  b"(Landroidx/recyclerview/widget/RecyclerView;Landroid/view/View;Landroid/view/View;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#onRequestChildFocus(androidx.recyclerview.widget.RecyclerView,%20android.view.View,%20android.view.View)>
pub fn[T0 : IsRecyclerView, T1 : @AndroidView.IsView, T2 : @AndroidView.IsView] RecyclerView_LayoutManager::on_request_child_focus(
  self : RecyclerView_LayoutManager,
  parent : T0,
  child : T1,
  focused : T2?,
) -> Bool {
  let args = m_recycler_view_layout_manager__on_request_child_focus.borrow_args(
    3,
  )
  let held0 = parent.as_recycler_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = child.as_view().as_jobject()
  args.set_obj(1, held1)
  let held2 = match focused {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_view().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_recycler_view_layout_manager__on_request_child_focus.invoke_bool(
    self.0,
    args,
  )
  m_recycler_view_layout_manager__on_request_child_focus.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_recycler_view_layout_manager__on_request_child_focus_state_view_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"onRequestChildFocus",
  b"(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$State;Landroid/view/View;Landroid/view/View;)Z",
  false,
)

///|
/// Called when a descendant view of the RecyclerView requests focus.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#onRequestChildFocus(androidx.recyclerview.widget.RecyclerView,%20androidx.recyclerview.widget.RecyclerView.State,%20android.view.View,%20android.view.View)>
pub fn[
  T0 : IsRecyclerView,
  T1 : IsRecyclerView_State,
  T2 : @AndroidView.IsView,
  T3 : @AndroidView.IsView,
] RecyclerView_LayoutManager::on_request_child_focus_state_view_view(
  self : RecyclerView_LayoutManager,
  parent : T0,
  state : T1,
  child : T2,
  focused : T3?,
) -> Bool {
  let args = m_recycler_view_layout_manager__on_request_child_focus_state_view_view.borrow_args(
    4,
  )
  let held0 = parent.as_recycler_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = state.as_recycler_view_state().as_jobject()
  args.set_obj(1, held1)
  let held2 = child.as_view().as_jobject()
  args.set_obj(2, held2)
  let held3 = match focused {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_view().as_jobject()
  }
  args.set_obj(3, held3)
  let value = m_recycler_view_layout_manager__on_request_child_focus_state_view_view.invoke_bool(
    self.0,
    args,
  )
  m_recycler_view_layout_manager__on_request_child_focus_state_view_view.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  value
}

///|
let m_recycler_view_layout_manager__on_restore_instance_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"onRestoreInstanceState",
  b"(Landroid/os/Parcelable;)V", false,
)

///|
/// Called when the RecyclerView is ready to restore the state based on a previous RecyclerView.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#onRestoreInstanceState(android.os.Parcelable)>
pub fn[T : @AndroidOs.IsParcelable] RecyclerView_LayoutManager::on_restore_instance_state(
  self : RecyclerView_LayoutManager,
  state : T,
) -> Unit {
  m_recycler_view_layout_manager__on_restore_instance_state.invoke_void_obj(
    self.0,
    state.as_parcelable().as_jobject(),
  )
}

///|
let m_recycler_view_layout_manager__on_save_instance_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"onSaveInstanceState",
  b"()Landroid/os/Parcelable;", false,
)

///|
/// Called when the LayoutManager should save its state.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#onSaveInstanceState()>
pub fn RecyclerView_LayoutManager::on_save_instance_state(
  self : RecyclerView_LayoutManager,
) -> @AndroidOs.Parcelable? {
  let value = m_recycler_view_layout_manager__on_save_instance_state.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Parcelable::from_jobject(obj))
  }
}

///|
let m_recycler_view_layout_manager__on_scroll_state_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"onScrollStateChanged",
  b"(I)V", false,
)

///|
/// RecyclerView calls this method to notify LayoutManager that scroll state has changed.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#onScrollStateChanged(int)>
pub fn RecyclerView_LayoutManager::on_scroll_state_changed(
  self : RecyclerView_LayoutManager,
  state : Int32,
) -> Unit {
  m_recycler_view_layout_manager__on_scroll_state_changed.invoke_void_i32(
    self.0,
    state,
  )
}

///|
let m_recycler_view_layout_manager__padding_bottom : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"getPaddingBottom",
  b"()I", false,
)

///|
/// Return the bottom padding of the parent RecyclerView
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getPaddingBottom()>
pub fn RecyclerView_LayoutManager::padding_bottom(
  self : RecyclerView_LayoutManager,
) -> Int32 {
  let value = m_recycler_view_layout_manager__padding_bottom.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_recycler_view_layout_manager__padding_end : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"getPaddingEnd", b"()I",
  false,
)

///|
/// Return the end padding of the parent RecyclerView
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getPaddingEnd()>
pub fn RecyclerView_LayoutManager::padding_end(
  self : RecyclerView_LayoutManager,
) -> Int32 {
  let value = m_recycler_view_layout_manager__padding_end.invoke_i32_0(self.0)
  value
}

///|
let m_recycler_view_layout_manager__padding_left : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"getPaddingLeft",
  b"()I", false,
)

///|
/// Return the left padding of the parent RecyclerView
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getPaddingLeft()>
pub fn RecyclerView_LayoutManager::padding_left(
  self : RecyclerView_LayoutManager,
) -> Int32 {
  let value = m_recycler_view_layout_manager__padding_left.invoke_i32_0(self.0)
  value
}

///|
let m_recycler_view_layout_manager__padding_right : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"getPaddingRight",
  b"()I", false,
)

///|
/// Return the right padding of the parent RecyclerView
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getPaddingRight()>
pub fn RecyclerView_LayoutManager::padding_right(
  self : RecyclerView_LayoutManager,
) -> Int32 {
  let value = m_recycler_view_layout_manager__padding_right.invoke_i32_0(self.0)
  value
}

///|
let m_recycler_view_layout_manager__padding_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"getPaddingStart",
  b"()I", false,
)

///|
/// Return the start padding of the parent RecyclerView
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getPaddingStart()>
pub fn RecyclerView_LayoutManager::padding_start(
  self : RecyclerView_LayoutManager,
) -> Int32 {
  let value = m_recycler_view_layout_manager__padding_start.invoke_i32_0(self.0)
  value
}

///|
let m_recycler_view_layout_manager__padding_top : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"getPaddingTop", b"()I",
  false,
)

///|
/// Return the top padding of the parent RecyclerView
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getPaddingTop()>
pub fn RecyclerView_LayoutManager::padding_top(
  self : RecyclerView_LayoutManager,
) -> Int32 {
  let value = m_recycler_view_layout_manager__padding_top.invoke_i32_0(self.0)
  value
}

///|
let m_recycler_view_layout_manager__perform_accessibility_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"performAccessibilityAction",
  b"(Landroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;ILandroid/os/Bundle;)Z",
  false,
)

///|
/// Called by AccessibilityDelegate when an action is requested from the RecyclerView.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#performAccessibilityAction(androidx.recyclerview.widget.RecyclerView.Recycler,%20androidx.recyclerview.widget.RecyclerView.State,%20int,%20android.os.Bundle)>
pub fn[
  T0 : IsRecyclerView_Recycler,
  T1 : IsRecyclerView_State,
  T3 : @AndroidOs.IsBundle,
] RecyclerView_LayoutManager::perform_accessibility_action(
  self : RecyclerView_LayoutManager,
  recycler : T0,
  state : T1,
  action : Int32,
  args_ : T3?,
) -> Bool {
  let args = m_recycler_view_layout_manager__perform_accessibility_action.borrow_args(
    4,
  )
  let held0 = recycler.as_recycler_view_recycler().as_jobject()
  args.set_obj(0, held0)
  let held1 = state.as_recycler_view_state().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, action)
  let held3 = match args_ {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(3, held3)
  let value = m_recycler_view_layout_manager__perform_accessibility_action.invoke_bool(
    self.0,
    args,
  )
  m_recycler_view_layout_manager__perform_accessibility_action.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  value
}

///|
let m_recycler_view_layout_manager__perform_accessibility_action_for_item : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"performAccessibilityActionForItem",
  b"(Landroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;Landroid/view/View;ILandroid/os/Bundle;)Z",
  false,
)

///|
/// Called by AccessibilityDelegate when an accessibility action is requested on one of the children of LayoutManager.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#performAccessibilityActionForItem(androidx.recyclerview.widget.RecyclerView.Recycler,%20androidx.recyclerview.widget.RecyclerView.State,%20android.view.View,%20int,%20android.os.Bundle)>
pub fn[
  T0 : IsRecyclerView_Recycler,
  T1 : IsRecyclerView_State,
  T2 : @AndroidView.IsView,
  T4 : @AndroidOs.IsBundle,
] RecyclerView_LayoutManager::perform_accessibility_action_for_item(
  self : RecyclerView_LayoutManager,
  recycler : T0,
  state : T1,
  view : T2,
  action : Int32,
  args_ : T4?,
) -> Bool {
  let args = m_recycler_view_layout_manager__perform_accessibility_action_for_item.borrow_args(
    5,
  )
  let held0 = recycler.as_recycler_view_recycler().as_jobject()
  args.set_obj(0, held0)
  let held1 = state.as_recycler_view_state().as_jobject()
  args.set_obj(1, held1)
  let held2 = view.as_view().as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, action)
  let held4 = match args_ {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(4, held4)
  let value = m_recycler_view_layout_manager__perform_accessibility_action_for_item.invoke_bool(
    self.0,
    args,
  )
  m_recycler_view_layout_manager__perform_accessibility_action_for_item.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held4)
  value
}

///|
let m_recycler_view_layout_manager__post_on_animation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"postOnAnimation",
  b"(Ljava/lang/Runnable;)V", false,
)

///|
/// Causes the Runnable to execute on the next animation time step.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#postOnAnimation(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] RecyclerView_LayoutManager::post_on_animation(
  self : RecyclerView_LayoutManager,
  action : T,
) -> Unit {
  m_recycler_view_layout_manager__post_on_animation.invoke_void_obj(
    self.0,
    action.as_runnable().as_jobject(),
  )
}

///|
let m_recycler_view_layout_manager__remove_all_views : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"removeAllViews",
  b"()V", false,
)

///|
/// Remove all views from the currently attached RecyclerView.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#removeAllViews()>
pub fn RecyclerView_LayoutManager::remove_all_views(
  self : RecyclerView_LayoutManager,
) -> Unit {
  m_recycler_view_layout_manager__remove_all_views.invoke_void_0(self.0)
}

///|
let m_recycler_view_layout_manager__remove_and_recycle_all_views : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"removeAndRecycleAllViews",
  b"(Landroidx/recyclerview/widget/RecyclerView$Recycler;)V", false,
)

///|
/// Removes all views and recycles them using the given recycler.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#removeAndRecycleAllViews(androidx.recyclerview.widget.RecyclerView.Recycler)>
pub fn[T : IsRecyclerView_Recycler] RecyclerView_LayoutManager::remove_and_recycle_all_views(
  self : RecyclerView_LayoutManager,
  recycler : T,
) -> Unit {
  m_recycler_view_layout_manager__remove_and_recycle_all_views.invoke_void_obj(
    self.0,
    recycler.as_recycler_view_recycler().as_jobject(),
  )
}

///|
let m_recycler_view_layout_manager__remove_and_recycle_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"removeAndRecycleView",
  b"(Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView$Recycler;)V",
  false,
)

///|
/// Remove a child view and recycle it using the given Recycler.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#removeAndRecycleView(android.view.View,%20androidx.recyclerview.widget.RecyclerView.Recycler)>
pub fn[T0 : @AndroidView.IsView, T1 : IsRecyclerView_Recycler] RecyclerView_LayoutManager::remove_and_recycle_view(
  self : RecyclerView_LayoutManager,
  child : T0,
  recycler : T1,
) -> Unit {
  m_recycler_view_layout_manager__remove_and_recycle_view.invoke_void_obj_obj(
    self.0,
    child.as_view().as_jobject(),
    recycler.as_recycler_view_recycler().as_jobject(),
  )
}

///|
let m_recycler_view_layout_manager__remove_and_recycle_view_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"removeAndRecycleViewAt",
  b"(ILandroidx/recyclerview/widget/RecyclerView$Recycler;)V", false,
)

///|
/// Remove a child view and recycle it using the given Recycler.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#removeAndRecycleViewAt(int,%20androidx.recyclerview.widget.RecyclerView.Recycler)>
pub fn[T : IsRecyclerView_Recycler] RecyclerView_LayoutManager::remove_and_recycle_view_at(
  self : RecyclerView_LayoutManager,
  index : Int32,
  recycler : T,
) -> Unit {
  m_recycler_view_layout_manager__remove_and_recycle_view_at.invoke_void_i32_obj(
    self.0,
    index,
    recycler.as_recycler_view_recycler().as_jobject(),
  )
}

///|
let m_recycler_view_layout_manager__remove_callbacks : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"removeCallbacks",
  b"(Ljava/lang/Runnable;)Z", false,
)

///|
/// Removes the specified Runnable from the message queue.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#removeCallbacks(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] RecyclerView_LayoutManager::remove_callbacks(
  self : RecyclerView_LayoutManager,
  action : T,
) -> Bool {
  let value = m_recycler_view_layout_manager__remove_callbacks.invoke_bool_obj(
    self.0,
    action.as_runnable().as_jobject(),
  )
  value
}

///|
let m_recycler_view_layout_manager__remove_detached_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"removeDetachedView",
  b"(Landroid/view/View;)V", false,
)

///|
/// Finish removing a view that was previously temporarily `#detachView(android.view.View) detached`.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#removeDetachedView(android.view.View)>
pub fn[T : @AndroidView.IsView] RecyclerView_LayoutManager::remove_detached_view(
  self : RecyclerView_LayoutManager,
  child : T,
) -> Unit {
  m_recycler_view_layout_manager__remove_detached_view.invoke_void_obj(
    self.0,
    child.as_view().as_jobject(),
  )
}

///|
let m_recycler_view_layout_manager__remove_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"removeView", b"(Landroid/view/View;)V",
  false,
)

///|
/// Remove a view from the currently attached RecyclerView if needed.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#removeView(android.view.View)>
pub fn[T : @AndroidView.IsView] RecyclerView_LayoutManager::remove_view(
  self : RecyclerView_LayoutManager,
  child : T,
) -> Unit {
  m_recycler_view_layout_manager__remove_view.invoke_void_obj(
    self.0,
    child.as_view().as_jobject(),
  )
}

///|
let m_recycler_view_layout_manager__remove_view_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"removeViewAt", b"(I)V",
  false,
)

///|
/// Remove a view from the currently attached RecyclerView if needed.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#removeViewAt(int)>
pub fn RecyclerView_LayoutManager::remove_view_at(
  self : RecyclerView_LayoutManager,
  index : Int32,
) -> Unit {
  m_recycler_view_layout_manager__remove_view_at.invoke_void_i32(self.0, index)
}

///|
let m_recycler_view_layout_manager__request_child_rectangle_on_screen : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"requestChildRectangleOnScreen",
  b"(Landroidx/recyclerview/widget/RecyclerView;Landroid/view/View;Landroid/graphics/Rect;Z)Z",
  false,
)

///|
/// Called when a child of the RecyclerView wants a particular rectangle to be positioned onto the screen.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#requestChildRectangleOnScreen(androidx.recyclerview.widget.RecyclerView,%20android.view.View,%20android.graphics.Rect,%20boolean)>
pub fn[
  T0 : IsRecyclerView,
  T1 : @AndroidView.IsView,
  T2 : @AndroidGraphics.IsRect,
] RecyclerView_LayoutManager::request_child_rectangle_on_screen(
  self : RecyclerView_LayoutManager,
  parent : T0,
  child : T1,
  rect : T2,
  immediate : Bool,
) -> Bool {
  let args = m_recycler_view_layout_manager__request_child_rectangle_on_screen.borrow_args(
    4,
  )
  let held0 = parent.as_recycler_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = child.as_view().as_jobject()
  args.set_obj(1, held1)
  let held2 = rect.as_rect().as_jobject()
  args.set_obj(2, held2)
  args.set_bool(3, immediate)
  let value = m_recycler_view_layout_manager__request_child_rectangle_on_screen.invoke_bool(
    self.0,
    args,
  )
  m_recycler_view_layout_manager__request_child_rectangle_on_screen.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_recycler_view_layout_manager__request_child_rectangle_on_screen_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"requestChildRectangleOnScreen",
  b"(Landroidx/recyclerview/widget/RecyclerView;Landroid/view/View;Landroid/graphics/Rect;ZZ)Z",
  false,
)

///|
/// Requests that the given child of the RecyclerView be positioned onto the screen.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#requestChildRectangleOnScreen(androidx.recyclerview.widget.RecyclerView,%20android.view.View,%20android.graphics.Rect,%20boolean,%20boolean)>
pub fn[
  T0 : IsRecyclerView,
  T1 : @AndroidView.IsView,
  T2 : @AndroidGraphics.IsRect,
] RecyclerView_LayoutManager::request_child_rectangle_on_screen_bool(
  self : RecyclerView_LayoutManager,
  parent : T0,
  child : T1,
  rect : T2,
  immediate : Bool,
  focused_child_visible : Bool,
) -> Bool {
  let args = m_recycler_view_layout_manager__request_child_rectangle_on_screen_bool.borrow_args(
    5,
  )
  let held0 = parent.as_recycler_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = child.as_view().as_jobject()
  args.set_obj(1, held1)
  let held2 = rect.as_rect().as_jobject()
  args.set_obj(2, held2)
  args.set_bool(3, immediate)
  args.set_bool(4, focused_child_visible)
  let value = m_recycler_view_layout_manager__request_child_rectangle_on_screen_bool.invoke_bool(
    self.0,
    args,
  )
  m_recycler_view_layout_manager__request_child_rectangle_on_screen_bool.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_recycler_view_layout_manager__request_layout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"requestLayout", b"()V",
  false,
)

///|
/// Calls `RecyclerView#requestLayout` on the underlying RecyclerView
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#requestLayout()>
pub fn RecyclerView_LayoutManager::request_layout(
  self : RecyclerView_LayoutManager,
) -> Unit {
  m_recycler_view_layout_manager__request_layout.invoke_void_0(self.0)
}

///|
let m_recycler_view_layout_manager__request_simple_animations_in_next_layout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"requestSimpleAnimationsInNextLayout",
  b"()V", false,
)

///|
/// A LayoutManager can call this method to force RecyclerView to run simple animations in the next layout pass, even if there is not any trigger to do so.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#requestSimpleAnimationsInNextLayout()>
pub fn RecyclerView_LayoutManager::request_simple_animations_in_next_layout(
  self : RecyclerView_LayoutManager,
) -> Unit {
  m_recycler_view_layout_manager__request_simple_animations_in_next_layout.invoke_void_0(
    self.0,
  )
}

///|
let m_recycler_view_layout_manager__scroll_horizontally_by : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"scrollHorizontallyBy",
  b"(ILandroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;)I",
  false,
)

///|
/// Scroll horizontally by dx pixels in screen coordinates and return the distance traveled.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#scrollHorizontallyBy(int,%20androidx.recyclerview.widget.RecyclerView.Recycler,%20androidx.recyclerview.widget.RecyclerView.State)>
pub fn[T1 : IsRecyclerView_Recycler, T2 : IsRecyclerView_State] RecyclerView_LayoutManager::scroll_horizontally_by(
  self : RecyclerView_LayoutManager,
  dx : Int32,
  recycler : T1,
  state : T2,
) -> Int32 {
  let args = m_recycler_view_layout_manager__scroll_horizontally_by.borrow_args(
    3,
  )
  args.set_i32(0, dx)
  let held1 = recycler.as_recycler_view_recycler().as_jobject()
  args.set_obj(1, held1)
  let held2 = state.as_recycler_view_state().as_jobject()
  args.set_obj(2, held2)
  let value = m_recycler_view_layout_manager__scroll_horizontally_by.invoke_i32(
    self.0,
    args,
  )
  m_recycler_view_layout_manager__scroll_horizontally_by.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_recycler_view_layout_manager__scroll_to_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"scrollToPosition",
  b"(I)V", false,
)

///|
/// Scroll to the specified adapter position.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#scrollToPosition(int)>
pub fn RecyclerView_LayoutManager::scroll_to_position(
  self : RecyclerView_LayoutManager,
  position : Int32,
) -> Unit {
  m_recycler_view_layout_manager__scroll_to_position.invoke_void_i32(
    self.0,
    position,
  )
}

///|
let m_recycler_view_layout_manager__scroll_vertically_by : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"scrollVerticallyBy",
  b"(ILandroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;)I",
  false,
)

///|
/// Scroll vertically by dy pixels in screen coordinates and return the distance traveled.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#scrollVerticallyBy(int,%20androidx.recyclerview.widget.RecyclerView.Recycler,%20androidx.recyclerview.widget.RecyclerView.State)>
pub fn[T1 : IsRecyclerView_Recycler, T2 : IsRecyclerView_State] RecyclerView_LayoutManager::scroll_vertically_by(
  self : RecyclerView_LayoutManager,
  dy : Int32,
  recycler : T1,
  state : T2,
) -> Int32 {
  let args = m_recycler_view_layout_manager__scroll_vertically_by.borrow_args(3)
  args.set_i32(0, dy)
  let held1 = recycler.as_recycler_view_recycler().as_jobject()
  args.set_obj(1, held1)
  let held2 = state.as_recycler_view_state().as_jobject()
  args.set_obj(2, held2)
  let value = m_recycler_view_layout_manager__scroll_vertically_by.invoke_i32(
    self.0,
    args,
  )
  m_recycler_view_layout_manager__scroll_vertically_by.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_recycler_view_layout_manager__set_auto_measure_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"setAutoMeasureEnabled",
  b"(Z)V", false,
)

///|
/// Defines whether the measuring pass of layout should use the AutoMeasure mechanism of `RecyclerView` or if it should be done by the LayoutManager's implementation of `LayoutManager#onMeasure(Recycler, State, int, int)`.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#setAutoMeasureEnabled(boolean)>
pub fn RecyclerView_LayoutManager::set_auto_measure_enabled(
  self : RecyclerView_LayoutManager,
  enabled : Bool,
) -> Unit {
  m_recycler_view_layout_manager__set_auto_measure_enabled.invoke_void_bool(
    self.0,
    enabled,
  )
}

///|
let m_recycler_view_layout_manager__set_item_prefetch_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"setItemPrefetchEnabled",
  b"(Z)V", false,
)

///|
/// Sets whether the LayoutManager should be queried for views outside of its viewport while the UI thread is idle between frames.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#setItemPrefetchEnabled(boolean)>
pub fn RecyclerView_LayoutManager::set_item_prefetch_enabled(
  self : RecyclerView_LayoutManager,
  enabled : Bool,
) -> Unit {
  m_recycler_view_layout_manager__set_item_prefetch_enabled.invoke_void_bool(
    self.0,
    enabled,
  )
}

///|
let m_recycler_view_layout_manager__set_measured_dimension : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"setMeasuredDimension",
  b"(II)V", false,
)

///|
/// `View#setMeasuredDimension(int, int) Set the measured dimensions` of the host RecyclerView.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#setMeasuredDimension(int,%20int)>
pub fn RecyclerView_LayoutManager::set_measured_dimension(
  self : RecyclerView_LayoutManager,
  width_size : Int32,
  height_size : Int32,
) -> Unit {
  m_recycler_view_layout_manager__set_measured_dimension.invoke_void_i32_i32(
    self.0,
    width_size,
    height_size,
  )
}

///|
let m_recycler_view_layout_manager__set_measured_dimension_rect_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"setMeasuredDimension",
  b"(Landroid/graphics/Rect;II)V", false,
)

///|
/// Sets the measured dimensions from the given bounding box of the children and the measurement specs that were passed into `RecyclerView#onMeasure(int, int)`.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#setMeasuredDimension(android.graphics.Rect,%20int,%20int)>
pub fn[T : @AndroidGraphics.IsRect] RecyclerView_LayoutManager::set_measured_dimension_rect_int_int(
  self : RecyclerView_LayoutManager,
  children_bounds : T,
  w_spec : Int32,
  h_spec : Int32,
) -> Unit {
  m_recycler_view_layout_manager__set_measured_dimension_rect_int_int.invoke_void_obj_i32_i32(
    self.0,
    children_bounds.as_rect().as_jobject(),
    w_spec,
    h_spec,
  )
}

///|
let m_recycler_view_layout_manager__set_measurement_cache_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"setMeasurementCacheEnabled",
  b"(Z)V", false,
)

///|
/// Sets whether RecyclerView should use its own measurement cache for the children.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#setMeasurementCacheEnabled(boolean)>
pub fn RecyclerView_LayoutManager::set_measurement_cache_enabled(
  self : RecyclerView_LayoutManager,
  measurement_cache_enabled : Bool,
) -> Unit {
  m_recycler_view_layout_manager__set_measurement_cache_enabled.invoke_void_bool(
    self.0,
    measurement_cache_enabled,
  )
}

///|
let m_recycler_view_layout_manager__smooth_scroll_to_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"smoothScrollToPosition",
  b"(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$State;I)V",
  false,
)

///|
/// Smooth scroll to the specified adapter position.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#smoothScrollToPosition(androidx.recyclerview.widget.RecyclerView,%20androidx.recyclerview.widget.RecyclerView.State,%20int)>
pub fn[T0 : IsRecyclerView, T1 : IsRecyclerView_State] RecyclerView_LayoutManager::smooth_scroll_to_position(
  self : RecyclerView_LayoutManager,
  recycler_view : T0,
  state : T1,
  position : Int32,
) -> Unit {
  let args = m_recycler_view_layout_manager__smooth_scroll_to_position.borrow_args(
    3,
  )
  let held0 = recycler_view.as_recycler_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = state.as_recycler_view_state().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, position)
  m_recycler_view_layout_manager__smooth_scroll_to_position.invoke_void(
    self.0,
    args,
  )
  m_recycler_view_layout_manager__smooth_scroll_to_position.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_recycler_view_layout_manager__start_smooth_scroll : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"startSmoothScroll",
  b"(Landroidx/recyclerview/widget/RecyclerView$SmoothScroller;)V", false,
)

///|
/// Starts a smooth scroll using the provided `SmoothScroller`.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#startSmoothScroll(androidx.recyclerview.widget.RecyclerView.SmoothScroller)>
pub fn[T : IsRecyclerView_SmoothScroller] RecyclerView_LayoutManager::start_smooth_scroll(
  self : RecyclerView_LayoutManager,
  smooth_scroller : T,
) -> Unit {
  m_recycler_view_layout_manager__start_smooth_scroll.invoke_void_obj(
    self.0,
    smooth_scroller.as_recycler_view_smooth_scroller().as_jobject(),
  )
}

///|
let m_recycler_view_layout_manager__stop_ignoring_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"stopIgnoringView",
  b"(Landroid/view/View;)V", false,
)

///|
/// View can be scrapped and recycled again.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#stopIgnoringView(android.view.View)>
pub fn[T : @AndroidView.IsView] RecyclerView_LayoutManager::stop_ignoring_view(
  self : RecyclerView_LayoutManager,
  view : T,
) -> Unit {
  m_recycler_view_layout_manager__stop_ignoring_view.invoke_void_obj(
    self.0,
    view.as_view().as_jobject(),
  )
}

///|
let m_recycler_view_layout_manager__supports_predictive_item_animations : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"supportsPredictiveItemAnimations",
  b"()Z", false,
)

///|
/// Returns whether this LayoutManager supports "predictive item animations".
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#supportsPredictiveItemAnimations()>
pub fn RecyclerView_LayoutManager::supports_predictive_item_animations(
  self : RecyclerView_LayoutManager,
) -> Bool {
  let value = m_recycler_view_layout_manager__supports_predictive_item_animations.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_recycler_view_layout_manager__width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"getWidth", b"()I",
  false,
)

///|
/// Returns the width that is currently relevant to the LayoutManager.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getWidth()>
pub fn RecyclerView_LayoutManager::width(
  self : RecyclerView_LayoutManager,
) -> Int32 {
  let value = m_recycler_view_layout_manager__width.invoke_i32_0(self.0)
  value
}

///|
let m_recycler_view_layout_manager__width_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager", b"getWidthMode", b"()I",
  false,
)

///|
/// Return the width measurement spec mode that is currently relevant to the LayoutManager.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getWidthMode()>
pub fn RecyclerView_LayoutManager::width_mode(
  self : RecyclerView_LayoutManager,
) -> Int32 {
  let value = m_recycler_view_layout_manager__width_mode.invoke_i32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] RecyclerView_LayoutManager::cast(
  obj : T,
) -> RecyclerView_LayoutManager? {
  @JniRuntime.cast(obj.as_jobject())
}
