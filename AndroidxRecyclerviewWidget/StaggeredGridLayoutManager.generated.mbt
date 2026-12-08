///|
/// A LayoutManager that lays out children in a staggered grid formation.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/StaggeredGridLayoutManager>
/// java: androidx.recyclerview.widget.StaggeredGridLayoutManager
pub struct StaggeredGridLayoutManager(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for StaggeredGridLayoutManager with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for StaggeredGridLayoutManager with fn from_jobject(
  obj,
) {
  StaggeredGridLayoutManager(obj)
}

///|
pub impl @JniRuntime.JavaObject for StaggeredGridLayoutManager with fn static_class_name() {
  Some(b"androidx/recyclerview/widget/StaggeredGridLayoutManager")
}

///|
pub impl Eq for StaggeredGridLayoutManager with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for StaggeredGridLayoutManager with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for StaggeredGridLayoutManager with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend StaggeredGridLayoutManager with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend StaggeredGridLayoutManager with Eq::{equal, not_equal}

///|
pub extend StaggeredGridLayoutManager with Hash::{hash_combine, hash}

///|
pub extend StaggeredGridLayoutManager with Show::{output, to_string}

///|
pub impl @debug.Debug for StaggeredGridLayoutManager with fn to_repr(self) {
  @debug.Repr::opaque_(
    "StaggeredGridLayoutManager",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend StaggeredGridLayoutManager with @debug.Debug::{to_repr}

///|
pub(open) trait IsStaggeredGridLayoutManager {
  fn as_staggered_grid_layout_manager(Self) -> StaggeredGridLayoutManager
}

///|
pub impl IsStaggeredGridLayoutManager for StaggeredGridLayoutManager with fn as_staggered_grid_layout_manager(
  self,
) {
  self
}

///|
pub extend StaggeredGridLayoutManager with IsStaggeredGridLayoutManager::{
  as_staggered_grid_layout_manager,
}

///|
pub impl IsRecyclerView_LayoutManager for StaggeredGridLayoutManager with fn as_recycler_view_layout_manager(
  self,
) {
  RecyclerView_LayoutManager::from_jobject(self.0)
}

///|
pub extend StaggeredGridLayoutManager with IsRecyclerView_LayoutManager::{
  as_recycler_view_layout_manager,
}

///|
pub impl IsRecyclerView_SmoothScroller_ScrollVectorProvider for StaggeredGridLayoutManager with fn as_recycler_view_smooth_scroller_scroll_vector_provider(
  self,
) {
  RecyclerView_SmoothScroller_ScrollVectorProvider::from_jobject(self.0)
}

///|
pub extend StaggeredGridLayoutManager with IsRecyclerView_SmoothScroller_ScrollVectorProvider::{
  as_recycler_view_smooth_scroller_scroll_vector_provider,
}

///|
pub impl @JavaLang.IsObject for StaggeredGridLayoutManager with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend StaggeredGridLayoutManager with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/StaggeredGridLayoutManager#GAP_HANDLING_LAZY>
pub const StaggeredGridLayoutManager_GAP_HANDLING_LAZY : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/StaggeredGridLayoutManager#GAP_HANDLING_MOVE_ITEMS_BETWEEN_SPANS>
pub const StaggeredGridLayoutManager_GAP_HANDLING_MOVE_ITEMS_BETWEEN_SPANS : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/StaggeredGridLayoutManager#GAP_HANDLING_NONE>
pub const StaggeredGridLayoutManager_GAP_HANDLING_NONE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/StaggeredGridLayoutManager#HORIZONTAL>
pub const StaggeredGridLayoutManager_HORIZONTAL : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/StaggeredGridLayoutManager#VERTICAL>
pub const StaggeredGridLayoutManager_VERTICAL : Int32 = 1

///|
let m_staggered_grid_layout_manager__assert_not_in_layout_or_scroll : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/StaggeredGridLayoutManager", b"assertNotInLayoutOrScroll",
  b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/StaggeredGridLayoutManager#assertNotInLayoutOrScroll(java.lang.String)>
pub fn StaggeredGridLayoutManager::assert_not_in_layout_or_scroll(
  self : StaggeredGridLayoutManager,
  message : String,
) -> Unit {
  let args = m_staggered_grid_layout_manager__assert_not_in_layout_or_scroll.borrow_args(
    1,
  )
  args.set_string(0, message)
  m_staggered_grid_layout_manager__assert_not_in_layout_or_scroll.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_staggered_grid_layout_manager__assert_not_in_layout_or_scroll.release_args()
}

///|
let m_staggered_grid_layout_manager__can_scroll_horizontally : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/StaggeredGridLayoutManager", b"canScrollHorizontally",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/StaggeredGridLayoutManager#canScrollHorizontally()>
pub fn StaggeredGridLayoutManager::can_scroll_horizontally(
  self : StaggeredGridLayoutManager,
) -> Bool {
  let value = m_staggered_grid_layout_manager__can_scroll_horizontally.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_staggered_grid_layout_manager__can_scroll_vertically : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/StaggeredGridLayoutManager", b"canScrollVertically",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/StaggeredGridLayoutManager#canScrollVertically()>
pub fn StaggeredGridLayoutManager::can_scroll_vertically(
  self : StaggeredGridLayoutManager,
) -> Bool {
  let value = m_staggered_grid_layout_manager__can_scroll_vertically.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_staggered_grid_layout_manager__check_layout_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/StaggeredGridLayoutManager", b"checkLayoutParams",
  b"(Landroidx/recyclerview/widget/RecyclerView$LayoutParams;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/StaggeredGridLayoutManager#checkLayoutParams(androidx.recyclerview.widget.RecyclerView.LayoutParams)>
pub fn[T : IsRecyclerView_LayoutParams] StaggeredGridLayoutManager::check_layout_params(
  self : StaggeredGridLayoutManager,
  lp : T,
) -> Bool {
  let value = m_staggered_grid_layout_manager__check_layout_params.invoke_bool_obj(
    self.0,
    lp.as_recycler_view_layout_params().as_jobject(),
  )
  value
}

///|
let m_staggered_grid_layout_manager__collect_adjacent_prefetch_positions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/StaggeredGridLayoutManager", b"collectAdjacentPrefetchPositions",
  b"(IILandroidx/recyclerview/widget/RecyclerView$State;Landroidx/recyclerview/widget/RecyclerView$LayoutManager$LayoutPrefetchRegistry;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/StaggeredGridLayoutManager#collectAdjacentPrefetchPositions(int,%20int,%20androidx.recyclerview.widget.RecyclerView.State,%20androidx.recyclerview.widget.RecyclerView.LayoutManager.LayoutPrefetchRegistry)>
pub fn[
  T2 : IsRecyclerView_State,
  T3 : IsRecyclerView_LayoutManager_LayoutPrefetchRegistry,
] StaggeredGridLayoutManager::collect_adjacent_prefetch_positions(
  self : StaggeredGridLayoutManager,
  dx : Int32,
  dy : Int32,
  state : T2,
  layout_prefetch_registry : T3,
) -> Unit {
  let args = m_staggered_grid_layout_manager__collect_adjacent_prefetch_positions.borrow_args(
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
  m_staggered_grid_layout_manager__collect_adjacent_prefetch_positions.invoke_void(
    self.0,
    args,
  )
  m_staggered_grid_layout_manager__collect_adjacent_prefetch_positions.release_args()
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
}

///|
let m_staggered_grid_layout_manager__compute_horizontal_scroll_extent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/StaggeredGridLayoutManager", b"computeHorizontalScrollExtent",
  b"(Landroidx/recyclerview/widget/RecyclerView$State;)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/StaggeredGridLayoutManager#computeHorizontalScrollExtent(androidx.recyclerview.widget.RecyclerView.State)>
pub fn[T : IsRecyclerView_State] StaggeredGridLayoutManager::compute_horizontal_scroll_extent(
  self : StaggeredGridLayoutManager,
  state : T,
) -> Int32 {
  let value = m_staggered_grid_layout_manager__compute_horizontal_scroll_extent.invoke_i32_obj(
    self.0,
    state.as_recycler_view_state().as_jobject(),
  )
  value
}

///|
let m_staggered_grid_layout_manager__compute_horizontal_scroll_offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/StaggeredGridLayoutManager", b"computeHorizontalScrollOffset",
  b"(Landroidx/recyclerview/widget/RecyclerView$State;)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/StaggeredGridLayoutManager#computeHorizontalScrollOffset(androidx.recyclerview.widget.RecyclerView.State)>
pub fn[T : IsRecyclerView_State] StaggeredGridLayoutManager::compute_horizontal_scroll_offset(
  self : StaggeredGridLayoutManager,
  state : T,
) -> Int32 {
  let value = m_staggered_grid_layout_manager__compute_horizontal_scroll_offset.invoke_i32_obj(
    self.0,
    state.as_recycler_view_state().as_jobject(),
  )
  value
}

///|
let m_staggered_grid_layout_manager__compute_horizontal_scroll_range : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/StaggeredGridLayoutManager", b"computeHorizontalScrollRange",
  b"(Landroidx/recyclerview/widget/RecyclerView$State;)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/StaggeredGridLayoutManager#computeHorizontalScrollRange(androidx.recyclerview.widget.RecyclerView.State)>
pub fn[T : IsRecyclerView_State] StaggeredGridLayoutManager::compute_horizontal_scroll_range(
  self : StaggeredGridLayoutManager,
  state : T,
) -> Int32 {
  let value = m_staggered_grid_layout_manager__compute_horizontal_scroll_range.invoke_i32_obj(
    self.0,
    state.as_recycler_view_state().as_jobject(),
  )
  value
}

///|
let m_staggered_grid_layout_manager__compute_scroll_vector_for_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/StaggeredGridLayoutManager", b"computeScrollVectorForPosition",
  b"(I)Landroid/graphics/PointF;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/StaggeredGridLayoutManager#computeScrollVectorForPosition(int)>
pub fn StaggeredGridLayoutManager::compute_scroll_vector_for_position(
  self : StaggeredGridLayoutManager,
  target_position : Int32,
) -> @AndroidGraphics.PointF? {
  let value = m_staggered_grid_layout_manager__compute_scroll_vector_for_position.invoke_obj_i32(
    self.0,
    target_position,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.PointF::from_jobject(obj))
  }
}

///|
let m_staggered_grid_layout_manager__compute_vertical_scroll_extent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/StaggeredGridLayoutManager", b"computeVerticalScrollExtent",
  b"(Landroidx/recyclerview/widget/RecyclerView$State;)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/StaggeredGridLayoutManager#computeVerticalScrollExtent(androidx.recyclerview.widget.RecyclerView.State)>
pub fn[T : IsRecyclerView_State] StaggeredGridLayoutManager::compute_vertical_scroll_extent(
  self : StaggeredGridLayoutManager,
  state : T,
) -> Int32 {
  let value = m_staggered_grid_layout_manager__compute_vertical_scroll_extent.invoke_i32_obj(
    self.0,
    state.as_recycler_view_state().as_jobject(),
  )
  value
}

///|
let m_staggered_grid_layout_manager__compute_vertical_scroll_offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/StaggeredGridLayoutManager", b"computeVerticalScrollOffset",
  b"(Landroidx/recyclerview/widget/RecyclerView$State;)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/StaggeredGridLayoutManager#computeVerticalScrollOffset(androidx.recyclerview.widget.RecyclerView.State)>
pub fn[T : IsRecyclerView_State] StaggeredGridLayoutManager::compute_vertical_scroll_offset(
  self : StaggeredGridLayoutManager,
  state : T,
) -> Int32 {
  let value = m_staggered_grid_layout_manager__compute_vertical_scroll_offset.invoke_i32_obj(
    self.0,
    state.as_recycler_view_state().as_jobject(),
  )
  value
}

///|
let m_staggered_grid_layout_manager__compute_vertical_scroll_range : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/StaggeredGridLayoutManager", b"computeVerticalScrollRange",
  b"(Landroidx/recyclerview/widget/RecyclerView$State;)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/StaggeredGridLayoutManager#computeVerticalScrollRange(androidx.recyclerview.widget.RecyclerView.State)>
pub fn[T : IsRecyclerView_State] StaggeredGridLayoutManager::compute_vertical_scroll_range(
  self : StaggeredGridLayoutManager,
  state : T,
) -> Int32 {
  let value = m_staggered_grid_layout_manager__compute_vertical_scroll_range.invoke_i32_obj(
    self.0,
    state.as_recycler_view_state().as_jobject(),
  )
  value
}

///|
let m_staggered_grid_layout_manager__find_first_completely_visible_item_positions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/StaggeredGridLayoutManager", b"findFirstCompletelyVisibleItemPositions",
  b"([I)[I", false,
)

///|
/// Returns the adapter position of the first completely visible view for each span.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/StaggeredGridLayoutManager#findFirstCompletelyVisibleItemPositions(int[])>
pub fn StaggeredGridLayoutManager::find_first_completely_visible_item_positions(
  self : StaggeredGridLayoutManager,
  into : @JniRuntime.JIntArray,
) -> @JniRuntime.JIntArray? {
  let value = m_staggered_grid_layout_manager__find_first_completely_visible_item_positions.invoke_obj_obj(
    self.0,
    into.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

///|
let m_staggered_grid_layout_manager__find_first_visible_item_positions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/StaggeredGridLayoutManager", b"findFirstVisibleItemPositions",
  b"([I)[I", false,
)

///|
/// Returns the adapter position of the first visible view for each span.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/StaggeredGridLayoutManager#findFirstVisibleItemPositions(int[])>
pub fn StaggeredGridLayoutManager::find_first_visible_item_positions(
  self : StaggeredGridLayoutManager,
  into : @JniRuntime.JIntArray,
) -> @JniRuntime.JIntArray? {
  let value = m_staggered_grid_layout_manager__find_first_visible_item_positions.invoke_obj_obj(
    self.0,
    into.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

///|
let m_staggered_grid_layout_manager__find_last_completely_visible_item_positions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/StaggeredGridLayoutManager", b"findLastCompletelyVisibleItemPositions",
  b"([I)[I", false,
)

///|
/// Returns the adapter position of the last completely visible view for each span.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/StaggeredGridLayoutManager#findLastCompletelyVisibleItemPositions(int[])>
pub fn StaggeredGridLayoutManager::find_last_completely_visible_item_positions(
  self : StaggeredGridLayoutManager,
  into : @JniRuntime.JIntArray,
) -> @JniRuntime.JIntArray? {
  let value = m_staggered_grid_layout_manager__find_last_completely_visible_item_positions.invoke_obj_obj(
    self.0,
    into.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

///|
let m_staggered_grid_layout_manager__find_last_visible_item_positions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/StaggeredGridLayoutManager", b"findLastVisibleItemPositions",
  b"([I)[I", false,
)

///|
/// Returns the adapter position of the last visible view for each span.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/StaggeredGridLayoutManager#findLastVisibleItemPositions(int[])>
pub fn StaggeredGridLayoutManager::find_last_visible_item_positions(
  self : StaggeredGridLayoutManager,
  into : @JniRuntime.JIntArray,
) -> @JniRuntime.JIntArray? {
  let value = m_staggered_grid_layout_manager__find_last_visible_item_positions.invoke_obj_obj(
    self.0,
    into.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

///|
let m_staggered_grid_layout_manager__gap_strategy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/StaggeredGridLayoutManager", b"getGapStrategy",
  b"()I", false,
)

///|
/// Returns the current gap handling strategy for StaggeredGridLayoutManager.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/StaggeredGridLayoutManager#getGapStrategy()>
pub fn StaggeredGridLayoutManager::gap_strategy(
  self : StaggeredGridLayoutManager,
) -> Int32 {
  let value = m_staggered_grid_layout_manager__gap_strategy.invoke_i32_0(self.0)
  value
}

///|
let m_staggered_grid_layout_manager__generate_default_layout_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/StaggeredGridLayoutManager", b"generateDefaultLayoutParams",
  b"()Landroidx/recyclerview/widget/RecyclerView$LayoutParams;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/StaggeredGridLayoutManager#generateDefaultLayoutParams()>
pub fn StaggeredGridLayoutManager::generate_default_layout_params(
  self : StaggeredGridLayoutManager,
) -> RecyclerView_LayoutParams? {
  let value = m_staggered_grid_layout_manager__generate_default_layout_params.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(RecyclerView_LayoutParams::from_jobject(obj))
  }
}

///|
let m_staggered_grid_layout_manager__generate_layout_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/StaggeredGridLayoutManager", b"generateLayoutParams",
  b"(Landroid/view/ViewGroup$LayoutParams;)Landroidx/recyclerview/widget/RecyclerView$LayoutParams;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/StaggeredGridLayoutManager#generateLayoutParams(android.view.ViewGroup.LayoutParams)>
pub fn[T : @AndroidView.IsViewGroup_LayoutParams] StaggeredGridLayoutManager::generate_layout_params(
  self : StaggeredGridLayoutManager,
  lp : T,
) -> RecyclerView_LayoutParams? {
  let value = m_staggered_grid_layout_manager__generate_layout_params.invoke_obj_obj(
    self.0,
    lp.as_view_group_layout_params().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(RecyclerView_LayoutParams::from_jobject(obj))
  }
}

///|
let m_staggered_grid_layout_manager__generate_layout_params_context_attribute_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/StaggeredGridLayoutManager", b"generateLayoutParams",
  b"(Landroid/content/Context;Landroid/util/AttributeSet;)Landroidx/recyclerview/widget/RecyclerView$LayoutParams;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/StaggeredGridLayoutManager#generateLayoutParams(android.content.Context,%20android.util.AttributeSet)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] StaggeredGridLayoutManager::generate_layout_params_context_attribute_set(
  self : StaggeredGridLayoutManager,
  c : T0,
  attrs : T1,
) -> RecyclerView_LayoutParams? {
  let value = m_staggered_grid_layout_manager__generate_layout_params_context_attribute_set.invoke_obj_obj_obj(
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
let m_staggered_grid_layout_manager__get_column_count_for_accessibility : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/StaggeredGridLayoutManager", b"getColumnCountForAccessibility",
  b"(Landroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/StaggeredGridLayoutManager#getColumnCountForAccessibility(androidx.recyclerview.widget.RecyclerView.Recycler,%20androidx.recyclerview.widget.RecyclerView.State)>
pub fn[T0 : IsRecyclerView_Recycler, T1 : IsRecyclerView_State] StaggeredGridLayoutManager::get_column_count_for_accessibility(
  self : StaggeredGridLayoutManager,
  recycler : T0,
  state : T1,
) -> Int32 {
  let args = m_staggered_grid_layout_manager__get_column_count_for_accessibility.borrow_args(
    2,
  )
  let held0 = recycler.as_recycler_view_recycler().as_jobject()
  args.set_obj(0, held0)
  let held1 = state.as_recycler_view_state().as_jobject()
  args.set_obj(1, held1)
  let value = m_staggered_grid_layout_manager__get_column_count_for_accessibility.invoke_i32(
    self.0,
    args,
  )
  m_staggered_grid_layout_manager__get_column_count_for_accessibility.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_staggered_grid_layout_manager__get_row_count_for_accessibility : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/StaggeredGridLayoutManager", b"getRowCountForAccessibility",
  b"(Landroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/StaggeredGridLayoutManager#getRowCountForAccessibility(androidx.recyclerview.widget.RecyclerView.Recycler,%20androidx.recyclerview.widget.RecyclerView.State)>
pub fn[T0 : IsRecyclerView_Recycler, T1 : IsRecyclerView_State] StaggeredGridLayoutManager::get_row_count_for_accessibility(
  self : StaggeredGridLayoutManager,
  recycler : T0,
  state : T1,
) -> Int32 {
  let args = m_staggered_grid_layout_manager__get_row_count_for_accessibility.borrow_args(
    2,
  )
  let held0 = recycler.as_recycler_view_recycler().as_jobject()
  args.set_obj(0, held0)
  let held1 = state.as_recycler_view_state().as_jobject()
  args.set_obj(1, held1)
  let value = m_staggered_grid_layout_manager__get_row_count_for_accessibility.invoke_i32(
    self.0,
    args,
  )
  m_staggered_grid_layout_manager__get_row_count_for_accessibility.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_staggered_grid_layout_manager__invalidate_span_assignments : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/StaggeredGridLayoutManager", b"invalidateSpanAssignments",
  b"()V", false,
)

///|
/// For consistency, StaggeredGridLayoutManager keeps a mapping between spans and items.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/StaggeredGridLayoutManager#invalidateSpanAssignments()>
pub fn StaggeredGridLayoutManager::invalidate_span_assignments(
  self : StaggeredGridLayoutManager,
) -> Unit {
  m_staggered_grid_layout_manager__invalidate_span_assignments.invoke_void_0(
    self.0,
  )
}

///|
let m_staggered_grid_layout_manager__is_auto_measure_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/StaggeredGridLayoutManager", b"isAutoMeasureEnabled",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/StaggeredGridLayoutManager#isAutoMeasureEnabled()>
pub fn StaggeredGridLayoutManager::is_auto_measure_enabled(
  self : StaggeredGridLayoutManager,
) -> Bool {
  let value = m_staggered_grid_layout_manager__is_auto_measure_enabled.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_staggered_grid_layout_manager__is_layout_reversed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/StaggeredGridLayoutManager", b"isLayoutReversed",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/StaggeredGridLayoutManager#isLayoutReversed()>
pub fn StaggeredGridLayoutManager::is_layout_reversed(
  self : StaggeredGridLayoutManager,
) -> Bool {
  let value = m_staggered_grid_layout_manager__is_layout_reversed.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_staggered_grid_layout_manager__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/StaggeredGridLayoutManager", b"<init>", b"(II)V",
  false,
)

///|
/// Creates a StaggeredGridLayoutManager with given parameters.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/StaggeredGridLayoutManager#StaggeredGridLayoutManager(int,%20int)>
pub fn StaggeredGridLayoutManager::new(
  span_count : Int32,
  orientation : Int32,
) -> StaggeredGridLayoutManager {
  let args = m_staggered_grid_layout_manager__new.borrow_args(2)
  args.set_i32(0, span_count)
  args.set_i32(1, orientation)
  let made = m_staggered_grid_layout_manager__new.invoke_new(args)
  m_staggered_grid_layout_manager__new.release_args()
  match made {
    Some(obj) => StaggeredGridLayoutManager::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      StaggeredGridLayoutManager::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_staggered_grid_layout_manager__new_context_attribute_set_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/StaggeredGridLayoutManager", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;II)V",
  false,
)

///|
/// Constructor used when layout manager is set in XML by RecyclerView attribute "layoutManager".
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/StaggeredGridLayoutManager#StaggeredGridLayoutManager(android.content.Context,%20android.util.AttributeSet,%20int,%20int)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] StaggeredGridLayoutManager::new_context_attribute_set_int_int(
  context : T0,
  attrs : T1,
  def_style_attr : Int32,
  def_style_res : Int32,
) -> StaggeredGridLayoutManager {
  let args = m_staggered_grid_layout_manager__new_context_attribute_set_int_int.borrow_args(
    4,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = attrs.as_attribute_set().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, def_style_attr)
  args.set_i32(3, def_style_res)
  let made = m_staggered_grid_layout_manager__new_context_attribute_set_int_int.invoke_new(
    args,
  )
  m_staggered_grid_layout_manager__new_context_attribute_set_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => StaggeredGridLayoutManager::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      StaggeredGridLayoutManager::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_staggered_grid_layout_manager__offset_children_horizontal : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/StaggeredGridLayoutManager", b"offsetChildrenHorizontal",
  b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/StaggeredGridLayoutManager#offsetChildrenHorizontal(int)>
pub fn StaggeredGridLayoutManager::offset_children_horizontal(
  self : StaggeredGridLayoutManager,
  dx : Int32,
) -> Unit {
  m_staggered_grid_layout_manager__offset_children_horizontal.invoke_void_i32(
    self.0,
    dx,
  )
}

///|
let m_staggered_grid_layout_manager__offset_children_vertical : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/StaggeredGridLayoutManager", b"offsetChildrenVertical",
  b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/StaggeredGridLayoutManager#offsetChildrenVertical(int)>
pub fn StaggeredGridLayoutManager::offset_children_vertical(
  self : StaggeredGridLayoutManager,
  dy : Int32,
) -> Unit {
  m_staggered_grid_layout_manager__offset_children_vertical.invoke_void_i32(
    self.0,
    dy,
  )
}

///|
let m_staggered_grid_layout_manager__on_adapter_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/StaggeredGridLayoutManager", b"onAdapterChanged",
  b"(Landroidx/recyclerview/widget/RecyclerView$Adapter;Landroidx/recyclerview/widget/RecyclerView$Adapter;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/StaggeredGridLayoutManager#onAdapterChanged(androidx.recyclerview.widget.RecyclerView.Adapter,%20androidx.recyclerview.widget.RecyclerView.Adapter)>
pub fn[T0 : IsRecyclerView_Adapter, T1 : IsRecyclerView_Adapter] StaggeredGridLayoutManager::on_adapter_changed(
  self : StaggeredGridLayoutManager,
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
  m_staggered_grid_layout_manager__on_adapter_changed.invoke_void_obj_obj(
    self.0,
    held0,
    held1,
  )
}

///|
let m_staggered_grid_layout_manager__on_detached_from_window_recycler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/StaggeredGridLayoutManager", b"onDetachedFromWindow",
  b"(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$Recycler;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/StaggeredGridLayoutManager#onDetachedFromWindow(androidx.recyclerview.widget.RecyclerView,%20androidx.recyclerview.widget.RecyclerView.Recycler)>
pub fn[T0 : IsRecyclerView, T1 : IsRecyclerView_Recycler] StaggeredGridLayoutManager::on_detached_from_window_recycler(
  self : StaggeredGridLayoutManager,
  view : T0,
  recycler : T1,
) -> Unit {
  m_staggered_grid_layout_manager__on_detached_from_window_recycler.invoke_void_obj_obj(
    self.0,
    view.as_recycler_view().as_jobject(),
    recycler.as_recycler_view_recycler().as_jobject(),
  )
}

///|
let m_staggered_grid_layout_manager__on_focus_search_failed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/StaggeredGridLayoutManager", b"onFocusSearchFailed",
  b"(Landroid/view/View;ILandroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;)Landroid/view/View;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/StaggeredGridLayoutManager#onFocusSearchFailed(android.view.View,%20int,%20androidx.recyclerview.widget.RecyclerView.Recycler,%20androidx.recyclerview.widget.RecyclerView.State)>
pub fn[
  T0 : @AndroidView.IsView,
  T2 : IsRecyclerView_Recycler,
  T3 : IsRecyclerView_State,
] StaggeredGridLayoutManager::on_focus_search_failed(
  self : StaggeredGridLayoutManager,
  focused : T0,
  direction : Int32,
  recycler : T2,
  state : T3,
) -> @AndroidView.View? {
  let args = m_staggered_grid_layout_manager__on_focus_search_failed.borrow_args(
    4,
  )
  let held0 = focused.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, direction)
  let held2 = recycler.as_recycler_view_recycler().as_jobject()
  args.set_obj(2, held2)
  let held3 = state.as_recycler_view_state().as_jobject()
  args.set_obj(3, held3)
  let value = m_staggered_grid_layout_manager__on_focus_search_failed.invoke_obj(
    self.0,
    args,
  )
  m_staggered_grid_layout_manager__on_focus_search_failed.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
let m_staggered_grid_layout_manager__on_initialize_accessibility_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/StaggeredGridLayoutManager", b"onInitializeAccessibilityEvent",
  b"(Landroid/view/accessibility/AccessibilityEvent;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/StaggeredGridLayoutManager#onInitializeAccessibilityEvent(android.view.accessibility.AccessibilityEvent)>
pub fn[T : @AndroidViewAccessibility.IsAccessibilityEvent] StaggeredGridLayoutManager::on_initialize_accessibility_event(
  self : StaggeredGridLayoutManager,
  event : T,
) -> Unit {
  m_staggered_grid_layout_manager__on_initialize_accessibility_event.invoke_void_obj(
    self.0,
    event.as_accessibility_event().as_jobject(),
  )
}

///|
let m_staggered_grid_layout_manager__on_initialize_accessibility_node_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/StaggeredGridLayoutManager", b"onInitializeAccessibilityNodeInfo",
  b"(Landroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/StaggeredGridLayoutManager#onInitializeAccessibilityNodeInfo(androidx.recyclerview.widget.RecyclerView.Recycler,%20androidx.recyclerview.widget.RecyclerView.State,%20androidx.core.view.accessibility.AccessibilityNodeInfoCompat)>
pub fn[
  T0 : IsRecyclerView_Recycler,
  T1 : IsRecyclerView_State,
  T2 : @AndroidxCoreViewAccessibility.IsAccessibilityNodeInfoCompat,
] StaggeredGridLayoutManager::on_initialize_accessibility_node_info(
  self : StaggeredGridLayoutManager,
  recycler : T0,
  state : T1,
  info : T2,
) -> Unit {
  let args = m_staggered_grid_layout_manager__on_initialize_accessibility_node_info.borrow_args(
    3,
  )
  let held0 = recycler.as_recycler_view_recycler().as_jobject()
  args.set_obj(0, held0)
  let held1 = state.as_recycler_view_state().as_jobject()
  args.set_obj(1, held1)
  let held2 = info.as_accessibility_node_info_compat().as_jobject()
  args.set_obj(2, held2)
  m_staggered_grid_layout_manager__on_initialize_accessibility_node_info.invoke_void(
    self.0,
    args,
  )
  m_staggered_grid_layout_manager__on_initialize_accessibility_node_info.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_staggered_grid_layout_manager__on_initialize_accessibility_node_info_for_item : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/StaggeredGridLayoutManager", b"onInitializeAccessibilityNodeInfoForItem",
  b"(Landroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;Landroid/view/View;Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/StaggeredGridLayoutManager#onInitializeAccessibilityNodeInfoForItem(androidx.recyclerview.widget.RecyclerView.Recycler,%20androidx.recyclerview.widget.RecyclerView.State,%20android.view.View,%20androidx.core.view.accessibility.AccessibilityNodeInfoCompat)>
pub fn[
  T0 : IsRecyclerView_Recycler,
  T1 : IsRecyclerView_State,
  T2 : @AndroidView.IsView,
  T3 : @AndroidxCoreViewAccessibility.IsAccessibilityNodeInfoCompat,
] StaggeredGridLayoutManager::on_initialize_accessibility_node_info_for_item(
  self : StaggeredGridLayoutManager,
  recycler : T0,
  state : T1,
  host : T2,
  info : T3,
) -> Unit {
  let args = m_staggered_grid_layout_manager__on_initialize_accessibility_node_info_for_item.borrow_args(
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
  m_staggered_grid_layout_manager__on_initialize_accessibility_node_info_for_item.invoke_void(
    self.0,
    args,
  )
  m_staggered_grid_layout_manager__on_initialize_accessibility_node_info_for_item.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
}

///|
let m_staggered_grid_layout_manager__on_items_added : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/StaggeredGridLayoutManager", b"onItemsAdded", b"(Landroidx/recyclerview/widget/RecyclerView;II)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/StaggeredGridLayoutManager#onItemsAdded(androidx.recyclerview.widget.RecyclerView,%20int,%20int)>
pub fn[T : IsRecyclerView] StaggeredGridLayoutManager::on_items_added(
  self : StaggeredGridLayoutManager,
  recycler_view : T,
  position_start : Int32,
  item_count : Int32,
) -> Unit {
  m_staggered_grid_layout_manager__on_items_added.invoke_void_obj_i32_i32(
    self.0,
    recycler_view.as_recycler_view().as_jobject(),
    position_start,
    item_count,
  )
}

///|
let m_staggered_grid_layout_manager__on_items_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/StaggeredGridLayoutManager", b"onItemsChanged",
  b"(Landroidx/recyclerview/widget/RecyclerView;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/StaggeredGridLayoutManager#onItemsChanged(androidx.recyclerview.widget.RecyclerView)>
pub fn[T : IsRecyclerView] StaggeredGridLayoutManager::on_items_changed(
  self : StaggeredGridLayoutManager,
  recycler_view : T,
) -> Unit {
  m_staggered_grid_layout_manager__on_items_changed.invoke_void_obj(
    self.0,
    recycler_view.as_recycler_view().as_jobject(),
  )
}

///|
let m_staggered_grid_layout_manager__on_items_moved : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/StaggeredGridLayoutManager", b"onItemsMoved", b"(Landroidx/recyclerview/widget/RecyclerView;III)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/StaggeredGridLayoutManager#onItemsMoved(androidx.recyclerview.widget.RecyclerView,%20int,%20int,%20int)>
pub fn[T : IsRecyclerView] StaggeredGridLayoutManager::on_items_moved(
  self : StaggeredGridLayoutManager,
  recycler_view : T,
  from : Int32,
  to : Int32,
  item_count : Int32,
) -> Unit {
  let args = m_staggered_grid_layout_manager__on_items_moved.borrow_args(4)
  let held0 = recycler_view.as_recycler_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, from)
  args.set_i32(2, to)
  args.set_i32(3, item_count)
  m_staggered_grid_layout_manager__on_items_moved.invoke_void(self.0, args)
  m_staggered_grid_layout_manager__on_items_moved.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_staggered_grid_layout_manager__on_items_removed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/StaggeredGridLayoutManager", b"onItemsRemoved",
  b"(Landroidx/recyclerview/widget/RecyclerView;II)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/StaggeredGridLayoutManager#onItemsRemoved(androidx.recyclerview.widget.RecyclerView,%20int,%20int)>
pub fn[T : IsRecyclerView] StaggeredGridLayoutManager::on_items_removed(
  self : StaggeredGridLayoutManager,
  recycler_view : T,
  position_start : Int32,
  item_count : Int32,
) -> Unit {
  m_staggered_grid_layout_manager__on_items_removed.invoke_void_obj_i32_i32(
    self.0,
    recycler_view.as_recycler_view().as_jobject(),
    position_start,
    item_count,
  )
}

///|
let m_staggered_grid_layout_manager__on_items_updated_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/StaggeredGridLayoutManager", b"onItemsUpdated",
  b"(Landroidx/recyclerview/widget/RecyclerView;IILjava/lang/Object;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/StaggeredGridLayoutManager#onItemsUpdated(androidx.recyclerview.widget.RecyclerView,%20int,%20int,%20java.lang.Object)>
pub fn[T0 : IsRecyclerView, T3 : @JavaLang.IsObject] StaggeredGridLayoutManager::on_items_updated_object(
  self : StaggeredGridLayoutManager,
  recycler_view : T0,
  position_start : Int32,
  item_count : Int32,
  payload : T3,
) -> Unit {
  let args = m_staggered_grid_layout_manager__on_items_updated_object.borrow_args(
    4,
  )
  let held0 = recycler_view.as_recycler_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, position_start)
  args.set_i32(2, item_count)
  let held3 = payload.as_object().as_jobject()
  args.set_obj(3, held3)
  m_staggered_grid_layout_manager__on_items_updated_object.invoke_void(
    self.0,
    args,
  )
  m_staggered_grid_layout_manager__on_items_updated_object.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
}

///|
let m_staggered_grid_layout_manager__on_layout_children : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/StaggeredGridLayoutManager", b"onLayoutChildren",
  b"(Landroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/StaggeredGridLayoutManager#onLayoutChildren(androidx.recyclerview.widget.RecyclerView.Recycler,%20androidx.recyclerview.widget.RecyclerView.State)>
pub fn[T0 : IsRecyclerView_Recycler, T1 : IsRecyclerView_State] StaggeredGridLayoutManager::on_layout_children(
  self : StaggeredGridLayoutManager,
  recycler : T0,
  state : T1,
) -> Unit {
  m_staggered_grid_layout_manager__on_layout_children.invoke_void_obj_obj(
    self.0,
    recycler.as_recycler_view_recycler().as_jobject(),
    state.as_recycler_view_state().as_jobject(),
  )
}

///|
let m_staggered_grid_layout_manager__on_layout_completed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/StaggeredGridLayoutManager", b"onLayoutCompleted",
  b"(Landroidx/recyclerview/widget/RecyclerView$State;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/StaggeredGridLayoutManager#onLayoutCompleted(androidx.recyclerview.widget.RecyclerView.State)>
pub fn[T : IsRecyclerView_State] StaggeredGridLayoutManager::on_layout_completed(
  self : StaggeredGridLayoutManager,
  state : T,
) -> Unit {
  m_staggered_grid_layout_manager__on_layout_completed.invoke_void_obj(
    self.0,
    state.as_recycler_view_state().as_jobject(),
  )
}

///|
let m_staggered_grid_layout_manager__on_restore_instance_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/StaggeredGridLayoutManager", b"onRestoreInstanceState",
  b"(Landroid/os/Parcelable;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/StaggeredGridLayoutManager#onRestoreInstanceState(android.os.Parcelable)>
pub fn[T : @AndroidOs.IsParcelable] StaggeredGridLayoutManager::on_restore_instance_state(
  self : StaggeredGridLayoutManager,
  state : T,
) -> Unit {
  m_staggered_grid_layout_manager__on_restore_instance_state.invoke_void_obj(
    self.0,
    state.as_parcelable().as_jobject(),
  )
}

///|
let m_staggered_grid_layout_manager__on_save_instance_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/StaggeredGridLayoutManager", b"onSaveInstanceState",
  b"()Landroid/os/Parcelable;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/StaggeredGridLayoutManager#onSaveInstanceState()>
pub fn StaggeredGridLayoutManager::on_save_instance_state(
  self : StaggeredGridLayoutManager,
) -> @AndroidOs.Parcelable? {
  let value = m_staggered_grid_layout_manager__on_save_instance_state.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Parcelable::from_jobject(obj))
  }
}

///|
let m_staggered_grid_layout_manager__on_scroll_state_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/StaggeredGridLayoutManager", b"onScrollStateChanged",
  b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/StaggeredGridLayoutManager#onScrollStateChanged(int)>
pub fn StaggeredGridLayoutManager::on_scroll_state_changed(
  self : StaggeredGridLayoutManager,
  state : Int32,
) -> Unit {
  m_staggered_grid_layout_manager__on_scroll_state_changed.invoke_void_i32(
    self.0,
    state,
  )
}

///|
let m_staggered_grid_layout_manager__orientation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/StaggeredGridLayoutManager", b"getOrientation",
  b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/StaggeredGridLayoutManager#getOrientation()>
pub fn StaggeredGridLayoutManager::orientation(
  self : StaggeredGridLayoutManager,
) -> Int32 {
  let value = m_staggered_grid_layout_manager__orientation.invoke_i32_0(self.0)
  value
}

///|
let m_staggered_grid_layout_manager__reverse_layout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/StaggeredGridLayoutManager", b"getReverseLayout",
  b"()Z", false,
)

///|
/// Returns whether views are laid out in reverse order or not.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/StaggeredGridLayoutManager#getReverseLayout()>
pub fn StaggeredGridLayoutManager::reverse_layout(
  self : StaggeredGridLayoutManager,
) -> Bool {
  let value = m_staggered_grid_layout_manager__reverse_layout.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_staggered_grid_layout_manager__scroll_horizontally_by : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/StaggeredGridLayoutManager", b"scrollHorizontallyBy",
  b"(ILandroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/StaggeredGridLayoutManager#scrollHorizontallyBy(int,%20androidx.recyclerview.widget.RecyclerView.Recycler,%20androidx.recyclerview.widget.RecyclerView.State)>
pub fn[T1 : IsRecyclerView_Recycler, T2 : IsRecyclerView_State] StaggeredGridLayoutManager::scroll_horizontally_by(
  self : StaggeredGridLayoutManager,
  dx : Int32,
  recycler : T1,
  state : T2,
) -> Int32 {
  let args = m_staggered_grid_layout_manager__scroll_horizontally_by.borrow_args(
    3,
  )
  args.set_i32(0, dx)
  let held1 = recycler.as_recycler_view_recycler().as_jobject()
  args.set_obj(1, held1)
  let held2 = state.as_recycler_view_state().as_jobject()
  args.set_obj(2, held2)
  let value = m_staggered_grid_layout_manager__scroll_horizontally_by.invoke_i32(
    self.0,
    args,
  )
  m_staggered_grid_layout_manager__scroll_horizontally_by.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_staggered_grid_layout_manager__scroll_to_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/StaggeredGridLayoutManager", b"scrollToPosition",
  b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/StaggeredGridLayoutManager#scrollToPosition(int)>
pub fn StaggeredGridLayoutManager::scroll_to_position(
  self : StaggeredGridLayoutManager,
  position : Int32,
) -> Unit {
  m_staggered_grid_layout_manager__scroll_to_position.invoke_void_i32(
    self.0,
    position,
  )
}

///|
let m_staggered_grid_layout_manager__scroll_to_position_with_offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/StaggeredGridLayoutManager", b"scrollToPositionWithOffset",
  b"(II)V", false,
)

///|
/// Scroll to the specified adapter position with the given offset from layout start.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/StaggeredGridLayoutManager#scrollToPositionWithOffset(int,%20int)>
pub fn StaggeredGridLayoutManager::scroll_to_position_with_offset(
  self : StaggeredGridLayoutManager,
  position : Int32,
  offset : Int32,
) -> Unit {
  m_staggered_grid_layout_manager__scroll_to_position_with_offset.invoke_void_i32_i32(
    self.0,
    position,
    offset,
  )
}

///|
let m_staggered_grid_layout_manager__scroll_vertically_by : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/StaggeredGridLayoutManager", b"scrollVerticallyBy",
  b"(ILandroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/StaggeredGridLayoutManager#scrollVerticallyBy(int,%20androidx.recyclerview.widget.RecyclerView.Recycler,%20androidx.recyclerview.widget.RecyclerView.State)>
pub fn[T1 : IsRecyclerView_Recycler, T2 : IsRecyclerView_State] StaggeredGridLayoutManager::scroll_vertically_by(
  self : StaggeredGridLayoutManager,
  dy : Int32,
  recycler : T1,
  state : T2,
) -> Int32 {
  let args = m_staggered_grid_layout_manager__scroll_vertically_by.borrow_args(
    3,
  )
  args.set_i32(0, dy)
  let held1 = recycler.as_recycler_view_recycler().as_jobject()
  args.set_obj(1, held1)
  let held2 = state.as_recycler_view_state().as_jobject()
  args.set_obj(2, held2)
  let value = m_staggered_grid_layout_manager__scroll_vertically_by.invoke_i32(
    self.0,
    args,
  )
  m_staggered_grid_layout_manager__scroll_vertically_by.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_staggered_grid_layout_manager__set_gap_strategy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/StaggeredGridLayoutManager", b"setGapStrategy",
  b"(I)V", false,
)

///|
/// Sets the gap handling strategy for StaggeredGridLayoutManager.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/StaggeredGridLayoutManager#setGapStrategy(int)>
pub fn StaggeredGridLayoutManager::set_gap_strategy(
  self : StaggeredGridLayoutManager,
  gap_strategy : Int32,
) -> Unit {
  m_staggered_grid_layout_manager__set_gap_strategy.invoke_void_i32(
    self.0,
    gap_strategy,
  )
}

///|
let m_staggered_grid_layout_manager__set_measured_dimension_rect_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/StaggeredGridLayoutManager", b"setMeasuredDimension",
  b"(Landroid/graphics/Rect;II)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/StaggeredGridLayoutManager#setMeasuredDimension(android.graphics.Rect,%20int,%20int)>
pub fn[T : @AndroidGraphics.IsRect] StaggeredGridLayoutManager::set_measured_dimension_rect_int_int(
  self : StaggeredGridLayoutManager,
  children_bounds : T,
  w_spec : Int32,
  h_spec : Int32,
) -> Unit {
  m_staggered_grid_layout_manager__set_measured_dimension_rect_int_int.invoke_void_obj_i32_i32(
    self.0,
    children_bounds.as_rect().as_jobject(),
    w_spec,
    h_spec,
  )
}

///|
let m_staggered_grid_layout_manager__set_orientation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/StaggeredGridLayoutManager", b"setOrientation",
  b"(I)V", false,
)

///|
/// Sets the orientation of the layout.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/StaggeredGridLayoutManager#setOrientation(int)>
pub fn StaggeredGridLayoutManager::set_orientation(
  self : StaggeredGridLayoutManager,
  orientation : Int32,
) -> Unit {
  m_staggered_grid_layout_manager__set_orientation.invoke_void_i32(
    self.0,
    orientation,
  )
}

///|
let m_staggered_grid_layout_manager__set_reverse_layout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/StaggeredGridLayoutManager", b"setReverseLayout",
  b"(Z)V", false,
)

///|
/// Sets whether LayoutManager should start laying out items from the end of the UI.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/StaggeredGridLayoutManager#setReverseLayout(boolean)>
pub fn StaggeredGridLayoutManager::set_reverse_layout(
  self : StaggeredGridLayoutManager,
  reverse_layout : Bool,
) -> Unit {
  m_staggered_grid_layout_manager__set_reverse_layout.invoke_void_bool(
    self.0,
    reverse_layout,
  )
}

///|
let m_staggered_grid_layout_manager__set_span_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/StaggeredGridLayoutManager", b"setSpanCount", b"(I)V",
  false,
)

///|
/// Sets the number of spans for the layout.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/StaggeredGridLayoutManager#setSpanCount(int)>
pub fn StaggeredGridLayoutManager::set_span_count(
  self : StaggeredGridLayoutManager,
  span_count : Int32,
) -> Unit {
  m_staggered_grid_layout_manager__set_span_count.invoke_void_i32(
    self.0,
    span_count,
  )
}

///|
let m_staggered_grid_layout_manager__smooth_scroll_to_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/StaggeredGridLayoutManager", b"smoothScrollToPosition",
  b"(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$State;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/StaggeredGridLayoutManager#smoothScrollToPosition(androidx.recyclerview.widget.RecyclerView,%20androidx.recyclerview.widget.RecyclerView.State,%20int)>
pub fn[T0 : IsRecyclerView, T1 : IsRecyclerView_State] StaggeredGridLayoutManager::smooth_scroll_to_position(
  self : StaggeredGridLayoutManager,
  recycler_view : T0,
  state : T1,
  position : Int32,
) -> Unit {
  let args = m_staggered_grid_layout_manager__smooth_scroll_to_position.borrow_args(
    3,
  )
  let held0 = recycler_view.as_recycler_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = state.as_recycler_view_state().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, position)
  m_staggered_grid_layout_manager__smooth_scroll_to_position.invoke_void(
    self.0,
    args,
  )
  m_staggered_grid_layout_manager__smooth_scroll_to_position.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_staggered_grid_layout_manager__span_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/StaggeredGridLayoutManager", b"getSpanCount", b"()I",
  false,
)

///|
/// Returns the number of spans laid out by StaggeredGridLayoutManager.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/StaggeredGridLayoutManager#getSpanCount()>
pub fn StaggeredGridLayoutManager::span_count(
  self : StaggeredGridLayoutManager,
) -> Int32 {
  let value = m_staggered_grid_layout_manager__span_count.invoke_i32_0(self.0)
  value
}

///|
let m_staggered_grid_layout_manager__supports_predictive_item_animations : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/StaggeredGridLayoutManager", b"supportsPredictiveItemAnimations",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/StaggeredGridLayoutManager#supportsPredictiveItemAnimations()>
pub fn StaggeredGridLayoutManager::supports_predictive_item_animations(
  self : StaggeredGridLayoutManager,
) -> Bool {
  let value = m_staggered_grid_layout_manager__supports_predictive_item_animations.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] StaggeredGridLayoutManager::cast(
  obj : T,
) -> StaggeredGridLayoutManager? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Calls `RecyclerView#requestLayout` on the underlying RecyclerView
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#requestLayout()>
pub fn StaggeredGridLayoutManager::request_layout(
  self : StaggeredGridLayoutManager,
) -> Unit {
  self.as_recycler_view_layout_manager().request_layout()
}

///|
/// Checks if RecyclerView is in the middle of a layout or scroll and throws an `IllegalStateException` if it is not.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#assertInLayoutOrScroll(java.lang.String)>
pub fn StaggeredGridLayoutManager::assert_in_layout_or_scroll(
  self : StaggeredGridLayoutManager,
  message : String,
) -> Unit {
  self.as_recycler_view_layout_manager().assert_in_layout_or_scroll(message)
}

///|
/// Defines whether the measuring pass of layout should use the AutoMeasure mechanism of `RecyclerView` or if it should be done by the LayoutManager's implementation of `LayoutManager#onMeasure(Recycler, State, int, int)`.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#setAutoMeasureEnabled(boolean)>
pub fn StaggeredGridLayoutManager::set_auto_measure_enabled(
  self : StaggeredGridLayoutManager,
  enabled : Bool,
) -> Unit {
  self.as_recycler_view_layout_manager().set_auto_measure_enabled(enabled)
}

///|
/// Sets whether the LayoutManager should be queried for views outside of its viewport while the UI thread is idle between frames.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#setItemPrefetchEnabled(boolean)>
pub fn StaggeredGridLayoutManager::set_item_prefetch_enabled(
  self : StaggeredGridLayoutManager,
  enabled : Bool,
) -> Unit {
  self.as_recycler_view_layout_manager().set_item_prefetch_enabled(enabled)
}

///|
/// Sets whether the LayoutManager should be queried for views outside of its viewport while the UI thread is idle between frames.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#isItemPrefetchEnabled()>
pub fn StaggeredGridLayoutManager::is_item_prefetch_enabled(
  self : StaggeredGridLayoutManager,
) -> Bool {
  self.as_recycler_view_layout_manager().is_item_prefetch_enabled()
}

///|
/// Gather all positions from the LayoutManager to be prefetched in preperation for its RecyclerView to come on screen, due to the movement of another, containing RecyclerView.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#collectInitialPrefetchPositions(int,%20androidx.recyclerview.widget.RecyclerView.LayoutManager.LayoutPrefetchRegistry)>
pub fn[T : IsRecyclerView_LayoutManager_LayoutPrefetchRegistry] StaggeredGridLayoutManager::collect_initial_prefetch_positions(
  self : StaggeredGridLayoutManager,
  adapter_item_count : Int32,
  layout_prefetch_registry : T,
) -> Unit {
  self
  .as_recycler_view_layout_manager()
  .collect_initial_prefetch_positions(
    adapter_item_count, layout_prefetch_registry,
  )
}

///|
/// Returns whether LayoutManager is currently attached to a RecyclerView which is attached to a window.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#isAttachedToWindow()>
pub fn StaggeredGridLayoutManager::is_attached_to_window(
  self : StaggeredGridLayoutManager,
) -> Bool {
  self.as_recycler_view_layout_manager().is_attached_to_window()
}

///|
/// Causes the Runnable to execute on the next animation time step.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#postOnAnimation(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] StaggeredGridLayoutManager::post_on_animation(
  self : StaggeredGridLayoutManager,
  action : T,
) -> Unit {
  self.as_recycler_view_layout_manager().post_on_animation(action)
}

///|
/// Removes the specified Runnable from the message queue.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#removeCallbacks(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] StaggeredGridLayoutManager::remove_callbacks(
  self : StaggeredGridLayoutManager,
  action : T,
) -> Bool {
  self.as_recycler_view_layout_manager().remove_callbacks(action)
}

///|
/// Called when this LayoutManager is both attached to a RecyclerView and that RecyclerView is attached to a window.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#onAttachedToWindow(androidx.recyclerview.widget.RecyclerView)>
pub fn[T : IsRecyclerView] StaggeredGridLayoutManager::on_attached_to_window(
  self : StaggeredGridLayoutManager,
  view : T,
) -> Unit {
  self.as_recycler_view_layout_manager().on_attached_to_window(view)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#onDetachedFromWindow(androidx.recyclerview.widget.RecyclerView)>
pub fn[T : IsRecyclerView] StaggeredGridLayoutManager::on_detached_from_window(
  self : StaggeredGridLayoutManager,
  view : T,
) -> Unit {
  self.as_recycler_view_layout_manager().on_detached_from_window(view)
}

///|
/// Check if the RecyclerView is configured to clip child views to its padding.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getClipToPadding()>
pub fn StaggeredGridLayoutManager::clip_to_padding(
  self : StaggeredGridLayoutManager,
) -> Bool {
  self.as_recycler_view_layout_manager().clip_to_padding()
}

///|
/// Starts a smooth scroll using the provided `SmoothScroller`.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#startSmoothScroll(androidx.recyclerview.widget.RecyclerView.SmoothScroller)>
pub fn[T : IsRecyclerView_SmoothScroller] StaggeredGridLayoutManager::start_smooth_scroll(
  self : StaggeredGridLayoutManager,
  smooth_scroller : T,
) -> Unit {
  self.as_recycler_view_layout_manager().start_smooth_scroll(smooth_scroller)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#isSmoothScrolling()>
pub fn StaggeredGridLayoutManager::is_smooth_scrolling(
  self : StaggeredGridLayoutManager,
) -> Bool {
  self.as_recycler_view_layout_manager().is_smooth_scrolling()
}

///|
/// Returns the resolved layout direction for this RecyclerView.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getLayoutDirection()>
pub fn StaggeredGridLayoutManager::layout_direction(
  self : StaggeredGridLayoutManager,
) -> Int32 {
  self.as_recycler_view_layout_manager().layout_direction()
}

///|
/// Ends all animations on the view created by the `ItemAnimator`.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#endAnimation(android.view.View)>
pub fn[T : @AndroidView.IsView] StaggeredGridLayoutManager::end_animation(
  self : StaggeredGridLayoutManager,
  view : T,
) -> Unit {
  self.as_recycler_view_layout_manager().end_animation(view)
}

///|
/// To be called only during `#onLayoutChildren(Recycler, State)` to add a view to the layout that is known to be going away, either because it has been `Adapter#notifyItemRemoved(int) removed`
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#addDisappearingView(android.view.View)>
pub fn[T : @AndroidView.IsView] StaggeredGridLayoutManager::add_disappearing_view(
  self : StaggeredGridLayoutManager,
  child : T,
) -> Unit {
  self.as_recycler_view_layout_manager().add_disappearing_view(child)
}

///|
/// To be called only during `#onLayoutChildren(Recycler, State)` to add a view to the layout that is known to be going away, either because it has been `Adapter#notifyItemRemoved(int) removed`
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#addDisappearingView(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] StaggeredGridLayoutManager::add_disappearing_view_int(
  self : StaggeredGridLayoutManager,
  child : T,
  index : Int32,
) -> Unit {
  self.as_recycler_view_layout_manager().add_disappearing_view_int(child, index)
}

///|
/// Add a view to the currently attached RecyclerView if needed.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#addView(android.view.View)>
pub fn[T : @AndroidView.IsView] StaggeredGridLayoutManager::add_view(
  self : StaggeredGridLayoutManager,
  child : T,
) -> Unit {
  self.as_recycler_view_layout_manager().add_view(child)
}

///|
/// Add a view to the currently attached RecyclerView if needed.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#addView(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] StaggeredGridLayoutManager::add_view_int(
  self : StaggeredGridLayoutManager,
  child : T,
  index : Int32,
) -> Unit {
  self.as_recycler_view_layout_manager().add_view_int(child, index)
}

///|
/// Remove a view from the currently attached RecyclerView if needed.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#removeView(android.view.View)>
pub fn[T : @AndroidView.IsView] StaggeredGridLayoutManager::remove_view(
  self : StaggeredGridLayoutManager,
  child : T,
) -> Unit {
  self.as_recycler_view_layout_manager().remove_view(child)
}

///|
/// Remove a view from the currently attached RecyclerView if needed.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#removeViewAt(int)>
pub fn StaggeredGridLayoutManager::remove_view_at(
  self : StaggeredGridLayoutManager,
  index : Int32,
) -> Unit {
  self.as_recycler_view_layout_manager().remove_view_at(index)
}

///|
/// Remove all views from the currently attached RecyclerView.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#removeAllViews()>
pub fn StaggeredGridLayoutManager::remove_all_views(
  self : StaggeredGridLayoutManager,
) -> Unit {
  self.as_recycler_view_layout_manager().remove_all_views()
}

///|
/// Returns offset of the RecyclerView's text baseline from the its top boundary.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getBaseline()>
pub fn StaggeredGridLayoutManager::baseline(
  self : StaggeredGridLayoutManager,
) -> Int32 {
  self.as_recycler_view_layout_manager().baseline()
}

///|
/// Returns the adapter position of the item represented by the given View.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getPosition(android.view.View)>
pub fn[T : @AndroidView.IsView] StaggeredGridLayoutManager::get_position(
  self : StaggeredGridLayoutManager,
  view : T,
) -> Int32 {
  self.as_recycler_view_layout_manager().get_position(view)
}

///|
/// Returns the View type defined by the adapter.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getItemViewType(android.view.View)>
pub fn[T : @AndroidView.IsView] StaggeredGridLayoutManager::get_item_view_type(
  self : StaggeredGridLayoutManager,
  view : T,
) -> Int32 {
  self.as_recycler_view_layout_manager().get_item_view_type(view)
}

///|
/// Traverses the ancestors of the given view and returns the item view that contains it and also a direct child of the LayoutManager.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#findContainingItemView(android.view.View)>
pub fn[T : @AndroidView.IsView] StaggeredGridLayoutManager::find_containing_item_view(
  self : StaggeredGridLayoutManager,
  view : T,
) -> @AndroidView.View? {
  self.as_recycler_view_layout_manager().find_containing_item_view(view)
}

///|
/// Finds the view which represents the given adapter position.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#findViewByPosition(int)>
pub fn StaggeredGridLayoutManager::find_view_by_position(
  self : StaggeredGridLayoutManager,
  position : Int32,
) -> @AndroidView.View? {
  self.as_recycler_view_layout_manager().find_view_by_position(position)
}

///|
/// Temporarily detach a child view.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#detachView(android.view.View)>
pub fn[T : @AndroidView.IsView] StaggeredGridLayoutManager::detach_view(
  self : StaggeredGridLayoutManager,
  child : T,
) -> Unit {
  self.as_recycler_view_layout_manager().detach_view(child)
}

///|
/// Temporarily detach a child view.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#detachViewAt(int)>
pub fn StaggeredGridLayoutManager::detach_view_at(
  self : StaggeredGridLayoutManager,
  index : Int32,
) -> Unit {
  self.as_recycler_view_layout_manager().detach_view_at(index)
}

///|
/// Reattach a previously `#detachView(android.view.View) detached` view.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#attachView(android.view.View,%20int,%20androidx.recyclerview.widget.RecyclerView.LayoutParams)>
pub fn[T0 : @AndroidView.IsView, T2 : IsRecyclerView_LayoutParams] StaggeredGridLayoutManager::attach_view_int_layout_params(
  self : StaggeredGridLayoutManager,
  child : T0,
  index : Int32,
  lp : T2,
) -> Unit {
  self
  .as_recycler_view_layout_manager()
  .attach_view_int_layout_params(child, index, lp)
}

///|
/// Reattach a previously `#detachView(android.view.View) detached` view.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#attachView(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] StaggeredGridLayoutManager::attach_view_int(
  self : StaggeredGridLayoutManager,
  child : T,
  index : Int32,
) -> Unit {
  self.as_recycler_view_layout_manager().attach_view_int(child, index)
}

///|
/// Reattach a previously `#detachView(android.view.View) detached` view.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#attachView(android.view.View)>
pub fn[T : @AndroidView.IsView] StaggeredGridLayoutManager::attach_view(
  self : StaggeredGridLayoutManager,
  child : T,
) -> Unit {
  self.as_recycler_view_layout_manager().attach_view(child)
}

///|
/// Finish removing a view that was previously temporarily `#detachView(android.view.View) detached`.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#removeDetachedView(android.view.View)>
pub fn[T : @AndroidView.IsView] StaggeredGridLayoutManager::remove_detached_view(
  self : StaggeredGridLayoutManager,
  child : T,
) -> Unit {
  self.as_recycler_view_layout_manager().remove_detached_view(child)
}

///|
/// Moves a View from one position to another.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#moveView(int,%20int)>
pub fn StaggeredGridLayoutManager::move_view(
  self : StaggeredGridLayoutManager,
  from_index : Int32,
  to_index : Int32,
) -> Unit {
  self.as_recycler_view_layout_manager().move_view(from_index, to_index)
}

///|
/// Detach a child view and add it to a `Recycler Recycler's` scrap heap.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#detachAndScrapView(android.view.View,%20androidx.recyclerview.widget.RecyclerView.Recycler)>
pub fn[T0 : @AndroidView.IsView, T1 : IsRecyclerView_Recycler] StaggeredGridLayoutManager::detach_and_scrap_view(
  self : StaggeredGridLayoutManager,
  child : T0,
  recycler : T1,
) -> Unit {
  self.as_recycler_view_layout_manager().detach_and_scrap_view(child, recycler)
}

///|
/// Detach a child view and add it to a `Recycler Recycler's` scrap heap.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#detachAndScrapViewAt(int,%20androidx.recyclerview.widget.RecyclerView.Recycler)>
pub fn[T : IsRecyclerView_Recycler] StaggeredGridLayoutManager::detach_and_scrap_view_at(
  self : StaggeredGridLayoutManager,
  index : Int32,
  recycler : T,
) -> Unit {
  self
  .as_recycler_view_layout_manager()
  .detach_and_scrap_view_at(index, recycler)
}

///|
/// Remove a child view and recycle it using the given Recycler.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#removeAndRecycleView(android.view.View,%20androidx.recyclerview.widget.RecyclerView.Recycler)>
pub fn[T0 : @AndroidView.IsView, T1 : IsRecyclerView_Recycler] StaggeredGridLayoutManager::remove_and_recycle_view(
  self : StaggeredGridLayoutManager,
  child : T0,
  recycler : T1,
) -> Unit {
  self
  .as_recycler_view_layout_manager()
  .remove_and_recycle_view(child, recycler)
}

///|
/// Remove a child view and recycle it using the given Recycler.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#removeAndRecycleViewAt(int,%20androidx.recyclerview.widget.RecyclerView.Recycler)>
pub fn[T : IsRecyclerView_Recycler] StaggeredGridLayoutManager::remove_and_recycle_view_at(
  self : StaggeredGridLayoutManager,
  index : Int32,
  recycler : T,
) -> Unit {
  self
  .as_recycler_view_layout_manager()
  .remove_and_recycle_view_at(index, recycler)
}

///|
/// Return the current number of child views attached to the parent RecyclerView.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getChildCount()>
pub fn StaggeredGridLayoutManager::child_count(
  self : StaggeredGridLayoutManager,
) -> Int32 {
  self.as_recycler_view_layout_manager().child_count()
}

///|
/// Return the child view at the given index
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getChildAt(int)>
pub fn StaggeredGridLayoutManager::get_child_at(
  self : StaggeredGridLayoutManager,
  index : Int32,
) -> @AndroidView.View? {
  self.as_recycler_view_layout_manager().get_child_at(index)
}

///|
/// Return the width measurement spec mode that is currently relevant to the LayoutManager.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getWidthMode()>
pub fn StaggeredGridLayoutManager::width_mode(
  self : StaggeredGridLayoutManager,
) -> Int32 {
  self.as_recycler_view_layout_manager().width_mode()
}

///|
/// Return the height measurement spec mode that is currently relevant to the LayoutManager.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getHeightMode()>
pub fn StaggeredGridLayoutManager::height_mode(
  self : StaggeredGridLayoutManager,
) -> Int32 {
  self.as_recycler_view_layout_manager().height_mode()
}

///|
/// Returns the width that is currently relevant to the LayoutManager.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getWidth()>
pub fn StaggeredGridLayoutManager::width(
  self : StaggeredGridLayoutManager,
) -> Int32 {
  self.as_recycler_view_layout_manager().width()
}

///|
/// Returns the height that is currently relevant to the LayoutManager.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getHeight()>
pub fn StaggeredGridLayoutManager::height(
  self : StaggeredGridLayoutManager,
) -> Int32 {
  self.as_recycler_view_layout_manager().height()
}

///|
/// Return the left padding of the parent RecyclerView
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getPaddingLeft()>
pub fn StaggeredGridLayoutManager::padding_left(
  self : StaggeredGridLayoutManager,
) -> Int32 {
  self.as_recycler_view_layout_manager().padding_left()
}

///|
/// Return the top padding of the parent RecyclerView
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getPaddingTop()>
pub fn StaggeredGridLayoutManager::padding_top(
  self : StaggeredGridLayoutManager,
) -> Int32 {
  self.as_recycler_view_layout_manager().padding_top()
}

///|
/// Return the right padding of the parent RecyclerView
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getPaddingRight()>
pub fn StaggeredGridLayoutManager::padding_right(
  self : StaggeredGridLayoutManager,
) -> Int32 {
  self.as_recycler_view_layout_manager().padding_right()
}

///|
/// Return the bottom padding of the parent RecyclerView
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getPaddingBottom()>
pub fn StaggeredGridLayoutManager::padding_bottom(
  self : StaggeredGridLayoutManager,
) -> Int32 {
  self.as_recycler_view_layout_manager().padding_bottom()
}

///|
/// Return the start padding of the parent RecyclerView
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getPaddingStart()>
pub fn StaggeredGridLayoutManager::padding_start(
  self : StaggeredGridLayoutManager,
) -> Int32 {
  self.as_recycler_view_layout_manager().padding_start()
}

///|
/// Return the end padding of the parent RecyclerView
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getPaddingEnd()>
pub fn StaggeredGridLayoutManager::padding_end(
  self : StaggeredGridLayoutManager,
) -> Int32 {
  self.as_recycler_view_layout_manager().padding_end()
}

///|
/// Returns true if the RecyclerView this LayoutManager is bound to has focus.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#isFocused()>
pub fn StaggeredGridLayoutManager::is_focused(
  self : StaggeredGridLayoutManager,
) -> Bool {
  self.as_recycler_view_layout_manager().is_focused()
}

///|
/// Returns true if the RecyclerView this LayoutManager is bound to has or contains focus.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#hasFocus()>
pub fn StaggeredGridLayoutManager::has_focus(
  self : StaggeredGridLayoutManager,
) -> Bool {
  self.as_recycler_view_layout_manager().has_focus()
}

///|
/// Returns the item View which has or contains focus.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getFocusedChild()>
pub fn StaggeredGridLayoutManager::focused_child(
  self : StaggeredGridLayoutManager,
) -> @AndroidView.View? {
  self.as_recycler_view_layout_manager().focused_child()
}

///|
/// Returns the number of items in the adapter bound to the parent RecyclerView.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getItemCount()>
pub fn StaggeredGridLayoutManager::item_count(
  self : StaggeredGridLayoutManager,
) -> Int32 {
  self.as_recycler_view_layout_manager().item_count()
}

///|
/// Flags a view so that it will not be scrapped or recycled.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#ignoreView(android.view.View)>
pub fn[T : @AndroidView.IsView] StaggeredGridLayoutManager::ignore_view(
  self : StaggeredGridLayoutManager,
  view : T,
) -> Unit {
  self.as_recycler_view_layout_manager().ignore_view(view)
}

///|
/// View can be scrapped and recycled again.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#stopIgnoringView(android.view.View)>
pub fn[T : @AndroidView.IsView] StaggeredGridLayoutManager::stop_ignoring_view(
  self : StaggeredGridLayoutManager,
  view : T,
) -> Unit {
  self.as_recycler_view_layout_manager().stop_ignoring_view(view)
}

///|
/// Temporarily detach and scrap all currently attached child views.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#detachAndScrapAttachedViews(androidx.recyclerview.widget.RecyclerView.Recycler)>
pub fn[T : IsRecyclerView_Recycler] StaggeredGridLayoutManager::detach_and_scrap_attached_views(
  self : StaggeredGridLayoutManager,
  recycler : T,
) -> Unit {
  self
  .as_recycler_view_layout_manager()
  .detach_and_scrap_attached_views(recycler)
}

///|
/// Measure a child view using standard measurement policy, taking the padding of the parent RecyclerView and any added item decorations into account.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#measureChild(android.view.View,%20int,%20int)>
pub fn[T : @AndroidView.IsView] StaggeredGridLayoutManager::measure_child(
  self : StaggeredGridLayoutManager,
  child : T,
  width_used : Int32,
  height_used : Int32,
) -> Unit {
  self
  .as_recycler_view_layout_manager()
  .measure_child(child, width_used, height_used)
}

///|
/// In addition to the View Framework's measurement cache, RecyclerView uses its own additional measurement cache for its children to avoid re-measuring them when not necessary.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#isMeasurementCacheEnabled()>
pub fn StaggeredGridLayoutManager::is_measurement_cache_enabled(
  self : StaggeredGridLayoutManager,
) -> Bool {
  self.as_recycler_view_layout_manager().is_measurement_cache_enabled()
}

///|
/// Sets whether RecyclerView should use its own measurement cache for the children.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#setMeasurementCacheEnabled(boolean)>
pub fn StaggeredGridLayoutManager::set_measurement_cache_enabled(
  self : StaggeredGridLayoutManager,
  measurement_cache_enabled : Bool,
) -> Unit {
  self
  .as_recycler_view_layout_manager()
  .set_measurement_cache_enabled(measurement_cache_enabled)
}

///|
/// Measure a child view using standard measurement policy, taking the padding of the parent RecyclerView, any added item decorations and the child margins into account.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#measureChildWithMargins(android.view.View,%20int,%20int)>
pub fn[T : @AndroidView.IsView] StaggeredGridLayoutManager::measure_child_with_margins(
  self : StaggeredGridLayoutManager,
  child : T,
  width_used : Int32,
  height_used : Int32,
) -> Unit {
  self
  .as_recycler_view_layout_manager()
  .measure_child_with_margins(child, width_used, height_used)
}

///|
/// Returns the measured width of the given child, plus the additional size of any insets applied by `ItemDecoration ItemDecorations`.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getDecoratedMeasuredWidth(android.view.View)>
pub fn[T : @AndroidView.IsView] StaggeredGridLayoutManager::get_decorated_measured_width(
  self : StaggeredGridLayoutManager,
  child : T,
) -> Int32 {
  self.as_recycler_view_layout_manager().get_decorated_measured_width(child)
}

///|
/// Returns the measured height of the given child, plus the additional size of any insets applied by `ItemDecoration ItemDecorations`.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getDecoratedMeasuredHeight(android.view.View)>
pub fn[T : @AndroidView.IsView] StaggeredGridLayoutManager::get_decorated_measured_height(
  self : StaggeredGridLayoutManager,
  child : T,
) -> Int32 {
  self.as_recycler_view_layout_manager().get_decorated_measured_height(child)
}

///|
/// Lay out the given child view within the RecyclerView using coordinates that include any current `ItemDecoration ItemDecorations`.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#layoutDecorated(android.view.View,%20int,%20int,%20int,%20int)>
pub fn[T : @AndroidView.IsView] StaggeredGridLayoutManager::layout_decorated(
  self : StaggeredGridLayoutManager,
  child : T,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit {
  self
  .as_recycler_view_layout_manager()
  .layout_decorated(child, left, top, right, bottom)
}

///|
/// Lay out the given child view within the RecyclerView using coordinates that include any current `ItemDecoration ItemDecorations` and margins.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#layoutDecoratedWithMargins(android.view.View,%20int,%20int,%20int,%20int)>
pub fn[T : @AndroidView.IsView] StaggeredGridLayoutManager::layout_decorated_with_margins(
  self : StaggeredGridLayoutManager,
  child : T,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit {
  self
  .as_recycler_view_layout_manager()
  .layout_decorated_with_margins(child, left, top, right, bottom)
}

///|
/// Calculates the bounding box of the View while taking into account its matrix changes (translation, scale etc) with respect to the RecyclerView.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getTransformedBoundingBox(android.view.View,%20boolean,%20android.graphics.Rect)>
pub fn[T0 : @AndroidView.IsView, T2 : @AndroidGraphics.IsRect] StaggeredGridLayoutManager::get_transformed_bounding_box(
  self : StaggeredGridLayoutManager,
  child : T0,
  include_decor_insets : Bool,
  out : T2,
) -> Unit {
  self
  .as_recycler_view_layout_manager()
  .get_transformed_bounding_box(child, include_decor_insets, out)
}

///|
/// Returns the bounds of the view including its decoration and margins.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getDecoratedBoundsWithMargins(android.view.View,%20android.graphics.Rect)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidGraphics.IsRect] StaggeredGridLayoutManager::get_decorated_bounds_with_margins(
  self : StaggeredGridLayoutManager,
  view : T0,
  out_bounds : T1,
) -> Unit {
  self
  .as_recycler_view_layout_manager()
  .get_decorated_bounds_with_margins(view, out_bounds)
}

///|
/// Returns the left edge of the given child view within its parent, offset by any applied `ItemDecoration ItemDecorations`.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getDecoratedLeft(android.view.View)>
pub fn[T : @AndroidView.IsView] StaggeredGridLayoutManager::get_decorated_left(
  self : StaggeredGridLayoutManager,
  child : T,
) -> Int32 {
  self.as_recycler_view_layout_manager().get_decorated_left(child)
}

///|
/// Returns the top edge of the given child view within its parent, offset by any applied `ItemDecoration ItemDecorations`.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getDecoratedTop(android.view.View)>
pub fn[T : @AndroidView.IsView] StaggeredGridLayoutManager::get_decorated_top(
  self : StaggeredGridLayoutManager,
  child : T,
) -> Int32 {
  self.as_recycler_view_layout_manager().get_decorated_top(child)
}

///|
/// Returns the right edge of the given child view within its parent, offset by any applied `ItemDecoration ItemDecorations`.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getDecoratedRight(android.view.View)>
pub fn[T : @AndroidView.IsView] StaggeredGridLayoutManager::get_decorated_right(
  self : StaggeredGridLayoutManager,
  child : T,
) -> Int32 {
  self.as_recycler_view_layout_manager().get_decorated_right(child)
}

///|
/// Returns the bottom edge of the given child view within its parent, offset by any applied `ItemDecoration ItemDecorations`.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getDecoratedBottom(android.view.View)>
pub fn[T : @AndroidView.IsView] StaggeredGridLayoutManager::get_decorated_bottom(
  self : StaggeredGridLayoutManager,
  child : T,
) -> Int32 {
  self.as_recycler_view_layout_manager().get_decorated_bottom(child)
}

///|
/// Calculates the item decor insets applied to the given child and updates the provided Rect instance with the inset values.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#calculateItemDecorationsForChild(android.view.View,%20android.graphics.Rect)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidGraphics.IsRect] StaggeredGridLayoutManager::calculate_item_decorations_for_child(
  self : StaggeredGridLayoutManager,
  child : T0,
  out_rect : T1,
) -> Unit {
  self
  .as_recycler_view_layout_manager()
  .calculate_item_decorations_for_child(child, out_rect)
}

///|
/// Returns the total height of item decorations applied to child's top.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getTopDecorationHeight(android.view.View)>
pub fn[T : @AndroidView.IsView] StaggeredGridLayoutManager::get_top_decoration_height(
  self : StaggeredGridLayoutManager,
  child : T,
) -> Int32 {
  self.as_recycler_view_layout_manager().get_top_decoration_height(child)
}

///|
/// Returns the total height of item decorations applied to child's bottom.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getBottomDecorationHeight(android.view.View)>
pub fn[T : @AndroidView.IsView] StaggeredGridLayoutManager::get_bottom_decoration_height(
  self : StaggeredGridLayoutManager,
  child : T,
) -> Int32 {
  self.as_recycler_view_layout_manager().get_bottom_decoration_height(child)
}

///|
/// Returns the total width of item decorations applied to child's left.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getLeftDecorationWidth(android.view.View)>
pub fn[T : @AndroidView.IsView] StaggeredGridLayoutManager::get_left_decoration_width(
  self : StaggeredGridLayoutManager,
  child : T,
) -> Int32 {
  self.as_recycler_view_layout_manager().get_left_decoration_width(child)
}

///|
/// Returns the total width of item decorations applied to child's right.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getRightDecorationWidth(android.view.View)>
pub fn[T : @AndroidView.IsView] StaggeredGridLayoutManager::get_right_decoration_width(
  self : StaggeredGridLayoutManager,
  child : T,
) -> Int32 {
  self.as_recycler_view_layout_manager().get_right_decoration_width(child)
}

///|
/// This method gives a LayoutManager an opportunity to intercept the initial focus search before the default behavior of `FocusFinder` is used.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#onInterceptFocusSearch(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] StaggeredGridLayoutManager::on_intercept_focus_search(
  self : StaggeredGridLayoutManager,
  focused : T,
  direction : Int32,
) -> @AndroidView.View? {
  self
  .as_recycler_view_layout_manager()
  .on_intercept_focus_search(focused, direction)
}

///|
/// Called when a child of the RecyclerView wants a particular rectangle to be positioned onto the screen.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#requestChildRectangleOnScreen(androidx.recyclerview.widget.RecyclerView,%20android.view.View,%20android.graphics.Rect,%20boolean)>
pub fn[
  T0 : IsRecyclerView,
  T1 : @AndroidView.IsView,
  T2 : @AndroidGraphics.IsRect,
] StaggeredGridLayoutManager::request_child_rectangle_on_screen(
  self : StaggeredGridLayoutManager,
  parent : T0,
  child : T1,
  rect : T2,
  immediate : Bool,
) -> Bool {
  self
  .as_recycler_view_layout_manager()
  .request_child_rectangle_on_screen(parent, child, rect, immediate)
}

///|
/// Requests that the given child of the RecyclerView be positioned onto the screen.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#requestChildRectangleOnScreen(androidx.recyclerview.widget.RecyclerView,%20android.view.View,%20android.graphics.Rect,%20boolean,%20boolean)>
pub fn[
  T0 : IsRecyclerView,
  T1 : @AndroidView.IsView,
  T2 : @AndroidGraphics.IsRect,
] StaggeredGridLayoutManager::request_child_rectangle_on_screen_bool(
  self : StaggeredGridLayoutManager,
  parent : T0,
  child : T1,
  rect : T2,
  immediate : Bool,
  focused_child_visible : Bool,
) -> Bool {
  self
  .as_recycler_view_layout_manager()
  .request_child_rectangle_on_screen_bool(
    parent, child, rect, immediate, focused_child_visible,
  )
}

///|
/// Returns whether the given child view is partially or fully visible within the padded bounded area of RecyclerView, depending on the input parameters.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#isViewPartiallyVisible(android.view.View,%20boolean,%20boolean)>
pub fn[T : @AndroidView.IsView] StaggeredGridLayoutManager::is_view_partially_visible(
  self : StaggeredGridLayoutManager,
  child : T,
  completely_visible : Bool,
  accept_end_point_inclusion : Bool,
) -> Bool {
  self
  .as_recycler_view_layout_manager()
  .is_view_partially_visible(
    child, completely_visible, accept_end_point_inclusion,
  )
}

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#onRequestChildFocus(androidx.recyclerview.widget.RecyclerView,%20android.view.View,%20android.view.View)>
pub fn[T0 : IsRecyclerView, T1 : @AndroidView.IsView, T2 : @AndroidView.IsView] StaggeredGridLayoutManager::on_request_child_focus(
  self : StaggeredGridLayoutManager,
  parent : T0,
  child : T1,
  focused : T2?,
) -> Bool {
  self
  .as_recycler_view_layout_manager()
  .on_request_child_focus(parent, child, focused)
}

///|
/// Called when a descendant view of the RecyclerView requests focus.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#onRequestChildFocus(androidx.recyclerview.widget.RecyclerView,%20androidx.recyclerview.widget.RecyclerView.State,%20android.view.View,%20android.view.View)>
pub fn[
  T0 : IsRecyclerView,
  T1 : IsRecyclerView_State,
  T2 : @AndroidView.IsView,
  T3 : @AndroidView.IsView,
] StaggeredGridLayoutManager::on_request_child_focus_state_view_view(
  self : StaggeredGridLayoutManager,
  parent : T0,
  state : T1,
  child : T2,
  focused : T3?,
) -> Bool {
  self
  .as_recycler_view_layout_manager()
  .on_request_child_focus_state_view_view(parent, state, child, focused)
}

///|
/// Called to populate focusable views within the RecyclerView.
/// signature: (Landroidx/recyclerview/widget/RecyclerView;Ljava/util/ArrayList<Landroid/view/View;>;II)Z
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#onAddFocusables(androidx.recyclerview.widget.RecyclerView,%20java.util.ArrayList,%20int,%20int)>
pub fn[T0 : IsRecyclerView, T1 : @JavaUtil.IsArrayList] StaggeredGridLayoutManager::on_add_focusables(
  self : StaggeredGridLayoutManager,
  recycler_view : T0,
  views : T1,
  direction : Int32,
  focusable_mode : Int32,
) -> Bool {
  self
  .as_recycler_view_layout_manager()
  .on_add_focusables(recycler_view, views, direction, focusable_mode)
}

///|
/// Called when items have been changed in the adapter.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#onItemsUpdated(androidx.recyclerview.widget.RecyclerView,%20int,%20int)>
pub fn[T : IsRecyclerView] StaggeredGridLayoutManager::on_items_updated(
  self : StaggeredGridLayoutManager,
  recycler_view : T,
  position_start : Int32,
  item_count : Int32,
) -> Unit {
  self
  .as_recycler_view_layout_manager()
  .on_items_updated(recycler_view, position_start, item_count)
}

///|
/// Measure the attached RecyclerView.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#onMeasure(androidx.recyclerview.widget.RecyclerView.Recycler,%20androidx.recyclerview.widget.RecyclerView.State,%20int,%20int)>
pub fn[T0 : IsRecyclerView_Recycler, T1 : IsRecyclerView_State] StaggeredGridLayoutManager::on_measure(
  self : StaggeredGridLayoutManager,
  recycler : T0,
  state : T1,
  width_spec : Int32,
  height_spec : Int32,
) -> Unit {
  self
  .as_recycler_view_layout_manager()
  .on_measure(recycler, state, width_spec, height_spec)
}

///|
/// `View#setMeasuredDimension(int, int) Set the measured dimensions` of the host RecyclerView.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#setMeasuredDimension(int,%20int)>
pub fn StaggeredGridLayoutManager::set_measured_dimension(
  self : StaggeredGridLayoutManager,
  width_size : Int32,
  height_size : Int32,
) -> Unit {
  self
  .as_recycler_view_layout_manager()
  .set_measured_dimension(width_size, height_size)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getMinimumWidth()>
pub fn StaggeredGridLayoutManager::minimum_width(
  self : StaggeredGridLayoutManager,
) -> Int32 {
  self.as_recycler_view_layout_manager().minimum_width()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getMinimumHeight()>
pub fn StaggeredGridLayoutManager::minimum_height(
  self : StaggeredGridLayoutManager,
) -> Int32 {
  self.as_recycler_view_layout_manager().minimum_height()
}

///|
/// Removes all views and recycles them using the given recycler.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#removeAndRecycleAllViews(androidx.recyclerview.widget.RecyclerView.Recycler)>
pub fn[T : IsRecyclerView_Recycler] StaggeredGridLayoutManager::remove_and_recycle_all_views(
  self : StaggeredGridLayoutManager,
  recycler : T,
) -> Unit {
  self.as_recycler_view_layout_manager().remove_and_recycle_all_views(recycler)
}

///|
/// Called by the accessibility delegate to initialize an accessibility event.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#onInitializeAccessibilityEvent(androidx.recyclerview.widget.RecyclerView.Recycler,%20androidx.recyclerview.widget.RecyclerView.State,%20android.view.accessibility.AccessibilityEvent)>
pub fn[
  T0 : IsRecyclerView_Recycler,
  T1 : IsRecyclerView_State,
  T2 : @AndroidViewAccessibility.IsAccessibilityEvent,
] StaggeredGridLayoutManager::on_initialize_accessibility_event_recycler_state_accessibility_event(
  self : StaggeredGridLayoutManager,
  recycler : T0,
  state : T1,
  event : T2,
) -> Unit {
  self
  .as_recycler_view_layout_manager()
  .on_initialize_accessibility_event_recycler_state_accessibility_event(
    recycler, state, event,
  )
}

///|
/// A LayoutManager can call this method to force RecyclerView to run simple animations in the next layout pass, even if there is not any trigger to do so.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#requestSimpleAnimationsInNextLayout()>
pub fn StaggeredGridLayoutManager::request_simple_animations_in_next_layout(
  self : StaggeredGridLayoutManager,
) -> Unit {
  self
  .as_recycler_view_layout_manager()
  .request_simple_animations_in_next_layout()
}

///|
/// Returns the selection mode for accessibility.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getSelectionModeForAccessibility(androidx.recyclerview.widget.RecyclerView.Recycler,%20androidx.recyclerview.widget.RecyclerView.State)>
pub fn[T0 : IsRecyclerView_Recycler, T1 : IsRecyclerView_State] StaggeredGridLayoutManager::get_selection_mode_for_accessibility(
  self : StaggeredGridLayoutManager,
  recycler : T0,
  state : T1,
) -> Int32 {
  self
  .as_recycler_view_layout_manager()
  .get_selection_mode_for_accessibility(recycler, state)
}

///|
/// Returns whether layout is hierarchical or not to be used for accessibility.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#isLayoutHierarchical(androidx.recyclerview.widget.RecyclerView.Recycler,%20androidx.recyclerview.widget.RecyclerView.State)>
pub fn[T0 : IsRecyclerView_Recycler, T1 : IsRecyclerView_State] StaggeredGridLayoutManager::is_layout_hierarchical(
  self : StaggeredGridLayoutManager,
  recycler : T0,
  state : T1,
) -> Bool {
  self.as_recycler_view_layout_manager().is_layout_hierarchical(recycler, state)
}

///|
/// Called by AccessibilityDelegate when an action is requested from the RecyclerView.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#performAccessibilityAction(androidx.recyclerview.widget.RecyclerView.Recycler,%20androidx.recyclerview.widget.RecyclerView.State,%20int,%20android.os.Bundle)>
pub fn[
  T0 : IsRecyclerView_Recycler,
  T1 : IsRecyclerView_State,
  T3 : @AndroidOs.IsBundle,
] StaggeredGridLayoutManager::perform_accessibility_action(
  self : StaggeredGridLayoutManager,
  recycler : T0,
  state : T1,
  action : Int32,
  args_ : T3?,
) -> Bool {
  self
  .as_recycler_view_layout_manager()
  .perform_accessibility_action(recycler, state, action, args_)
}

///|
/// Called by AccessibilityDelegate when an accessibility action is requested on one of the children of LayoutManager.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#performAccessibilityActionForItem(androidx.recyclerview.widget.RecyclerView.Recycler,%20androidx.recyclerview.widget.RecyclerView.State,%20android.view.View,%20int,%20android.os.Bundle)>
pub fn[
  T0 : IsRecyclerView_Recycler,
  T1 : IsRecyclerView_State,
  T2 : @AndroidView.IsView,
  T4 : @AndroidOs.IsBundle,
] StaggeredGridLayoutManager::perform_accessibility_action_for_item(
  self : StaggeredGridLayoutManager,
  recycler : T0,
  state : T1,
  view : T2,
  action : Int32,
  args_ : T4?,
) -> Bool {
  self
  .as_recycler_view_layout_manager()
  .perform_accessibility_action_for_item(recycler, state, view, action, args_)
}
