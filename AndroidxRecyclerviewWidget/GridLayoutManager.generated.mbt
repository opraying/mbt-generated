///|
/// A `RecyclerView.LayoutManager` implementations that lays out items in a grid.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/GridLayoutManager>
/// java: androidx.recyclerview.widget.GridLayoutManager
pub struct GridLayoutManager(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for GridLayoutManager with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for GridLayoutManager with fn from_jobject(obj) {
  GridLayoutManager(obj)
}

///|
pub impl @JniRuntime.JavaObject for GridLayoutManager with fn static_class_name() {
  Some(b"androidx/recyclerview/widget/GridLayoutManager")
}

///|
pub impl Eq for GridLayoutManager with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for GridLayoutManager with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for GridLayoutManager with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend GridLayoutManager with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend GridLayoutManager with Eq::{equal, not_equal}

///|
pub extend GridLayoutManager with Hash::{hash_combine, hash}

///|
pub extend GridLayoutManager with Show::{output, to_string}

///|
pub impl @debug.Debug for GridLayoutManager with fn to_repr(self) {
  @debug.Repr::opaque_(
    "GridLayoutManager",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend GridLayoutManager with @debug.Debug::{to_repr}

///|
pub(open) trait IsGridLayoutManager {
  fn as_grid_layout_manager(Self) -> GridLayoutManager
}

///|
pub impl IsGridLayoutManager for GridLayoutManager with fn as_grid_layout_manager(
  self,
) {
  self
}

///|
pub extend GridLayoutManager with IsGridLayoutManager::{as_grid_layout_manager}

///|
pub impl IsItemTouchHelper_ViewDropHandler for GridLayoutManager with fn as_item_touch_helper_view_drop_handler(
  self,
) {
  ItemTouchHelper_ViewDropHandler::from_jobject(self.0)
}

///|
pub extend GridLayoutManager with IsItemTouchHelper_ViewDropHandler::{
  as_item_touch_helper_view_drop_handler,
}

///|
pub impl IsLinearLayoutManager for GridLayoutManager with fn as_linear_layout_manager(
  self,
) {
  LinearLayoutManager::from_jobject(self.0)
}

///|
pub extend GridLayoutManager with IsLinearLayoutManager::{
  as_linear_layout_manager,
}

///|
pub impl IsRecyclerView_LayoutManager for GridLayoutManager with fn as_recycler_view_layout_manager(
  self,
) {
  RecyclerView_LayoutManager::from_jobject(self.0)
}

///|
pub extend GridLayoutManager with IsRecyclerView_LayoutManager::{
  as_recycler_view_layout_manager,
}

///|
pub impl IsRecyclerView_SmoothScroller_ScrollVectorProvider for GridLayoutManager with fn as_recycler_view_smooth_scroller_scroll_vector_provider(
  self,
) {
  RecyclerView_SmoothScroller_ScrollVectorProvider::from_jobject(self.0)
}

///|
pub extend GridLayoutManager with IsRecyclerView_SmoothScroller_ScrollVectorProvider::{
  as_recycler_view_smooth_scroller_scroll_vector_provider,
}

///|
pub impl @JavaLang.IsObject for GridLayoutManager with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend GridLayoutManager with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/GridLayoutManager#DEFAULT_SPAN_COUNT>
pub const GridLayoutManager_DEFAULT_SPAN_COUNT : Int32 = -1

///|
let m_grid_layout_manager__check_layout_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/GridLayoutManager", b"checkLayoutParams", b"(Landroidx/recyclerview/widget/RecyclerView$LayoutParams;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/GridLayoutManager#checkLayoutParams(androidx.recyclerview.widget.RecyclerView.LayoutParams)>
pub fn[T : IsRecyclerView_LayoutParams] GridLayoutManager::check_layout_params(
  self : GridLayoutManager,
  lp : T,
) -> Bool {
  let value = m_grid_layout_manager__check_layout_params.invoke_bool_obj(
    self.0,
    lp.as_recycler_view_layout_params().as_jobject(),
  )
  value
}

///|
let m_grid_layout_manager__compute_horizontal_scroll_offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/GridLayoutManager", b"computeHorizontalScrollOffset",
  b"(Landroidx/recyclerview/widget/RecyclerView$State;)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/GridLayoutManager#computeHorizontalScrollOffset(androidx.recyclerview.widget.RecyclerView.State)>
pub fn[T : IsRecyclerView_State] GridLayoutManager::compute_horizontal_scroll_offset(
  self : GridLayoutManager,
  state : T,
) -> Int32 {
  let value = m_grid_layout_manager__compute_horizontal_scroll_offset.invoke_i32_obj(
    self.0,
    state.as_recycler_view_state().as_jobject(),
  )
  value
}

///|
let m_grid_layout_manager__compute_horizontal_scroll_range : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/GridLayoutManager", b"computeHorizontalScrollRange",
  b"(Landroidx/recyclerview/widget/RecyclerView$State;)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/GridLayoutManager#computeHorizontalScrollRange(androidx.recyclerview.widget.RecyclerView.State)>
pub fn[T : IsRecyclerView_State] GridLayoutManager::compute_horizontal_scroll_range(
  self : GridLayoutManager,
  state : T,
) -> Int32 {
  let value = m_grid_layout_manager__compute_horizontal_scroll_range.invoke_i32_obj(
    self.0,
    state.as_recycler_view_state().as_jobject(),
  )
  value
}

///|
let m_grid_layout_manager__compute_vertical_scroll_offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/GridLayoutManager", b"computeVerticalScrollOffset",
  b"(Landroidx/recyclerview/widget/RecyclerView$State;)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/GridLayoutManager#computeVerticalScrollOffset(androidx.recyclerview.widget.RecyclerView.State)>
pub fn[T : IsRecyclerView_State] GridLayoutManager::compute_vertical_scroll_offset(
  self : GridLayoutManager,
  state : T,
) -> Int32 {
  let value = m_grid_layout_manager__compute_vertical_scroll_offset.invoke_i32_obj(
    self.0,
    state.as_recycler_view_state().as_jobject(),
  )
  value
}

///|
let m_grid_layout_manager__compute_vertical_scroll_range : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/GridLayoutManager", b"computeVerticalScrollRange",
  b"(Landroidx/recyclerview/widget/RecyclerView$State;)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/GridLayoutManager#computeVerticalScrollRange(androidx.recyclerview.widget.RecyclerView.State)>
pub fn[T : IsRecyclerView_State] GridLayoutManager::compute_vertical_scroll_range(
  self : GridLayoutManager,
  state : T,
) -> Int32 {
  let value = m_grid_layout_manager__compute_vertical_scroll_range.invoke_i32_obj(
    self.0,
    state.as_recycler_view_state().as_jobject(),
  )
  value
}

///|
let m_grid_layout_manager__generate_default_layout_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/GridLayoutManager", b"generateDefaultLayoutParams",
  b"()Landroidx/recyclerview/widget/RecyclerView$LayoutParams;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/GridLayoutManager#generateDefaultLayoutParams()>
pub fn GridLayoutManager::generate_default_layout_params(
  self : GridLayoutManager,
) -> RecyclerView_LayoutParams? {
  let value = m_grid_layout_manager__generate_default_layout_params.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(RecyclerView_LayoutParams::from_jobject(obj))
  }
}

///|
let m_grid_layout_manager__generate_layout_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/GridLayoutManager", b"generateLayoutParams", b"(Landroid/view/ViewGroup$LayoutParams;)Landroidx/recyclerview/widget/RecyclerView$LayoutParams;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/GridLayoutManager#generateLayoutParams(android.view.ViewGroup.LayoutParams)>
pub fn[T : @AndroidView.IsViewGroup_LayoutParams] GridLayoutManager::generate_layout_params(
  self : GridLayoutManager,
  lp : T,
) -> RecyclerView_LayoutParams? {
  let value = m_grid_layout_manager__generate_layout_params.invoke_obj_obj(
    self.0,
    lp.as_view_group_layout_params().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(RecyclerView_LayoutParams::from_jobject(obj))
  }
}

///|
let m_grid_layout_manager__generate_layout_params_context_attribute_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/GridLayoutManager", b"generateLayoutParams", b"(Landroid/content/Context;Landroid/util/AttributeSet;)Landroidx/recyclerview/widget/RecyclerView$LayoutParams;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/GridLayoutManager#generateLayoutParams(android.content.Context,%20android.util.AttributeSet)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] GridLayoutManager::generate_layout_params_context_attribute_set(
  self : GridLayoutManager,
  c : T0,
  attrs : T1,
) -> RecyclerView_LayoutParams? {
  let value = m_grid_layout_manager__generate_layout_params_context_attribute_set.invoke_obj_obj_obj(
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
let m_grid_layout_manager__get_column_count_for_accessibility : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/GridLayoutManager", b"getColumnCountForAccessibility",
  b"(Landroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/GridLayoutManager#getColumnCountForAccessibility(androidx.recyclerview.widget.RecyclerView.Recycler,%20androidx.recyclerview.widget.RecyclerView.State)>
pub fn[T0 : IsRecyclerView_Recycler, T1 : IsRecyclerView_State] GridLayoutManager::get_column_count_for_accessibility(
  self : GridLayoutManager,
  recycler : T0,
  state : T1,
) -> Int32 {
  let args = m_grid_layout_manager__get_column_count_for_accessibility.borrow_args(
    2,
  )
  let held0 = recycler.as_recycler_view_recycler().as_jobject()
  args.set_obj(0, held0)
  let held1 = state.as_recycler_view_state().as_jobject()
  args.set_obj(1, held1)
  let value = m_grid_layout_manager__get_column_count_for_accessibility.invoke_i32(
    self.0,
    args,
  )
  m_grid_layout_manager__get_column_count_for_accessibility.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_grid_layout_manager__get_row_count_for_accessibility : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/GridLayoutManager", b"getRowCountForAccessibility",
  b"(Landroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/GridLayoutManager#getRowCountForAccessibility(androidx.recyclerview.widget.RecyclerView.Recycler,%20androidx.recyclerview.widget.RecyclerView.State)>
pub fn[T0 : IsRecyclerView_Recycler, T1 : IsRecyclerView_State] GridLayoutManager::get_row_count_for_accessibility(
  self : GridLayoutManager,
  recycler : T0,
  state : T1,
) -> Int32 {
  let args = m_grid_layout_manager__get_row_count_for_accessibility.borrow_args(
    2,
  )
  let held0 = recycler.as_recycler_view_recycler().as_jobject()
  args.set_obj(0, held0)
  let held1 = state.as_recycler_view_state().as_jobject()
  args.set_obj(1, held1)
  let value = m_grid_layout_manager__get_row_count_for_accessibility.invoke_i32(
    self.0,
    args,
  )
  m_grid_layout_manager__get_row_count_for_accessibility.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_grid_layout_manager__is_using_spans_to_estimate_scrollbar_dimensions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/GridLayoutManager", b"isUsingSpansToEstimateScrollbarDimensions",
  b"()Z", false,
)

///|
/// Returns true if the scroll offset and scroll range calculations take account of span information.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/GridLayoutManager#isUsingSpansToEstimateScrollbarDimensions()>
pub fn GridLayoutManager::is_using_spans_to_estimate_scrollbar_dimensions(
  self : GridLayoutManager,
) -> Bool {
  let value = m_grid_layout_manager__is_using_spans_to_estimate_scrollbar_dimensions.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_grid_layout_manager__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/GridLayoutManager", b"<init>", b"(Landroid/content/Context;I)V",
  false,
)

///|
/// Creates a vertical GridLayoutManager
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/GridLayoutManager#GridLayoutManager(android.content.Context,%20int)>
pub fn[T : @AndroidContent.IsContext] GridLayoutManager::new(
  context : T,
  span_count : Int32,
) -> GridLayoutManager {
  let args = m_grid_layout_manager__new.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, span_count)
  let made = m_grid_layout_manager__new.invoke_new(args)
  m_grid_layout_manager__new.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => GridLayoutManager::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      GridLayoutManager::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_grid_layout_manager__new_attribute_set_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/GridLayoutManager", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;II)V",
  false,
)

///|
/// Constructor used when layout manager is set in XML by RecyclerView attribute "layoutManager".
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/GridLayoutManager#GridLayoutManager(android.content.Context,%20android.util.AttributeSet,%20int,%20int)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] GridLayoutManager::new_attribute_set_int_int(
  context : T0,
  attrs : T1,
  def_style_attr : Int32,
  def_style_res : Int32,
) -> GridLayoutManager {
  let args = m_grid_layout_manager__new_attribute_set_int_int.borrow_args(4)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = attrs.as_attribute_set().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, def_style_attr)
  args.set_i32(3, def_style_res)
  let made = m_grid_layout_manager__new_attribute_set_int_int.invoke_new(args)
  m_grid_layout_manager__new_attribute_set_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => GridLayoutManager::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      GridLayoutManager::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_grid_layout_manager__new_int_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/GridLayoutManager", b"<init>", b"(Landroid/content/Context;IIZ)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/GridLayoutManager#GridLayoutManager(android.content.Context,%20int,%20int,%20boolean)>
pub fn[T : @AndroidContent.IsContext] GridLayoutManager::new_int_bool(
  context : T,
  span_count : Int32,
  orientation : Int32,
  reverse_layout : Bool,
) -> GridLayoutManager {
  let args = m_grid_layout_manager__new_int_bool.borrow_args(4)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, span_count)
  args.set_i32(2, orientation)
  args.set_bool(3, reverse_layout)
  let made = m_grid_layout_manager__new_int_bool.invoke_new(args)
  m_grid_layout_manager__new_int_bool.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => GridLayoutManager::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      GridLayoutManager::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_grid_layout_manager__on_focus_search_failed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/GridLayoutManager", b"onFocusSearchFailed", b"(Landroid/view/View;ILandroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;)Landroid/view/View;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/GridLayoutManager#onFocusSearchFailed(android.view.View,%20int,%20androidx.recyclerview.widget.RecyclerView.Recycler,%20androidx.recyclerview.widget.RecyclerView.State)>
pub fn[
  T0 : @AndroidView.IsView,
  T2 : IsRecyclerView_Recycler,
  T3 : IsRecyclerView_State,
] GridLayoutManager::on_focus_search_failed(
  self : GridLayoutManager,
  focused : T0,
  direction : Int32,
  recycler : T2,
  state : T3,
) -> @AndroidView.View? {
  let args = m_grid_layout_manager__on_focus_search_failed.borrow_args(4)
  let held0 = focused.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, direction)
  let held2 = recycler.as_recycler_view_recycler().as_jobject()
  args.set_obj(2, held2)
  let held3 = state.as_recycler_view_state().as_jobject()
  args.set_obj(3, held3)
  let value = m_grid_layout_manager__on_focus_search_failed.invoke_obj(
    self.0,
    args,
  )
  m_grid_layout_manager__on_focus_search_failed.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
let m_grid_layout_manager__on_initialize_accessibility_node_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/GridLayoutManager", b"onInitializeAccessibilityNodeInfo",
  b"(Landroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/GridLayoutManager#onInitializeAccessibilityNodeInfo(androidx.recyclerview.widget.RecyclerView.Recycler,%20androidx.recyclerview.widget.RecyclerView.State,%20androidx.core.view.accessibility.AccessibilityNodeInfoCompat)>
pub fn[
  T0 : IsRecyclerView_Recycler,
  T1 : IsRecyclerView_State,
  T2 : @AndroidxCoreViewAccessibility.IsAccessibilityNodeInfoCompat,
] GridLayoutManager::on_initialize_accessibility_node_info(
  self : GridLayoutManager,
  recycler : T0,
  state : T1,
  info : T2,
) -> Unit {
  let args = m_grid_layout_manager__on_initialize_accessibility_node_info.borrow_args(
    3,
  )
  let held0 = recycler.as_recycler_view_recycler().as_jobject()
  args.set_obj(0, held0)
  let held1 = state.as_recycler_view_state().as_jobject()
  args.set_obj(1, held1)
  let held2 = info.as_accessibility_node_info_compat().as_jobject()
  args.set_obj(2, held2)
  m_grid_layout_manager__on_initialize_accessibility_node_info.invoke_void(
    self.0,
    args,
  )
  m_grid_layout_manager__on_initialize_accessibility_node_info.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_grid_layout_manager__on_initialize_accessibility_node_info_for_item : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/GridLayoutManager", b"onInitializeAccessibilityNodeInfoForItem",
  b"(Landroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;Landroid/view/View;Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/GridLayoutManager#onInitializeAccessibilityNodeInfoForItem(androidx.recyclerview.widget.RecyclerView.Recycler,%20androidx.recyclerview.widget.RecyclerView.State,%20android.view.View,%20androidx.core.view.accessibility.AccessibilityNodeInfoCompat)>
pub fn[
  T0 : IsRecyclerView_Recycler,
  T1 : IsRecyclerView_State,
  T2 : @AndroidView.IsView,
  T3 : @AndroidxCoreViewAccessibility.IsAccessibilityNodeInfoCompat,
] GridLayoutManager::on_initialize_accessibility_node_info_for_item(
  self : GridLayoutManager,
  recycler : T0,
  state : T1,
  host : T2,
  info : T3,
) -> Unit {
  let args = m_grid_layout_manager__on_initialize_accessibility_node_info_for_item.borrow_args(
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
  m_grid_layout_manager__on_initialize_accessibility_node_info_for_item.invoke_void(
    self.0,
    args,
  )
  m_grid_layout_manager__on_initialize_accessibility_node_info_for_item.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
}

///|
let m_grid_layout_manager__on_items_added : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/GridLayoutManager", b"onItemsAdded", b"(Landroidx/recyclerview/widget/RecyclerView;II)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/GridLayoutManager#onItemsAdded(androidx.recyclerview.widget.RecyclerView,%20int,%20int)>
pub fn[T : IsRecyclerView] GridLayoutManager::on_items_added(
  self : GridLayoutManager,
  recycler_view : T,
  position_start : Int32,
  item_count : Int32,
) -> Unit {
  m_grid_layout_manager__on_items_added.invoke_void_obj_i32_i32(
    self.0,
    recycler_view.as_recycler_view().as_jobject(),
    position_start,
    item_count,
  )
}

///|
let m_grid_layout_manager__on_items_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/GridLayoutManager", b"onItemsChanged", b"(Landroidx/recyclerview/widget/RecyclerView;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/GridLayoutManager#onItemsChanged(androidx.recyclerview.widget.RecyclerView)>
pub fn[T : IsRecyclerView] GridLayoutManager::on_items_changed(
  self : GridLayoutManager,
  recycler_view : T,
) -> Unit {
  m_grid_layout_manager__on_items_changed.invoke_void_obj(
    self.0,
    recycler_view.as_recycler_view().as_jobject(),
  )
}

///|
let m_grid_layout_manager__on_items_moved : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/GridLayoutManager", b"onItemsMoved", b"(Landroidx/recyclerview/widget/RecyclerView;III)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/GridLayoutManager#onItemsMoved(androidx.recyclerview.widget.RecyclerView,%20int,%20int,%20int)>
pub fn[T : IsRecyclerView] GridLayoutManager::on_items_moved(
  self : GridLayoutManager,
  recycler_view : T,
  from : Int32,
  to : Int32,
  item_count : Int32,
) -> Unit {
  let args = m_grid_layout_manager__on_items_moved.borrow_args(4)
  let held0 = recycler_view.as_recycler_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, from)
  args.set_i32(2, to)
  args.set_i32(3, item_count)
  m_grid_layout_manager__on_items_moved.invoke_void(self.0, args)
  m_grid_layout_manager__on_items_moved.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_grid_layout_manager__on_items_removed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/GridLayoutManager", b"onItemsRemoved", b"(Landroidx/recyclerview/widget/RecyclerView;II)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/GridLayoutManager#onItemsRemoved(androidx.recyclerview.widget.RecyclerView,%20int,%20int)>
pub fn[T : IsRecyclerView] GridLayoutManager::on_items_removed(
  self : GridLayoutManager,
  recycler_view : T,
  position_start : Int32,
  item_count : Int32,
) -> Unit {
  m_grid_layout_manager__on_items_removed.invoke_void_obj_i32_i32(
    self.0,
    recycler_view.as_recycler_view().as_jobject(),
    position_start,
    item_count,
  )
}

///|
let m_grid_layout_manager__on_items_updated_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/GridLayoutManager", b"onItemsUpdated", b"(Landroidx/recyclerview/widget/RecyclerView;IILjava/lang/Object;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/GridLayoutManager#onItemsUpdated(androidx.recyclerview.widget.RecyclerView,%20int,%20int,%20java.lang.Object)>
pub fn[T0 : IsRecyclerView, T3 : @JavaLang.IsObject] GridLayoutManager::on_items_updated_object(
  self : GridLayoutManager,
  recycler_view : T0,
  position_start : Int32,
  item_count : Int32,
  payload : T3,
) -> Unit {
  let args = m_grid_layout_manager__on_items_updated_object.borrow_args(4)
  let held0 = recycler_view.as_recycler_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, position_start)
  args.set_i32(2, item_count)
  let held3 = payload.as_object().as_jobject()
  args.set_obj(3, held3)
  m_grid_layout_manager__on_items_updated_object.invoke_void(self.0, args)
  m_grid_layout_manager__on_items_updated_object.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
}

///|
let m_grid_layout_manager__on_layout_children : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/GridLayoutManager", b"onLayoutChildren", b"(Landroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/GridLayoutManager#onLayoutChildren(androidx.recyclerview.widget.RecyclerView.Recycler,%20androidx.recyclerview.widget.RecyclerView.State)>
pub fn[T0 : IsRecyclerView_Recycler, T1 : IsRecyclerView_State] GridLayoutManager::on_layout_children(
  self : GridLayoutManager,
  recycler : T0,
  state : T1,
) -> Unit {
  m_grid_layout_manager__on_layout_children.invoke_void_obj_obj(
    self.0,
    recycler.as_recycler_view_recycler().as_jobject(),
    state.as_recycler_view_state().as_jobject(),
  )
}

///|
let m_grid_layout_manager__on_layout_completed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/GridLayoutManager", b"onLayoutCompleted", b"(Landroidx/recyclerview/widget/RecyclerView$State;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/GridLayoutManager#onLayoutCompleted(androidx.recyclerview.widget.RecyclerView.State)>
pub fn[T : IsRecyclerView_State] GridLayoutManager::on_layout_completed(
  self : GridLayoutManager,
  state : T,
) -> Unit {
  m_grid_layout_manager__on_layout_completed.invoke_void_obj(
    self.0,
    state.as_recycler_view_state().as_jobject(),
  )
}

///|
let m_grid_layout_manager__scroll_horizontally_by : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/GridLayoutManager", b"scrollHorizontallyBy", b"(ILandroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/GridLayoutManager#scrollHorizontallyBy(int,%20androidx.recyclerview.widget.RecyclerView.Recycler,%20androidx.recyclerview.widget.RecyclerView.State)>
pub fn[T1 : IsRecyclerView_Recycler, T2 : IsRecyclerView_State] GridLayoutManager::scroll_horizontally_by(
  self : GridLayoutManager,
  dx : Int32,
  recycler : T1,
  state : T2,
) -> Int32 {
  let args = m_grid_layout_manager__scroll_horizontally_by.borrow_args(3)
  args.set_i32(0, dx)
  let held1 = recycler.as_recycler_view_recycler().as_jobject()
  args.set_obj(1, held1)
  let held2 = state.as_recycler_view_state().as_jobject()
  args.set_obj(2, held2)
  let value = m_grid_layout_manager__scroll_horizontally_by.invoke_i32(
    self.0,
    args,
  )
  m_grid_layout_manager__scroll_horizontally_by.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_grid_layout_manager__scroll_vertically_by : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/GridLayoutManager", b"scrollVerticallyBy", b"(ILandroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/GridLayoutManager#scrollVerticallyBy(int,%20androidx.recyclerview.widget.RecyclerView.Recycler,%20androidx.recyclerview.widget.RecyclerView.State)>
pub fn[T1 : IsRecyclerView_Recycler, T2 : IsRecyclerView_State] GridLayoutManager::scroll_vertically_by(
  self : GridLayoutManager,
  dy : Int32,
  recycler : T1,
  state : T2,
) -> Int32 {
  let args = m_grid_layout_manager__scroll_vertically_by.borrow_args(3)
  args.set_i32(0, dy)
  let held1 = recycler.as_recycler_view_recycler().as_jobject()
  args.set_obj(1, held1)
  let held2 = state.as_recycler_view_state().as_jobject()
  args.set_obj(2, held2)
  let value = m_grid_layout_manager__scroll_vertically_by.invoke_i32(
    self.0,
    args,
  )
  m_grid_layout_manager__scroll_vertically_by.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_grid_layout_manager__set_measured_dimension_rect_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/GridLayoutManager", b"setMeasuredDimension", b"(Landroid/graphics/Rect;II)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/GridLayoutManager#setMeasuredDimension(android.graphics.Rect,%20int,%20int)>
pub fn[T : @AndroidGraphics.IsRect] GridLayoutManager::set_measured_dimension_rect_int_int(
  self : GridLayoutManager,
  children_bounds : T,
  w_spec : Int32,
  h_spec : Int32,
) -> Unit {
  m_grid_layout_manager__set_measured_dimension_rect_int_int.invoke_void_obj_i32_i32(
    self.0,
    children_bounds.as_rect().as_jobject(),
    w_spec,
    h_spec,
  )
}

///|
let m_grid_layout_manager__set_span_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/GridLayoutManager", b"setSpanCount", b"(I)V", false,
)

///|
/// Sets the number of spans to be laid out.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/GridLayoutManager#setSpanCount(int)>
pub fn GridLayoutManager::set_span_count(
  self : GridLayoutManager,
  span_count : Int32,
) -> Unit {
  m_grid_layout_manager__set_span_count.invoke_void_i32(self.0, span_count)
}

///|
let m_grid_layout_manager__set_span_size_lookup : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/GridLayoutManager", b"setSpanSizeLookup", b"(Landroidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup;)V",
  false,
)

///|
/// Sets the source to get the number of spans occupied by each item in the adapter.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/GridLayoutManager#setSpanSizeLookup(androidx.recyclerview.widget.GridLayoutManager.SpanSizeLookup)>
pub fn[T : IsGridLayoutManager_SpanSizeLookup] GridLayoutManager::set_span_size_lookup(
  self : GridLayoutManager,
  span_size_lookup : T,
) -> Unit {
  m_grid_layout_manager__set_span_size_lookup.invoke_void_obj(
    self.0,
    span_size_lookup.as_grid_layout_manager_span_size_lookup().as_jobject(),
  )
}

///|
let m_grid_layout_manager__set_stack_from_end : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/GridLayoutManager", b"setStackFromEnd", b"(Z)V",
  false,
)

///|
/// stackFromEnd is not supported by GridLayoutManager.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/GridLayoutManager#setStackFromEnd(boolean)>
pub fn GridLayoutManager::set_stack_from_end(
  self : GridLayoutManager,
  stack_from_end : Bool,
) -> Unit {
  m_grid_layout_manager__set_stack_from_end.invoke_void_bool(
    self.0,
    stack_from_end,
  )
}

///|
let m_grid_layout_manager__set_using_spans_to_estimate_scrollbar_dimensions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/GridLayoutManager", b"setUsingSpansToEstimateScrollbarDimensions",
  b"(Z)V", false,
)

///|
/// When this flag is set, the scroll offset and scroll range calculations will take account of span information.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/GridLayoutManager#setUsingSpansToEstimateScrollbarDimensions(boolean)>
pub fn GridLayoutManager::set_using_spans_to_estimate_scrollbar_dimensions(
  self : GridLayoutManager,
  use_spans_to_estimate_scroll_bar_dimensions : Bool,
) -> Unit {
  m_grid_layout_manager__set_using_spans_to_estimate_scrollbar_dimensions.invoke_void_bool(
    self.0,
    use_spans_to_estimate_scroll_bar_dimensions,
  )
}

///|
let m_grid_layout_manager__span_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/GridLayoutManager", b"getSpanCount", b"()I", false,
)

///|
/// Returns the number of spans laid out by this grid.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/GridLayoutManager#getSpanCount()>
pub fn GridLayoutManager::span_count(self : GridLayoutManager) -> Int32 {
  let value = m_grid_layout_manager__span_count.invoke_i32_0(self.0)
  value
}

///|
let m_grid_layout_manager__span_size_lookup : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/GridLayoutManager", b"getSpanSizeLookup", b"()Landroidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup;",
  false,
)

///|
/// Returns the current `SpanSizeLookup` used by the GridLayoutManager.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/GridLayoutManager#getSpanSizeLookup()>
pub fn GridLayoutManager::span_size_lookup(
  self : GridLayoutManager,
) -> GridLayoutManager_SpanSizeLookup? {
  let value = m_grid_layout_manager__span_size_lookup.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(GridLayoutManager_SpanSizeLookup::from_jobject(obj))
  }
}

///|
let m_grid_layout_manager__supports_predictive_item_animations : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/GridLayoutManager", b"supportsPredictiveItemAnimations",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/GridLayoutManager#supportsPredictiveItemAnimations()>
pub fn GridLayoutManager::supports_predictive_item_animations(
  self : GridLayoutManager,
) -> Bool {
  let value = m_grid_layout_manager__supports_predictive_item_animations.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] GridLayoutManager::cast(
  obj : T,
) -> GridLayoutManager? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager#isAutoMeasureEnabled()>
pub fn GridLayoutManager::is_auto_measure_enabled(
  self : GridLayoutManager,
) -> Bool {
  self.as_linear_layout_manager().is_auto_measure_enabled()
}

///|
/// Returns whether LayoutManager will recycle its children when it is detached from RecyclerView.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager#getRecycleChildrenOnDetach()>
pub fn GridLayoutManager::recycle_children_on_detach(
  self : GridLayoutManager,
) -> Bool {
  self.as_linear_layout_manager().recycle_children_on_detach()
}

///|
/// Set whether LayoutManager will recycle its children when it is detached from RecyclerView.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager#setRecycleChildrenOnDetach(boolean)>
pub fn GridLayoutManager::set_recycle_children_on_detach(
  self : GridLayoutManager,
  recycle_children_on_detach : Bool,
) -> Unit {
  self
  .as_linear_layout_manager()
  .set_recycle_children_on_detach(recycle_children_on_detach)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager#onDetachedFromWindow(androidx.recyclerview.widget.RecyclerView,%20androidx.recyclerview.widget.RecyclerView.Recycler)>
pub fn[T0 : IsRecyclerView, T1 : IsRecyclerView_Recycler] GridLayoutManager::on_detached_from_window_recycler(
  self : GridLayoutManager,
  view : T0,
  recycler : T1,
) -> Unit {
  self
  .as_linear_layout_manager()
  .on_detached_from_window_recycler(view, recycler)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager#onInitializeAccessibilityEvent(android.view.accessibility.AccessibilityEvent)>
pub fn[T : @AndroidViewAccessibility.IsAccessibilityEvent] GridLayoutManager::on_initialize_accessibility_event(
  self : GridLayoutManager,
  event : T,
) -> Unit {
  self.as_linear_layout_manager().on_initialize_accessibility_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager#onSaveInstanceState()>
pub fn GridLayoutManager::on_save_instance_state(
  self : GridLayoutManager,
) -> @AndroidOs.Parcelable? {
  self.as_linear_layout_manager().on_save_instance_state()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager#onRestoreInstanceState(android.os.Parcelable)>
pub fn[T : @AndroidOs.IsParcelable] GridLayoutManager::on_restore_instance_state(
  self : GridLayoutManager,
  state : T,
) -> Unit {
  self.as_linear_layout_manager().on_restore_instance_state(state)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager#canScrollHorizontally()>
pub fn GridLayoutManager::can_scroll_horizontally(
  self : GridLayoutManager,
) -> Bool {
  self.as_linear_layout_manager().can_scroll_horizontally()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager#canScrollVertically()>
pub fn GridLayoutManager::can_scroll_vertically(
  self : GridLayoutManager,
) -> Bool {
  self.as_linear_layout_manager().can_scroll_vertically()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager#isLayoutReversed()>
pub fn GridLayoutManager::is_layout_reversed(self : GridLayoutManager) -> Bool {
  self.as_linear_layout_manager().is_layout_reversed()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager#getStackFromEnd()>
pub fn GridLayoutManager::stack_from_end(self : GridLayoutManager) -> Bool {
  self.as_linear_layout_manager().stack_from_end()
}

///|
/// Returns the current orientation of the layout.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager#getOrientation()>
pub fn GridLayoutManager::orientation(self : GridLayoutManager) -> Int32 {
  self.as_linear_layout_manager().orientation()
}

///|
/// Sets the orientation of the layout.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager#setOrientation(int)>
pub fn GridLayoutManager::set_orientation(
  self : GridLayoutManager,
  orientation : Int32,
) -> Unit {
  self.as_linear_layout_manager().set_orientation(orientation)
}

///|
/// Returns if views are laid out from the opposite direction of the layout.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager#getReverseLayout()>
pub fn GridLayoutManager::reverse_layout(self : GridLayoutManager) -> Bool {
  self.as_linear_layout_manager().reverse_layout()
}

///|
/// Used to reverse item traversal and layout order.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager#setReverseLayout(boolean)>
pub fn GridLayoutManager::set_reverse_layout(
  self : GridLayoutManager,
  reverse_layout : Bool,
) -> Unit {
  self.as_linear_layout_manager().set_reverse_layout(reverse_layout)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager#findViewByPosition(int)>
pub fn GridLayoutManager::find_view_by_position(
  self : GridLayoutManager,
  position : Int32,
) -> @AndroidView.View? {
  self.as_linear_layout_manager().find_view_by_position(position)
}

///|
/// Returns the amount of extra space that should be laid out by LayoutManager.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager#getExtraLayoutSpace(androidx.recyclerview.widget.RecyclerView.State)>
pub fn[T : IsRecyclerView_State] GridLayoutManager::get_extra_layout_space(
  self : GridLayoutManager,
  state : T,
) -> Int32 {
  self.as_linear_layout_manager().get_extra_layout_space(state)
}

///|
/// Calculates the amount of extra space (in pixels) that should be laid out by LinearLayoutManager} and stores the result in `extraLayoutSpace`.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager#calculateExtraLayoutSpace(androidx.recyclerview.widget.RecyclerView.State,%20int[])>
pub fn[T : IsRecyclerView_State] GridLayoutManager::calculate_extra_layout_space(
  self : GridLayoutManager,
  state : T,
  extra_layout_space : @JniRuntime.JIntArray,
) -> Unit {
  self
  .as_linear_layout_manager()
  .calculate_extra_layout_space(state, extra_layout_space)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager#smoothScrollToPosition(androidx.recyclerview.widget.RecyclerView,%20androidx.recyclerview.widget.RecyclerView.State,%20int)>
pub fn[T0 : IsRecyclerView, T1 : IsRecyclerView_State] GridLayoutManager::smooth_scroll_to_position(
  self : GridLayoutManager,
  recycler_view : T0,
  state : T1,
  position : Int32,
) -> Unit {
  self
  .as_linear_layout_manager()
  .smooth_scroll_to_position(recycler_view, state, position)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager#computeScrollVectorForPosition(int)>
pub fn GridLayoutManager::compute_scroll_vector_for_position(
  self : GridLayoutManager,
  target_position : Int32,
) -> @AndroidGraphics.PointF? {
  self
  .as_linear_layout_manager()
  .compute_scroll_vector_for_position(target_position)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager#isLayoutRTL()>
pub fn GridLayoutManager::is_layout_rtl(self : GridLayoutManager) -> Bool {
  self.as_linear_layout_manager().is_layout_rtl()
}

///|
/// Scroll the RecyclerView to make the position visible.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager#scrollToPosition(int)>
pub fn GridLayoutManager::scroll_to_position(
  self : GridLayoutManager,
  position : Int32,
) -> Unit {
  self.as_linear_layout_manager().scroll_to_position(position)
}

///|
/// Scroll to the specified adapter position with the given offset from resolved layout start.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager#scrollToPositionWithOffset(int,%20int)>
pub fn GridLayoutManager::scroll_to_position_with_offset(
  self : GridLayoutManager,
  position : Int32,
  offset : Int32,
) -> Unit {
  self
  .as_linear_layout_manager()
  .scroll_to_position_with_offset(position, offset)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager#computeHorizontalScrollExtent(androidx.recyclerview.widget.RecyclerView.State)>
pub fn[T : IsRecyclerView_State] GridLayoutManager::compute_horizontal_scroll_extent(
  self : GridLayoutManager,
  state : T,
) -> Int32 {
  self.as_linear_layout_manager().compute_horizontal_scroll_extent(state)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager#computeVerticalScrollExtent(androidx.recyclerview.widget.RecyclerView.State)>
pub fn[T : IsRecyclerView_State] GridLayoutManager::compute_vertical_scroll_extent(
  self : GridLayoutManager,
  state : T,
) -> Int32 {
  self.as_linear_layout_manager().compute_vertical_scroll_extent(state)
}

///|
/// When smooth scrollbar is enabled, the position and size of the scrollbar thumb is computed based on the number of visible pixels in the visible items.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager#setSmoothScrollbarEnabled(boolean)>
pub fn GridLayoutManager::set_smooth_scrollbar_enabled(
  self : GridLayoutManager,
  enabled : Bool,
) -> Unit {
  self.as_linear_layout_manager().set_smooth_scrollbar_enabled(enabled)
}

///|
/// Returns the current state of the smooth scrollbar feature.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager#isSmoothScrollbarEnabled()>
pub fn GridLayoutManager::is_smooth_scrollbar_enabled(
  self : GridLayoutManager,
) -> Bool {
  self.as_linear_layout_manager().is_smooth_scrollbar_enabled()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager#collectInitialPrefetchPositions(int,%20androidx.recyclerview.widget.RecyclerView.LayoutManager.LayoutPrefetchRegistry)>
pub fn[T : IsRecyclerView_LayoutManager_LayoutPrefetchRegistry] GridLayoutManager::collect_initial_prefetch_positions(
  self : GridLayoutManager,
  adapter_item_count : Int32,
  layout_prefetch_registry : T,
) -> Unit {
  self
  .as_linear_layout_manager()
  .collect_initial_prefetch_positions(
    adapter_item_count, layout_prefetch_registry,
  )
}

///|
/// Sets the number of items to prefetch in `#collectInitialPrefetchPositions(int, LayoutPrefetchRegistry)`, which defines how many inner items should be prefetched when this LayoutManager's
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager#setInitialPrefetchItemCount(int)>
pub fn GridLayoutManager::set_initial_prefetch_item_count(
  self : GridLayoutManager,
  item_count : Int32,
) -> Unit {
  self.as_linear_layout_manager().set_initial_prefetch_item_count(item_count)
}

///|
/// Gets the number of items to prefetch in `#collectInitialPrefetchPositions(int, LayoutPrefetchRegistry)`, which defines how many inner items should be prefetched when this LayoutManager's
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager#getInitialPrefetchItemCount()>
pub fn GridLayoutManager::initial_prefetch_item_count(
  self : GridLayoutManager,
) -> Int32 {
  self.as_linear_layout_manager().initial_prefetch_item_count()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager#collectAdjacentPrefetchPositions(int,%20int,%20androidx.recyclerview.widget.RecyclerView.State,%20androidx.recyclerview.widget.RecyclerView.LayoutManager.LayoutPrefetchRegistry)>
pub fn[
  T2 : IsRecyclerView_State,
  T3 : IsRecyclerView_LayoutManager_LayoutPrefetchRegistry,
] GridLayoutManager::collect_adjacent_prefetch_positions(
  self : GridLayoutManager,
  dx : Int32,
  dy : Int32,
  state : T2,
  layout_prefetch_registry : T3,
) -> Unit {
  self
  .as_linear_layout_manager()
  .collect_adjacent_prefetch_positions(dx, dy, state, layout_prefetch_registry)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager#assertNotInLayoutOrScroll(java.lang.String)>
pub fn GridLayoutManager::assert_not_in_layout_or_scroll(
  self : GridLayoutManager,
  message : String,
) -> Unit {
  self.as_linear_layout_manager().assert_not_in_layout_or_scroll(message)
}

///|
/// Returns the adapter position of the first visible view.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager#findFirstVisibleItemPosition()>
pub fn GridLayoutManager::find_first_visible_item_position(
  self : GridLayoutManager,
) -> Int32 {
  self.as_linear_layout_manager().find_first_visible_item_position()
}

///|
/// Returns the adapter position of the first fully visible view.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager#findFirstCompletelyVisibleItemPosition()>
pub fn GridLayoutManager::find_first_completely_visible_item_position(
  self : GridLayoutManager,
) -> Int32 {
  self.as_linear_layout_manager().find_first_completely_visible_item_position()
}

///|
/// Returns the adapter position of the last visible view.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager#findLastVisibleItemPosition()>
pub fn GridLayoutManager::find_last_visible_item_position(
  self : GridLayoutManager,
) -> Int32 {
  self.as_linear_layout_manager().find_last_visible_item_position()
}

///|
/// Returns the adapter position of the last fully visible view.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager#findLastCompletelyVisibleItemPosition()>
pub fn GridLayoutManager::find_last_completely_visible_item_position(
  self : GridLayoutManager,
) -> Int32 {
  self.as_linear_layout_manager().find_last_completely_visible_item_position()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager#prepareForDrop(android.view.View,%20android.view.View,%20int,%20int)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsView] GridLayoutManager::prepare_for_drop(
  self : GridLayoutManager,
  view : T0,
  target : T1,
  x : Int32,
  y : Int32,
) -> Unit {
  self.as_linear_layout_manager().prepare_for_drop(view, target, x, y)
}

///|
/// Calls `RecyclerView#requestLayout` on the underlying RecyclerView
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#requestLayout()>
pub fn GridLayoutManager::request_layout(self : GridLayoutManager) -> Unit {
  self.as_recycler_view_layout_manager().request_layout()
}

///|
/// Checks if RecyclerView is in the middle of a layout or scroll and throws an `IllegalStateException` if it is not.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#assertInLayoutOrScroll(java.lang.String)>
pub fn GridLayoutManager::assert_in_layout_or_scroll(
  self : GridLayoutManager,
  message : String,
) -> Unit {
  self.as_recycler_view_layout_manager().assert_in_layout_or_scroll(message)
}

///|
/// Defines whether the measuring pass of layout should use the AutoMeasure mechanism of `RecyclerView` or if it should be done by the LayoutManager's implementation of `LayoutManager#onMeasure(Recycler, State, int, int)`.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#setAutoMeasureEnabled(boolean)>
pub fn GridLayoutManager::set_auto_measure_enabled(
  self : GridLayoutManager,
  enabled : Bool,
) -> Unit {
  self.as_recycler_view_layout_manager().set_auto_measure_enabled(enabled)
}

///|
/// Sets whether the LayoutManager should be queried for views outside of its viewport while the UI thread is idle between frames.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#setItemPrefetchEnabled(boolean)>
pub fn GridLayoutManager::set_item_prefetch_enabled(
  self : GridLayoutManager,
  enabled : Bool,
) -> Unit {
  self.as_recycler_view_layout_manager().set_item_prefetch_enabled(enabled)
}

///|
/// Sets whether the LayoutManager should be queried for views outside of its viewport while the UI thread is idle between frames.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#isItemPrefetchEnabled()>
pub fn GridLayoutManager::is_item_prefetch_enabled(
  self : GridLayoutManager,
) -> Bool {
  self.as_recycler_view_layout_manager().is_item_prefetch_enabled()
}

///|
/// Returns whether LayoutManager is currently attached to a RecyclerView which is attached to a window.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#isAttachedToWindow()>
pub fn GridLayoutManager::is_attached_to_window(
  self : GridLayoutManager,
) -> Bool {
  self.as_recycler_view_layout_manager().is_attached_to_window()
}

///|
/// Causes the Runnable to execute on the next animation time step.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#postOnAnimation(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] GridLayoutManager::post_on_animation(
  self : GridLayoutManager,
  action : T,
) -> Unit {
  self.as_recycler_view_layout_manager().post_on_animation(action)
}

///|
/// Removes the specified Runnable from the message queue.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#removeCallbacks(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] GridLayoutManager::remove_callbacks(
  self : GridLayoutManager,
  action : T,
) -> Bool {
  self.as_recycler_view_layout_manager().remove_callbacks(action)
}

///|
/// Called when this LayoutManager is both attached to a RecyclerView and that RecyclerView is attached to a window.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#onAttachedToWindow(androidx.recyclerview.widget.RecyclerView)>
pub fn[T : IsRecyclerView] GridLayoutManager::on_attached_to_window(
  self : GridLayoutManager,
  view : T,
) -> Unit {
  self.as_recycler_view_layout_manager().on_attached_to_window(view)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#onDetachedFromWindow(androidx.recyclerview.widget.RecyclerView)>
pub fn[T : IsRecyclerView] GridLayoutManager::on_detached_from_window(
  self : GridLayoutManager,
  view : T,
) -> Unit {
  self.as_recycler_view_layout_manager().on_detached_from_window(view)
}

///|
/// Check if the RecyclerView is configured to clip child views to its padding.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getClipToPadding()>
pub fn GridLayoutManager::clip_to_padding(self : GridLayoutManager) -> Bool {
  self.as_recycler_view_layout_manager().clip_to_padding()
}

///|
/// Starts a smooth scroll using the provided `SmoothScroller`.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#startSmoothScroll(androidx.recyclerview.widget.RecyclerView.SmoothScroller)>
pub fn[T : IsRecyclerView_SmoothScroller] GridLayoutManager::start_smooth_scroll(
  self : GridLayoutManager,
  smooth_scroller : T,
) -> Unit {
  self.as_recycler_view_layout_manager().start_smooth_scroll(smooth_scroller)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#isSmoothScrolling()>
pub fn GridLayoutManager::is_smooth_scrolling(self : GridLayoutManager) -> Bool {
  self.as_recycler_view_layout_manager().is_smooth_scrolling()
}

///|
/// Returns the resolved layout direction for this RecyclerView.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getLayoutDirection()>
pub fn GridLayoutManager::layout_direction(self : GridLayoutManager) -> Int32 {
  self.as_recycler_view_layout_manager().layout_direction()
}

///|
/// Ends all animations on the view created by the `ItemAnimator`.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#endAnimation(android.view.View)>
pub fn[T : @AndroidView.IsView] GridLayoutManager::end_animation(
  self : GridLayoutManager,
  view : T,
) -> Unit {
  self.as_recycler_view_layout_manager().end_animation(view)
}

///|
/// To be called only during `#onLayoutChildren(Recycler, State)` to add a view to the layout that is known to be going away, either because it has been `Adapter#notifyItemRemoved(int) removed`
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#addDisappearingView(android.view.View)>
pub fn[T : @AndroidView.IsView] GridLayoutManager::add_disappearing_view(
  self : GridLayoutManager,
  child : T,
) -> Unit {
  self.as_recycler_view_layout_manager().add_disappearing_view(child)
}

///|
/// To be called only during `#onLayoutChildren(Recycler, State)` to add a view to the layout that is known to be going away, either because it has been `Adapter#notifyItemRemoved(int) removed`
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#addDisappearingView(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] GridLayoutManager::add_disappearing_view_int(
  self : GridLayoutManager,
  child : T,
  index : Int32,
) -> Unit {
  self.as_recycler_view_layout_manager().add_disappearing_view_int(child, index)
}

///|
/// Add a view to the currently attached RecyclerView if needed.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#addView(android.view.View)>
pub fn[T : @AndroidView.IsView] GridLayoutManager::add_view(
  self : GridLayoutManager,
  child : T,
) -> Unit {
  self.as_recycler_view_layout_manager().add_view(child)
}

///|
/// Add a view to the currently attached RecyclerView if needed.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#addView(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] GridLayoutManager::add_view_int(
  self : GridLayoutManager,
  child : T,
  index : Int32,
) -> Unit {
  self.as_recycler_view_layout_manager().add_view_int(child, index)
}

///|
/// Remove a view from the currently attached RecyclerView if needed.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#removeView(android.view.View)>
pub fn[T : @AndroidView.IsView] GridLayoutManager::remove_view(
  self : GridLayoutManager,
  child : T,
) -> Unit {
  self.as_recycler_view_layout_manager().remove_view(child)
}

///|
/// Remove a view from the currently attached RecyclerView if needed.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#removeViewAt(int)>
pub fn GridLayoutManager::remove_view_at(
  self : GridLayoutManager,
  index : Int32,
) -> Unit {
  self.as_recycler_view_layout_manager().remove_view_at(index)
}

///|
/// Remove all views from the currently attached RecyclerView.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#removeAllViews()>
pub fn GridLayoutManager::remove_all_views(self : GridLayoutManager) -> Unit {
  self.as_recycler_view_layout_manager().remove_all_views()
}

///|
/// Returns offset of the RecyclerView's text baseline from the its top boundary.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getBaseline()>
pub fn GridLayoutManager::baseline(self : GridLayoutManager) -> Int32 {
  self.as_recycler_view_layout_manager().baseline()
}

///|
/// Returns the adapter position of the item represented by the given View.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getPosition(android.view.View)>
pub fn[T : @AndroidView.IsView] GridLayoutManager::get_position(
  self : GridLayoutManager,
  view : T,
) -> Int32 {
  self.as_recycler_view_layout_manager().get_position(view)
}

///|
/// Returns the View type defined by the adapter.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getItemViewType(android.view.View)>
pub fn[T : @AndroidView.IsView] GridLayoutManager::get_item_view_type(
  self : GridLayoutManager,
  view : T,
) -> Int32 {
  self.as_recycler_view_layout_manager().get_item_view_type(view)
}

///|
/// Traverses the ancestors of the given view and returns the item view that contains it and also a direct child of the LayoutManager.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#findContainingItemView(android.view.View)>
pub fn[T : @AndroidView.IsView] GridLayoutManager::find_containing_item_view(
  self : GridLayoutManager,
  view : T,
) -> @AndroidView.View? {
  self.as_recycler_view_layout_manager().find_containing_item_view(view)
}

///|
/// Temporarily detach a child view.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#detachView(android.view.View)>
pub fn[T : @AndroidView.IsView] GridLayoutManager::detach_view(
  self : GridLayoutManager,
  child : T,
) -> Unit {
  self.as_recycler_view_layout_manager().detach_view(child)
}

///|
/// Temporarily detach a child view.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#detachViewAt(int)>
pub fn GridLayoutManager::detach_view_at(
  self : GridLayoutManager,
  index : Int32,
) -> Unit {
  self.as_recycler_view_layout_manager().detach_view_at(index)
}

///|
/// Reattach a previously `#detachView(android.view.View) detached` view.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#attachView(android.view.View,%20int,%20androidx.recyclerview.widget.RecyclerView.LayoutParams)>
pub fn[T0 : @AndroidView.IsView, T2 : IsRecyclerView_LayoutParams] GridLayoutManager::attach_view_int_layout_params(
  self : GridLayoutManager,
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
pub fn[T : @AndroidView.IsView] GridLayoutManager::attach_view_int(
  self : GridLayoutManager,
  child : T,
  index : Int32,
) -> Unit {
  self.as_recycler_view_layout_manager().attach_view_int(child, index)
}

///|
/// Reattach a previously `#detachView(android.view.View) detached` view.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#attachView(android.view.View)>
pub fn[T : @AndroidView.IsView] GridLayoutManager::attach_view(
  self : GridLayoutManager,
  child : T,
) -> Unit {
  self.as_recycler_view_layout_manager().attach_view(child)
}

///|
/// Finish removing a view that was previously temporarily `#detachView(android.view.View) detached`.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#removeDetachedView(android.view.View)>
pub fn[T : @AndroidView.IsView] GridLayoutManager::remove_detached_view(
  self : GridLayoutManager,
  child : T,
) -> Unit {
  self.as_recycler_view_layout_manager().remove_detached_view(child)
}

///|
/// Moves a View from one position to another.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#moveView(int,%20int)>
pub fn GridLayoutManager::move_view(
  self : GridLayoutManager,
  from_index : Int32,
  to_index : Int32,
) -> Unit {
  self.as_recycler_view_layout_manager().move_view(from_index, to_index)
}

///|
/// Detach a child view and add it to a `Recycler Recycler's` scrap heap.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#detachAndScrapView(android.view.View,%20androidx.recyclerview.widget.RecyclerView.Recycler)>
pub fn[T0 : @AndroidView.IsView, T1 : IsRecyclerView_Recycler] GridLayoutManager::detach_and_scrap_view(
  self : GridLayoutManager,
  child : T0,
  recycler : T1,
) -> Unit {
  self.as_recycler_view_layout_manager().detach_and_scrap_view(child, recycler)
}

///|
/// Detach a child view and add it to a `Recycler Recycler's` scrap heap.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#detachAndScrapViewAt(int,%20androidx.recyclerview.widget.RecyclerView.Recycler)>
pub fn[T : IsRecyclerView_Recycler] GridLayoutManager::detach_and_scrap_view_at(
  self : GridLayoutManager,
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
pub fn[T0 : @AndroidView.IsView, T1 : IsRecyclerView_Recycler] GridLayoutManager::remove_and_recycle_view(
  self : GridLayoutManager,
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
pub fn[T : IsRecyclerView_Recycler] GridLayoutManager::remove_and_recycle_view_at(
  self : GridLayoutManager,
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
pub fn GridLayoutManager::child_count(self : GridLayoutManager) -> Int32 {
  self.as_recycler_view_layout_manager().child_count()
}

///|
/// Return the child view at the given index
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getChildAt(int)>
pub fn GridLayoutManager::get_child_at(
  self : GridLayoutManager,
  index : Int32,
) -> @AndroidView.View? {
  self.as_recycler_view_layout_manager().get_child_at(index)
}

///|
/// Return the width measurement spec mode that is currently relevant to the LayoutManager.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getWidthMode()>
pub fn GridLayoutManager::width_mode(self : GridLayoutManager) -> Int32 {
  self.as_recycler_view_layout_manager().width_mode()
}

///|
/// Return the height measurement spec mode that is currently relevant to the LayoutManager.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getHeightMode()>
pub fn GridLayoutManager::height_mode(self : GridLayoutManager) -> Int32 {
  self.as_recycler_view_layout_manager().height_mode()
}

///|
/// Returns the width that is currently relevant to the LayoutManager.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getWidth()>
pub fn GridLayoutManager::width(self : GridLayoutManager) -> Int32 {
  self.as_recycler_view_layout_manager().width()
}

///|
/// Returns the height that is currently relevant to the LayoutManager.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getHeight()>
pub fn GridLayoutManager::height(self : GridLayoutManager) -> Int32 {
  self.as_recycler_view_layout_manager().height()
}

///|
/// Return the left padding of the parent RecyclerView
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getPaddingLeft()>
pub fn GridLayoutManager::padding_left(self : GridLayoutManager) -> Int32 {
  self.as_recycler_view_layout_manager().padding_left()
}

///|
/// Return the top padding of the parent RecyclerView
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getPaddingTop()>
pub fn GridLayoutManager::padding_top(self : GridLayoutManager) -> Int32 {
  self.as_recycler_view_layout_manager().padding_top()
}

///|
/// Return the right padding of the parent RecyclerView
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getPaddingRight()>
pub fn GridLayoutManager::padding_right(self : GridLayoutManager) -> Int32 {
  self.as_recycler_view_layout_manager().padding_right()
}

///|
/// Return the bottom padding of the parent RecyclerView
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getPaddingBottom()>
pub fn GridLayoutManager::padding_bottom(self : GridLayoutManager) -> Int32 {
  self.as_recycler_view_layout_manager().padding_bottom()
}

///|
/// Return the start padding of the parent RecyclerView
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getPaddingStart()>
pub fn GridLayoutManager::padding_start(self : GridLayoutManager) -> Int32 {
  self.as_recycler_view_layout_manager().padding_start()
}

///|
/// Return the end padding of the parent RecyclerView
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getPaddingEnd()>
pub fn GridLayoutManager::padding_end(self : GridLayoutManager) -> Int32 {
  self.as_recycler_view_layout_manager().padding_end()
}

///|
/// Returns true if the RecyclerView this LayoutManager is bound to has focus.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#isFocused()>
pub fn GridLayoutManager::is_focused(self : GridLayoutManager) -> Bool {
  self.as_recycler_view_layout_manager().is_focused()
}

///|
/// Returns true if the RecyclerView this LayoutManager is bound to has or contains focus.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#hasFocus()>
pub fn GridLayoutManager::has_focus(self : GridLayoutManager) -> Bool {
  self.as_recycler_view_layout_manager().has_focus()
}

///|
/// Returns the item View which has or contains focus.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getFocusedChild()>
pub fn GridLayoutManager::focused_child(
  self : GridLayoutManager,
) -> @AndroidView.View? {
  self.as_recycler_view_layout_manager().focused_child()
}

///|
/// Returns the number of items in the adapter bound to the parent RecyclerView.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getItemCount()>
pub fn GridLayoutManager::item_count(self : GridLayoutManager) -> Int32 {
  self.as_recycler_view_layout_manager().item_count()
}

///|
/// Offset all child views attached to the parent RecyclerView by dx pixels along the horizontal axis.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#offsetChildrenHorizontal(int)>
pub fn GridLayoutManager::offset_children_horizontal(
  self : GridLayoutManager,
  dx : Int32,
) -> Unit {
  self.as_recycler_view_layout_manager().offset_children_horizontal(dx)
}

///|
/// Offset all child views attached to the parent RecyclerView by dy pixels along the vertical axis.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#offsetChildrenVertical(int)>
pub fn GridLayoutManager::offset_children_vertical(
  self : GridLayoutManager,
  dy : Int32,
) -> Unit {
  self.as_recycler_view_layout_manager().offset_children_vertical(dy)
}

///|
/// Flags a view so that it will not be scrapped or recycled.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#ignoreView(android.view.View)>
pub fn[T : @AndroidView.IsView] GridLayoutManager::ignore_view(
  self : GridLayoutManager,
  view : T,
) -> Unit {
  self.as_recycler_view_layout_manager().ignore_view(view)
}

///|
/// View can be scrapped and recycled again.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#stopIgnoringView(android.view.View)>
pub fn[T : @AndroidView.IsView] GridLayoutManager::stop_ignoring_view(
  self : GridLayoutManager,
  view : T,
) -> Unit {
  self.as_recycler_view_layout_manager().stop_ignoring_view(view)
}

///|
/// Temporarily detach and scrap all currently attached child views.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#detachAndScrapAttachedViews(androidx.recyclerview.widget.RecyclerView.Recycler)>
pub fn[T : IsRecyclerView_Recycler] GridLayoutManager::detach_and_scrap_attached_views(
  self : GridLayoutManager,
  recycler : T,
) -> Unit {
  self
  .as_recycler_view_layout_manager()
  .detach_and_scrap_attached_views(recycler)
}

///|
/// Measure a child view using standard measurement policy, taking the padding of the parent RecyclerView and any added item decorations into account.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#measureChild(android.view.View,%20int,%20int)>
pub fn[T : @AndroidView.IsView] GridLayoutManager::measure_child(
  self : GridLayoutManager,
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
pub fn GridLayoutManager::is_measurement_cache_enabled(
  self : GridLayoutManager,
) -> Bool {
  self.as_recycler_view_layout_manager().is_measurement_cache_enabled()
}

///|
/// Sets whether RecyclerView should use its own measurement cache for the children.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#setMeasurementCacheEnabled(boolean)>
pub fn GridLayoutManager::set_measurement_cache_enabled(
  self : GridLayoutManager,
  measurement_cache_enabled : Bool,
) -> Unit {
  self
  .as_recycler_view_layout_manager()
  .set_measurement_cache_enabled(measurement_cache_enabled)
}

///|
/// Measure a child view using standard measurement policy, taking the padding of the parent RecyclerView, any added item decorations and the child margins into account.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#measureChildWithMargins(android.view.View,%20int,%20int)>
pub fn[T : @AndroidView.IsView] GridLayoutManager::measure_child_with_margins(
  self : GridLayoutManager,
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
pub fn[T : @AndroidView.IsView] GridLayoutManager::get_decorated_measured_width(
  self : GridLayoutManager,
  child : T,
) -> Int32 {
  self.as_recycler_view_layout_manager().get_decorated_measured_width(child)
}

///|
/// Returns the measured height of the given child, plus the additional size of any insets applied by `ItemDecoration ItemDecorations`.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getDecoratedMeasuredHeight(android.view.View)>
pub fn[T : @AndroidView.IsView] GridLayoutManager::get_decorated_measured_height(
  self : GridLayoutManager,
  child : T,
) -> Int32 {
  self.as_recycler_view_layout_manager().get_decorated_measured_height(child)
}

///|
/// Lay out the given child view within the RecyclerView using coordinates that include any current `ItemDecoration ItemDecorations`.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#layoutDecorated(android.view.View,%20int,%20int,%20int,%20int)>
pub fn[T : @AndroidView.IsView] GridLayoutManager::layout_decorated(
  self : GridLayoutManager,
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
pub fn[T : @AndroidView.IsView] GridLayoutManager::layout_decorated_with_margins(
  self : GridLayoutManager,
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
pub fn[T0 : @AndroidView.IsView, T2 : @AndroidGraphics.IsRect] GridLayoutManager::get_transformed_bounding_box(
  self : GridLayoutManager,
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
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidGraphics.IsRect] GridLayoutManager::get_decorated_bounds_with_margins(
  self : GridLayoutManager,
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
pub fn[T : @AndroidView.IsView] GridLayoutManager::get_decorated_left(
  self : GridLayoutManager,
  child : T,
) -> Int32 {
  self.as_recycler_view_layout_manager().get_decorated_left(child)
}

///|
/// Returns the top edge of the given child view within its parent, offset by any applied `ItemDecoration ItemDecorations`.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getDecoratedTop(android.view.View)>
pub fn[T : @AndroidView.IsView] GridLayoutManager::get_decorated_top(
  self : GridLayoutManager,
  child : T,
) -> Int32 {
  self.as_recycler_view_layout_manager().get_decorated_top(child)
}

///|
/// Returns the right edge of the given child view within its parent, offset by any applied `ItemDecoration ItemDecorations`.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getDecoratedRight(android.view.View)>
pub fn[T : @AndroidView.IsView] GridLayoutManager::get_decorated_right(
  self : GridLayoutManager,
  child : T,
) -> Int32 {
  self.as_recycler_view_layout_manager().get_decorated_right(child)
}

///|
/// Returns the bottom edge of the given child view within its parent, offset by any applied `ItemDecoration ItemDecorations`.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getDecoratedBottom(android.view.View)>
pub fn[T : @AndroidView.IsView] GridLayoutManager::get_decorated_bottom(
  self : GridLayoutManager,
  child : T,
) -> Int32 {
  self.as_recycler_view_layout_manager().get_decorated_bottom(child)
}

///|
/// Calculates the item decor insets applied to the given child and updates the provided Rect instance with the inset values.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#calculateItemDecorationsForChild(android.view.View,%20android.graphics.Rect)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidGraphics.IsRect] GridLayoutManager::calculate_item_decorations_for_child(
  self : GridLayoutManager,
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
pub fn[T : @AndroidView.IsView] GridLayoutManager::get_top_decoration_height(
  self : GridLayoutManager,
  child : T,
) -> Int32 {
  self.as_recycler_view_layout_manager().get_top_decoration_height(child)
}

///|
/// Returns the total height of item decorations applied to child's bottom.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getBottomDecorationHeight(android.view.View)>
pub fn[T : @AndroidView.IsView] GridLayoutManager::get_bottom_decoration_height(
  self : GridLayoutManager,
  child : T,
) -> Int32 {
  self.as_recycler_view_layout_manager().get_bottom_decoration_height(child)
}

///|
/// Returns the total width of item decorations applied to child's left.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getLeftDecorationWidth(android.view.View)>
pub fn[T : @AndroidView.IsView] GridLayoutManager::get_left_decoration_width(
  self : GridLayoutManager,
  child : T,
) -> Int32 {
  self.as_recycler_view_layout_manager().get_left_decoration_width(child)
}

///|
/// Returns the total width of item decorations applied to child's right.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getRightDecorationWidth(android.view.View)>
pub fn[T : @AndroidView.IsView] GridLayoutManager::get_right_decoration_width(
  self : GridLayoutManager,
  child : T,
) -> Int32 {
  self.as_recycler_view_layout_manager().get_right_decoration_width(child)
}

///|
/// This method gives a LayoutManager an opportunity to intercept the initial focus search before the default behavior of `FocusFinder` is used.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#onInterceptFocusSearch(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] GridLayoutManager::on_intercept_focus_search(
  self : GridLayoutManager,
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
] GridLayoutManager::request_child_rectangle_on_screen(
  self : GridLayoutManager,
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
] GridLayoutManager::request_child_rectangle_on_screen_bool(
  self : GridLayoutManager,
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
pub fn[T : @AndroidView.IsView] GridLayoutManager::is_view_partially_visible(
  self : GridLayoutManager,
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
pub fn[T0 : IsRecyclerView, T1 : @AndroidView.IsView, T2 : @AndroidView.IsView] GridLayoutManager::on_request_child_focus(
  self : GridLayoutManager,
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
] GridLayoutManager::on_request_child_focus_state_view_view(
  self : GridLayoutManager,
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
pub fn[T0 : IsRecyclerView_Adapter, T1 : IsRecyclerView_Adapter] GridLayoutManager::on_adapter_changed(
  self : GridLayoutManager,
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
pub fn[T0 : IsRecyclerView, T1 : @JavaUtil.IsArrayList] GridLayoutManager::on_add_focusables(
  self : GridLayoutManager,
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
pub fn[T : IsRecyclerView] GridLayoutManager::on_items_updated(
  self : GridLayoutManager,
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
pub fn[T0 : IsRecyclerView_Recycler, T1 : IsRecyclerView_State] GridLayoutManager::on_measure(
  self : GridLayoutManager,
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
pub fn GridLayoutManager::set_measured_dimension(
  self : GridLayoutManager,
  width_size : Int32,
  height_size : Int32,
) -> Unit {
  self
  .as_recycler_view_layout_manager()
  .set_measured_dimension(width_size, height_size)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getMinimumWidth()>
pub fn GridLayoutManager::minimum_width(self : GridLayoutManager) -> Int32 {
  self.as_recycler_view_layout_manager().minimum_width()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getMinimumHeight()>
pub fn GridLayoutManager::minimum_height(self : GridLayoutManager) -> Int32 {
  self.as_recycler_view_layout_manager().minimum_height()
}

///|
/// RecyclerView calls this method to notify LayoutManager that scroll state has changed.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#onScrollStateChanged(int)>
pub fn GridLayoutManager::on_scroll_state_changed(
  self : GridLayoutManager,
  state : Int32,
) -> Unit {
  self.as_recycler_view_layout_manager().on_scroll_state_changed(state)
}

///|
/// Removes all views and recycles them using the given recycler.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#removeAndRecycleAllViews(androidx.recyclerview.widget.RecyclerView.Recycler)>
pub fn[T : IsRecyclerView_Recycler] GridLayoutManager::remove_and_recycle_all_views(
  self : GridLayoutManager,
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
] GridLayoutManager::on_initialize_accessibility_event_recycler_state_accessibility_event(
  self : GridLayoutManager,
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
pub fn GridLayoutManager::request_simple_animations_in_next_layout(
  self : GridLayoutManager,
) -> Unit {
  self
  .as_recycler_view_layout_manager()
  .request_simple_animations_in_next_layout()
}

///|
/// Returns the selection mode for accessibility.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager#getSelectionModeForAccessibility(androidx.recyclerview.widget.RecyclerView.Recycler,%20androidx.recyclerview.widget.RecyclerView.State)>
pub fn[T0 : IsRecyclerView_Recycler, T1 : IsRecyclerView_State] GridLayoutManager::get_selection_mode_for_accessibility(
  self : GridLayoutManager,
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
pub fn[T0 : IsRecyclerView_Recycler, T1 : IsRecyclerView_State] GridLayoutManager::is_layout_hierarchical(
  self : GridLayoutManager,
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
] GridLayoutManager::perform_accessibility_action(
  self : GridLayoutManager,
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
] GridLayoutManager::perform_accessibility_action_for_item(
  self : GridLayoutManager,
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
