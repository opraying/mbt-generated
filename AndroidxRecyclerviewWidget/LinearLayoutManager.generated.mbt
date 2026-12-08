///|
/// A `RecyclerView.LayoutManager` implementation which provides similar functionality to `android.widget.ListView`.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager>
/// java: androidx.recyclerview.widget.LinearLayoutManager
pub struct LinearLayoutManager(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LinearLayoutManager with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LinearLayoutManager with fn from_jobject(
  obj,
) {
  LinearLayoutManager(obj)
}

///|
pub impl @JniRuntime.JavaObject for LinearLayoutManager with fn static_class_name() {
  Some(b"androidx/recyclerview/widget/LinearLayoutManager")
}

///|
pub impl Eq for LinearLayoutManager with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LinearLayoutManager with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LinearLayoutManager with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LinearLayoutManager with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LinearLayoutManager with Eq::{equal, not_equal}

///|
pub extend LinearLayoutManager with Hash::{hash_combine, hash}

///|
pub extend LinearLayoutManager with Show::{output, to_string}

///|
pub impl @debug.Debug for LinearLayoutManager with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LinearLayoutManager",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LinearLayoutManager with @debug.Debug::{to_repr}

///|
pub(open) trait IsLinearLayoutManager {
  fn as_linear_layout_manager(Self) -> LinearLayoutManager
}

///|
pub impl IsLinearLayoutManager for LinearLayoutManager with fn as_linear_layout_manager(
  self,
) {
  self
}

///|
pub extend LinearLayoutManager with IsLinearLayoutManager::{
  as_linear_layout_manager,
}

///|
pub impl IsItemTouchHelper_ViewDropHandler for LinearLayoutManager with fn as_item_touch_helper_view_drop_handler(
  self,
) {
  ItemTouchHelper_ViewDropHandler::from_jobject(self.0)
}

///|
pub extend LinearLayoutManager with IsItemTouchHelper_ViewDropHandler::{
  as_item_touch_helper_view_drop_handler,
}

///|
pub impl IsRecyclerView_LayoutManager for LinearLayoutManager with fn as_recycler_view_layout_manager(
  self,
) {
  RecyclerView_LayoutManager::from_jobject(self.0)
}

///|
pub extend LinearLayoutManager with IsRecyclerView_LayoutManager::{
  as_recycler_view_layout_manager,
}

///|
pub impl IsRecyclerView_SmoothScroller_ScrollVectorProvider for LinearLayoutManager with fn as_recycler_view_smooth_scroller_scroll_vector_provider(
  self,
) {
  RecyclerView_SmoothScroller_ScrollVectorProvider::from_jobject(self.0)
}

///|
pub extend LinearLayoutManager with IsRecyclerView_SmoothScroller_ScrollVectorProvider::{
  as_recycler_view_smooth_scroller_scroll_vector_provider,
}

///|
pub impl @JavaLang.IsObject for LinearLayoutManager with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LinearLayoutManager with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager#HORIZONTAL>
pub const LinearLayoutManager_HORIZONTAL : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager#INVALID_OFFSET>
pub const LinearLayoutManager_INVALID_OFFSET : Int32 = -2147483648

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager#VERTICAL>
pub const LinearLayoutManager_VERTICAL : Int32 = 1

///|
let m_linear_layout_manager__assert_not_in_layout_or_scroll : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/LinearLayoutManager", b"assertNotInLayoutOrScroll",
  b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager#assertNotInLayoutOrScroll(java.lang.String)>
pub fn LinearLayoutManager::assert_not_in_layout_or_scroll(
  self : LinearLayoutManager,
  message : String,
) -> Unit {
  let args = m_linear_layout_manager__assert_not_in_layout_or_scroll.borrow_args(
    1,
  )
  args.set_string(0, message)
  m_linear_layout_manager__assert_not_in_layout_or_scroll.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_linear_layout_manager__assert_not_in_layout_or_scroll.release_args()
}

///|
let m_linear_layout_manager__calculate_extra_layout_space : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/LinearLayoutManager", b"calculateExtraLayoutSpace",
  b"(Landroidx/recyclerview/widget/RecyclerView$State;[I)V", false,
)

///|
/// Calculates the amount of extra space (in pixels) that should be laid out by LinearLayoutManager} and stores the result in `extraLayoutSpace`.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager#calculateExtraLayoutSpace(androidx.recyclerview.widget.RecyclerView.State,%20int[])>
pub fn[T : IsRecyclerView_State] LinearLayoutManager::calculate_extra_layout_space(
  self : LinearLayoutManager,
  state : T,
  extra_layout_space : @JniRuntime.JIntArray,
) -> Unit {
  m_linear_layout_manager__calculate_extra_layout_space.invoke_void_obj_obj(
    self.0,
    state.as_recycler_view_state().as_jobject(),
    extra_layout_space.as_jobject(),
  )
}

///|
let m_linear_layout_manager__can_scroll_horizontally : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/LinearLayoutManager", b"canScrollHorizontally",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager#canScrollHorizontally()>
pub fn LinearLayoutManager::can_scroll_horizontally(
  self : LinearLayoutManager,
) -> Bool {
  let value = m_linear_layout_manager__can_scroll_horizontally.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_linear_layout_manager__can_scroll_vertically : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/LinearLayoutManager", b"canScrollVertically", b"()Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager#canScrollVertically()>
pub fn LinearLayoutManager::can_scroll_vertically(
  self : LinearLayoutManager,
) -> Bool {
  let value = m_linear_layout_manager__can_scroll_vertically.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_linear_layout_manager__collect_adjacent_prefetch_positions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/LinearLayoutManager", b"collectAdjacentPrefetchPositions",
  b"(IILandroidx/recyclerview/widget/RecyclerView$State;Landroidx/recyclerview/widget/RecyclerView$LayoutManager$LayoutPrefetchRegistry;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager#collectAdjacentPrefetchPositions(int,%20int,%20androidx.recyclerview.widget.RecyclerView.State,%20androidx.recyclerview.widget.RecyclerView.LayoutManager.LayoutPrefetchRegistry)>
pub fn[
  T2 : IsRecyclerView_State,
  T3 : IsRecyclerView_LayoutManager_LayoutPrefetchRegistry,
] LinearLayoutManager::collect_adjacent_prefetch_positions(
  self : LinearLayoutManager,
  dx : Int32,
  dy : Int32,
  state : T2,
  layout_prefetch_registry : T3,
) -> Unit {
  let args = m_linear_layout_manager__collect_adjacent_prefetch_positions.borrow_args(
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
  m_linear_layout_manager__collect_adjacent_prefetch_positions.invoke_void(
    self.0,
    args,
  )
  m_linear_layout_manager__collect_adjacent_prefetch_positions.release_args()
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
}

///|
let m_linear_layout_manager__collect_initial_prefetch_positions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/LinearLayoutManager", b"collectInitialPrefetchPositions",
  b"(ILandroidx/recyclerview/widget/RecyclerView$LayoutManager$LayoutPrefetchRegistry;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager#collectInitialPrefetchPositions(int,%20androidx.recyclerview.widget.RecyclerView.LayoutManager.LayoutPrefetchRegistry)>
pub fn[T : IsRecyclerView_LayoutManager_LayoutPrefetchRegistry] LinearLayoutManager::collect_initial_prefetch_positions(
  self : LinearLayoutManager,
  adapter_item_count : Int32,
  layout_prefetch_registry : T,
) -> Unit {
  m_linear_layout_manager__collect_initial_prefetch_positions.invoke_void_i32_obj(
    self.0,
    adapter_item_count,
    layout_prefetch_registry
    .as_recycler_view_layout_manager_layout_prefetch_registry()
    .as_jobject(),
  )
}

///|
let m_linear_layout_manager__compute_horizontal_scroll_extent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/LinearLayoutManager", b"computeHorizontalScrollExtent",
  b"(Landroidx/recyclerview/widget/RecyclerView$State;)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager#computeHorizontalScrollExtent(androidx.recyclerview.widget.RecyclerView.State)>
pub fn[T : IsRecyclerView_State] LinearLayoutManager::compute_horizontal_scroll_extent(
  self : LinearLayoutManager,
  state : T,
) -> Int32 {
  let value = m_linear_layout_manager__compute_horizontal_scroll_extent.invoke_i32_obj(
    self.0,
    state.as_recycler_view_state().as_jobject(),
  )
  value
}

///|
let m_linear_layout_manager__compute_horizontal_scroll_offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/LinearLayoutManager", b"computeHorizontalScrollOffset",
  b"(Landroidx/recyclerview/widget/RecyclerView$State;)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager#computeHorizontalScrollOffset(androidx.recyclerview.widget.RecyclerView.State)>
pub fn[T : IsRecyclerView_State] LinearLayoutManager::compute_horizontal_scroll_offset(
  self : LinearLayoutManager,
  state : T,
) -> Int32 {
  let value = m_linear_layout_manager__compute_horizontal_scroll_offset.invoke_i32_obj(
    self.0,
    state.as_recycler_view_state().as_jobject(),
  )
  value
}

///|
let m_linear_layout_manager__compute_horizontal_scroll_range : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/LinearLayoutManager", b"computeHorizontalScrollRange",
  b"(Landroidx/recyclerview/widget/RecyclerView$State;)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager#computeHorizontalScrollRange(androidx.recyclerview.widget.RecyclerView.State)>
pub fn[T : IsRecyclerView_State] LinearLayoutManager::compute_horizontal_scroll_range(
  self : LinearLayoutManager,
  state : T,
) -> Int32 {
  let value = m_linear_layout_manager__compute_horizontal_scroll_range.invoke_i32_obj(
    self.0,
    state.as_recycler_view_state().as_jobject(),
  )
  value
}

///|
let m_linear_layout_manager__compute_scroll_vector_for_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/LinearLayoutManager", b"computeScrollVectorForPosition",
  b"(I)Landroid/graphics/PointF;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager#computeScrollVectorForPosition(int)>
pub fn LinearLayoutManager::compute_scroll_vector_for_position(
  self : LinearLayoutManager,
  target_position : Int32,
) -> @AndroidGraphics.PointF? {
  let value = m_linear_layout_manager__compute_scroll_vector_for_position.invoke_obj_i32(
    self.0,
    target_position,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.PointF::from_jobject(obj))
  }
}

///|
let m_linear_layout_manager__compute_vertical_scroll_extent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/LinearLayoutManager", b"computeVerticalScrollExtent",
  b"(Landroidx/recyclerview/widget/RecyclerView$State;)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager#computeVerticalScrollExtent(androidx.recyclerview.widget.RecyclerView.State)>
pub fn[T : IsRecyclerView_State] LinearLayoutManager::compute_vertical_scroll_extent(
  self : LinearLayoutManager,
  state : T,
) -> Int32 {
  let value = m_linear_layout_manager__compute_vertical_scroll_extent.invoke_i32_obj(
    self.0,
    state.as_recycler_view_state().as_jobject(),
  )
  value
}

///|
let m_linear_layout_manager__compute_vertical_scroll_offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/LinearLayoutManager", b"computeVerticalScrollOffset",
  b"(Landroidx/recyclerview/widget/RecyclerView$State;)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager#computeVerticalScrollOffset(androidx.recyclerview.widget.RecyclerView.State)>
pub fn[T : IsRecyclerView_State] LinearLayoutManager::compute_vertical_scroll_offset(
  self : LinearLayoutManager,
  state : T,
) -> Int32 {
  let value = m_linear_layout_manager__compute_vertical_scroll_offset.invoke_i32_obj(
    self.0,
    state.as_recycler_view_state().as_jobject(),
  )
  value
}

///|
let m_linear_layout_manager__compute_vertical_scroll_range : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/LinearLayoutManager", b"computeVerticalScrollRange",
  b"(Landroidx/recyclerview/widget/RecyclerView$State;)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager#computeVerticalScrollRange(androidx.recyclerview.widget.RecyclerView.State)>
pub fn[T : IsRecyclerView_State] LinearLayoutManager::compute_vertical_scroll_range(
  self : LinearLayoutManager,
  state : T,
) -> Int32 {
  let value = m_linear_layout_manager__compute_vertical_scroll_range.invoke_i32_obj(
    self.0,
    state.as_recycler_view_state().as_jobject(),
  )
  value
}

///|
let m_linear_layout_manager__find_first_completely_visible_item_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/LinearLayoutManager", b"findFirstCompletelyVisibleItemPosition",
  b"()I", false,
)

///|
/// Returns the adapter position of the first fully visible view.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager#findFirstCompletelyVisibleItemPosition()>
pub fn LinearLayoutManager::find_first_completely_visible_item_position(
  self : LinearLayoutManager,
) -> Int32 {
  let value = m_linear_layout_manager__find_first_completely_visible_item_position.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_linear_layout_manager__find_first_visible_item_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/LinearLayoutManager", b"findFirstVisibleItemPosition",
  b"()I", false,
)

///|
/// Returns the adapter position of the first visible view.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager#findFirstVisibleItemPosition()>
pub fn LinearLayoutManager::find_first_visible_item_position(
  self : LinearLayoutManager,
) -> Int32 {
  let value = m_linear_layout_manager__find_first_visible_item_position.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_linear_layout_manager__find_last_completely_visible_item_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/LinearLayoutManager", b"findLastCompletelyVisibleItemPosition",
  b"()I", false,
)

///|
/// Returns the adapter position of the last fully visible view.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager#findLastCompletelyVisibleItemPosition()>
pub fn LinearLayoutManager::find_last_completely_visible_item_position(
  self : LinearLayoutManager,
) -> Int32 {
  let value = m_linear_layout_manager__find_last_completely_visible_item_position.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_linear_layout_manager__find_last_visible_item_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/LinearLayoutManager", b"findLastVisibleItemPosition",
  b"()I", false,
)

///|
/// Returns the adapter position of the last visible view.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager#findLastVisibleItemPosition()>
pub fn LinearLayoutManager::find_last_visible_item_position(
  self : LinearLayoutManager,
) -> Int32 {
  let value = m_linear_layout_manager__find_last_visible_item_position.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_linear_layout_manager__find_view_by_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/LinearLayoutManager", b"findViewByPosition", b"(I)Landroid/view/View;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager#findViewByPosition(int)>
pub fn LinearLayoutManager::find_view_by_position(
  self : LinearLayoutManager,
  position : Int32,
) -> @AndroidView.View? {
  let value = m_linear_layout_manager__find_view_by_position.invoke_obj_i32(
    self.0,
    position,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
let m_linear_layout_manager__generate_default_layout_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/LinearLayoutManager", b"generateDefaultLayoutParams",
  b"()Landroidx/recyclerview/widget/RecyclerView$LayoutParams;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager#generateDefaultLayoutParams()>
pub fn LinearLayoutManager::generate_default_layout_params(
  self : LinearLayoutManager,
) -> RecyclerView_LayoutParams? {
  let value = m_linear_layout_manager__generate_default_layout_params.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(RecyclerView_LayoutParams::from_jobject(obj))
  }
}

///|
let m_linear_layout_manager__get_extra_layout_space : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/LinearLayoutManager", b"getExtraLayoutSpace", b"(Landroidx/recyclerview/widget/RecyclerView$State;)I",
  false,
)

///|
/// Returns the amount of extra space that should be laid out by LayoutManager.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager#getExtraLayoutSpace(androidx.recyclerview.widget.RecyclerView.State)>
pub fn[T : IsRecyclerView_State] LinearLayoutManager::get_extra_layout_space(
  self : LinearLayoutManager,
  state : T,
) -> Int32 {
  let value = m_linear_layout_manager__get_extra_layout_space.invoke_i32_obj(
    self.0,
    state.as_recycler_view_state().as_jobject(),
  )
  value
}

///|
let m_linear_layout_manager__initial_prefetch_item_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/LinearLayoutManager", b"getInitialPrefetchItemCount",
  b"()I", false,
)

///|
/// Gets the number of items to prefetch in `#collectInitialPrefetchPositions(int, LayoutPrefetchRegistry)`, which defines how many inner items should be prefetched when this LayoutManager's
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager#getInitialPrefetchItemCount()>
pub fn LinearLayoutManager::initial_prefetch_item_count(
  self : LinearLayoutManager,
) -> Int32 {
  let value = m_linear_layout_manager__initial_prefetch_item_count.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_linear_layout_manager__is_auto_measure_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/LinearLayoutManager", b"isAutoMeasureEnabled", b"()Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager#isAutoMeasureEnabled()>
pub fn LinearLayoutManager::is_auto_measure_enabled(
  self : LinearLayoutManager,
) -> Bool {
  let value = m_linear_layout_manager__is_auto_measure_enabled.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_linear_layout_manager__is_layout_reversed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/LinearLayoutManager", b"isLayoutReversed", b"()Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager#isLayoutReversed()>
pub fn LinearLayoutManager::is_layout_reversed(
  self : LinearLayoutManager,
) -> Bool {
  let value = m_linear_layout_manager__is_layout_reversed.invoke_bool_0(self.0)
  value
}

///|
let m_linear_layout_manager__is_layout_rtl : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/LinearLayoutManager", b"isLayoutRTL", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager#isLayoutRTL()>
pub fn LinearLayoutManager::is_layout_rtl(self : LinearLayoutManager) -> Bool {
  let value = m_linear_layout_manager__is_layout_rtl.invoke_bool_0(self.0)
  value
}

///|
let m_linear_layout_manager__is_smooth_scrollbar_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/LinearLayoutManager", b"isSmoothScrollbarEnabled",
  b"()Z", false,
)

///|
/// Returns the current state of the smooth scrollbar feature.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager#isSmoothScrollbarEnabled()>
pub fn LinearLayoutManager::is_smooth_scrollbar_enabled(
  self : LinearLayoutManager,
) -> Bool {
  let value = m_linear_layout_manager__is_smooth_scrollbar_enabled.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_linear_layout_manager__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/LinearLayoutManager", b"<init>", b"(Landroid/content/Context;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager#LinearLayoutManager(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] LinearLayoutManager::new(
  context : T,
) -> LinearLayoutManager {
  let made = m_linear_layout_manager__new.invoke_new_obj(
    context.as_context().as_jobject(),
  )
  match made {
    Some(obj) => LinearLayoutManager::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LinearLayoutManager::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_linear_layout_manager__new_attribute_set_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/LinearLayoutManager", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;II)V",
  false,
)

///|
/// Constructor used when layout manager is set in XML by RecyclerView attribute "layoutManager".
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager#LinearLayoutManager(android.content.Context,%20android.util.AttributeSet,%20int,%20int)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] LinearLayoutManager::new_attribute_set_int_int(
  context : T0,
  attrs : T1,
  def_style_attr : Int32,
  def_style_res : Int32,
) -> LinearLayoutManager {
  let args = m_linear_layout_manager__new_attribute_set_int_int.borrow_args(4)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = attrs.as_attribute_set().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, def_style_attr)
  args.set_i32(3, def_style_res)
  let made = m_linear_layout_manager__new_attribute_set_int_int.invoke_new(args)
  m_linear_layout_manager__new_attribute_set_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => LinearLayoutManager::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LinearLayoutManager::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_linear_layout_manager__new_int_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/LinearLayoutManager", b"<init>", b"(Landroid/content/Context;IZ)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager#LinearLayoutManager(android.content.Context,%20int,%20boolean)>
pub fn[T : @AndroidContent.IsContext] LinearLayoutManager::new_int_bool(
  context : T,
  orientation : Int32,
  reverse_layout : Bool,
) -> LinearLayoutManager {
  let args = m_linear_layout_manager__new_int_bool.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, orientation)
  args.set_bool(2, reverse_layout)
  let made = m_linear_layout_manager__new_int_bool.invoke_new(args)
  m_linear_layout_manager__new_int_bool.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => LinearLayoutManager::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LinearLayoutManager::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_linear_layout_manager__on_detached_from_window_recycler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/LinearLayoutManager", b"onDetachedFromWindow", b"(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$Recycler;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager#onDetachedFromWindow(androidx.recyclerview.widget.RecyclerView,%20androidx.recyclerview.widget.RecyclerView.Recycler)>
pub fn[T0 : IsRecyclerView, T1 : IsRecyclerView_Recycler] LinearLayoutManager::on_detached_from_window_recycler(
  self : LinearLayoutManager,
  view : T0,
  recycler : T1,
) -> Unit {
  m_linear_layout_manager__on_detached_from_window_recycler.invoke_void_obj_obj(
    self.0,
    view.as_recycler_view().as_jobject(),
    recycler.as_recycler_view_recycler().as_jobject(),
  )
}

///|
let m_linear_layout_manager__on_focus_search_failed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/LinearLayoutManager", b"onFocusSearchFailed", b"(Landroid/view/View;ILandroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;)Landroid/view/View;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager#onFocusSearchFailed(android.view.View,%20int,%20androidx.recyclerview.widget.RecyclerView.Recycler,%20androidx.recyclerview.widget.RecyclerView.State)>
pub fn[
  T0 : @AndroidView.IsView,
  T2 : IsRecyclerView_Recycler,
  T3 : IsRecyclerView_State,
] LinearLayoutManager::on_focus_search_failed(
  self : LinearLayoutManager,
  focused : T0,
  direction : Int32,
  recycler : T2,
  state : T3,
) -> @AndroidView.View? {
  let args = m_linear_layout_manager__on_focus_search_failed.borrow_args(4)
  let held0 = focused.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, direction)
  let held2 = recycler.as_recycler_view_recycler().as_jobject()
  args.set_obj(2, held2)
  let held3 = state.as_recycler_view_state().as_jobject()
  args.set_obj(3, held3)
  let value = m_linear_layout_manager__on_focus_search_failed.invoke_obj(
    self.0,
    args,
  )
  m_linear_layout_manager__on_focus_search_failed.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
let m_linear_layout_manager__on_initialize_accessibility_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/LinearLayoutManager", b"onInitializeAccessibilityEvent",
  b"(Landroid/view/accessibility/AccessibilityEvent;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager#onInitializeAccessibilityEvent(android.view.accessibility.AccessibilityEvent)>
pub fn[T : @AndroidViewAccessibility.IsAccessibilityEvent] LinearLayoutManager::on_initialize_accessibility_event(
  self : LinearLayoutManager,
  event : T,
) -> Unit {
  m_linear_layout_manager__on_initialize_accessibility_event.invoke_void_obj(
    self.0,
    event.as_accessibility_event().as_jobject(),
  )
}

///|
let m_linear_layout_manager__on_initialize_accessibility_node_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/LinearLayoutManager", b"onInitializeAccessibilityNodeInfo",
  b"(Landroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager#onInitializeAccessibilityNodeInfo(androidx.recyclerview.widget.RecyclerView.Recycler,%20androidx.recyclerview.widget.RecyclerView.State,%20androidx.core.view.accessibility.AccessibilityNodeInfoCompat)>
pub fn[
  T0 : IsRecyclerView_Recycler,
  T1 : IsRecyclerView_State,
  T2 : @AndroidxCoreViewAccessibility.IsAccessibilityNodeInfoCompat,
] LinearLayoutManager::on_initialize_accessibility_node_info(
  self : LinearLayoutManager,
  recycler : T0,
  state : T1,
  info : T2,
) -> Unit {
  let args = m_linear_layout_manager__on_initialize_accessibility_node_info.borrow_args(
    3,
  )
  let held0 = recycler.as_recycler_view_recycler().as_jobject()
  args.set_obj(0, held0)
  let held1 = state.as_recycler_view_state().as_jobject()
  args.set_obj(1, held1)
  let held2 = info.as_accessibility_node_info_compat().as_jobject()
  args.set_obj(2, held2)
  m_linear_layout_manager__on_initialize_accessibility_node_info.invoke_void(
    self.0,
    args,
  )
  m_linear_layout_manager__on_initialize_accessibility_node_info.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_linear_layout_manager__on_layout_children : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/LinearLayoutManager", b"onLayoutChildren", b"(Landroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager#onLayoutChildren(androidx.recyclerview.widget.RecyclerView.Recycler,%20androidx.recyclerview.widget.RecyclerView.State)>
pub fn[T0 : IsRecyclerView_Recycler, T1 : IsRecyclerView_State] LinearLayoutManager::on_layout_children(
  self : LinearLayoutManager,
  recycler : T0,
  state : T1,
) -> Unit {
  m_linear_layout_manager__on_layout_children.invoke_void_obj_obj(
    self.0,
    recycler.as_recycler_view_recycler().as_jobject(),
    state.as_recycler_view_state().as_jobject(),
  )
}

///|
let m_linear_layout_manager__on_layout_completed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/LinearLayoutManager", b"onLayoutCompleted", b"(Landroidx/recyclerview/widget/RecyclerView$State;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager#onLayoutCompleted(androidx.recyclerview.widget.RecyclerView.State)>
pub fn[T : IsRecyclerView_State] LinearLayoutManager::on_layout_completed(
  self : LinearLayoutManager,
  state : T,
) -> Unit {
  m_linear_layout_manager__on_layout_completed.invoke_void_obj(
    self.0,
    state.as_recycler_view_state().as_jobject(),
  )
}

///|
let m_linear_layout_manager__on_restore_instance_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/LinearLayoutManager", b"onRestoreInstanceState",
  b"(Landroid/os/Parcelable;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager#onRestoreInstanceState(android.os.Parcelable)>
pub fn[T : @AndroidOs.IsParcelable] LinearLayoutManager::on_restore_instance_state(
  self : LinearLayoutManager,
  state : T,
) -> Unit {
  m_linear_layout_manager__on_restore_instance_state.invoke_void_obj(
    self.0,
    state.as_parcelable().as_jobject(),
  )
}

///|
let m_linear_layout_manager__on_save_instance_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/LinearLayoutManager", b"onSaveInstanceState", b"()Landroid/os/Parcelable;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager#onSaveInstanceState()>
pub fn LinearLayoutManager::on_save_instance_state(
  self : LinearLayoutManager,
) -> @AndroidOs.Parcelable? {
  let value = m_linear_layout_manager__on_save_instance_state.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Parcelable::from_jobject(obj))
  }
}

///|
let m_linear_layout_manager__orientation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/LinearLayoutManager", b"getOrientation", b"()I",
  false,
)

///|
/// Returns the current orientation of the layout.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager#getOrientation()>
pub fn LinearLayoutManager::orientation(self : LinearLayoutManager) -> Int32 {
  let value = m_linear_layout_manager__orientation.invoke_i32_0(self.0)
  value
}

///|
let m_linear_layout_manager__prepare_for_drop : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/LinearLayoutManager", b"prepareForDrop", b"(Landroid/view/View;Landroid/view/View;II)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager#prepareForDrop(android.view.View,%20android.view.View,%20int,%20int)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsView] LinearLayoutManager::prepare_for_drop(
  self : LinearLayoutManager,
  view : T0,
  target : T1,
  x : Int32,
  y : Int32,
) -> Unit {
  let args = m_linear_layout_manager__prepare_for_drop.borrow_args(4)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = target.as_view().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, x)
  args.set_i32(3, y)
  m_linear_layout_manager__prepare_for_drop.invoke_void(self.0, args)
  m_linear_layout_manager__prepare_for_drop.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_linear_layout_manager__recycle_children_on_detach : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/LinearLayoutManager", b"getRecycleChildrenOnDetach",
  b"()Z", false,
)

///|
/// Returns whether LayoutManager will recycle its children when it is detached from RecyclerView.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager#getRecycleChildrenOnDetach()>
pub fn LinearLayoutManager::recycle_children_on_detach(
  self : LinearLayoutManager,
) -> Bool {
  let value = m_linear_layout_manager__recycle_children_on_detach.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_linear_layout_manager__reverse_layout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/LinearLayoutManager", b"getReverseLayout", b"()Z",
  false,
)

///|
/// Returns if views are laid out from the opposite direction of the layout.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager#getReverseLayout()>
pub fn LinearLayoutManager::reverse_layout(self : LinearLayoutManager) -> Bool {
  let value = m_linear_layout_manager__reverse_layout.invoke_bool_0(self.0)
  value
}

///|
let m_linear_layout_manager__scroll_horizontally_by : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/LinearLayoutManager", b"scrollHorizontallyBy", b"(ILandroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager#scrollHorizontallyBy(int,%20androidx.recyclerview.widget.RecyclerView.Recycler,%20androidx.recyclerview.widget.RecyclerView.State)>
pub fn[T1 : IsRecyclerView_Recycler, T2 : IsRecyclerView_State] LinearLayoutManager::scroll_horizontally_by(
  self : LinearLayoutManager,
  dx : Int32,
  recycler : T1,
  state : T2,
) -> Int32 {
  let args = m_linear_layout_manager__scroll_horizontally_by.borrow_args(3)
  args.set_i32(0, dx)
  let held1 = recycler.as_recycler_view_recycler().as_jobject()
  args.set_obj(1, held1)
  let held2 = state.as_recycler_view_state().as_jobject()
  args.set_obj(2, held2)
  let value = m_linear_layout_manager__scroll_horizontally_by.invoke_i32(
    self.0,
    args,
  )
  m_linear_layout_manager__scroll_horizontally_by.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_linear_layout_manager__scroll_to_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/LinearLayoutManager", b"scrollToPosition", b"(I)V",
  false,
)

///|
/// Scroll the RecyclerView to make the position visible.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager#scrollToPosition(int)>
pub fn LinearLayoutManager::scroll_to_position(
  self : LinearLayoutManager,
  position : Int32,
) -> Unit {
  m_linear_layout_manager__scroll_to_position.invoke_void_i32(self.0, position)
}

///|
let m_linear_layout_manager__scroll_to_position_with_offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/LinearLayoutManager", b"scrollToPositionWithOffset",
  b"(II)V", false,
)

///|
/// Scroll to the specified adapter position with the given offset from resolved layout start.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager#scrollToPositionWithOffset(int,%20int)>
pub fn LinearLayoutManager::scroll_to_position_with_offset(
  self : LinearLayoutManager,
  position : Int32,
  offset : Int32,
) -> Unit {
  m_linear_layout_manager__scroll_to_position_with_offset.invoke_void_i32_i32(
    self.0,
    position,
    offset,
  )
}

///|
let m_linear_layout_manager__scroll_vertically_by : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/LinearLayoutManager", b"scrollVerticallyBy", b"(ILandroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager#scrollVerticallyBy(int,%20androidx.recyclerview.widget.RecyclerView.Recycler,%20androidx.recyclerview.widget.RecyclerView.State)>
pub fn[T1 : IsRecyclerView_Recycler, T2 : IsRecyclerView_State] LinearLayoutManager::scroll_vertically_by(
  self : LinearLayoutManager,
  dy : Int32,
  recycler : T1,
  state : T2,
) -> Int32 {
  let args = m_linear_layout_manager__scroll_vertically_by.borrow_args(3)
  args.set_i32(0, dy)
  let held1 = recycler.as_recycler_view_recycler().as_jobject()
  args.set_obj(1, held1)
  let held2 = state.as_recycler_view_state().as_jobject()
  args.set_obj(2, held2)
  let value = m_linear_layout_manager__scroll_vertically_by.invoke_i32(
    self.0,
    args,
  )
  m_linear_layout_manager__scroll_vertically_by.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_linear_layout_manager__set_initial_prefetch_item_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/LinearLayoutManager", b"setInitialPrefetchItemCount",
  b"(I)V", false,
)

///|
/// Sets the number of items to prefetch in `#collectInitialPrefetchPositions(int, LayoutPrefetchRegistry)`, which defines how many inner items should be prefetched when this LayoutManager's
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager#setInitialPrefetchItemCount(int)>
pub fn LinearLayoutManager::set_initial_prefetch_item_count(
  self : LinearLayoutManager,
  item_count : Int32,
) -> Unit {
  m_linear_layout_manager__set_initial_prefetch_item_count.invoke_void_i32(
    self.0,
    item_count,
  )
}

///|
let m_linear_layout_manager__set_orientation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/LinearLayoutManager", b"setOrientation", b"(I)V",
  false,
)

///|
/// Sets the orientation of the layout.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager#setOrientation(int)>
pub fn LinearLayoutManager::set_orientation(
  self : LinearLayoutManager,
  orientation : Int32,
) -> Unit {
  m_linear_layout_manager__set_orientation.invoke_void_i32(self.0, orientation)
}

///|
let m_linear_layout_manager__set_recycle_children_on_detach : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/LinearLayoutManager", b"setRecycleChildrenOnDetach",
  b"(Z)V", false,
)

///|
/// Set whether LayoutManager will recycle its children when it is detached from RecyclerView.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager#setRecycleChildrenOnDetach(boolean)>
pub fn LinearLayoutManager::set_recycle_children_on_detach(
  self : LinearLayoutManager,
  recycle_children_on_detach : Bool,
) -> Unit {
  m_linear_layout_manager__set_recycle_children_on_detach.invoke_void_bool(
    self.0,
    recycle_children_on_detach,
  )
}

///|
let m_linear_layout_manager__set_reverse_layout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/LinearLayoutManager", b"setReverseLayout", b"(Z)V",
  false,
)

///|
/// Used to reverse item traversal and layout order.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager#setReverseLayout(boolean)>
pub fn LinearLayoutManager::set_reverse_layout(
  self : LinearLayoutManager,
  reverse_layout : Bool,
) -> Unit {
  m_linear_layout_manager__set_reverse_layout.invoke_void_bool(
    self.0,
    reverse_layout,
  )
}

///|
let m_linear_layout_manager__set_smooth_scrollbar_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/LinearLayoutManager", b"setSmoothScrollbarEnabled",
  b"(Z)V", false,
)

///|
/// When smooth scrollbar is enabled, the position and size of the scrollbar thumb is computed based on the number of visible pixels in the visible items.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager#setSmoothScrollbarEnabled(boolean)>
pub fn LinearLayoutManager::set_smooth_scrollbar_enabled(
  self : LinearLayoutManager,
  enabled : Bool,
) -> Unit {
  m_linear_layout_manager__set_smooth_scrollbar_enabled.invoke_void_bool(
    self.0,
    enabled,
  )
}

///|
let m_linear_layout_manager__set_stack_from_end : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/LinearLayoutManager", b"setStackFromEnd", b"(Z)V",
  false,
)

///|
/// Compatibility support for `android.widget.AbsListView#setStackFromBottom(boolean)`
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager#setStackFromEnd(boolean)>
pub fn LinearLayoutManager::set_stack_from_end(
  self : LinearLayoutManager,
  stack_from_end : Bool,
) -> Unit {
  m_linear_layout_manager__set_stack_from_end.invoke_void_bool(
    self.0,
    stack_from_end,
  )
}

///|
let m_linear_layout_manager__smooth_scroll_to_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/LinearLayoutManager", b"smoothScrollToPosition",
  b"(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$State;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager#smoothScrollToPosition(androidx.recyclerview.widget.RecyclerView,%20androidx.recyclerview.widget.RecyclerView.State,%20int)>
pub fn[T0 : IsRecyclerView, T1 : IsRecyclerView_State] LinearLayoutManager::smooth_scroll_to_position(
  self : LinearLayoutManager,
  recycler_view : T0,
  state : T1,
  position : Int32,
) -> Unit {
  let args = m_linear_layout_manager__smooth_scroll_to_position.borrow_args(3)
  let held0 = recycler_view.as_recycler_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = state.as_recycler_view_state().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, position)
  m_linear_layout_manager__smooth_scroll_to_position.invoke_void(self.0, args)
  m_linear_layout_manager__smooth_scroll_to_position.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_linear_layout_manager__stack_from_end : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/LinearLayoutManager", b"getStackFromEnd", b"()Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager#getStackFromEnd()>
pub fn LinearLayoutManager::stack_from_end(self : LinearLayoutManager) -> Bool {
  let value = m_linear_layout_manager__stack_from_end.invoke_bool_0(self.0)
  value
}

///|
let m_linear_layout_manager__supports_predictive_item_animations : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/LinearLayoutManager", b"supportsPredictiveItemAnimations",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager#supportsPredictiveItemAnimations()>
pub fn LinearLayoutManager::supports_predictive_item_animations(
  self : LinearLayoutManager,
) -> Bool {
  let value = m_linear_layout_manager__supports_predictive_item_animations.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] LinearLayoutManager::cast(
  obj : T,
) -> LinearLayoutManager? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Sets the measured dimensions from the given bounding box of the children and the measurement specs that were passed into `RecyclerView#onMeasure(int, int)`.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#setMeasuredDimension(android.graphics.Rect,%20int,%20int)>
pub fn[T : @AndroidGraphics.IsRect] LinearLayoutManager::set_measured_dimension_rect_int_int(
  self : LinearLayoutManager,
  children_bounds : T,
  w_spec : Int32,
  h_spec : Int32,
) -> Unit {
  self
  .as_recycler_view_layout_manager()
  .set_measured_dimension_rect_int_int(children_bounds, w_spec, h_spec)
}

///|
/// Calls `RecyclerView#requestLayout` on the underlying RecyclerView
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#requestLayout()>
pub fn LinearLayoutManager::request_layout(self : LinearLayoutManager) -> Unit {
  self.as_recycler_view_layout_manager().request_layout()
}

///|
/// Checks if RecyclerView is in the middle of a layout or scroll and throws an `IllegalStateException` if it is not.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#assertInLayoutOrScroll(java.lang.String)>
pub fn LinearLayoutManager::assert_in_layout_or_scroll(
  self : LinearLayoutManager,
  message : String,
) -> Unit {
  self.as_recycler_view_layout_manager().assert_in_layout_or_scroll(message)
}

///|
/// Defines whether the measuring pass of layout should use the AutoMeasure mechanism of `RecyclerView` or if it should be done by the LayoutManager's implementation of `LayoutManager#onMeasure(Recycler, State, int, int)`.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#setAutoMeasureEnabled(boolean)>
pub fn LinearLayoutManager::set_auto_measure_enabled(
  self : LinearLayoutManager,
  enabled : Bool,
) -> Unit {
  self.as_recycler_view_layout_manager().set_auto_measure_enabled(enabled)
}

///|
/// Sets whether the LayoutManager should be queried for views outside of its viewport while the UI thread is idle between frames.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#setItemPrefetchEnabled(boolean)>
pub fn LinearLayoutManager::set_item_prefetch_enabled(
  self : LinearLayoutManager,
  enabled : Bool,
) -> Unit {
  self.as_recycler_view_layout_manager().set_item_prefetch_enabled(enabled)
}

///|
/// Sets whether the LayoutManager should be queried for views outside of its viewport while the UI thread is idle between frames.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#isItemPrefetchEnabled()>
pub fn LinearLayoutManager::is_item_prefetch_enabled(
  self : LinearLayoutManager,
) -> Bool {
  self.as_recycler_view_layout_manager().is_item_prefetch_enabled()
}

///|
/// Returns whether LayoutManager is currently attached to a RecyclerView which is attached to a window.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#isAttachedToWindow()>
pub fn LinearLayoutManager::is_attached_to_window(
  self : LinearLayoutManager,
) -> Bool {
  self.as_recycler_view_layout_manager().is_attached_to_window()
}

///|
/// Causes the Runnable to execute on the next animation time step.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#postOnAnimation(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] LinearLayoutManager::post_on_animation(
  self : LinearLayoutManager,
  action : T,
) -> Unit {
  self.as_recycler_view_layout_manager().post_on_animation(action)
}

///|
/// Removes the specified Runnable from the message queue.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#removeCallbacks(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] LinearLayoutManager::remove_callbacks(
  self : LinearLayoutManager,
  action : T,
) -> Bool {
  self.as_recycler_view_layout_manager().remove_callbacks(action)
}

///|
/// Called when this LayoutManager is both attached to a RecyclerView and that RecyclerView is attached to a window.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#onAttachedToWindow(androidx.recyclerview.widget.RecyclerView)>
pub fn[T : IsRecyclerView] LinearLayoutManager::on_attached_to_window(
  self : LinearLayoutManager,
  view : T,
) -> Unit {
  self.as_recycler_view_layout_manager().on_attached_to_window(view)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#onDetachedFromWindow(androidx.recyclerview.widget.RecyclerView)>
pub fn[T : IsRecyclerView] LinearLayoutManager::on_detached_from_window(
  self : LinearLayoutManager,
  view : T,
) -> Unit {
  self.as_recycler_view_layout_manager().on_detached_from_window(view)
}

///|
/// Check if the RecyclerView is configured to clip child views to its padding.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getClipToPadding()>
pub fn LinearLayoutManager::clip_to_padding(self : LinearLayoutManager) -> Bool {
  self.as_recycler_view_layout_manager().clip_to_padding()
}

///|
/// Determines the validity of the supplied LayoutParams object.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#checkLayoutParams(androidx.recyclerview.widget.RecyclerView.LayoutParams)>
pub fn[T : IsRecyclerView_LayoutParams] LinearLayoutManager::check_layout_params(
  self : LinearLayoutManager,
  lp : T,
) -> Bool {
  self.as_recycler_view_layout_manager().check_layout_params(lp)
}

///|
/// Create a LayoutParams object suitable for this LayoutManager, copying relevant values from the supplied LayoutParams object if possible.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#generateLayoutParams(android.view.ViewGroup.LayoutParams)>
pub fn[T : @AndroidView.IsViewGroup_LayoutParams] LinearLayoutManager::generate_layout_params(
  self : LinearLayoutManager,
  lp : T,
) -> RecyclerView_LayoutParams? {
  self.as_recycler_view_layout_manager().generate_layout_params(lp)
}

///|
/// Create a LayoutParams object suitable for this LayoutManager from an inflated layout resource.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#generateLayoutParams(android.content.Context,%20android.util.AttributeSet)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] LinearLayoutManager::generate_layout_params_context_attribute_set(
  self : LinearLayoutManager,
  c : T0,
  attrs : T1,
) -> RecyclerView_LayoutParams? {
  self
  .as_recycler_view_layout_manager()
  .generate_layout_params_context_attribute_set(c, attrs)
}

///|
/// Starts a smooth scroll using the provided `SmoothScroller`.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#startSmoothScroll(androidx.recyclerview.widget.RecyclerView.SmoothScroller)>
pub fn[T : IsRecyclerView_SmoothScroller] LinearLayoutManager::start_smooth_scroll(
  self : LinearLayoutManager,
  smooth_scroller : T,
) -> Unit {
  self.as_recycler_view_layout_manager().start_smooth_scroll(smooth_scroller)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#isSmoothScrolling()>
pub fn LinearLayoutManager::is_smooth_scrolling(
  self : LinearLayoutManager,
) -> Bool {
  self.as_recycler_view_layout_manager().is_smooth_scrolling()
}

///|
/// Returns the resolved layout direction for this RecyclerView.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getLayoutDirection()>
pub fn LinearLayoutManager::layout_direction(
  self : LinearLayoutManager,
) -> Int32 {
  self.as_recycler_view_layout_manager().layout_direction()
}

///|
/// Ends all animations on the view created by the `ItemAnimator`.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#endAnimation(android.view.View)>
pub fn[T : @AndroidView.IsView] LinearLayoutManager::end_animation(
  self : LinearLayoutManager,
  view : T,
) -> Unit {
  self.as_recycler_view_layout_manager().end_animation(view)
}

///|
/// To be called only during `#onLayoutChildren(Recycler, State)` to add a view to the layout that is known to be going away, either because it has been `Adapter#notifyItemRemoved(int) removed`
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#addDisappearingView(android.view.View)>
pub fn[T : @AndroidView.IsView] LinearLayoutManager::add_disappearing_view(
  self : LinearLayoutManager,
  child : T,
) -> Unit {
  self.as_recycler_view_layout_manager().add_disappearing_view(child)
}

///|
/// To be called only during `#onLayoutChildren(Recycler, State)` to add a view to the layout that is known to be going away, either because it has been `Adapter#notifyItemRemoved(int) removed`
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#addDisappearingView(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] LinearLayoutManager::add_disappearing_view_int(
  self : LinearLayoutManager,
  child : T,
  index : Int32,
) -> Unit {
  self.as_recycler_view_layout_manager().add_disappearing_view_int(child, index)
}

///|
/// Add a view to the currently attached RecyclerView if needed.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#addView(android.view.View)>
pub fn[T : @AndroidView.IsView] LinearLayoutManager::add_view(
  self : LinearLayoutManager,
  child : T,
) -> Unit {
  self.as_recycler_view_layout_manager().add_view(child)
}

///|
/// Add a view to the currently attached RecyclerView if needed.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#addView(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] LinearLayoutManager::add_view_int(
  self : LinearLayoutManager,
  child : T,
  index : Int32,
) -> Unit {
  self.as_recycler_view_layout_manager().add_view_int(child, index)
}

///|
/// Remove a view from the currently attached RecyclerView if needed.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#removeView(android.view.View)>
pub fn[T : @AndroidView.IsView] LinearLayoutManager::remove_view(
  self : LinearLayoutManager,
  child : T,
) -> Unit {
  self.as_recycler_view_layout_manager().remove_view(child)
}

///|
/// Remove a view from the currently attached RecyclerView if needed.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#removeViewAt(int)>
pub fn LinearLayoutManager::remove_view_at(
  self : LinearLayoutManager,
  index : Int32,
) -> Unit {
  self.as_recycler_view_layout_manager().remove_view_at(index)
}

///|
/// Remove all views from the currently attached RecyclerView.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#removeAllViews()>
pub fn LinearLayoutManager::remove_all_views(
  self : LinearLayoutManager,
) -> Unit {
  self.as_recycler_view_layout_manager().remove_all_views()
}

///|
/// Returns offset of the RecyclerView's text baseline from the its top boundary.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getBaseline()>
pub fn LinearLayoutManager::baseline(self : LinearLayoutManager) -> Int32 {
  self.as_recycler_view_layout_manager().baseline()
}

///|
/// Returns the adapter position of the item represented by the given View.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getPosition(android.view.View)>
pub fn[T : @AndroidView.IsView] LinearLayoutManager::get_position(
  self : LinearLayoutManager,
  view : T,
) -> Int32 {
  self.as_recycler_view_layout_manager().get_position(view)
}

///|
/// Returns the View type defined by the adapter.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getItemViewType(android.view.View)>
pub fn[T : @AndroidView.IsView] LinearLayoutManager::get_item_view_type(
  self : LinearLayoutManager,
  view : T,
) -> Int32 {
  self.as_recycler_view_layout_manager().get_item_view_type(view)
}

///|
/// Traverses the ancestors of the given view and returns the item view that contains it and also a direct child of the LayoutManager.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#findContainingItemView(android.view.View)>
pub fn[T : @AndroidView.IsView] LinearLayoutManager::find_containing_item_view(
  self : LinearLayoutManager,
  view : T,
) -> @AndroidView.View? {
  self.as_recycler_view_layout_manager().find_containing_item_view(view)
}

///|
/// Temporarily detach a child view.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#detachView(android.view.View)>
pub fn[T : @AndroidView.IsView] LinearLayoutManager::detach_view(
  self : LinearLayoutManager,
  child : T,
) -> Unit {
  self.as_recycler_view_layout_manager().detach_view(child)
}

///|
/// Temporarily detach a child view.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#detachViewAt(int)>
pub fn LinearLayoutManager::detach_view_at(
  self : LinearLayoutManager,
  index : Int32,
) -> Unit {
  self.as_recycler_view_layout_manager().detach_view_at(index)
}

///|
/// Reattach a previously `#detachView(android.view.View) detached` view.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#attachView(android.view.View,%20int,%20androidx.recyclerview.widget.RecyclerView.LayoutParams)>
pub fn[T0 : @AndroidView.IsView, T2 : IsRecyclerView_LayoutParams] LinearLayoutManager::attach_view_int_layout_params(
  self : LinearLayoutManager,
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
pub fn[T : @AndroidView.IsView] LinearLayoutManager::attach_view_int(
  self : LinearLayoutManager,
  child : T,
  index : Int32,
) -> Unit {
  self.as_recycler_view_layout_manager().attach_view_int(child, index)
}

///|
/// Reattach a previously `#detachView(android.view.View) detached` view.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#attachView(android.view.View)>
pub fn[T : @AndroidView.IsView] LinearLayoutManager::attach_view(
  self : LinearLayoutManager,
  child : T,
) -> Unit {
  self.as_recycler_view_layout_manager().attach_view(child)
}

///|
/// Finish removing a view that was previously temporarily `#detachView(android.view.View) detached`.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#removeDetachedView(android.view.View)>
pub fn[T : @AndroidView.IsView] LinearLayoutManager::remove_detached_view(
  self : LinearLayoutManager,
  child : T,
) -> Unit {
  self.as_recycler_view_layout_manager().remove_detached_view(child)
}

///|
/// Moves a View from one position to another.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#moveView(int,%20int)>
pub fn LinearLayoutManager::move_view(
  self : LinearLayoutManager,
  from_index : Int32,
  to_index : Int32,
) -> Unit {
  self.as_recycler_view_layout_manager().move_view(from_index, to_index)
}

///|
/// Detach a child view and add it to a `Recycler Recycler's` scrap heap.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#detachAndScrapView(android.view.View,%20androidx.recyclerview.widget.RecyclerView.Recycler)>
pub fn[T0 : @AndroidView.IsView, T1 : IsRecyclerView_Recycler] LinearLayoutManager::detach_and_scrap_view(
  self : LinearLayoutManager,
  child : T0,
  recycler : T1,
) -> Unit {
  self.as_recycler_view_layout_manager().detach_and_scrap_view(child, recycler)
}

///|
/// Detach a child view and add it to a `Recycler Recycler's` scrap heap.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#detachAndScrapViewAt(int,%20androidx.recyclerview.widget.RecyclerView.Recycler)>
pub fn[T : IsRecyclerView_Recycler] LinearLayoutManager::detach_and_scrap_view_at(
  self : LinearLayoutManager,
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
pub fn[T0 : @AndroidView.IsView, T1 : IsRecyclerView_Recycler] LinearLayoutManager::remove_and_recycle_view(
  self : LinearLayoutManager,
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
pub fn[T : IsRecyclerView_Recycler] LinearLayoutManager::remove_and_recycle_view_at(
  self : LinearLayoutManager,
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
pub fn LinearLayoutManager::child_count(self : LinearLayoutManager) -> Int32 {
  self.as_recycler_view_layout_manager().child_count()
}

///|
/// Return the child view at the given index
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getChildAt(int)>
pub fn LinearLayoutManager::get_child_at(
  self : LinearLayoutManager,
  index : Int32,
) -> @AndroidView.View? {
  self.as_recycler_view_layout_manager().get_child_at(index)
}

///|
/// Return the width measurement spec mode that is currently relevant to the LayoutManager.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getWidthMode()>
pub fn LinearLayoutManager::width_mode(self : LinearLayoutManager) -> Int32 {
  self.as_recycler_view_layout_manager().width_mode()
}

///|
/// Return the height measurement spec mode that is currently relevant to the LayoutManager.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getHeightMode()>
pub fn LinearLayoutManager::height_mode(self : LinearLayoutManager) -> Int32 {
  self.as_recycler_view_layout_manager().height_mode()
}

///|
/// Returns the width that is currently relevant to the LayoutManager.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getWidth()>
pub fn LinearLayoutManager::width(self : LinearLayoutManager) -> Int32 {
  self.as_recycler_view_layout_manager().width()
}

///|
/// Returns the height that is currently relevant to the LayoutManager.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getHeight()>
pub fn LinearLayoutManager::height(self : LinearLayoutManager) -> Int32 {
  self.as_recycler_view_layout_manager().height()
}

///|
/// Return the left padding of the parent RecyclerView
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getPaddingLeft()>
pub fn LinearLayoutManager::padding_left(self : LinearLayoutManager) -> Int32 {
  self.as_recycler_view_layout_manager().padding_left()
}

///|
/// Return the top padding of the parent RecyclerView
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getPaddingTop()>
pub fn LinearLayoutManager::padding_top(self : LinearLayoutManager) -> Int32 {
  self.as_recycler_view_layout_manager().padding_top()
}

///|
/// Return the right padding of the parent RecyclerView
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getPaddingRight()>
pub fn LinearLayoutManager::padding_right(self : LinearLayoutManager) -> Int32 {
  self.as_recycler_view_layout_manager().padding_right()
}

///|
/// Return the bottom padding of the parent RecyclerView
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getPaddingBottom()>
pub fn LinearLayoutManager::padding_bottom(self : LinearLayoutManager) -> Int32 {
  self.as_recycler_view_layout_manager().padding_bottom()
}

///|
/// Return the start padding of the parent RecyclerView
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getPaddingStart()>
pub fn LinearLayoutManager::padding_start(self : LinearLayoutManager) -> Int32 {
  self.as_recycler_view_layout_manager().padding_start()
}

///|
/// Return the end padding of the parent RecyclerView
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getPaddingEnd()>
pub fn LinearLayoutManager::padding_end(self : LinearLayoutManager) -> Int32 {
  self.as_recycler_view_layout_manager().padding_end()
}

///|
/// Returns true if the RecyclerView this LayoutManager is bound to has focus.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#isFocused()>
pub fn LinearLayoutManager::is_focused(self : LinearLayoutManager) -> Bool {
  self.as_recycler_view_layout_manager().is_focused()
}

///|
/// Returns true if the RecyclerView this LayoutManager is bound to has or contains focus.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#hasFocus()>
pub fn LinearLayoutManager::has_focus(self : LinearLayoutManager) -> Bool {
  self.as_recycler_view_layout_manager().has_focus()
}

///|
/// Returns the item View which has or contains focus.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getFocusedChild()>
pub fn LinearLayoutManager::focused_child(
  self : LinearLayoutManager,
) -> @AndroidView.View? {
  self.as_recycler_view_layout_manager().focused_child()
}

///|
/// Returns the number of items in the adapter bound to the parent RecyclerView.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getItemCount()>
pub fn LinearLayoutManager::item_count(self : LinearLayoutManager) -> Int32 {
  self.as_recycler_view_layout_manager().item_count()
}

///|
/// Offset all child views attached to the parent RecyclerView by dx pixels along the horizontal axis.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#offsetChildrenHorizontal(int)>
pub fn LinearLayoutManager::offset_children_horizontal(
  self : LinearLayoutManager,
  dx : Int32,
) -> Unit {
  self.as_recycler_view_layout_manager().offset_children_horizontal(dx)
}

///|
/// Offset all child views attached to the parent RecyclerView by dy pixels along the vertical axis.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#offsetChildrenVertical(int)>
pub fn LinearLayoutManager::offset_children_vertical(
  self : LinearLayoutManager,
  dy : Int32,
) -> Unit {
  self.as_recycler_view_layout_manager().offset_children_vertical(dy)
}

///|
/// Flags a view so that it will not be scrapped or recycled.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#ignoreView(android.view.View)>
pub fn[T : @AndroidView.IsView] LinearLayoutManager::ignore_view(
  self : LinearLayoutManager,
  view : T,
) -> Unit {
  self.as_recycler_view_layout_manager().ignore_view(view)
}

///|
/// View can be scrapped and recycled again.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#stopIgnoringView(android.view.View)>
pub fn[T : @AndroidView.IsView] LinearLayoutManager::stop_ignoring_view(
  self : LinearLayoutManager,
  view : T,
) -> Unit {
  self.as_recycler_view_layout_manager().stop_ignoring_view(view)
}

///|
/// Temporarily detach and scrap all currently attached child views.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#detachAndScrapAttachedViews(androidx.recyclerview.widget.RecyclerView.Recycler)>
pub fn[T : IsRecyclerView_Recycler] LinearLayoutManager::detach_and_scrap_attached_views(
  self : LinearLayoutManager,
  recycler : T,
) -> Unit {
  self
  .as_recycler_view_layout_manager()
  .detach_and_scrap_attached_views(recycler)
}

///|
/// Measure a child view using standard measurement policy, taking the padding of the parent RecyclerView and any added item decorations into account.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#measureChild(android.view.View,%20int,%20int)>
pub fn[T : @AndroidView.IsView] LinearLayoutManager::measure_child(
  self : LinearLayoutManager,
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
pub fn LinearLayoutManager::is_measurement_cache_enabled(
  self : LinearLayoutManager,
) -> Bool {
  self.as_recycler_view_layout_manager().is_measurement_cache_enabled()
}

///|
/// Sets whether RecyclerView should use its own measurement cache for the children.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#setMeasurementCacheEnabled(boolean)>
pub fn LinearLayoutManager::set_measurement_cache_enabled(
  self : LinearLayoutManager,
  measurement_cache_enabled : Bool,
) -> Unit {
  self
  .as_recycler_view_layout_manager()
  .set_measurement_cache_enabled(measurement_cache_enabled)
}

///|
/// Measure a child view using standard measurement policy, taking the padding of the parent RecyclerView, any added item decorations and the child margins into account.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#measureChildWithMargins(android.view.View,%20int,%20int)>
pub fn[T : @AndroidView.IsView] LinearLayoutManager::measure_child_with_margins(
  self : LinearLayoutManager,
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
pub fn[T : @AndroidView.IsView] LinearLayoutManager::get_decorated_measured_width(
  self : LinearLayoutManager,
  child : T,
) -> Int32 {
  self.as_recycler_view_layout_manager().get_decorated_measured_width(child)
}

///|
/// Returns the measured height of the given child, plus the additional size of any insets applied by `ItemDecoration ItemDecorations`.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getDecoratedMeasuredHeight(android.view.View)>
pub fn[T : @AndroidView.IsView] LinearLayoutManager::get_decorated_measured_height(
  self : LinearLayoutManager,
  child : T,
) -> Int32 {
  self.as_recycler_view_layout_manager().get_decorated_measured_height(child)
}

///|
/// Lay out the given child view within the RecyclerView using coordinates that include any current `ItemDecoration ItemDecorations`.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#layoutDecorated(android.view.View,%20int,%20int,%20int,%20int)>
pub fn[T : @AndroidView.IsView] LinearLayoutManager::layout_decorated(
  self : LinearLayoutManager,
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
pub fn[T : @AndroidView.IsView] LinearLayoutManager::layout_decorated_with_margins(
  self : LinearLayoutManager,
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
pub fn[T0 : @AndroidView.IsView, T2 : @AndroidGraphics.IsRect] LinearLayoutManager::get_transformed_bounding_box(
  self : LinearLayoutManager,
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
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidGraphics.IsRect] LinearLayoutManager::get_decorated_bounds_with_margins(
  self : LinearLayoutManager,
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
pub fn[T : @AndroidView.IsView] LinearLayoutManager::get_decorated_left(
  self : LinearLayoutManager,
  child : T,
) -> Int32 {
  self.as_recycler_view_layout_manager().get_decorated_left(child)
}

///|
/// Returns the top edge of the given child view within its parent, offset by any applied `ItemDecoration ItemDecorations`.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getDecoratedTop(android.view.View)>
pub fn[T : @AndroidView.IsView] LinearLayoutManager::get_decorated_top(
  self : LinearLayoutManager,
  child : T,
) -> Int32 {
  self.as_recycler_view_layout_manager().get_decorated_top(child)
}

///|
/// Returns the right edge of the given child view within its parent, offset by any applied `ItemDecoration ItemDecorations`.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getDecoratedRight(android.view.View)>
pub fn[T : @AndroidView.IsView] LinearLayoutManager::get_decorated_right(
  self : LinearLayoutManager,
  child : T,
) -> Int32 {
  self.as_recycler_view_layout_manager().get_decorated_right(child)
}

///|
/// Returns the bottom edge of the given child view within its parent, offset by any applied `ItemDecoration ItemDecorations`.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getDecoratedBottom(android.view.View)>
pub fn[T : @AndroidView.IsView] LinearLayoutManager::get_decorated_bottom(
  self : LinearLayoutManager,
  child : T,
) -> Int32 {
  self.as_recycler_view_layout_manager().get_decorated_bottom(child)
}

///|
/// Calculates the item decor insets applied to the given child and updates the provided Rect instance with the inset values.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#calculateItemDecorationsForChild(android.view.View,%20android.graphics.Rect)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidGraphics.IsRect] LinearLayoutManager::calculate_item_decorations_for_child(
  self : LinearLayoutManager,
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
pub fn[T : @AndroidView.IsView] LinearLayoutManager::get_top_decoration_height(
  self : LinearLayoutManager,
  child : T,
) -> Int32 {
  self.as_recycler_view_layout_manager().get_top_decoration_height(child)
}

///|
/// Returns the total height of item decorations applied to child's bottom.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getBottomDecorationHeight(android.view.View)>
pub fn[T : @AndroidView.IsView] LinearLayoutManager::get_bottom_decoration_height(
  self : LinearLayoutManager,
  child : T,
) -> Int32 {
  self.as_recycler_view_layout_manager().get_bottom_decoration_height(child)
}

///|
/// Returns the total width of item decorations applied to child's left.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getLeftDecorationWidth(android.view.View)>
pub fn[T : @AndroidView.IsView] LinearLayoutManager::get_left_decoration_width(
  self : LinearLayoutManager,
  child : T,
) -> Int32 {
  self.as_recycler_view_layout_manager().get_left_decoration_width(child)
}

///|
/// Returns the total width of item decorations applied to child's right.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getRightDecorationWidth(android.view.View)>
pub fn[T : @AndroidView.IsView] LinearLayoutManager::get_right_decoration_width(
  self : LinearLayoutManager,
  child : T,
) -> Int32 {
  self.as_recycler_view_layout_manager().get_right_decoration_width(child)
}

///|
/// This method gives a LayoutManager an opportunity to intercept the initial focus search before the default behavior of `FocusFinder` is used.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#onInterceptFocusSearch(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] LinearLayoutManager::on_intercept_focus_search(
  self : LinearLayoutManager,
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
] LinearLayoutManager::request_child_rectangle_on_screen(
  self : LinearLayoutManager,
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
] LinearLayoutManager::request_child_rectangle_on_screen_bool(
  self : LinearLayoutManager,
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
pub fn[T : @AndroidView.IsView] LinearLayoutManager::is_view_partially_visible(
  self : LinearLayoutManager,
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
pub fn[T0 : IsRecyclerView, T1 : @AndroidView.IsView, T2 : @AndroidView.IsView] LinearLayoutManager::on_request_child_focus(
  self : LinearLayoutManager,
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
] LinearLayoutManager::on_request_child_focus_state_view_view(
  self : LinearLayoutManager,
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
/// Called if the RecyclerView this LayoutManager is bound to has a different adapter set via `RecyclerView#setAdapter(Adapter)` or `RecyclerView#swapAdapter(Adapter, boolean)`.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#onAdapterChanged(androidx.recyclerview.widget.RecyclerView.Adapter,%20androidx.recyclerview.widget.RecyclerView.Adapter)>
pub fn[T0 : IsRecyclerView_Adapter, T1 : IsRecyclerView_Adapter] LinearLayoutManager::on_adapter_changed(
  self : LinearLayoutManager,
  old_adapter : T0?,
  new_adapter : T1?,
) -> Unit {
  self
  .as_recycler_view_layout_manager()
  .on_adapter_changed(old_adapter, new_adapter)
}

///|
/// Called to populate focusable views within the RecyclerView.
/// signature: (Landroidx/recyclerview/widget/RecyclerView;Ljava/util/ArrayList<Landroid/view/View;>;II)Z
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#onAddFocusables(androidx.recyclerview.widget.RecyclerView,%20java.util.ArrayList,%20int,%20int)>
pub fn[T0 : IsRecyclerView, T1 : @JavaUtil.IsArrayList] LinearLayoutManager::on_add_focusables(
  self : LinearLayoutManager,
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
/// Called in response to a call to `Adapter#notifyDataSetChanged()` or `RecyclerView#swapAdapter(Adapter, boolean)` ()} and signals that the the entire data set has changed.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#onItemsChanged(androidx.recyclerview.widget.RecyclerView)>
pub fn[T : IsRecyclerView] LinearLayoutManager::on_items_changed(
  self : LinearLayoutManager,
  recycler_view : T,
) -> Unit {
  self.as_recycler_view_layout_manager().on_items_changed(recycler_view)
}

///|
/// Called when items have been added to the adapter.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#onItemsAdded(androidx.recyclerview.widget.RecyclerView,%20int,%20int)>
pub fn[T : IsRecyclerView] LinearLayoutManager::on_items_added(
  self : LinearLayoutManager,
  recycler_view : T,
  position_start : Int32,
  item_count : Int32,
) -> Unit {
  self
  .as_recycler_view_layout_manager()
  .on_items_added(recycler_view, position_start, item_count)
}

///|
/// Called when items have been removed from the adapter.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#onItemsRemoved(androidx.recyclerview.widget.RecyclerView,%20int,%20int)>
pub fn[T : IsRecyclerView] LinearLayoutManager::on_items_removed(
  self : LinearLayoutManager,
  recycler_view : T,
  position_start : Int32,
  item_count : Int32,
) -> Unit {
  self
  .as_recycler_view_layout_manager()
  .on_items_removed(recycler_view, position_start, item_count)
}

///|
/// Called when items have been changed in the adapter.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#onItemsUpdated(androidx.recyclerview.widget.RecyclerView,%20int,%20int)>
pub fn[T : IsRecyclerView] LinearLayoutManager::on_items_updated(
  self : LinearLayoutManager,
  recycler_view : T,
  position_start : Int32,
  item_count : Int32,
) -> Unit {
  self
  .as_recycler_view_layout_manager()
  .on_items_updated(recycler_view, position_start, item_count)
}

///|
/// Called when items have been changed in the adapter and with optional payload.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#onItemsUpdated(androidx.recyclerview.widget.RecyclerView,%20int,%20int,%20java.lang.Object)>
pub fn[T0 : IsRecyclerView, T3 : @JavaLang.IsObject] LinearLayoutManager::on_items_updated_object(
  self : LinearLayoutManager,
  recycler_view : T0,
  position_start : Int32,
  item_count : Int32,
  payload : T3?,
) -> Unit {
  self
  .as_recycler_view_layout_manager()
  .on_items_updated_object(recycler_view, position_start, item_count, payload)
}

///|
/// Called when an item is moved withing the adapter.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#onItemsMoved(androidx.recyclerview.widget.RecyclerView,%20int,%20int,%20int)>
pub fn[T : IsRecyclerView] LinearLayoutManager::on_items_moved(
  self : LinearLayoutManager,
  recycler_view : T,
  from : Int32,
  to : Int32,
  item_count : Int32,
) -> Unit {
  self
  .as_recycler_view_layout_manager()
  .on_items_moved(recycler_view, from, to, item_count)
}

///|
/// Measure the attached RecyclerView.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#onMeasure(androidx.recyclerview.widget.RecyclerView.Recycler,%20androidx.recyclerview.widget.RecyclerView.State,%20int,%20int)>
pub fn[T0 : IsRecyclerView_Recycler, T1 : IsRecyclerView_State] LinearLayoutManager::on_measure(
  self : LinearLayoutManager,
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
pub fn LinearLayoutManager::set_measured_dimension(
  self : LinearLayoutManager,
  width_size : Int32,
  height_size : Int32,
) -> Unit {
  self
  .as_recycler_view_layout_manager()
  .set_measured_dimension(width_size, height_size)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getMinimumWidth()>
pub fn LinearLayoutManager::minimum_width(self : LinearLayoutManager) -> Int32 {
  self.as_recycler_view_layout_manager().minimum_width()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getMinimumHeight()>
pub fn LinearLayoutManager::minimum_height(self : LinearLayoutManager) -> Int32 {
  self.as_recycler_view_layout_manager().minimum_height()
}

///|
/// RecyclerView calls this method to notify LayoutManager that scroll state has changed.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#onScrollStateChanged(int)>
pub fn LinearLayoutManager::on_scroll_state_changed(
  self : LinearLayoutManager,
  state : Int32,
) -> Unit {
  self.as_recycler_view_layout_manager().on_scroll_state_changed(state)
}

///|
/// Removes all views and recycles them using the given recycler.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#removeAndRecycleAllViews(androidx.recyclerview.widget.RecyclerView.Recycler)>
pub fn[T : IsRecyclerView_Recycler] LinearLayoutManager::remove_and_recycle_all_views(
  self : LinearLayoutManager,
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
] LinearLayoutManager::on_initialize_accessibility_event_recycler_state_accessibility_event(
  self : LinearLayoutManager,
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
/// Called by the AccessibilityDelegate when the accessibility information for a specific item should be populated.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#onInitializeAccessibilityNodeInfoForItem(androidx.recyclerview.widget.RecyclerView.Recycler,%20androidx.recyclerview.widget.RecyclerView.State,%20android.view.View,%20androidx.core.view.accessibility.AccessibilityNodeInfoCompat)>
pub fn[
  T0 : IsRecyclerView_Recycler,
  T1 : IsRecyclerView_State,
  T2 : @AndroidView.IsView,
  T3 : @AndroidxCoreViewAccessibility.IsAccessibilityNodeInfoCompat,
] LinearLayoutManager::on_initialize_accessibility_node_info_for_item(
  self : LinearLayoutManager,
  recycler : T0,
  state : T1,
  host : T2,
  info : T3,
) -> Unit {
  self
  .as_recycler_view_layout_manager()
  .on_initialize_accessibility_node_info_for_item(recycler, state, host, info)
}

///|
/// A LayoutManager can call this method to force RecyclerView to run simple animations in the next layout pass, even if there is not any trigger to do so.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#requestSimpleAnimationsInNextLayout()>
pub fn LinearLayoutManager::request_simple_animations_in_next_layout(
  self : LinearLayoutManager,
) -> Unit {
  self
  .as_recycler_view_layout_manager()
  .request_simple_animations_in_next_layout()
}

///|
/// Returns the selection mode for accessibility.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getSelectionModeForAccessibility(androidx.recyclerview.widget.RecyclerView.Recycler,%20androidx.recyclerview.widget.RecyclerView.State)>
pub fn[T0 : IsRecyclerView_Recycler, T1 : IsRecyclerView_State] LinearLayoutManager::get_selection_mode_for_accessibility(
  self : LinearLayoutManager,
  recycler : T0,
  state : T1,
) -> Int32 {
  self
  .as_recycler_view_layout_manager()
  .get_selection_mode_for_accessibility(recycler, state)
}

///|
/// Returns the number of rows for accessibility.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getRowCountForAccessibility(androidx.recyclerview.widget.RecyclerView.Recycler,%20androidx.recyclerview.widget.RecyclerView.State)>
pub fn[T0 : IsRecyclerView_Recycler, T1 : IsRecyclerView_State] LinearLayoutManager::get_row_count_for_accessibility(
  self : LinearLayoutManager,
  recycler : T0,
  state : T1,
) -> Int32 {
  self
  .as_recycler_view_layout_manager()
  .get_row_count_for_accessibility(recycler, state)
}

///|
/// Returns the number of columns for accessibility.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getColumnCountForAccessibility(androidx.recyclerview.widget.RecyclerView.Recycler,%20androidx.recyclerview.widget.RecyclerView.State)>
pub fn[T0 : IsRecyclerView_Recycler, T1 : IsRecyclerView_State] LinearLayoutManager::get_column_count_for_accessibility(
  self : LinearLayoutManager,
  recycler : T0,
  state : T1,
) -> Int32 {
  self
  .as_recycler_view_layout_manager()
  .get_column_count_for_accessibility(recycler, state)
}

///|
/// Returns whether layout is hierarchical or not to be used for accessibility.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#isLayoutHierarchical(androidx.recyclerview.widget.RecyclerView.Recycler,%20androidx.recyclerview.widget.RecyclerView.State)>
pub fn[T0 : IsRecyclerView_Recycler, T1 : IsRecyclerView_State] LinearLayoutManager::is_layout_hierarchical(
  self : LinearLayoutManager,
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
] LinearLayoutManager::perform_accessibility_action(
  self : LinearLayoutManager,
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
] LinearLayoutManager::perform_accessibility_action_for_item(
  self : LinearLayoutManager,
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
