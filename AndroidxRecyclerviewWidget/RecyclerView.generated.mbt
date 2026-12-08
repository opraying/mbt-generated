///|
/// A flexible view for providing a limited window into a large data set.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView>
/// java: androidx.recyclerview.widget.RecyclerView
pub struct RecyclerView(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RecyclerView with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RecyclerView with fn from_jobject(obj) {
  RecyclerView(obj)
}

///|
pub impl @JniRuntime.JavaObject for RecyclerView with fn static_class_name() {
  Some(b"androidx/recyclerview/widget/RecyclerView")
}

///|
pub impl Eq for RecyclerView with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RecyclerView with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RecyclerView with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RecyclerView with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RecyclerView with Eq::{equal, not_equal}

///|
pub extend RecyclerView with Hash::{hash_combine, hash}

///|
pub extend RecyclerView with Show::{output, to_string}

///|
pub impl @debug.Debug for RecyclerView with fn to_repr(self) {
  @debug.Repr::opaque_("RecyclerView", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend RecyclerView with @debug.Debug::{to_repr}

///|
pub(open) trait IsRecyclerView {
  fn as_recycler_view(Self) -> RecyclerView
}

///|
pub impl IsRecyclerView for RecyclerView with fn as_recycler_view(self) {
  self
}

///|
pub extend RecyclerView with IsRecyclerView::{as_recycler_view}

///|
pub impl @AndroidGraphicsDrawable.IsDrawable_Callback for RecyclerView with fn as_drawable_callback(
  self,
) {
  @AndroidGraphicsDrawable.Drawable_Callback::from_jobject(self.0)
}

///|
pub extend RecyclerView with @AndroidGraphicsDrawable.IsDrawable_Callback::{
  as_drawable_callback,
}

///|
pub impl @AndroidView.IsKeyEvent_Callback for RecyclerView with fn as_key_event_callback(
  self,
) {
  @AndroidView.KeyEvent_Callback::from_jobject(self.0)
}

///|
pub extend RecyclerView with @AndroidView.IsKeyEvent_Callback::{
  as_key_event_callback,
}

///|
pub impl @AndroidView.IsView for RecyclerView with fn as_view(self) {
  @AndroidView.View::from_jobject(self.0)
}

///|
pub extend RecyclerView with @AndroidView.IsView::{as_view}

///|
pub impl @AndroidView.IsViewGroup for RecyclerView with fn as_view_group(self) {
  @AndroidView.ViewGroup::from_jobject(self.0)
}

///|
pub extend RecyclerView with @AndroidView.IsViewGroup::{as_view_group}

///|
pub impl @AndroidView.IsViewManager for RecyclerView with fn as_view_manager(
  self,
) {
  @AndroidView.ViewManager::from_jobject(self.0)
}

///|
pub extend RecyclerView with @AndroidView.IsViewManager::{as_view_manager}

///|
pub impl @AndroidView.IsViewParent for RecyclerView with fn as_view_parent(self) {
  @AndroidView.ViewParent::from_jobject(self.0)
}

///|
pub extend RecyclerView with @AndroidView.IsViewParent::{as_view_parent}

///|
pub impl @AndroidViewAccessibility.IsAccessibilityEventSource for RecyclerView with fn as_accessibility_event_source(
  self,
) {
  @AndroidViewAccessibility.AccessibilityEventSource::from_jobject(self.0)
}

///|
pub extend RecyclerView with @AndroidViewAccessibility.IsAccessibilityEventSource::{
  as_accessibility_event_source,
}

///|
pub impl @AndroidxCoreView.IsNestedScrollingChild for RecyclerView with fn as_nested_scrolling_child(
  self,
) {
  @AndroidxCoreView.NestedScrollingChild::from_jobject(self.0)
}

///|
pub extend RecyclerView with @AndroidxCoreView.IsNestedScrollingChild::{
  as_nested_scrolling_child,
}

///|
pub impl @AndroidxCoreView.IsNestedScrollingChild2 for RecyclerView with fn as_nested_scrolling_child2(
  self,
) {
  @AndroidxCoreView.NestedScrollingChild2::from_jobject(self.0)
}

///|
pub extend RecyclerView with @AndroidxCoreView.IsNestedScrollingChild2::{
  as_nested_scrolling_child2,
}

///|
pub impl @AndroidxCoreView.IsNestedScrollingChild3 for RecyclerView with fn as_nested_scrolling_child3(
  self,
) {
  @AndroidxCoreView.NestedScrollingChild3::from_jobject(self.0)
}

///|
pub extend RecyclerView with @AndroidxCoreView.IsNestedScrollingChild3::{
  as_nested_scrolling_child3,
}

///|
pub impl @AndroidxCoreView.IsScrollingView for RecyclerView with fn as_scrolling_view(
  self,
) {
  @AndroidxCoreView.ScrollingView::from_jobject(self.0)
}

///|
pub extend RecyclerView with @AndroidxCoreView.IsScrollingView::{
  as_scrolling_view,
}

///|
pub impl @JavaLang.IsObject for RecyclerView with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RecyclerView with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#HORIZONTAL>
pub const RecyclerView_HORIZONTAL : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#INVALID_TYPE>
pub const RecyclerView_INVALID_TYPE : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#NO_ID>
pub const RecyclerView_NO_ID : Int64 = -1L

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#NO_POSITION>
pub const RecyclerView_NO_POSITION : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#SCROLL_STATE_DRAGGING>
pub const RecyclerView_SCROLL_STATE_DRAGGING : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#SCROLL_STATE_IDLE>
pub const RecyclerView_SCROLL_STATE_IDLE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#SCROLL_STATE_SETTLING>
pub const RecyclerView_SCROLL_STATE_SETTLING : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#TOUCH_SLOP_DEFAULT>
pub const RecyclerView_TOUCH_SLOP_DEFAULT : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#TOUCH_SLOP_PAGING>
pub const RecyclerView_TOUCH_SLOP_PAGING : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#UNDEFINED_DURATION>
pub const RecyclerView_UNDEFINED_DURATION : Int32 = -2147483648

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#VERTICAL>
pub const RecyclerView_VERTICAL : Int32 = 1

///|
let m_recycler_view__accessibility_class_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"getAccessibilityClassName", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#getAccessibilityClassName()>
pub fn RecyclerView::accessibility_class_name(
  self : RecyclerView,
) -> @JavaLang.CharSequence? {
  let value = m_recycler_view__accessibility_class_name.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_recycler_view__adapter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"getAdapter", b"()Landroidx/recyclerview/widget/RecyclerView$Adapter;",
  false,
)

///|
/// Retrieves the previously set adapter or null if no adapter is set.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#getAdapter()>
pub fn RecyclerView::adapter(
  self : RecyclerView,
) -> RecyclerView_Adapter[@JniRuntime.JObject]? {
  let value = m_recycler_view__adapter.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(RecyclerView_Adapter::from_jobject(obj))
  }
}

///|
let m_recycler_view__add_focusables_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"addFocusables", b"(Ljava/util/ArrayList;II)V",
  false,
)

///|
/// signature: (Ljava/util/ArrayList<Landroid/view/View;>;II)V
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#addFocusables(java.util.ArrayList,%20int,%20int)>
pub fn[T : @JavaUtil.IsArrayList] RecyclerView::add_focusables_int(
  self : RecyclerView,
  views : T,
  direction : Int32,
  focusable_mode : Int32,
) -> Unit {
  m_recycler_view__add_focusables_int.invoke_void_obj_i32_i32(
    self.0,
    views.as_array_list().as_jobject(),
    direction,
    focusable_mode,
  )
}

///|
let m_recycler_view__add_item_decoration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"addItemDecoration", b"(Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;)V",
  false,
)

///|
/// Add an `ItemDecoration` to this RecyclerView.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#addItemDecoration(androidx.recyclerview.widget.RecyclerView.ItemDecoration)>
pub fn[T : IsRecyclerView_ItemDecoration] RecyclerView::add_item_decoration(
  self : RecyclerView,
  decor : T,
) -> Unit {
  m_recycler_view__add_item_decoration.invoke_void_obj(
    self.0,
    decor.as_recycler_view_item_decoration().as_jobject(),
  )
}

///|
let m_recycler_view__add_item_decoration_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"addItemDecoration", b"(Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;I)V",
  false,
)

///|
/// Add an `ItemDecoration` to this RecyclerView.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#addItemDecoration(androidx.recyclerview.widget.RecyclerView.ItemDecoration,%20int)>
pub fn[T : IsRecyclerView_ItemDecoration] RecyclerView::add_item_decoration_int(
  self : RecyclerView,
  decor : T,
  index : Int32,
) -> Unit {
  m_recycler_view__add_item_decoration_int.invoke_void_obj_i32(
    self.0,
    decor.as_recycler_view_item_decoration().as_jobject(),
    index,
  )
}

///|
let m_recycler_view__add_on_child_attach_state_change_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"addOnChildAttachStateChangeListener",
  b"(Landroidx/recyclerview/widget/RecyclerView$OnChildAttachStateChangeListener;)V",
  false,
)

///|
/// Register a listener that will be notified whenever a child view is attached to or detached from RecyclerView.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#addOnChildAttachStateChangeListener(androidx.recyclerview.widget.RecyclerView.OnChildAttachStateChangeListener)>
pub fn[T : IsRecyclerView_OnChildAttachStateChangeListener] RecyclerView::add_on_child_attach_state_change_listener(
  self : RecyclerView,
  listener : T,
) -> Unit {
  m_recycler_view__add_on_child_attach_state_change_listener.invoke_void_obj(
    self.0,
    listener
    .as_recycler_view_on_child_attach_state_change_listener()
    .as_jobject(),
  )
}

///|
let m_recycler_view__add_on_item_touch_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"addOnItemTouchListener", b"(Landroidx/recyclerview/widget/RecyclerView$OnItemTouchListener;)V",
  false,
)

///|
/// Add an `OnItemTouchListener` to intercept touch events before they are dispatched to child views or this view's standard scrolling behavior.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#addOnItemTouchListener(androidx.recyclerview.widget.RecyclerView.OnItemTouchListener)>
pub fn[T : IsRecyclerView_OnItemTouchListener] RecyclerView::add_on_item_touch_listener(
  self : RecyclerView,
  listener : T,
) -> Unit {
  m_recycler_view__add_on_item_touch_listener.invoke_void_obj(
    self.0,
    listener.as_recycler_view_on_item_touch_listener().as_jobject(),
  )
}

///|
let m_recycler_view__add_on_scroll_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"addOnScrollListener", b"(Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;)V",
  false,
)

///|
/// Add a listener that will be notified of any changes in scroll state or position.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#addOnScrollListener(androidx.recyclerview.widget.RecyclerView.OnScrollListener)>
pub fn[T : IsRecyclerView_OnScrollListener] RecyclerView::add_on_scroll_listener(
  self : RecyclerView,
  listener : T,
) -> Unit {
  m_recycler_view__add_on_scroll_listener.invoke_void_obj(
    self.0,
    listener.as_recycler_view_on_scroll_listener().as_jobject(),
  )
}

///|
let m_recycler_view__add_recycler_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"addRecyclerListener", b"(Landroidx/recyclerview/widget/RecyclerView$RecyclerListener;)V",
  false,
)

///|
/// Register a listener that will be notified whenever a child view is recycled.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#addRecyclerListener(androidx.recyclerview.widget.RecyclerView.RecyclerListener)>
pub fn[T : IsRecyclerView_RecyclerListener] RecyclerView::add_recycler_listener(
  self : RecyclerView,
  listener : T,
) -> Unit {
  m_recycler_view__add_recycler_listener.invoke_void_obj(
    self.0,
    listener.as_recycler_view_recycler_listener().as_jobject(),
  )
}

///|
let m_recycler_view__baseline : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"getBaseline", b"()I", false,
)

///|
/// Return the offset of the RecyclerView's text baseline from the its top boundary.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#getBaseline()>
pub fn RecyclerView::baseline(self : RecyclerView) -> Int32 {
  let value = m_recycler_view__baseline.invoke_i32_0(self.0)
  value
}

///|
let m_recycler_view__check_layout_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"checkLayoutParams", b"(Landroid/view/ViewGroup$LayoutParams;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#checkLayoutParams(android.view.ViewGroup.LayoutParams)>
pub fn[T : @AndroidView.IsViewGroup_LayoutParams] RecyclerView::check_layout_params(
  self : RecyclerView,
  p : T,
) -> Bool {
  let value = m_recycler_view__check_layout_params.invoke_bool_obj(
    self.0,
    p.as_view_group_layout_params().as_jobject(),
  )
  value
}

///|
let m_recycler_view__clear_on_child_attach_state_change_listeners : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"clearOnChildAttachStateChangeListeners",
  b"()V", false,
)

///|
/// Removes all listeners that were added via `#addOnChildAttachStateChangeListener(OnChildAttachStateChangeListener)`.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#clearOnChildAttachStateChangeListeners()>
pub fn RecyclerView::clear_on_child_attach_state_change_listeners(
  self : RecyclerView,
) -> Unit {
  m_recycler_view__clear_on_child_attach_state_change_listeners.invoke_void_0(
    self.0,
  )
}

///|
let m_recycler_view__clear_on_scroll_listeners : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"clearOnScrollListeners", b"()V",
  false,
)

///|
/// Remove all secondary listener that were notified of any changes in scroll state or position.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#clearOnScrollListeners()>
pub fn RecyclerView::clear_on_scroll_listeners(self : RecyclerView) -> Unit {
  m_recycler_view__clear_on_scroll_listeners.invoke_void_0(self.0)
}

///|
let m_recycler_view__clip_to_padding : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"getClipToPadding", b"()Z", false,
)

///|
/// Returns whether this RecyclerView will clip its children to its padding, and resize (but not clip) any EdgeEffect to the padded region, if padding is present.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#getClipToPadding()>
pub fn RecyclerView::clip_to_padding(self : RecyclerView) -> Bool {
  let value = m_recycler_view__clip_to_padding.invoke_bool_0(self.0)
  value
}

///|
let m_recycler_view__compat_accessibility_delegate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"getCompatAccessibilityDelegate",
  b"()Landroidx/recyclerview/widget/RecyclerViewAccessibilityDelegate;", false,
)

///|
/// Returns the accessibility delegate compatibility implementation used by the RecyclerView.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#getCompatAccessibilityDelegate()>
pub fn RecyclerView::compat_accessibility_delegate(
  self : RecyclerView,
) -> RecyclerViewAccessibilityDelegate? {
  let value = m_recycler_view__compat_accessibility_delegate.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(RecyclerViewAccessibilityDelegate::from_jobject(obj))
  }
}

///|
let m_recycler_view__compute_horizontal_scroll_extent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"computeHorizontalScrollExtent",
  b"()I", false,
)

///|
/// Compute the horizontal extent of the horizontal scrollbar's thumb within the horizontal range.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#computeHorizontalScrollExtent()>
pub fn RecyclerView::compute_horizontal_scroll_extent(
  self : RecyclerView,
) -> Int32 {
  let value = m_recycler_view__compute_horizontal_scroll_extent.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_recycler_view__compute_horizontal_scroll_offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"computeHorizontalScrollOffset",
  b"()I", false,
)

///|
/// Compute the horizontal offset of the horizontal scrollbar's thumb within the horizontal range.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#computeHorizontalScrollOffset()>
pub fn RecyclerView::compute_horizontal_scroll_offset(
  self : RecyclerView,
) -> Int32 {
  let value = m_recycler_view__compute_horizontal_scroll_offset.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_recycler_view__compute_horizontal_scroll_range : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"computeHorizontalScrollRange",
  b"()I", false,
)

///|
/// Compute the horizontal range that the horizontal scrollbar represents.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#computeHorizontalScrollRange()>
pub fn RecyclerView::compute_horizontal_scroll_range(
  self : RecyclerView,
) -> Int32 {
  let value = m_recycler_view__compute_horizontal_scroll_range.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_recycler_view__compute_vertical_scroll_extent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"computeVerticalScrollExtent", b"()I",
  false,
)

///|
/// Compute the vertical extent of the vertical scrollbar's thumb within the vertical range.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#computeVerticalScrollExtent()>
pub fn RecyclerView::compute_vertical_scroll_extent(
  self : RecyclerView,
) -> Int32 {
  let value = m_recycler_view__compute_vertical_scroll_extent.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_recycler_view__compute_vertical_scroll_offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"computeVerticalScrollOffset", b"()I",
  false,
)

///|
/// Compute the vertical offset of the vertical scrollbar's thumb within the vertical range.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#computeVerticalScrollOffset()>
pub fn RecyclerView::compute_vertical_scroll_offset(
  self : RecyclerView,
) -> Int32 {
  let value = m_recycler_view__compute_vertical_scroll_offset.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_recycler_view__compute_vertical_scroll_range : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"computeVerticalScrollRange", b"()I",
  false,
)

///|
/// Compute the vertical range that the vertical scrollbar represents.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#computeVerticalScrollRange()>
pub fn RecyclerView::compute_vertical_scroll_range(
  self : RecyclerView,
) -> Int32 {
  let value = m_recycler_view__compute_vertical_scroll_range.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_recycler_view__dispatch_key_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"dispatchKeyEvent", b"(Landroid/view/KeyEvent;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#dispatchKeyEvent(android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] RecyclerView::dispatch_key_event(
  self : RecyclerView,
  event : T?,
) -> Bool {
  let held0 = match event {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_key_event().as_jobject()
  }
  let value = m_recycler_view__dispatch_key_event.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_recycler_view__dispatch_nested_fling : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"dispatchNestedFling", b"(FFZ)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#dispatchNestedFling(float,%20float,%20boolean)>
pub fn RecyclerView::dispatch_nested_fling(
  self : RecyclerView,
  velocity_x : Float,
  velocity_y : Float,
  consumed : Bool,
) -> Bool {
  let args = m_recycler_view__dispatch_nested_fling.borrow_args(3)
  args.set_f32(0, velocity_x)
  args.set_f32(1, velocity_y)
  args.set_bool(2, consumed)
  let value = m_recycler_view__dispatch_nested_fling.invoke_bool(self.0, args)
  m_recycler_view__dispatch_nested_fling.release_args()
  value
}

///|
let m_recycler_view__dispatch_nested_pre_fling : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"dispatchNestedPreFling", b"(FF)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#dispatchNestedPreFling(float,%20float)>
pub fn RecyclerView::dispatch_nested_pre_fling(
  self : RecyclerView,
  velocity_x : Float,
  velocity_y : Float,
) -> Bool {
  let args = m_recycler_view__dispatch_nested_pre_fling.borrow_args(2)
  args.set_f32(0, velocity_x)
  args.set_f32(1, velocity_y)
  let value = m_recycler_view__dispatch_nested_pre_fling.invoke_bool(
    self.0,
    args,
  )
  m_recycler_view__dispatch_nested_pre_fling.release_args()
  value
}

///|
let m_recycler_view__dispatch_nested_pre_scroll : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"dispatchNestedPreScroll", b"(II[I[I)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#dispatchNestedPreScroll(int,%20int,%20int[],%20int[])>
pub fn RecyclerView::dispatch_nested_pre_scroll(
  self : RecyclerView,
  dx : Int32,
  dy : Int32,
  consumed : @JniRuntime.JIntArray,
  offset_in_window : @JniRuntime.JIntArray,
) -> Bool {
  let args = m_recycler_view__dispatch_nested_pre_scroll.borrow_args(4)
  args.set_i32(0, dx)
  args.set_i32(1, dy)
  let held2 = consumed.as_jobject()
  args.set_obj(2, held2)
  let held3 = offset_in_window.as_jobject()
  args.set_obj(3, held3)
  let value = m_recycler_view__dispatch_nested_pre_scroll.invoke_bool(
    self.0,
    args,
  )
  m_recycler_view__dispatch_nested_pre_scroll.release_args()
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  value
}

///|
let m_recycler_view__dispatch_nested_pre_scroll_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"dispatchNestedPreScroll", b"(II[I[II)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#dispatchNestedPreScroll(int,%20int,%20int[],%20int[],%20int)>
pub fn RecyclerView::dispatch_nested_pre_scroll_int(
  self : RecyclerView,
  dx : Int32,
  dy : Int32,
  consumed : @JniRuntime.JIntArray,
  offset_in_window : @JniRuntime.JIntArray,
  type_ : Int32,
) -> Bool {
  let args = m_recycler_view__dispatch_nested_pre_scroll_int.borrow_args(5)
  args.set_i32(0, dx)
  args.set_i32(1, dy)
  let held2 = consumed.as_jobject()
  args.set_obj(2, held2)
  let held3 = offset_in_window.as_jobject()
  args.set_obj(3, held3)
  args.set_i32(4, type_)
  let value = m_recycler_view__dispatch_nested_pre_scroll_int.invoke_bool(
    self.0,
    args,
  )
  m_recycler_view__dispatch_nested_pre_scroll_int.release_args()
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  value
}

///|
let m_recycler_view__dispatch_nested_scroll : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"dispatchNestedScroll", b"(IIII[I)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#dispatchNestedScroll(int,%20int,%20int,%20int,%20int[])>
pub fn RecyclerView::dispatch_nested_scroll(
  self : RecyclerView,
  dx_consumed : Int32,
  dy_consumed : Int32,
  dx_unconsumed : Int32,
  dy_unconsumed : Int32,
  offset_in_window : @JniRuntime.JIntArray,
) -> Bool {
  let args = m_recycler_view__dispatch_nested_scroll.borrow_args(5)
  args.set_i32(0, dx_consumed)
  args.set_i32(1, dy_consumed)
  args.set_i32(2, dx_unconsumed)
  args.set_i32(3, dy_unconsumed)
  let held4 = offset_in_window.as_jobject()
  args.set_obj(4, held4)
  let value = m_recycler_view__dispatch_nested_scroll.invoke_bool(self.0, args)
  m_recycler_view__dispatch_nested_scroll.release_args()
  @JniRuntime.keepalive(held4)
  value
}

///|
let m_recycler_view__dispatch_nested_scroll_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"dispatchNestedScroll", b"(IIII[II)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#dispatchNestedScroll(int,%20int,%20int,%20int,%20int[],%20int)>
pub fn RecyclerView::dispatch_nested_scroll_int(
  self : RecyclerView,
  dx_consumed : Int32,
  dy_consumed : Int32,
  dx_unconsumed : Int32,
  dy_unconsumed : Int32,
  offset_in_window : @JniRuntime.JIntArray,
  type_ : Int32,
) -> Bool {
  let args = m_recycler_view__dispatch_nested_scroll_int.borrow_args(6)
  args.set_i32(0, dx_consumed)
  args.set_i32(1, dy_consumed)
  args.set_i32(2, dx_unconsumed)
  args.set_i32(3, dy_unconsumed)
  let held4 = offset_in_window.as_jobject()
  args.set_obj(4, held4)
  args.set_i32(5, type_)
  let value = m_recycler_view__dispatch_nested_scroll_int.invoke_bool(
    self.0,
    args,
  )
  m_recycler_view__dispatch_nested_scroll_int.release_args()
  @JniRuntime.keepalive(held4)
  value
}

///|
let m_recycler_view__dispatch_nested_scroll_int_array_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"dispatchNestedScroll", b"(IIII[II[I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#dispatchNestedScroll(int,%20int,%20int,%20int,%20int[],%20int,%20int[])>
pub fn RecyclerView::dispatch_nested_scroll_int_array_int(
  self : RecyclerView,
  dx_consumed : Int32,
  dy_consumed : Int32,
  dx_unconsumed : Int32,
  dy_unconsumed : Int32,
  offset_in_window : @JniRuntime.JIntArray,
  type_ : Int32,
  consumed : @JniRuntime.JIntArray,
) -> Unit {
  let args = m_recycler_view__dispatch_nested_scroll_int_array_int.borrow_args(
    7,
  )
  args.set_i32(0, dx_consumed)
  args.set_i32(1, dy_consumed)
  args.set_i32(2, dx_unconsumed)
  args.set_i32(3, dy_unconsumed)
  let held4 = offset_in_window.as_jobject()
  args.set_obj(4, held4)
  args.set_i32(5, type_)
  let held6 = consumed.as_jobject()
  args.set_obj(6, held6)
  m_recycler_view__dispatch_nested_scroll_int_array_int.invoke_void(
    self.0,
    args,
  )
  m_recycler_view__dispatch_nested_scroll_int_array_int.release_args()
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held6)
}

///|
let m_recycler_view__dispatch_populate_accessibility_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"dispatchPopulateAccessibilityEvent",
  b"(Landroid/view/accessibility/AccessibilityEvent;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#dispatchPopulateAccessibilityEvent(android.view.accessibility.AccessibilityEvent)>
pub fn[T : @AndroidViewAccessibility.IsAccessibilityEvent] RecyclerView::dispatch_populate_accessibility_event(
  self : RecyclerView,
  event : T,
) -> Bool {
  let value = m_recycler_view__dispatch_populate_accessibility_event.invoke_bool_obj(
    self.0,
    event.as_accessibility_event().as_jobject(),
  )
  value
}

///|
let m_recycler_view__dispatch_restore_instance_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"dispatchRestoreInstanceState",
  b"(Landroid/util/SparseArray;)V", false,
)

///|
/// Override to prevent thawing of any views created by the adapter.
/// signature: (Landroid/util/SparseArray<Landroid/os/Parcelable;>;)V
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#dispatchRestoreInstanceState(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] RecyclerView::dispatch_restore_instance_state(
  self : RecyclerView,
  container : T,
) -> Unit {
  m_recycler_view__dispatch_restore_instance_state.invoke_void_obj(
    self.0,
    container.as_sparse_array().as_jobject(),
  )
}

///|
let m_recycler_view__dispatch_save_instance_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"dispatchSaveInstanceState", b"(Landroid/util/SparseArray;)V",
  false,
)

///|
/// Override to prevent freezing of any views created by the adapter.
/// signature: (Landroid/util/SparseArray<Landroid/os/Parcelable;>;)V
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#dispatchSaveInstanceState(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] RecyclerView::dispatch_save_instance_state(
  self : RecyclerView,
  container : T,
) -> Unit {
  m_recycler_view__dispatch_save_instance_state.invoke_void_obj(
    self.0,
    container.as_sparse_array().as_jobject(),
  )
}

///|
let m_recycler_view__draw : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"draw", b"(Landroid/graphics/Canvas;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#draw(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] RecyclerView::draw(
  self : RecyclerView,
  c : T,
) -> Unit {
  m_recycler_view__draw.invoke_void_obj(self.0, c.as_canvas().as_jobject())
}

///|
let m_recycler_view__draw_child : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"drawChild", b"(Landroid/graphics/Canvas;Landroid/view/View;J)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#drawChild(android.graphics.Canvas,%20android.view.View,%20long)>
pub fn[T0 : @AndroidGraphics.IsCanvas, T1 : @AndroidView.IsView] RecyclerView::draw_child(
  self : RecyclerView,
  canvas : T0,
  child : T1,
  drawing_time : Int64,
) -> Bool {
  let args = m_recycler_view__draw_child.borrow_args(3)
  let held0 = canvas.as_canvas().as_jobject()
  args.set_obj(0, held0)
  let held1 = child.as_view().as_jobject()
  args.set_obj(1, held1)
  args.set_i64(2, drawing_time)
  let value = m_recycler_view__draw_child.invoke_bool(self.0, args)
  m_recycler_view__draw_child.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_recycler_view__edge_effect_factory : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"getEdgeEffectFactory", b"()Landroidx/recyclerview/widget/RecyclerView$EdgeEffectFactory;",
  false,
)

///|
/// Retrieves the previously set `EdgeEffectFactory` or the default factory if nothing was set.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#getEdgeEffectFactory()>
pub fn RecyclerView::edge_effect_factory(
  self : RecyclerView,
) -> RecyclerView_EdgeEffectFactory {
  let value = m_recycler_view__edge_effect_factory.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      RecyclerView_EdgeEffectFactory::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => RecyclerView_EdgeEffectFactory::from_jobject(obj)
  }
}

///|
let m_recycler_view__find_child_view_under : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"findChildViewUnder", b"(FF)Landroid/view/View;",
  false,
)

///|
/// Find the topmost view under the given point.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#findChildViewUnder(float,%20float)>
pub fn RecyclerView::find_child_view_under(
  self : RecyclerView,
  x : Float,
  y : Float,
) -> @AndroidView.View? {
  let args = m_recycler_view__find_child_view_under.borrow_args(2)
  args.set_f32(0, x)
  args.set_f32(1, y)
  let value = m_recycler_view__find_child_view_under.invoke_obj(self.0, args)
  m_recycler_view__find_child_view_under.release_args()
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
let m_recycler_view__find_containing_item_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"findContainingItemView", b"(Landroid/view/View;)Landroid/view/View;",
  false,
)

///|
/// Traverses the ancestors of the given view and returns the item view that contains it and also a direct child of the RecyclerView.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#findContainingItemView(android.view.View)>
pub fn[T : @AndroidView.IsView] RecyclerView::find_containing_item_view(
  self : RecyclerView,
  view : T,
) -> @AndroidView.View? {
  let value = m_recycler_view__find_containing_item_view.invoke_obj_obj(
    self.0,
    view.as_view().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
let m_recycler_view__find_containing_view_holder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"findContainingViewHolder", b"(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
  false,
)

///|
/// Returns the ViewHolder that contains the given view.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#findContainingViewHolder(android.view.View)>
pub fn[T : @AndroidView.IsView] RecyclerView::find_containing_view_holder(
  self : RecyclerView,
  view : T,
) -> RecyclerView_ViewHolder? {
  let value = m_recycler_view__find_containing_view_holder.invoke_obj_obj(
    self.0,
    view.as_view().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(RecyclerView_ViewHolder::from_jobject(obj))
  }
}

///|
let m_recycler_view__find_view_holder_for_adapter_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"findViewHolderForAdapterPosition",
  b"(I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", false,
)

///|
/// Return the ViewHolder for the item in the given position of the data set.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#findViewHolderForAdapterPosition(int)>
pub fn RecyclerView::find_view_holder_for_adapter_position(
  self : RecyclerView,
  position : Int32,
) -> RecyclerView_ViewHolder? {
  let value = m_recycler_view__find_view_holder_for_adapter_position.invoke_obj_i32(
    self.0,
    position,
  )
  match value {
    None => None
    Some(obj) => Some(RecyclerView_ViewHolder::from_jobject(obj))
  }
}

///|
let m_recycler_view__find_view_holder_for_item_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"findViewHolderForItemId", b"(J)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
  false,
)

///|
/// Return the ViewHolder for the item with the given id.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#findViewHolderForItemId(long)>
pub fn RecyclerView::find_view_holder_for_item_id(
  self : RecyclerView,
  id : Int64,
) -> RecyclerView_ViewHolder? {
  let value = m_recycler_view__find_view_holder_for_item_id.invoke_obj_i64(
    self.0,
    id,
  )
  match value {
    None => None
    Some(obj) => Some(RecyclerView_ViewHolder::from_jobject(obj))
  }
}

///|
let m_recycler_view__find_view_holder_for_layout_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"findViewHolderForLayoutPosition",
  b"(I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", false,
)

///|
/// Return the ViewHolder for the item in the given position of the data set as of the latest layout pass.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#findViewHolderForLayoutPosition(int)>
pub fn RecyclerView::find_view_holder_for_layout_position(
  self : RecyclerView,
  position : Int32,
) -> RecyclerView_ViewHolder? {
  let value = m_recycler_view__find_view_holder_for_layout_position.invoke_obj_i32(
    self.0,
    position,
  )
  match value {
    None => None
    Some(obj) => Some(RecyclerView_ViewHolder::from_jobject(obj))
  }
}

///|
let m_recycler_view__find_view_holder_for_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"findViewHolderForPosition", b"(I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#findViewHolderForPosition(int)>
pub fn RecyclerView::find_view_holder_for_position(
  self : RecyclerView,
  position : Int32,
) -> RecyclerView_ViewHolder? {
  let value = m_recycler_view__find_view_holder_for_position.invoke_obj_i32(
    self.0,
    position,
  )
  match value {
    None => None
    Some(obj) => Some(RecyclerView_ViewHolder::from_jobject(obj))
  }
}

///|
let m_recycler_view__fling : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"fling", b"(II)Z", false,
)

///|
/// Begin a standard fling with an initial velocity along each axis in pixels per second.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#fling(int,%20int)>
pub fn RecyclerView::fling(
  self : RecyclerView,
  velocity_x : Int32,
  velocity_y : Int32,
) -> Bool {
  let args = m_recycler_view__fling.borrow_args(2)
  args.set_i32(0, velocity_x)
  args.set_i32(1, velocity_y)
  let value = m_recycler_view__fling.invoke_bool(self.0, args)
  m_recycler_view__fling.release_args()
  value
}

///|
let m_recycler_view__focus_search_view_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"focusSearch", b"(Landroid/view/View;I)Landroid/view/View;",
  false,
)

///|
/// Since RecyclerView is a collection ViewGroup that includes virtual children (items that are in the Adapter but not visible in the UI), it employs a more involved focus search strategy that
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#focusSearch(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] RecyclerView::focus_search_view_int(
  self : RecyclerView,
  focused : T,
  direction : Int32,
) -> @AndroidView.View? {
  let args = m_recycler_view__focus_search_view_int.borrow_args(2)
  let held0 = focused.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, direction)
  let value = m_recycler_view__focus_search_view_int.invoke_obj(self.0, args)
  m_recycler_view__focus_search_view_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
let m_recycler_view__generate_default_layout_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"generateDefaultLayoutParams", b"()Landroid/view/ViewGroup$LayoutParams;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#generateDefaultLayoutParams()>
pub fn RecyclerView::generate_default_layout_params(
  self : RecyclerView,
) -> @AndroidView.ViewGroup_LayoutParams? {
  let value = m_recycler_view__generate_default_layout_params.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidView.ViewGroup_LayoutParams::from_jobject(obj))
  }
}

///|
let m_recycler_view__generate_layout_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"generateLayoutParams", b"(Landroid/util/AttributeSet;)Landroid/view/ViewGroup$LayoutParams;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#generateLayoutParams(android.util.AttributeSet)>
pub fn[T : @AndroidUtil.IsAttributeSet] RecyclerView::generate_layout_params(
  self : RecyclerView,
  attrs : T,
) -> @AndroidView.ViewGroup_LayoutParams? {
  let value = m_recycler_view__generate_layout_params.invoke_obj_obj(
    self.0,
    attrs.as_attribute_set().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidView.ViewGroup_LayoutParams::from_jobject(obj))
  }
}

///|
let m_recycler_view__generate_layout_params_layout_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"generateLayoutParams", b"(Landroid/view/ViewGroup$LayoutParams;)Landroid/view/ViewGroup$LayoutParams;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#generateLayoutParams(android.view.ViewGroup.LayoutParams)>
pub fn[T : @AndroidView.IsViewGroup_LayoutParams] RecyclerView::generate_layout_params_layout_params(
  self : RecyclerView,
  p : T,
) -> @AndroidView.ViewGroup_LayoutParams? {
  let value = m_recycler_view__generate_layout_params_layout_params.invoke_obj_obj(
    self.0,
    p.as_view_group_layout_params().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidView.ViewGroup_LayoutParams::from_jobject(obj))
  }
}

///|
let m_recycler_view__get_child_adapter_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"getChildAdapterPosition", b"(Landroid/view/View;)I",
  false,
)

///|
/// Return the adapter position that the given child view corresponds to.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#getChildAdapterPosition(android.view.View)>
pub fn[T : @AndroidView.IsView] RecyclerView::get_child_adapter_position(
  self : RecyclerView,
  child : T,
) -> Int32 {
  let value = m_recycler_view__get_child_adapter_position.invoke_i32_obj(
    self.0,
    child.as_view().as_jobject(),
  )
  value
}

///|
let m_recycler_view__get_child_drawing_order_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"getChildDrawingOrder", b"(II)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#getChildDrawingOrder(int,%20int)>
pub fn RecyclerView::get_child_drawing_order_int(
  self : RecyclerView,
  child_count : Int32,
  i : Int32,
) -> Int32 {
  let value = m_recycler_view__get_child_drawing_order_int.invoke_i32_i32_i32(
    self.0,
    child_count,
    i,
  )
  value
}

///|
let m_recycler_view__get_child_item_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"getChildItemId", b"(Landroid/view/View;)J",
  false,
)

///|
/// Return the stable item id that the given child view corresponds to.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#getChildItemId(android.view.View)>
pub fn[T : @AndroidView.IsView] RecyclerView::get_child_item_id(
  self : RecyclerView,
  child : T,
) -> Int64 {
  let value = m_recycler_view__get_child_item_id.invoke_i64_obj(
    self.0,
    child.as_view().as_jobject(),
  )
  value
}

///|
let m_recycler_view__get_child_layout_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"getChildLayoutPosition", b"(Landroid/view/View;)I",
  false,
)

///|
/// Return the adapter position of the given child view as of the latest completed layout pass.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#getChildLayoutPosition(android.view.View)>
pub fn[T : @AndroidView.IsView] RecyclerView::get_child_layout_position(
  self : RecyclerView,
  child : T,
) -> Int32 {
  let value = m_recycler_view__get_child_layout_position.invoke_i32_obj(
    self.0,
    child.as_view().as_jobject(),
  )
  value
}

///|
let m_recycler_view__get_child_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"getChildPosition", b"(Landroid/view/View;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#getChildPosition(android.view.View)>
pub fn[T : @AndroidView.IsView] RecyclerView::get_child_position(
  self : RecyclerView,
  child : T,
) -> Int32 {
  let value = m_recycler_view__get_child_position.invoke_i32_obj(
    self.0,
    child.as_view().as_jobject(),
  )
  value
}

///|
let m_recycler_view__get_child_view_holder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"getChildViewHolder", b"(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
  false,
)

///|
/// Retrieve the `ViewHolder` for the given child view.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#getChildViewHolder(android.view.View)>
pub fn[T : @AndroidView.IsView] RecyclerView::get_child_view_holder(
  self : RecyclerView,
  child : T,
) -> RecyclerView_ViewHolder? {
  let value = m_recycler_view__get_child_view_holder.invoke_obj_obj(
    self.0,
    child.as_view().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(RecyclerView_ViewHolder::from_jobject(obj))
  }
}

///|
let m_recycler_view__get_decorated_bounds_with_margins : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"getDecoratedBoundsWithMargins",
  b"(Landroid/view/View;Landroid/graphics/Rect;)V", false,
)

///|
/// Returns the bounds of the view including its decoration and margins.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#getDecoratedBoundsWithMargins(android.view.View,%20android.graphics.Rect)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidGraphics.IsRect] RecyclerView::get_decorated_bounds_with_margins(
  self : RecyclerView,
  view : T0,
  out_bounds : T1,
) -> Unit {
  m_recycler_view__get_decorated_bounds_with_margins.invoke_void_obj_obj(
    self.0,
    view.as_view().as_jobject(),
    out_bounds.as_rect().as_jobject(),
  )
}

///|
let m_recycler_view__get_item_decoration_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"getItemDecorationAt", b"(I)Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;",
  false,
)

///|
/// Returns an `ItemDecoration` previously added to this RecyclerView.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#getItemDecorationAt(int)>
pub fn RecyclerView::get_item_decoration_at(
  self : RecyclerView,
  index : Int32,
) -> RecyclerView_ItemDecoration {
  let value = m_recycler_view__get_item_decoration_at.invoke_obj_i32(
    self.0,
    index,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      RecyclerView_ItemDecoration::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => RecyclerView_ItemDecoration::from_jobject(obj)
  }
}

///|
let m_recycler_view__has_fixed_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"hasFixedSize", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#hasFixedSize()>
pub fn RecyclerView::has_fixed_size(self : RecyclerView) -> Bool {
  let value = m_recycler_view__has_fixed_size.invoke_bool_0(self.0)
  value
}

///|
let m_recycler_view__has_nested_scrolling_parent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"hasNestedScrollingParent", b"()Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#hasNestedScrollingParent()>
pub fn RecyclerView::has_nested_scrolling_parent(self : RecyclerView) -> Bool {
  let value = m_recycler_view__has_nested_scrolling_parent.invoke_bool_0(self.0)
  value
}

///|
let m_recycler_view__has_nested_scrolling_parent_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"hasNestedScrollingParent", b"(I)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#hasNestedScrollingParent(int)>
pub fn RecyclerView::has_nested_scrolling_parent_int(
  self : RecyclerView,
  type_ : Int32,
) -> Bool {
  let value = m_recycler_view__has_nested_scrolling_parent_int.invoke_bool_i32(
    self.0,
    type_,
  )
  value
}

///|
let m_recycler_view__has_pending_adapter_updates : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"hasPendingAdapterUpdates", b"()Z",
  false,
)

///|
/// Returns whether there are pending adapter updates which are not yet applied to the layout.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#hasPendingAdapterUpdates()>
pub fn RecyclerView::has_pending_adapter_updates(self : RecyclerView) -> Bool {
  let value = m_recycler_view__has_pending_adapter_updates.invoke_bool_0(self.0)
  value
}

///|
let m_recycler_view__invalidate_item_decorations : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"invalidateItemDecorations", b"()V",
  false,
)

///|
/// Invalidates all ItemDecorations.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#invalidateItemDecorations()>
pub fn RecyclerView::invalidate_item_decorations(self : RecyclerView) -> Unit {
  m_recycler_view__invalidate_item_decorations.invoke_void_0(self.0)
}

///|
let m_recycler_view__is_animating : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"isAnimating", b"()Z", false,
)

///|
/// Returns true if RecyclerView is currently running some animations.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#isAnimating()>
pub fn RecyclerView::is_animating(self : RecyclerView) -> Bool {
  let value = m_recycler_view__is_animating.invoke_bool_0(self.0)
  value
}

///|
let m_recycler_view__is_attached_to_window : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"isAttachedToWindow", b"()Z", false,
)

///|
/// Returns true if RecyclerView is attached to window.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#isAttachedToWindow()>
pub fn RecyclerView::is_attached_to_window(self : RecyclerView) -> Bool {
  let value = m_recycler_view__is_attached_to_window.invoke_bool_0(self.0)
  value
}

///|
let m_recycler_view__is_computing_layout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"isComputingLayout", b"()Z", false,
)

///|
/// Returns whether RecyclerView is currently computing a layout.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#isComputingLayout()>
pub fn RecyclerView::is_computing_layout(self : RecyclerView) -> Bool {
  let value = m_recycler_view__is_computing_layout.invoke_bool_0(self.0)
  value
}

///|
let m_recycler_view__is_layout_frozen : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"isLayoutFrozen", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#isLayoutFrozen()>
pub fn RecyclerView::is_layout_frozen(self : RecyclerView) -> Bool {
  let value = m_recycler_view__is_layout_frozen.invoke_bool_0(self.0)
  value
}

///|
let m_recycler_view__is_layout_suppressed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"isLayoutSuppressed", b"()Z", false,
)

///|
/// Returns whether layout and scroll calls on this container are currently being suppressed, due to an earlier call to `#suppressLayout(boolean)`.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#isLayoutSuppressed()>
pub fn RecyclerView::is_layout_suppressed(self : RecyclerView) -> Bool {
  let value = m_recycler_view__is_layout_suppressed.invoke_bool_0(self.0)
  value
}

///|
let m_recycler_view__is_nested_scrolling_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"isNestedScrollingEnabled", b"()Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#isNestedScrollingEnabled()>
pub fn RecyclerView::is_nested_scrolling_enabled(self : RecyclerView) -> Bool {
  let value = m_recycler_view__is_nested_scrolling_enabled.invoke_bool_0(self.0)
  value
}

///|
let m_recycler_view__item_animator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"getItemAnimator", b"()Landroidx/recyclerview/widget/RecyclerView$ItemAnimator;",
  false,
)

///|
/// Gets the current ItemAnimator for this RecyclerView.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#getItemAnimator()>
pub fn RecyclerView::item_animator(
  self : RecyclerView,
) -> RecyclerView_ItemAnimator? {
  let value = m_recycler_view__item_animator.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(RecyclerView_ItemAnimator::from_jobject(obj))
  }
}

///|
let m_recycler_view__item_decoration_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"getItemDecorationCount", b"()I",
  false,
)

///|
/// Returns the number of `ItemDecoration` currently added to this RecyclerView.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#getItemDecorationCount()>
pub fn RecyclerView::item_decoration_count(self : RecyclerView) -> Int32 {
  let value = m_recycler_view__item_decoration_count.invoke_i32_0(self.0)
  value
}

///|
let m_recycler_view__layout_manager : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"getLayoutManager", b"()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;",
  false,
)

///|
/// Return the `LayoutManager` currently responsible for layout policy for this RecyclerView.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#getLayoutManager()>
pub fn RecyclerView::layout_manager(
  self : RecyclerView,
) -> RecyclerView_LayoutManager? {
  let value = m_recycler_view__layout_manager.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(RecyclerView_LayoutManager::from_jobject(obj))
  }
}

///|
let m_recycler_view__max_fling_velocity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"getMaxFlingVelocity", b"()I", false,
)

///|
/// Returns the maximum fling velocity used by this RecyclerView.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#getMaxFlingVelocity()>
pub fn RecyclerView::max_fling_velocity(self : RecyclerView) -> Int32 {
  let value = m_recycler_view__max_fling_velocity.invoke_i32_0(self.0)
  value
}

///|
let m_recycler_view__min_fling_velocity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"getMinFlingVelocity", b"()I", false,
)

///|
/// Returns the minimum velocity to start a fling.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#getMinFlingVelocity()>
pub fn RecyclerView::min_fling_velocity(self : RecyclerView) -> Int32 {
  let value = m_recycler_view__min_fling_velocity.invoke_i32_0(self.0)
  value
}

///|
let m_recycler_view__nested_scroll_by : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"nestedScrollBy", b"(II)V", false,
)

///|
/// Same as `RecyclerView#scrollBy(int, int)`, but also participates in nested scrolling.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#nestedScrollBy(int,%20int)>
pub fn RecyclerView::nested_scroll_by(
  self : RecyclerView,
  x : Int32,
  y : Int32,
) -> Unit {
  m_recycler_view__nested_scroll_by.invoke_void_i32_i32(self.0, x, y)
}

///|
let m_recycler_view__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"<init>", b"(Landroid/content/Context;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#RecyclerView(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] RecyclerView::new(
  context : T,
) -> RecyclerView {
  let made = m_recycler_view__new.invoke_new_obj(
    context.as_context().as_jobject(),
  )
  match made {
    Some(obj) => RecyclerView::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RecyclerView::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_recycler_view__new_attribute_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#RecyclerView(android.content.Context,%20android.util.AttributeSet)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] RecyclerView::new_attribute_set(
  context : T0,
  attrs : T1?,
) -> RecyclerView {
  let args = m_recycler_view__new_attribute_set.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = match attrs {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_attribute_set().as_jobject()
  }
  args.set_obj(1, held1)
  let made = m_recycler_view__new_attribute_set.invoke_new(args)
  m_recycler_view__new_attribute_set.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => RecyclerView::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RecyclerView::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_recycler_view__new_attribute_set_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#RecyclerView(android.content.Context,%20android.util.AttributeSet,%20int)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] RecyclerView::new_attribute_set_int(
  context : T0,
  attrs : T1?,
  def_style_attr : Int32,
) -> RecyclerView {
  let args = m_recycler_view__new_attribute_set_int.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = match attrs {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_attribute_set().as_jobject()
  }
  args.set_obj(1, held1)
  args.set_i32(2, def_style_attr)
  let made = m_recycler_view__new_attribute_set_int.invoke_new(args)
  m_recycler_view__new_attribute_set_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => RecyclerView::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RecyclerView::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_recycler_view__offset_children_horizontal : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"offsetChildrenHorizontal", b"(I)V",
  false,
)

///|
/// Offset the bounds of all child views by dx pixels.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#offsetChildrenHorizontal(int)>
pub fn RecyclerView::offset_children_horizontal(
  self : RecyclerView,
  dx : Int32,
) -> Unit {
  m_recycler_view__offset_children_horizontal.invoke_void_i32(self.0, dx)
}

///|
let m_recycler_view__offset_children_vertical : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"offsetChildrenVertical", b"(I)V",
  false,
)

///|
/// Offset the bounds of all child views by dy pixels.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#offsetChildrenVertical(int)>
pub fn RecyclerView::offset_children_vertical(
  self : RecyclerView,
  dy : Int32,
) -> Unit {
  m_recycler_view__offset_children_vertical.invoke_void_i32(self.0, dy)
}

///|
let m_recycler_view__on_attached_to_window : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"onAttachedToWindow", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#onAttachedToWindow()>
pub fn RecyclerView::on_attached_to_window(self : RecyclerView) -> Unit {
  m_recycler_view__on_attached_to_window.invoke_void_0(self.0)
}

///|
let m_recycler_view__on_child_attached_to_window : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"onChildAttachedToWindow", b"(Landroid/view/View;)V",
  false,
)

///|
/// Called when an item view is attached to this RecyclerView.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#onChildAttachedToWindow(android.view.View)>
pub fn[T : @AndroidView.IsView] RecyclerView::on_child_attached_to_window(
  self : RecyclerView,
  child : T,
) -> Unit {
  m_recycler_view__on_child_attached_to_window.invoke_void_obj(
    self.0,
    child.as_view().as_jobject(),
  )
}

///|
let m_recycler_view__on_child_detached_from_window : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"onChildDetachedFromWindow", b"(Landroid/view/View;)V",
  false,
)

///|
/// Called when an item view is detached from this RecyclerView.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#onChildDetachedFromWindow(android.view.View)>
pub fn[T : @AndroidView.IsView] RecyclerView::on_child_detached_from_window(
  self : RecyclerView,
  child : T,
) -> Unit {
  m_recycler_view__on_child_detached_from_window.invoke_void_obj(
    self.0,
    child.as_view().as_jobject(),
  )
}

///|
let m_recycler_view__on_detached_from_window : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"onDetachedFromWindow", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#onDetachedFromWindow()>
pub fn RecyclerView::on_detached_from_window(self : RecyclerView) -> Unit {
  m_recycler_view__on_detached_from_window.invoke_void_0(self.0)
}

///|
let m_recycler_view__on_draw : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"onDraw", b"(Landroid/graphics/Canvas;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#onDraw(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] RecyclerView::on_draw(
  self : RecyclerView,
  c : T,
) -> Unit {
  m_recycler_view__on_draw.invoke_void_obj(self.0, c.as_canvas().as_jobject())
}

///|
let m_recycler_view__on_fling_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"getOnFlingListener", b"()Landroidx/recyclerview/widget/RecyclerView$OnFlingListener;",
  false,
)

///|
/// Get the current `OnFlingListener` from this `RecyclerView`.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#getOnFlingListener()>
pub fn RecyclerView::on_fling_listener(
  self : RecyclerView,
) -> RecyclerView_OnFlingListener? {
  let value = m_recycler_view__on_fling_listener.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(RecyclerView_OnFlingListener::from_jobject(obj))
  }
}

///|
let m_recycler_view__on_generic_motion_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"onGenericMotionEvent", b"(Landroid/view/MotionEvent;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#onGenericMotionEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] RecyclerView::on_generic_motion_event(
  self : RecyclerView,
  event : T,
) -> Bool {
  let value = m_recycler_view__on_generic_motion_event.invoke_bool_obj(
    self.0,
    event.as_motion_event().as_jobject(),
  )
  value
}

///|
let m_recycler_view__on_intercept_touch_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"onInterceptTouchEvent", b"(Landroid/view/MotionEvent;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#onInterceptTouchEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] RecyclerView::on_intercept_touch_event(
  self : RecyclerView,
  e : T,
) -> Bool {
  let value = m_recycler_view__on_intercept_touch_event.invoke_bool_obj(
    self.0,
    e.as_motion_event().as_jobject(),
  )
  value
}

///|
let m_recycler_view__on_layout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"onLayout", b"(ZIIII)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#onLayout(boolean,%20int,%20int,%20int,%20int)>
pub fn RecyclerView::on_layout(
  self : RecyclerView,
  changed : Bool,
  l : Int32,
  t : Int32,
  r : Int32,
  b : Int32,
) -> Unit {
  let args = m_recycler_view__on_layout.borrow_args(5)
  args.set_bool(0, changed)
  args.set_i32(1, l)
  args.set_i32(2, t)
  args.set_i32(3, r)
  args.set_i32(4, b)
  m_recycler_view__on_layout.invoke_void(self.0, args)
  m_recycler_view__on_layout.release_args()
}

///|
let m_recycler_view__on_measure : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"onMeasure", b"(II)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#onMeasure(int,%20int)>
pub fn RecyclerView::on_measure(
  self : RecyclerView,
  width_spec : Int32,
  height_spec : Int32,
) -> Unit {
  m_recycler_view__on_measure.invoke_void_i32_i32(
    self.0,
    width_spec,
    height_spec,
  )
}

///|
let m_recycler_view__on_request_focus_in_descendants : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"onRequestFocusInDescendants", b"(ILandroid/graphics/Rect;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#onRequestFocusInDescendants(int,%20android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] RecyclerView::on_request_focus_in_descendants(
  self : RecyclerView,
  direction : Int32,
  previously_focused_rect : T,
) -> Bool {
  let args = m_recycler_view__on_request_focus_in_descendants.borrow_args(2)
  args.set_i32(0, direction)
  let held1 = previously_focused_rect.as_rect().as_jobject()
  args.set_obj(1, held1)
  let value = m_recycler_view__on_request_focus_in_descendants.invoke_bool(
    self.0,
    args,
  )
  m_recycler_view__on_request_focus_in_descendants.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_recycler_view__on_restore_instance_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"onRestoreInstanceState", b"(Landroid/os/Parcelable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#onRestoreInstanceState(android.os.Parcelable)>
pub fn[T : @AndroidOs.IsParcelable] RecyclerView::on_restore_instance_state(
  self : RecyclerView,
  state : T,
) -> Unit {
  m_recycler_view__on_restore_instance_state.invoke_void_obj(
    self.0,
    state.as_parcelable().as_jobject(),
  )
}

///|
let m_recycler_view__on_save_instance_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"onSaveInstanceState", b"()Landroid/os/Parcelable;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#onSaveInstanceState()>
pub fn RecyclerView::on_save_instance_state(
  self : RecyclerView,
) -> @AndroidOs.Parcelable? {
  let value = m_recycler_view__on_save_instance_state.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Parcelable::from_jobject(obj))
  }
}

///|
let m_recycler_view__on_scroll_state_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"onScrollStateChanged", b"(I)V",
  false,
)

///|
/// Called when the scroll state of this RecyclerView changes.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#onScrollStateChanged(int)>
pub fn RecyclerView::on_scroll_state_changed(
  self : RecyclerView,
  state : Int32,
) -> Unit {
  m_recycler_view__on_scroll_state_changed.invoke_void_i32(self.0, state)
}

///|
let m_recycler_view__on_scrolled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"onScrolled", b"(II)V", false,
)

///|
/// Called when the scroll position of this RecyclerView changes.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#onScrolled(int,%20int)>
pub fn RecyclerView::on_scrolled(
  self : RecyclerView,
  dx : Int32,
  dy : Int32,
) -> Unit {
  m_recycler_view__on_scrolled.invoke_void_i32_i32(self.0, dx, dy)
}

///|
let m_recycler_view__on_size_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"onSizeChanged", b"(IIII)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#onSizeChanged(int,%20int,%20int,%20int)>
pub fn RecyclerView::on_size_changed(
  self : RecyclerView,
  w : Int32,
  h : Int32,
  oldw : Int32,
  oldh : Int32,
) -> Unit {
  m_recycler_view__on_size_changed.invoke_void_i32_i32_i32_i32(
    self.0,
    w,
    h,
    oldw,
    oldh,
  )
}

///|
let m_recycler_view__on_touch_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"onTouchEvent", b"(Landroid/view/MotionEvent;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#onTouchEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] RecyclerView::on_touch_event(
  self : RecyclerView,
  e : T,
) -> Bool {
  let value = m_recycler_view__on_touch_event.invoke_bool_obj(
    self.0,
    e.as_motion_event().as_jobject(),
  )
  value
}

///|
let m_recycler_view__preserve_focus_after_layout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"getPreserveFocusAfterLayout", b"()Z",
  false,
)

///|
/// Returns true if the RecyclerView should attempt to preserve currently focused Adapter Item's focus even if the View representing the Item is replaced during a layout calculation.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#getPreserveFocusAfterLayout()>
pub fn RecyclerView::preserve_focus_after_layout(self : RecyclerView) -> Bool {
  let value = m_recycler_view__preserve_focus_after_layout.invoke_bool_0(self.0)
  value
}

///|
let m_recycler_view__recycled_view_pool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"getRecycledViewPool", b"()Landroidx/recyclerview/widget/RecyclerView$RecycledViewPool;",
  false,
)

///|
/// Retrieve this RecyclerView's `RecycledViewPool`.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#getRecycledViewPool()>
pub fn RecyclerView::recycled_view_pool(
  self : RecyclerView,
) -> RecyclerView_RecycledViewPool {
  let value = m_recycler_view__recycled_view_pool.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      RecyclerView_RecycledViewPool::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => RecyclerView_RecycledViewPool::from_jobject(obj)
  }
}

///|
let m_recycler_view__remove_detached_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"removeDetachedView", b"(Landroid/view/View;Z)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#removeDetachedView(android.view.View,%20boolean)>
pub fn[T : @AndroidView.IsView] RecyclerView::remove_detached_view(
  self : RecyclerView,
  child : T,
  animate : Bool,
) -> Unit {
  let args = m_recycler_view__remove_detached_view.borrow_args(2)
  let held0 = child.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, animate)
  m_recycler_view__remove_detached_view.invoke_void(self.0, args)
  m_recycler_view__remove_detached_view.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_recycler_view__remove_item_decoration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"removeItemDecoration", b"(Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;)V",
  false,
)

///|
/// Remove an `ItemDecoration` from this RecyclerView.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#removeItemDecoration(androidx.recyclerview.widget.RecyclerView.ItemDecoration)>
pub fn[T : IsRecyclerView_ItemDecoration] RecyclerView::remove_item_decoration(
  self : RecyclerView,
  decor : T,
) -> Unit {
  m_recycler_view__remove_item_decoration.invoke_void_obj(
    self.0,
    decor.as_recycler_view_item_decoration().as_jobject(),
  )
}

///|
let m_recycler_view__remove_item_decoration_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"removeItemDecorationAt", b"(I)V",
  false,
)

///|
/// Removes the `ItemDecoration` associated with the supplied index position.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#removeItemDecorationAt(int)>
pub fn RecyclerView::remove_item_decoration_at(
  self : RecyclerView,
  index : Int32,
) -> Unit {
  m_recycler_view__remove_item_decoration_at.invoke_void_i32(self.0, index)
}

///|
let m_recycler_view__remove_on_child_attach_state_change_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"removeOnChildAttachStateChangeListener",
  b"(Landroidx/recyclerview/widget/RecyclerView$OnChildAttachStateChangeListener;)V",
  false,
)

///|
/// Removes the provided listener from child attached state listeners list.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#removeOnChildAttachStateChangeListener(androidx.recyclerview.widget.RecyclerView.OnChildAttachStateChangeListener)>
pub fn[T : IsRecyclerView_OnChildAttachStateChangeListener] RecyclerView::remove_on_child_attach_state_change_listener(
  self : RecyclerView,
  listener : T,
) -> Unit {
  m_recycler_view__remove_on_child_attach_state_change_listener.invoke_void_obj(
    self.0,
    listener
    .as_recycler_view_on_child_attach_state_change_listener()
    .as_jobject(),
  )
}

///|
let m_recycler_view__remove_on_item_touch_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"removeOnItemTouchListener", b"(Landroidx/recyclerview/widget/RecyclerView$OnItemTouchListener;)V",
  false,
)

///|
/// Remove an `OnItemTouchListener`.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#removeOnItemTouchListener(androidx.recyclerview.widget.RecyclerView.OnItemTouchListener)>
pub fn[T : IsRecyclerView_OnItemTouchListener] RecyclerView::remove_on_item_touch_listener(
  self : RecyclerView,
  listener : T,
) -> Unit {
  m_recycler_view__remove_on_item_touch_listener.invoke_void_obj(
    self.0,
    listener.as_recycler_view_on_item_touch_listener().as_jobject(),
  )
}

///|
let m_recycler_view__remove_on_scroll_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"removeOnScrollListener", b"(Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;)V",
  false,
)

///|
/// Remove a listener that was notified of any changes in scroll state or position.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#removeOnScrollListener(androidx.recyclerview.widget.RecyclerView.OnScrollListener)>
pub fn[T : IsRecyclerView_OnScrollListener] RecyclerView::remove_on_scroll_listener(
  self : RecyclerView,
  listener : T,
) -> Unit {
  m_recycler_view__remove_on_scroll_listener.invoke_void_obj(
    self.0,
    listener.as_recycler_view_on_scroll_listener().as_jobject(),
  )
}

///|
let m_recycler_view__remove_recycler_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"removeRecyclerListener", b"(Landroidx/recyclerview/widget/RecyclerView$RecyclerListener;)V",
  false,
)

///|
/// Removes the provided listener from RecyclerListener list.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#removeRecyclerListener(androidx.recyclerview.widget.RecyclerView.RecyclerListener)>
pub fn[T : IsRecyclerView_RecyclerListener] RecyclerView::remove_recycler_listener(
  self : RecyclerView,
  listener : T,
) -> Unit {
  m_recycler_view__remove_recycler_listener.invoke_void_obj(
    self.0,
    listener.as_recycler_view_recycler_listener().as_jobject(),
  )
}

///|
let m_recycler_view__request_child_focus : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"requestChildFocus", b"(Landroid/view/View;Landroid/view/View;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#requestChildFocus(android.view.View,%20android.view.View)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsView] RecyclerView::request_child_focus(
  self : RecyclerView,
  child : T0,
  focused : T1,
) -> Unit {
  m_recycler_view__request_child_focus.invoke_void_obj_obj(
    self.0,
    child.as_view().as_jobject(),
    focused.as_view().as_jobject(),
  )
}

///|
let m_recycler_view__request_child_rectangle_on_screen : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"requestChildRectangleOnScreen",
  b"(Landroid/view/View;Landroid/graphics/Rect;Z)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#requestChildRectangleOnScreen(android.view.View,%20android.graphics.Rect,%20boolean)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidGraphics.IsRect] RecyclerView::request_child_rectangle_on_screen(
  self : RecyclerView,
  child : T0,
  rect : T1,
  immediate : Bool,
) -> Bool {
  let args = m_recycler_view__request_child_rectangle_on_screen.borrow_args(3)
  let held0 = child.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = rect.as_rect().as_jobject()
  args.set_obj(1, held1)
  args.set_bool(2, immediate)
  let value = m_recycler_view__request_child_rectangle_on_screen.invoke_bool(
    self.0,
    args,
  )
  m_recycler_view__request_child_rectangle_on_screen.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_recycler_view__request_disallow_intercept_touch_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"requestDisallowInterceptTouchEvent",
  b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#requestDisallowInterceptTouchEvent(boolean)>
pub fn RecyclerView::request_disallow_intercept_touch_event(
  self : RecyclerView,
  disallow_intercept : Bool,
) -> Unit {
  m_recycler_view__request_disallow_intercept_touch_event.invoke_void_bool(
    self.0,
    disallow_intercept,
  )
}

///|
let m_recycler_view__request_layout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"requestLayout", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#requestLayout()>
pub fn RecyclerView::request_layout(self : RecyclerView) -> Unit {
  m_recycler_view__request_layout.invoke_void_0(self.0)
}

///|
let m_recycler_view__scroll_by : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"scrollBy", b"(II)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#scrollBy(int,%20int)>
pub fn RecyclerView::scroll_by(
  self : RecyclerView,
  x : Int32,
  y : Int32,
) -> Unit {
  m_recycler_view__scroll_by.invoke_void_i32_i32(self.0, x, y)
}

///|
let m_recycler_view__scroll_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"getScrollState", b"()I", false,
)

///|
/// Return the current scrolling state of the RecyclerView.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#getScrollState()>
pub fn RecyclerView::scroll_state(self : RecyclerView) -> Int32 {
  let value = m_recycler_view__scroll_state.invoke_i32_0(self.0)
  value
}

///|
let m_recycler_view__scroll_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"scrollTo", b"(II)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#scrollTo(int,%20int)>
pub fn RecyclerView::scroll_to(
  self : RecyclerView,
  x : Int32,
  y : Int32,
) -> Unit {
  m_recycler_view__scroll_to.invoke_void_i32_i32(self.0, x, y)
}

///|
let m_recycler_view__scroll_to_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"scrollToPosition", b"(I)V", false,
)

///|
/// Convenience method to scroll to a certain position.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#scrollToPosition(int)>
pub fn RecyclerView::scroll_to_position(
  self : RecyclerView,
  position : Int32,
) -> Unit {
  m_recycler_view__scroll_to_position.invoke_void_i32(self.0, position)
}

///|
let m_recycler_view__send_accessibility_event_unchecked : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"sendAccessibilityEventUnchecked",
  b"(Landroid/view/accessibility/AccessibilityEvent;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#sendAccessibilityEventUnchecked(android.view.accessibility.AccessibilityEvent)>
pub fn[T : @AndroidViewAccessibility.IsAccessibilityEvent] RecyclerView::send_accessibility_event_unchecked(
  self : RecyclerView,
  event : T,
) -> Unit {
  m_recycler_view__send_accessibility_event_unchecked.invoke_void_obj(
    self.0,
    event.as_accessibility_event().as_jobject(),
  )
}

///|
let m_recycler_view__set_accessibility_delegate_compat : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"setAccessibilityDelegateCompat",
  b"(Landroidx/recyclerview/widget/RecyclerViewAccessibilityDelegate;)V", false,
)

///|
/// Sets the accessibility delegate compatibility implementation used by RecyclerView.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#setAccessibilityDelegateCompat(androidx.recyclerview.widget.RecyclerViewAccessibilityDelegate)>
pub fn[T : IsRecyclerViewAccessibilityDelegate] RecyclerView::set_accessibility_delegate_compat(
  self : RecyclerView,
  accessibility_delegate : T?,
) -> Unit {
  let held0 = match accessibility_delegate {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_recycler_view_accessibility_delegate().as_jobject()
  }
  m_recycler_view__set_accessibility_delegate_compat.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
let m_recycler_view__set_adapter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"setAdapter", b"(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V",
  false,
)

///|
/// Set a new adapter to provide child views on demand.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#setAdapter(androidx.recyclerview.widget.RecyclerView.Adapter)>
pub fn[T : IsRecyclerView_Adapter] RecyclerView::set_adapter(
  self : RecyclerView,
  adapter : T?,
) -> Unit {
  let held0 = match adapter {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_recycler_view_adapter().as_jobject()
  }
  m_recycler_view__set_adapter.invoke_void_obj(self.0, held0)
}

///|
let m_recycler_view__set_child_drawing_order_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"setChildDrawingOrderCallback",
  b"(Landroidx/recyclerview/widget/RecyclerView$ChildDrawingOrderCallback;)V", false,
)

///|
/// Sets the `ChildDrawingOrderCallback` to be used for drawing children.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#setChildDrawingOrderCallback(androidx.recyclerview.widget.RecyclerView.ChildDrawingOrderCallback)>
pub fn[T : IsRecyclerView_ChildDrawingOrderCallback] RecyclerView::set_child_drawing_order_callback(
  self : RecyclerView,
  child_drawing_order_callback : T?,
) -> Unit {
  let held0 = match child_drawing_order_callback {
    None => @JniRuntime.null_object()
    Some(obj) =>
      obj.as_recycler_view_child_drawing_order_callback().as_jobject()
  }
  m_recycler_view__set_child_drawing_order_callback.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
let m_recycler_view__set_clip_to_padding : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"setClipToPadding", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#setClipToPadding(boolean)>
pub fn RecyclerView::set_clip_to_padding(
  self : RecyclerView,
  clip_to_padding : Bool,
) -> Unit {
  m_recycler_view__set_clip_to_padding.invoke_void_bool(self.0, clip_to_padding)
}

///|
let m_recycler_view__set_debug_assertions_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"setDebugAssertionsEnabled", b"(Z)V",
  true,
)

///|
/// Enable internal assertions about RecyclerView's state and throw exceptions if the assertions are violated.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#setDebugAssertionsEnabled(boolean)>
pub fn RecyclerView::set_debug_assertions_enabled(
  debug_assertions_enabled : Bool,
) -> Unit {
  let args = m_recycler_view__set_debug_assertions_enabled.borrow_args(1)
  args.set_bool(0, debug_assertions_enabled)
  m_recycler_view__set_debug_assertions_enabled.invoke_static_void(args)
  m_recycler_view__set_debug_assertions_enabled.release_args()
}

///|
let m_recycler_view__set_edge_effect_factory : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"setEdgeEffectFactory", b"(Landroidx/recyclerview/widget/RecyclerView$EdgeEffectFactory;)V",
  false,
)

///|
/// Set a `EdgeEffectFactory` for this `RecyclerView`.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#setEdgeEffectFactory(androidx.recyclerview.widget.RecyclerView.EdgeEffectFactory)>
pub fn[T : IsRecyclerView_EdgeEffectFactory] RecyclerView::set_edge_effect_factory(
  self : RecyclerView,
  edge_effect_factory : T,
) -> Unit {
  m_recycler_view__set_edge_effect_factory.invoke_void_obj(
    self.0,
    edge_effect_factory.as_recycler_view_edge_effect_factory().as_jobject(),
  )
}

///|
let m_recycler_view__set_has_fixed_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"setHasFixedSize", b"(Z)V", false,
)

///|
/// RecyclerView can perform several optimizations if it can know in advance that RecyclerView's size is not affected by the adapter contents.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#setHasFixedSize(boolean)>
pub fn RecyclerView::set_has_fixed_size(
  self : RecyclerView,
  has_fixed_size : Bool,
) -> Unit {
  m_recycler_view__set_has_fixed_size.invoke_void_bool(self.0, has_fixed_size)
}

///|
let m_recycler_view__set_item_animator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"setItemAnimator", b"(Landroidx/recyclerview/widget/RecyclerView$ItemAnimator;)V",
  false,
)

///|
/// Sets the `ItemAnimator` that will handle animations involving changes to the items in this RecyclerView.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#setItemAnimator(androidx.recyclerview.widget.RecyclerView.ItemAnimator)>
pub fn[T : IsRecyclerView_ItemAnimator] RecyclerView::set_item_animator(
  self : RecyclerView,
  animator : T?,
) -> Unit {
  let held0 = match animator {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_recycler_view_item_animator().as_jobject()
  }
  m_recycler_view__set_item_animator.invoke_void_obj(self.0, held0)
}

///|
let m_recycler_view__set_item_view_cache_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"setItemViewCacheSize", b"(I)V",
  false,
)

///|
/// Set the number of offscreen views to retain before adding them to the potentially shared `#getRecycledViewPool() recycled view pool`.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#setItemViewCacheSize(int)>
pub fn RecyclerView::set_item_view_cache_size(
  self : RecyclerView,
  size : Int32,
) -> Unit {
  m_recycler_view__set_item_view_cache_size.invoke_void_i32(self.0, size)
}

///|
let m_recycler_view__set_layout_frozen : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"setLayoutFrozen", b"(Z)V", false,
)

///|
/// Enable or disable layout and scroll.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#setLayoutFrozen(boolean)>
pub fn RecyclerView::set_layout_frozen(
  self : RecyclerView,
  frozen : Bool,
) -> Unit {
  m_recycler_view__set_layout_frozen.invoke_void_bool(self.0, frozen)
}

///|
let m_recycler_view__set_layout_manager : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"setLayoutManager", b"(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V",
  false,
)

///|
/// Set the `LayoutManager` that this RecyclerView will use.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#setLayoutManager(androidx.recyclerview.widget.RecyclerView.LayoutManager)>
pub fn[T : IsRecyclerView_LayoutManager] RecyclerView::set_layout_manager(
  self : RecyclerView,
  layout : T?,
) -> Unit {
  let held0 = match layout {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_recycler_view_layout_manager().as_jobject()
  }
  m_recycler_view__set_layout_manager.invoke_void_obj(self.0, held0)
}

///|
let m_recycler_view__set_layout_transition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"setLayoutTransition", b"(Landroid/animation/LayoutTransition;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#setLayoutTransition(android.animation.LayoutTransition)>
pub fn[T : @AndroidAnimation.IsLayoutTransition] RecyclerView::set_layout_transition(
  self : RecyclerView,
  transition : T,
) -> Unit {
  m_recycler_view__set_layout_transition.invoke_void_obj(
    self.0,
    transition.as_layout_transition().as_jobject(),
  )
}

///|
let m_recycler_view__set_nested_scrolling_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"setNestedScrollingEnabled", b"(Z)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#setNestedScrollingEnabled(boolean)>
pub fn RecyclerView::set_nested_scrolling_enabled(
  self : RecyclerView,
  enabled : Bool,
) -> Unit {
  m_recycler_view__set_nested_scrolling_enabled.invoke_void_bool(
    self.0,
    enabled,
  )
}

///|
let m_recycler_view__set_on_fling_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"setOnFlingListener", b"(Landroidx/recyclerview/widget/RecyclerView$OnFlingListener;)V",
  false,
)

///|
/// Set a `OnFlingListener` for this `RecyclerView`.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#setOnFlingListener(androidx.recyclerview.widget.RecyclerView.OnFlingListener)>
pub fn[T : IsRecyclerView_OnFlingListener] RecyclerView::set_on_fling_listener(
  self : RecyclerView,
  on_fling_listener : T?,
) -> Unit {
  let held0 = match on_fling_listener {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_recycler_view_on_fling_listener().as_jobject()
  }
  m_recycler_view__set_on_fling_listener.invoke_void_obj(self.0, held0)
}

///|
let m_recycler_view__set_on_scroll_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"setOnScrollListener", b"(Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;)V",
  false,
)

///|
/// Set a listener that will be notified of any changes in scroll state or position.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#setOnScrollListener(androidx.recyclerview.widget.RecyclerView.OnScrollListener)>
pub fn[T : IsRecyclerView_OnScrollListener] RecyclerView::set_on_scroll_listener(
  self : RecyclerView,
  listener : T?,
) -> Unit {
  let held0 = match listener {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_recycler_view_on_scroll_listener().as_jobject()
  }
  m_recycler_view__set_on_scroll_listener.invoke_void_obj(self.0, held0)
}

///|
let m_recycler_view__set_preserve_focus_after_layout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"setPreserveFocusAfterLayout", b"(Z)V",
  false,
)

///|
/// Set whether the RecyclerView should try to keep the same Item focused after a layout calculation or not.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#setPreserveFocusAfterLayout(boolean)>
pub fn RecyclerView::set_preserve_focus_after_layout(
  self : RecyclerView,
  preserve_focus_after_layout : Bool,
) -> Unit {
  m_recycler_view__set_preserve_focus_after_layout.invoke_void_bool(
    self.0,
    preserve_focus_after_layout,
  )
}

///|
let m_recycler_view__set_recycled_view_pool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"setRecycledViewPool", b"(Landroidx/recyclerview/widget/RecyclerView$RecycledViewPool;)V",
  false,
)

///|
/// Recycled view pools allow multiple RecyclerViews to share a common pool of scrap views.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#setRecycledViewPool(androidx.recyclerview.widget.RecyclerView.RecycledViewPool)>
pub fn[T : IsRecyclerView_RecycledViewPool] RecyclerView::set_recycled_view_pool(
  self : RecyclerView,
  pool : T?,
) -> Unit {
  let held0 = match pool {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_recycler_view_recycled_view_pool().as_jobject()
  }
  m_recycler_view__set_recycled_view_pool.invoke_void_obj(self.0, held0)
}

///|
let m_recycler_view__set_recycler_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"setRecyclerListener", b"(Landroidx/recyclerview/widget/RecyclerView$RecyclerListener;)V",
  false,
)

///|
/// Register a listener that will be notified whenever a child view is recycled.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#setRecyclerListener(androidx.recyclerview.widget.RecyclerView.RecyclerListener)>
pub fn[T : IsRecyclerView_RecyclerListener] RecyclerView::set_recycler_listener(
  self : RecyclerView,
  listener : T?,
) -> Unit {
  let held0 = match listener {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_recycler_view_recycler_listener().as_jobject()
  }
  m_recycler_view__set_recycler_listener.invoke_void_obj(self.0, held0)
}

///|
let m_recycler_view__set_scrolling_touch_slop : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"setScrollingTouchSlop", b"(I)V",
  false,
)

///|
/// Configure the scrolling touch slop for a specific use case.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#setScrollingTouchSlop(int)>
pub fn RecyclerView::set_scrolling_touch_slop(
  self : RecyclerView,
  slop_constant : Int32,
) -> Unit {
  m_recycler_view__set_scrolling_touch_slop.invoke_void_i32(
    self.0,
    slop_constant,
  )
}

///|
let m_recycler_view__set_verbose_logging_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"setVerboseLoggingEnabled", b"(Z)V",
  true,
)

///|
/// Enable verbose logging within RecyclerView itself.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#setVerboseLoggingEnabled(boolean)>
pub fn RecyclerView::set_verbose_logging_enabled(
  verbose_logging_enabled : Bool,
) -> Unit {
  let args = m_recycler_view__set_verbose_logging_enabled.borrow_args(1)
  args.set_bool(0, verbose_logging_enabled)
  m_recycler_view__set_verbose_logging_enabled.invoke_static_void(args)
  m_recycler_view__set_verbose_logging_enabled.release_args()
}

///|
let m_recycler_view__set_view_cache_extension : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"setViewCacheExtension", b"(Landroidx/recyclerview/widget/RecyclerView$ViewCacheExtension;)V",
  false,
)

///|
/// Sets a new `ViewCacheExtension` to be used by the Recycler.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#setViewCacheExtension(androidx.recyclerview.widget.RecyclerView.ViewCacheExtension)>
pub fn[T : IsRecyclerView_ViewCacheExtension] RecyclerView::set_view_cache_extension(
  self : RecyclerView,
  extension : T?,
) -> Unit {
  let held0 = match extension {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_recycler_view_view_cache_extension().as_jobject()
  }
  m_recycler_view__set_view_cache_extension.invoke_void_obj(self.0, held0)
}

///|
let m_recycler_view__smooth_scroll_by : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"smoothScrollBy", b"(II)V", false,
)

///|
/// Animate a scroll by the given amount of pixels along either axis.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#smoothScrollBy(int,%20int)>
pub fn RecyclerView::smooth_scroll_by(
  self : RecyclerView,
  dx : Int32,
  dy : Int32,
) -> Unit {
  m_recycler_view__smooth_scroll_by.invoke_void_i32_i32(self.0, dx, dy)
}

///|
let m_recycler_view__smooth_scroll_by_interpolator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"smoothScrollBy", b"(IILandroid/view/animation/Interpolator;)V",
  false,
)

///|
/// Animate a scroll by the given amount of pixels along either axis.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#smoothScrollBy(int,%20int,%20android.view.animation.Interpolator)>
pub fn[T : @AndroidViewAnimation.IsInterpolator] RecyclerView::smooth_scroll_by_interpolator(
  self : RecyclerView,
  dx : Int32,
  dy : Int32,
  interpolator : T?,
) -> Unit {
  let args = m_recycler_view__smooth_scroll_by_interpolator.borrow_args(3)
  args.set_i32(0, dx)
  args.set_i32(1, dy)
  let held2 = match interpolator {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_interpolator().as_jobject()
  }
  args.set_obj(2, held2)
  m_recycler_view__smooth_scroll_by_interpolator.invoke_void(self.0, args)
  m_recycler_view__smooth_scroll_by_interpolator.release_args()
  @JniRuntime.keepalive(held2)
}

///|
let m_recycler_view__smooth_scroll_by_interpolator_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"smoothScrollBy", b"(IILandroid/view/animation/Interpolator;I)V",
  false,
)

///|
/// Smooth scrolls the RecyclerView by a given distance.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#smoothScrollBy(int,%20int,%20android.view.animation.Interpolator,%20int)>
pub fn[T : @AndroidViewAnimation.IsInterpolator] RecyclerView::smooth_scroll_by_interpolator_int(
  self : RecyclerView,
  dx : Int32,
  dy : Int32,
  interpolator : T?,
  duration : Int32,
) -> Unit {
  let args = m_recycler_view__smooth_scroll_by_interpolator_int.borrow_args(4)
  args.set_i32(0, dx)
  args.set_i32(1, dy)
  let held2 = match interpolator {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_interpolator().as_jobject()
  }
  args.set_obj(2, held2)
  args.set_i32(3, duration)
  m_recycler_view__smooth_scroll_by_interpolator_int.invoke_void(self.0, args)
  m_recycler_view__smooth_scroll_by_interpolator_int.release_args()
  @JniRuntime.keepalive(held2)
}

///|
let m_recycler_view__smooth_scroll_to_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"smoothScrollToPosition", b"(I)V",
  false,
)

///|
/// Starts a smooth scroll to an adapter position.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#smoothScrollToPosition(int)>
pub fn RecyclerView::smooth_scroll_to_position(
  self : RecyclerView,
  position : Int32,
) -> Unit {
  m_recycler_view__smooth_scroll_to_position.invoke_void_i32(self.0, position)
}

///|
let m_recycler_view__start_nested_scroll : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"startNestedScroll", b"(I)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#startNestedScroll(int)>
pub fn RecyclerView::start_nested_scroll(
  self : RecyclerView,
  axes : Int32,
) -> Bool {
  let value = m_recycler_view__start_nested_scroll.invoke_bool_i32(self.0, axes)
  value
}

///|
let m_recycler_view__start_nested_scroll_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"startNestedScroll", b"(II)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#startNestedScroll(int,%20int)>
pub fn RecyclerView::start_nested_scroll_int(
  self : RecyclerView,
  axes : Int32,
  type_ : Int32,
) -> Bool {
  let args = m_recycler_view__start_nested_scroll_int.borrow_args(2)
  args.set_i32(0, axes)
  args.set_i32(1, type_)
  let value = m_recycler_view__start_nested_scroll_int.invoke_bool(self.0, args)
  m_recycler_view__start_nested_scroll_int.release_args()
  value
}

///|
let m_recycler_view__stop_nested_scroll : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"stopNestedScroll", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#stopNestedScroll()>
pub fn RecyclerView::stop_nested_scroll(self : RecyclerView) -> Unit {
  m_recycler_view__stop_nested_scroll.invoke_void_0(self.0)
}

///|
let m_recycler_view__stop_nested_scroll_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"stopNestedScroll", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#stopNestedScroll(int)>
pub fn RecyclerView::stop_nested_scroll_int(
  self : RecyclerView,
  type_ : Int32,
) -> Unit {
  m_recycler_view__stop_nested_scroll_int.invoke_void_i32(self.0, type_)
}

///|
let m_recycler_view__stop_scroll : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"stopScroll", b"()V", false,
)

///|
/// Stop any current scroll in progress, such as one started by `#smoothScrollBy(int, int)`, `#fling(int, int)` or a touch-initiated fling.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#stopScroll()>
pub fn RecyclerView::stop_scroll(self : RecyclerView) -> Unit {
  m_recycler_view__stop_scroll.invoke_void_0(self.0)
}

///|
let m_recycler_view__suppress_layout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"suppressLayout", b"(Z)V", false,
)

///|
/// Tells this RecyclerView to suppress all layout and scroll calls until layout suppression is disabled with a later call to suppressLayout(false).
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#suppressLayout(boolean)>
pub fn RecyclerView::suppress_layout(
  self : RecyclerView,
  suppress : Bool,
) -> Unit {
  m_recycler_view__suppress_layout.invoke_void_bool(self.0, suppress)
}

///|
let m_recycler_view__swap_adapter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView", b"swapAdapter", b"(Landroidx/recyclerview/widget/RecyclerView$Adapter;Z)V",
  false,
)

///|
/// Swaps the current adapter with the provided one.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView#swapAdapter(androidx.recyclerview.widget.RecyclerView.Adapter,%20boolean)>
pub fn[T : IsRecyclerView_Adapter] RecyclerView::swap_adapter(
  self : RecyclerView,
  adapter : T?,
  remove_and_recycle_existing_views : Bool,
) -> Unit {
  let args = m_recycler_view__swap_adapter.borrow_args(2)
  let held0 = match adapter {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_recycler_view_adapter().as_jobject()
  }
  args.set_obj(0, held0)
  args.set_bool(1, remove_and_recycle_existing_views)
  m_recycler_view__swap_adapter.invoke_void(self.0, args)
  m_recycler_view__swap_adapter.release_args()
  @JniRuntime.keepalive(held0)
}

///|
pub fn[T : @JniRuntime.JavaObject] RecyclerView::cast(obj : T) -> RecyclerView? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Gets the descendant focusability of this view group.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getDescendantFocusability()>
pub fn RecyclerView::descendant_focusability(self : RecyclerView) -> Int32 {
  self.as_view_group().descendant_focusability()
}

///|
/// Set the descendant focusability of this view group.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setDescendantFocusability(int)>
pub fn RecyclerView::set_descendant_focusability(
  self : RecyclerView,
  focusability : Int32,
) -> Unit {
  self.as_view_group().set_descendant_focusability(focusability)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#focusableViewAvailable(android.view.View)>
pub fn[T : @AndroidView.IsView] RecyclerView::focusable_view_available(
  self : RecyclerView,
  v : T,
) -> Unit {
  self.as_view_group().focusable_view_available(v)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#showContextMenuForChild(android.view.View)>
pub fn[T : @AndroidView.IsView] RecyclerView::show_context_menu_for_child(
  self : RecyclerView,
  original_view : T,
) -> Bool {
  self.as_view_group().show_context_menu_for_child(original_view)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#showContextMenuForChild(android.view.View,%20float,%20float)>
pub fn[T : @AndroidView.IsView] RecyclerView::show_context_menu_for_child_float_float(
  self : RecyclerView,
  original_view : T,
  x : Float,
  y : Float,
) -> Bool {
  self
  .as_view_group()
  .show_context_menu_for_child_float_float(original_view, x, y)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#startActionModeForChild(android.view.View,%20android.view.ActionMode.Callback)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsActionMode_Callback] RecyclerView::start_action_mode_for_child(
  self : RecyclerView,
  original_view : T0,
  callback : T1,
) -> @AndroidView.ActionMode? {
  self.as_view_group().start_action_mode_for_child(original_view, callback)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#startActionModeForChild(android.view.View,%20android.view.ActionMode.Callback,%20int)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsActionMode_Callback] RecyclerView::start_action_mode_for_child_int(
  self : RecyclerView,
  original_view : T0,
  callback : T1,
  type_ : Int32,
) -> @AndroidView.ActionMode? {
  self
  .as_view_group()
  .start_action_mode_for_child_int(original_view, callback, type_)
}

///|
/// Called when a child view has changed whether or not it is tracking transient state.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#childHasTransientStateChanged(android.view.View,%20boolean)>
pub fn[T : @AndroidView.IsView] RecyclerView::child_has_transient_state_changed(
  self : RecyclerView,
  child : T,
  child_has_transient_state : Bool,
) -> Unit {
  self
  .as_view_group()
  .child_has_transient_state_changed(child, child_has_transient_state)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#hasTransientState()>
pub fn RecyclerView::has_transient_state(self : RecyclerView) -> Bool {
  self.as_view_group().has_transient_state()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchUnhandledMove(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] RecyclerView::dispatch_unhandled_move(
  self : RecyclerView,
  focused : T,
  direction : Int32,
) -> Bool {
  self.as_view_group().dispatch_unhandled_move(focused, direction)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#clearChildFocus(android.view.View)>
pub fn[T : @AndroidView.IsView] RecyclerView::clear_child_focus(
  self : RecyclerView,
  child : T,
) -> Unit {
  self.as_view_group().clear_child_focus(child)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#clearFocus()>
pub fn RecyclerView::clear_focus(self : RecyclerView) -> Unit {
  self.as_view_group().clear_focus()
}

///|
/// Returns the focused child of this view, if any.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getFocusedChild()>
pub fn RecyclerView::focused_child(self : RecyclerView) -> @AndroidView.View? {
  self.as_view_group().focused_child()
}

///|
/// Returns true if this view has or contains focus
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#hasFocus()>
pub fn RecyclerView::has_focus(self : RecyclerView) -> Bool {
  self.as_view_group().has_focus()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#findFocus()>
pub fn RecyclerView::find_focus(self : RecyclerView) -> @AndroidView.View? {
  self.as_view_group().find_focus()
}

///|
/// signature: (Ljava/util/Collection<Landroid/view/View;>;I)V
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addKeyboardNavigationClusters(java.util.Collection,%20int)>
pub fn[T : @JavaUtil.IsCollection] RecyclerView::add_keyboard_navigation_clusters(
  self : RecyclerView,
  views : T,
  direction : Int32,
) -> Unit {
  self.as_view_group().add_keyboard_navigation_clusters(views, direction)
}

///|
/// Set whether this ViewGroup should ignore focus requests for itself and its children.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setTouchscreenBlocksFocus(boolean)>
pub fn RecyclerView::set_touchscreen_blocks_focus(
  self : RecyclerView,
  touchscreen_blocks_focus : Bool,
) -> Unit {
  self.as_view_group().set_touchscreen_blocks_focus(touchscreen_blocks_focus)
}

///|
/// Check whether this ViewGroup should ignore focus requests for itself and its children.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getTouchscreenBlocksFocus()>
pub fn RecyclerView::touchscreen_blocks_focus(self : RecyclerView) -> Bool {
  self.as_view_group().touchscreen_blocks_focus()
}

///|
/// signature: (Ljava/util/ArrayList<Landroid/view/View;>;Ljava/lang/CharSequence;I)V
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#findViewsWithText(java.util.ArrayList,%20java.lang.CharSequence,%20int)>
pub fn[T0 : @JavaUtil.IsArrayList, T1 : @JavaLang.ToCharSequence] RecyclerView::find_views_with_text(
  self : RecyclerView,
  out_views : T0,
  text : T1,
  flags : Int32,
) -> Unit {
  self.as_view_group().find_views_with_text(out_views, text, flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchWindowFocusChanged(boolean)>
pub fn RecyclerView::dispatch_window_focus_changed(
  self : RecyclerView,
  has_focus : Bool,
) -> Unit {
  self.as_view_group().dispatch_window_focus_changed(has_focus)
}

///|
/// signature: (Ljava/util/ArrayList<Landroid/view/View;>;)V
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addTouchables(java.util.ArrayList)>
pub fn[T : @JavaUtil.IsArrayList] RecyclerView::add_touchables(
  self : RecyclerView,
  views : T,
) -> Unit {
  self.as_view_group().add_touchables(views)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchDisplayHint(int)>
pub fn RecyclerView::dispatch_display_hint(
  self : RecyclerView,
  hint : Int32,
) -> Unit {
  self.as_view_group().dispatch_display_hint(hint)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchVisibilityChanged(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] RecyclerView::dispatch_visibility_changed(
  self : RecyclerView,
  changed_view : T,
  visibility : Int32,
) -> Unit {
  self.as_view_group().dispatch_visibility_changed(changed_view, visibility)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchWindowVisibilityChanged(int)>
pub fn RecyclerView::dispatch_window_visibility_changed(
  self : RecyclerView,
  visibility : Int32,
) -> Unit {
  self.as_view_group().dispatch_window_visibility_changed(visibility)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchConfigurationChanged(android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] RecyclerView::dispatch_configuration_changed(
  self : RecyclerView,
  new_config : T,
) -> Unit {
  self.as_view_group().dispatch_configuration_changed(new_config)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#recomputeViewAttributes(android.view.View)>
pub fn[T : @AndroidView.IsView] RecyclerView::recompute_view_attributes(
  self : RecyclerView,
  child : T,
) -> Unit {
  self.as_view_group().recompute_view_attributes(child)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#bringChildToFront(android.view.View)>
pub fn[T : @AndroidView.IsView] RecyclerView::bring_child_to_front(
  self : RecyclerView,
  child : T,
) -> Unit {
  self.as_view_group().bring_child_to_front(child)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchDragEvent(android.view.DragEvent)>
pub fn[T : @AndroidView.IsDragEvent] RecyclerView::dispatch_drag_event(
  self : RecyclerView,
  event : T,
) -> Bool {
  self.as_view_group().dispatch_drag_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchWindowSystemUiVisiblityChanged(int)>
pub fn RecyclerView::dispatch_window_system_ui_visiblity_changed(
  self : RecyclerView,
  visible : Int32,
) -> Unit {
  self.as_view_group().dispatch_window_system_ui_visiblity_changed(visible)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchSystemUiVisibilityChanged(int)>
pub fn RecyclerView::dispatch_system_ui_visibility_changed(
  self : RecyclerView,
  visible : Int32,
) -> Unit {
  self.as_view_group().dispatch_system_ui_visibility_changed(visible)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchKeyEventPreIme(android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] RecyclerView::dispatch_key_event_pre_ime(
  self : RecyclerView,
  event : T,
) -> Bool {
  self.as_view_group().dispatch_key_event_pre_ime(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchKeyShortcutEvent(android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] RecyclerView::dispatch_key_shortcut_event(
  self : RecyclerView,
  event : T,
) -> Bool {
  self.as_view_group().dispatch_key_shortcut_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchTrackballEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] RecyclerView::dispatch_trackball_event(
  self : RecyclerView,
  event : T,
) -> Bool {
  self.as_view_group().dispatch_trackball_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchCapturedPointerEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] RecyclerView::dispatch_captured_pointer_event(
  self : RecyclerView,
  event : T,
) -> Bool {
  self.as_view_group().dispatch_captured_pointer_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchPointerCaptureChanged(boolean)>
pub fn RecyclerView::dispatch_pointer_capture_changed(
  self : RecyclerView,
  has_capture : Bool,
) -> Unit {
  self.as_view_group().dispatch_pointer_capture_changed(has_capture)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onResolvePointerIcon(android.view.MotionEvent,%20int)>
pub fn[T : @AndroidView.IsMotionEvent] RecyclerView::on_resolve_pointer_icon(
  self : RecyclerView,
  event : T,
  pointer_index : Int32,
) -> @AndroidView.PointerIcon? {
  self.as_view_group().on_resolve_pointer_icon(event, pointer_index)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchHoverEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] RecyclerView::dispatch_hover_event(
  self : RecyclerView,
  event : T,
) -> Bool {
  self.as_view_group().dispatch_hover_event(event)
}

///|
/// signature: (Ljava/util/ArrayList<Landroid/view/View;>;)V
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addChildrenForAccessibility(java.util.ArrayList)>
pub fn[T : @JavaUtil.IsArrayList] RecyclerView::add_children_for_accessibility(
  self : RecyclerView,
  out_children : T,
) -> Unit {
  self.as_view_group().add_children_for_accessibility(out_children)
}

///|
/// Implement this method to intercept hover events before they are handled by child views.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onInterceptHoverEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] RecyclerView::on_intercept_hover_event(
  self : RecyclerView,
  event : T,
) -> Bool {
  self.as_view_group().on_intercept_hover_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchGenericPointerEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] RecyclerView::dispatch_generic_pointer_event(
  self : RecyclerView,
  event : T,
) -> Bool {
  self.as_view_group().dispatch_generic_pointer_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchGenericFocusedEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] RecyclerView::dispatch_generic_focused_event(
  self : RecyclerView,
  event : T,
) -> Bool {
  self.as_view_group().dispatch_generic_focused_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchTouchEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] RecyclerView::dispatch_touch_event(
  self : RecyclerView,
  ev : T,
) -> Bool {
  self.as_view_group().dispatch_touch_event(ev)
}

///|
/// Enable or disable the splitting of MotionEvents to multiple children during touch event dispatch.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setMotionEventSplittingEnabled(boolean)>
pub fn RecyclerView::set_motion_event_splitting_enabled(
  self : RecyclerView,
  split : Bool,
) -> Unit {
  self.as_view_group().set_motion_event_splitting_enabled(split)
}

///|
/// Returns true if MotionEvents dispatched to this ViewGroup can be split to multiple children.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#isMotionEventSplittingEnabled()>
pub fn RecyclerView::is_motion_event_splitting_enabled(
  self : RecyclerView,
) -> Bool {
  self.as_view_group().is_motion_event_splitting_enabled()
}

///|
/// Returns true if this ViewGroup should be considered as a single entity for removal when executing an Activity transition.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#isTransitionGroup()>
pub fn RecyclerView::is_transition_group(self : RecyclerView) -> Bool {
  self.as_view_group().is_transition_group()
}

///|
/// Changes whether or not this ViewGroup should be treated as a single entity during Activity Transitions.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setTransitionGroup(boolean)>
pub fn RecyclerView::set_transition_group(
  self : RecyclerView,
  is_transition_group : Bool,
) -> Unit {
  self.as_view_group().set_transition_group(is_transition_group)
}

///|
/// Looks for a view to give focus to respecting the setting specified by `#getDescendantFocusability()`.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#requestFocus(int,%20android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] RecyclerView::request_focus_int_rect(
  self : RecyclerView,
  direction : Int32,
  previously_focused_rect : T,
) -> Bool {
  self
  .as_view_group()
  .request_focus_int_rect(direction, previously_focused_rect)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#restoreDefaultFocus()>
pub fn RecyclerView::restore_default_focus(self : RecyclerView) -> Bool {
  self.as_view_group().restore_default_focus()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchStartTemporaryDetach()>
pub fn RecyclerView::dispatch_start_temporary_detach(
  self : RecyclerView,
) -> Unit {
  self.as_view_group().dispatch_start_temporary_detach()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchFinishTemporaryDetach()>
pub fn RecyclerView::dispatch_finish_temporary_detach(
  self : RecyclerView,
) -> Unit {
  self.as_view_group().dispatch_finish_temporary_detach()
}

///|
/// Dispatch creation of `ViewStructure` down the hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchProvideStructure(android.view.ViewStructure)>
pub fn[T : @AndroidView.IsViewStructure] RecyclerView::dispatch_provide_structure(
  self : RecyclerView,
  structure : T,
) -> Unit {
  self.as_view_group().dispatch_provide_structure(structure)
}

///|
/// This implementation adds in all child views of the view group, in addition to calling the default `View` implementation.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchProvideAutofillStructure(android.view.ViewStructure,%20int)>
pub fn[T : @AndroidView.IsViewStructure] RecyclerView::dispatch_provide_autofill_structure(
  self : RecyclerView,
  structure : T,
  flags : Int32,
) -> Unit {
  self.as_view_group().dispatch_provide_autofill_structure(structure, flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#notifySubtreeAccessibilityStateChanged(android.view.View,%20android.view.View,%20int)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsView] RecyclerView::notify_subtree_accessibility_state_changed(
  self : RecyclerView,
  child : T0,
  source : T1,
  change_type : Int32,
) -> Unit {
  self
  .as_view_group()
  .notify_subtree_accessibility_state_changed(child, source, change_type)
}

///|
/// Subclasses should always call super.onNestedPrePerformAccessibilityAction
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onNestedPrePerformAccessibilityAction(android.view.View,%20int,%20android.os.Bundle)>
pub fn[T0 : @AndroidView.IsView, T2 : @AndroidOs.IsBundle] RecyclerView::on_nested_pre_perform_accessibility_action(
  self : RecyclerView,
  target : T0,
  action : Int32,
  args_ : T2,
) -> Bool {
  self
  .as_view_group()
  .on_nested_pre_perform_accessibility_action(target, action, args_)
}

///|
/// Perform dispatching of a `#saveHierarchyState(android.util.SparseArray)` freeze()} to only this view, not to its children.
/// signature: (Landroid/util/SparseArray<Landroid/os/Parcelable;>;)V
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchFreezeSelfOnly(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] RecyclerView::dispatch_freeze_self_only(
  self : RecyclerView,
  container : T,
) -> Unit {
  self.as_view_group().dispatch_freeze_self_only(container)
}

///|
/// Perform dispatching of a `#restoreHierarchyState(android.util.SparseArray)` to only this view, not to its children.
/// signature: (Landroid/util/SparseArray<Landroid/os/Parcelable;>;)V
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchThawSelfOnly(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] RecyclerView::dispatch_thaw_self_only(
  self : RecyclerView,
  container : T,
) -> Unit {
  self.as_view_group().dispatch_thaw_self_only(container)
}

///|
/// Enables or disables the drawing cache for each child of this view group.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setChildrenDrawingCacheEnabled(boolean)>
pub fn RecyclerView::set_children_drawing_cache_enabled(
  self : RecyclerView,
  enabled : Bool,
) -> Unit {
  self.as_view_group().set_children_drawing_cache_enabled(enabled)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchDraw(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] RecyclerView::dispatch_draw(
  self : RecyclerView,
  canvas : T,
) -> Unit {
  self.as_view_group().dispatch_draw(canvas)
}

///|
/// Returns the ViewGroupOverlay for this view group, creating it if it does not yet exist.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getOverlay()>
pub fn RecyclerView::overlay(
  self : RecyclerView,
) -> @AndroidView.ViewGroupOverlay? {
  self.as_view_group().overlay()
}

///|
/// Converts drawing order position to container position.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getChildDrawingOrder(int)>
pub fn RecyclerView::get_child_drawing_order_ret_int(
  self : RecyclerView,
  drawing_position : Int32,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view_group().get_child_drawing_order_ret_int(drawing_position)
}

///|
/// Returns whether this group's children are clipped to their bounds before drawing.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getClipChildren()>
pub fn RecyclerView::clip_children(self : RecyclerView) -> Bool {
  self.as_view_group().clip_children()
}

///|
/// By default, children are clipped to their bounds before drawing.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setClipChildren(boolean)>
pub fn RecyclerView::set_clip_children(
  self : RecyclerView,
  clip_children : Bool,
) -> Unit {
  self.as_view_group().set_clip_children(clip_children)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchSetSelected(boolean)>
pub fn RecyclerView::dispatch_set_selected(
  self : RecyclerView,
  selected : Bool,
) -> Unit {
  self.as_view_group().dispatch_set_selected(selected)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchSetActivated(boolean)>
pub fn RecyclerView::dispatch_set_activated(
  self : RecyclerView,
  activated : Bool,
) -> Unit {
  self.as_view_group().dispatch_set_activated(activated)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchSetPressed(boolean)>
pub fn RecyclerView::dispatch_set_pressed(
  self : RecyclerView,
  pressed : Bool,
) -> Unit {
  self.as_view_group().dispatch_set_pressed(pressed)
}

///|
/// Dispatches drawable hotspot changes to child views that meet at least one of the following criteria: Returns `false` from both `View#isClickable()` and `View#isLongClickable()` Requests
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchDrawableHotspotChanged(float,%20float)>
pub fn RecyclerView::dispatch_drawable_hotspot_changed(
  self : RecyclerView,
  x : Float,
  y : Float,
) -> Unit {
  self.as_view_group().dispatch_drawable_hotspot_changed(x, y)
}

///|
/// When this property is set to true, this ViewGroup supports static transformations on children; this causes `#getChildStaticTransformation(View, android.view.animation.Transformation)`
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setStaticTransformationsEnabled(boolean)>
pub fn RecyclerView::set_static_transformations_enabled(
  self : RecyclerView,
  enabled : Bool,
) -> Unit {
  self.as_view_group().set_static_transformations_enabled(enabled)
}

///|
/// Adds a child view. If no layout parameters are already set on the child, the default parameters for this ViewGroup are set on the child.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addView(android.view.View)>
pub fn[T : @AndroidView.IsView] RecyclerView::add_view(
  self : RecyclerView,
  child : T,
) -> Unit {
  self.as_view_group().add_view(child)
}

///|
/// Adds a child view. If no layout parameters are already set on the child, the default parameters for this ViewGroup are set on the child.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addView(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] RecyclerView::add_view_int(
  self : RecyclerView,
  child : T,
  index : Int32,
) -> Unit {
  self.as_view_group().add_view_int(child, index)
}

///|
/// Adds a child view with this ViewGroup's default layout parameters and the specified width and height.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addView(android.view.View,%20int,%20int)>
pub fn[T : @AndroidView.IsView] RecyclerView::add_view_int_int(
  self : RecyclerView,
  child : T,
  width : Int32,
  height : Int32,
) -> Unit {
  self.as_view_group().add_view_int_int(child, width, height)
}

///|
/// Adds a child view with the specified layout parameters.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addView(android.view.View,%20android.view.ViewGroup.LayoutParams)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsViewGroup_LayoutParams] RecyclerView::add_view_layout_params(
  self : RecyclerView,
  child : T0,
  params : T1,
) -> Unit {
  self.as_view_group().add_view_layout_params(child, params)
}

///|
/// Adds a child view with the specified layout parameters.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addView(android.view.View,%20int,%20android.view.ViewGroup.LayoutParams)>
pub fn[T0 : @AndroidView.IsView, T2 : @AndroidView.IsViewGroup_LayoutParams] RecyclerView::add_view_int_layout_params(
  self : RecyclerView,
  child : T0,
  index : Int32,
  params : T2,
) -> Unit {
  self.as_view_group().add_view_int_layout_params(child, index, params)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#updateViewLayout(android.view.View,%20android.view.ViewGroup.LayoutParams)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsViewGroup_LayoutParams] RecyclerView::update_view_layout(
  self : RecyclerView,
  view : T0,
  params : T1,
) -> Unit {
  self.as_view_group().update_view_layout(view, params)
}

///|
/// Register a callback to be invoked when a child is added to or removed from this view.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setOnHierarchyChangeListener(android.view.ViewGroup.OnHierarchyChangeListener)>
pub fn[T : @AndroidView.IsViewGroup_OnHierarchyChangeListener] RecyclerView::set_on_hierarchy_change_listener(
  self : RecyclerView,
  listener : T,
) -> Unit {
  self.as_view_group().set_on_hierarchy_change_listener(listener)
}

///|
/// Called when a new child is added to this ViewGroup.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onViewAdded(android.view.View)>
pub fn[T : @AndroidView.IsView] RecyclerView::on_view_added(
  self : RecyclerView,
  child : T,
) -> Unit {
  self.as_view_group().on_view_added(child)
}

///|
/// Called when a child view is removed from this ViewGroup.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onViewRemoved(android.view.View)>
pub fn[T : @AndroidView.IsView] RecyclerView::on_view_removed(
  self : RecyclerView,
  child : T,
) -> Unit {
  self.as_view_group().on_view_removed(child)
}

///|
/// Adds a view during layout.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addViewInLayout(android.view.View,%20int,%20android.view.ViewGroup.LayoutParams)>
pub fn[T0 : @AndroidView.IsView, T2 : @AndroidView.IsViewGroup_LayoutParams] RecyclerView::add_view_in_layout(
  self : RecyclerView,
  child : T0,
  index : Int32,
  params : T2,
) -> Bool {
  self.as_view_group().add_view_in_layout(child, index, params)
}

///|
/// Adds a view during layout.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addViewInLayout(android.view.View,%20int,%20android.view.ViewGroup.LayoutParams,%20boolean)>
pub fn[T0 : @AndroidView.IsView, T2 : @AndroidView.IsViewGroup_LayoutParams] RecyclerView::add_view_in_layout_bool(
  self : RecyclerView,
  child : T0,
  index : Int32,
  params : T2,
  prevent_request_layout : Bool,
) -> Bool {
  self
  .as_view_group()
  .add_view_in_layout_bool(child, index, params, prevent_request_layout)
}

///|
/// Prevents the specified child to be laid out during the next layout pass.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#cleanupLayoutState(android.view.View)>
pub fn[T : @AndroidView.IsView] RecyclerView::cleanup_layout_state(
  self : RecyclerView,
  child : T,
) -> Unit {
  self.as_view_group().cleanup_layout_state(child)
}

///|
/// Subclasses should override this method to set layout animation parameters on the supplied child.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#attachLayoutAnimationParameters(android.view.View,%20android.view.ViewGroup.LayoutParams,%20int,%20int)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsViewGroup_LayoutParams] RecyclerView::attach_layout_animation_parameters(
  self : RecyclerView,
  child : T0,
  params : T1,
  index : Int32,
  count : Int32,
) -> Unit {
  self
  .as_view_group()
  .attach_layout_animation_parameters(child, params, index, count)
}

///|
/// Note: do not invoke this method from `#draw(android.graphics.Canvas)`, `#onDraw(android.graphics.Canvas)`, `#dispatchDraw(android.graphics.Canvas)` or any related method.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#removeView(android.view.View)>
pub fn[T : @AndroidView.IsView] RecyclerView::remove_view(
  self : RecyclerView,
  view : T,
) -> Unit {
  self.as_view_group().remove_view(view)
}

///|
/// Removes a view during layout.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#removeViewInLayout(android.view.View)>
pub fn[T : @AndroidView.IsView] RecyclerView::remove_view_in_layout(
  self : RecyclerView,
  view : T,
) -> Unit {
  self.as_view_group().remove_view_in_layout(view)
}

///|
/// Removes a range of views during layout.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#removeViewsInLayout(int,%20int)>
pub fn RecyclerView::remove_views_in_layout(
  self : RecyclerView,
  start : Int32,
  count : Int32,
) -> Unit {
  self.as_view_group().remove_views_in_layout(start, count)
}

///|
/// Removes the view at the specified position in the group.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#removeViewAt(int)>
pub fn RecyclerView::remove_view_at(self : RecyclerView, index : Int32) -> Unit {
  self.as_view_group().remove_view_at(index)
}

///|
/// Removes the specified range of views from the group.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#removeViews(int,%20int)>
pub fn RecyclerView::remove_views(
  self : RecyclerView,
  start : Int32,
  count : Int32,
) -> Unit {
  self.as_view_group().remove_views(start, count)
}

///|
/// Call this method to remove all child views from the ViewGroup.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#removeAllViews()>
pub fn RecyclerView::remove_all_views(self : RecyclerView) -> Unit {
  self.as_view_group().remove_all_views()
}

///|
/// Called by a ViewGroup subclass to remove child views from itself, when it must first know its size on screen before it can calculate how many child views it will render.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#removeAllViewsInLayout()>
pub fn RecyclerView::remove_all_views_in_layout(self : RecyclerView) -> Unit {
  self.as_view_group().remove_all_views_in_layout()
}

///|
/// Attaches a view to this view group.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#attachViewToParent(android.view.View,%20int,%20android.view.ViewGroup.LayoutParams)>
pub fn[T0 : @AndroidView.IsView, T2 : @AndroidView.IsViewGroup_LayoutParams] RecyclerView::attach_view_to_parent(
  self : RecyclerView,
  child : T0,
  index : Int32,
  params : T2,
) -> Unit {
  self.as_view_group().attach_view_to_parent(child, index, params)
}

///|
/// Detaches a view from its parent.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#detachViewFromParent(android.view.View)>
pub fn[T : @AndroidView.IsView] RecyclerView::detach_view_from_parent(
  self : RecyclerView,
  child : T,
) -> Unit {
  self.as_view_group().detach_view_from_parent(child)
}

///|
/// Detaches a view from its parent.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#detachViewFromParent(int)>
pub fn RecyclerView::detach_view_from_parent_int(
  self : RecyclerView,
  index : Int32,
) -> Unit {
  self.as_view_group().detach_view_from_parent_int(index)
}

///|
/// Detaches a range of views from their parents.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#detachViewsFromParent(int,%20int)>
pub fn RecyclerView::detach_views_from_parent(
  self : RecyclerView,
  start : Int32,
  count : Int32,
) -> Unit {
  self.as_view_group().detach_views_from_parent(start, count)
}

///|
/// Detaches all views from the parent.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#detachAllViewsFromParent()>
pub fn RecyclerView::detach_all_views_from_parent(self : RecyclerView) -> Unit {
  self.as_view_group().detach_all_views_from_parent()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onDescendantInvalidated(android.view.View,%20android.view.View)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsView] RecyclerView::on_descendant_invalidated(
  self : RecyclerView,
  child : T0,
  target : T1,
) -> Unit {
  self.as_view_group().on_descendant_invalidated(child, target)
}

///|
/// Don't call or override this method.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#invalidateChild(android.view.View,%20android.graphics.Rect)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidGraphics.IsRect] RecyclerView::invalidate_child(
  self : RecyclerView,
  child : T0,
  dirty : T1,
) -> Unit {
  self.as_view_group().invalidate_child(child, dirty)
}

///|
/// Don't call or override this method.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#invalidateChildInParent(int[],%20android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] RecyclerView::invalidate_child_in_parent(
  self : RecyclerView,
  location : @JniRuntime.JIntArray,
  dirty : T,
) -> @AndroidView.ViewParent? {
  self.as_view_group().invalidate_child_in_parent(location, dirty)
}

///|
/// Offset a rectangle that is in a descendant's coordinate space into our coordinate space.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#offsetDescendantRectToMyCoords(android.view.View,%20android.graphics.Rect)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidGraphics.IsRect] RecyclerView::offset_descendant_rect_to_my_coords(
  self : RecyclerView,
  descendant : T0,
  rect : T1,
) -> Unit {
  self.as_view_group().offset_descendant_rect_to_my_coords(descendant, rect)
}

///|
/// Offset a rectangle that is in our coordinate space into an ancestor's coordinate space.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#offsetRectIntoDescendantCoords(android.view.View,%20android.graphics.Rect)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidGraphics.IsRect] RecyclerView::offset_rect_into_descendant_coords(
  self : RecyclerView,
  descendant : T0,
  rect : T1,
) -> Unit {
  self.as_view_group().offset_rect_into_descendant_coords(descendant, rect)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getChildVisibleRect(android.view.View,%20android.graphics.Rect,%20android.graphics.Point)>
pub fn[
  T0 : @AndroidView.IsView,
  T1 : @AndroidGraphics.IsRect,
  T2 : @AndroidGraphics.IsPoint,
] RecyclerView::get_child_visible_rect(
  self : RecyclerView,
  child : T0,
  r : T1,
  offset : T2,
) -> Bool {
  self.as_view_group().get_child_visible_rect(child, r, offset)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#layout(int,%20int,%20int,%20int)>
pub fn RecyclerView::layout(
  self : RecyclerView,
  l : Int32,
  t : Int32,
  r : Int32,
  b : Int32,
) -> Unit {
  self.as_view_group().layout(l, t, r, b)
}

///|
/// Indicates whether the view group has the ability to animate its children after the first layout.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#canAnimate()>
pub fn RecyclerView::can_animate(self : RecyclerView) -> Bool {
  self.as_view_group().can_animate()
}

///|
/// Runs the layout animation.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#startLayoutAnimation()>
pub fn RecyclerView::start_layout_animation(self : RecyclerView) -> Unit {
  self.as_view_group().start_layout_animation()
}

///|
/// Schedules the layout animation to be played after the next layout pass of this view group.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#scheduleLayoutAnimation()>
pub fn RecyclerView::schedule_layout_animation(self : RecyclerView) -> Unit {
  self.as_view_group().schedule_layout_animation()
}

///|
/// Indicates whether the children's drawing cache is used during a layout animation.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#isAnimationCacheEnabled()>
pub fn RecyclerView::is_animation_cache_enabled(self : RecyclerView) -> Bool {
  self.as_view_group().is_animation_cache_enabled()
}

///|
/// Enables or disables the children's drawing cache during a layout animation.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setAnimationCacheEnabled(boolean)>
pub fn RecyclerView::set_animation_cache_enabled(
  self : RecyclerView,
  enabled : Bool,
) -> Unit {
  self.as_view_group().set_animation_cache_enabled(enabled)
}

///|
/// Indicates whether this ViewGroup will always try to draw its children using their drawing cache.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#isAlwaysDrawnWithCacheEnabled()>
pub fn RecyclerView::is_always_drawn_with_cache_enabled(
  self : RecyclerView,
) -> Bool {
  self.as_view_group().is_always_drawn_with_cache_enabled()
}

///|
/// Indicates whether this ViewGroup will always try to draw its children using their drawing cache.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setAlwaysDrawnWithCacheEnabled(boolean)>
pub fn RecyclerView::set_always_drawn_with_cache_enabled(
  self : RecyclerView,
  always : Bool,
) -> Unit {
  self.as_view_group().set_always_drawn_with_cache_enabled(always)
}

///|
/// Indicates whether the ViewGroup is currently drawing its children using their drawing cache.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#isChildrenDrawnWithCacheEnabled()>
pub fn RecyclerView::is_children_drawn_with_cache_enabled(
  self : RecyclerView,
) -> Bool {
  self.as_view_group().is_children_drawn_with_cache_enabled()
}

///|
/// Tells the ViewGroup to draw its children using their drawing cache.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setChildrenDrawnWithCacheEnabled(boolean)>
pub fn RecyclerView::set_children_drawn_with_cache_enabled(
  self : RecyclerView,
  enabled : Bool,
) -> Unit {
  self.as_view_group().set_children_drawn_with_cache_enabled(enabled)
}

///|
/// Indicates whether the ViewGroup is drawing its children in the order defined by `#getChildDrawingOrder(int, int)`.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#isChildrenDrawingOrderEnabled()>
pub fn RecyclerView::is_children_drawing_order_enabled(
  self : RecyclerView,
) -> Bool {
  self.as_view_group().is_children_drawing_order_enabled()
}

///|
/// Tells the ViewGroup whether to draw its children in the order defined by the method `#getChildDrawingOrder(int, int)`.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setChildrenDrawingOrderEnabled(boolean)>
pub fn RecyclerView::set_children_drawing_order_enabled(
  self : RecyclerView,
  enabled : Bool,
) -> Unit {
  self.as_view_group().set_children_drawing_order_enabled(enabled)
}

///|
/// Returns an integer indicating what types of drawing caches are kept in memory.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getPersistentDrawingCache()>
pub fn RecyclerView::persistent_drawing_cache(self : RecyclerView) -> Int32 {
  self.as_view_group().persistent_drawing_cache()
}

///|
/// Indicates what types of drawing caches should be kept in memory after they have been created.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setPersistentDrawingCache(int)>
pub fn RecyclerView::set_persistent_drawing_cache(
  self : RecyclerView,
  drawing_cache_to_keep : Int32,
) -> Unit {
  self.as_view_group().set_persistent_drawing_cache(drawing_cache_to_keep)
}

///|
/// Returns the basis of alignment during layout operations on this ViewGroup: either `#LAYOUT_MODE_CLIP_BOUNDS` or `#LAYOUT_MODE_OPTICAL_BOUNDS`.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getLayoutMode()>
pub fn RecyclerView::layout_mode(self : RecyclerView) -> Int32 {
  self.as_view_group().layout_mode()
}

///|
/// Sets the basis of alignment during the layout of this ViewGroup.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setLayoutMode(int)>
pub fn RecyclerView::set_layout_mode(
  self : RecyclerView,
  layout_mode : Int32,
) -> Unit {
  self.as_view_group().set_layout_mode(layout_mode)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#debug(int)>
pub fn RecyclerView::debug(self : RecyclerView, depth : Int32) -> Unit {
  self.as_view_group().debug(depth)
}

///|
/// Returns the position in the group of the specified child view.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#indexOfChild(android.view.View)>
pub fn[T : @AndroidView.IsView] RecyclerView::index_of_child(
  self : RecyclerView,
  child : T,
) -> Int32 {
  self.as_view_group().index_of_child(child)
}

///|
/// Returns the number of children in the group.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getChildCount()>
pub fn RecyclerView::child_count(self : RecyclerView) -> Int32 {
  self.as_view_group().child_count()
}

///|
/// Returns the view at the specified position in the group.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getChildAt(int)>
pub fn RecyclerView::get_child_at(
  self : RecyclerView,
  index : Int32,
) -> @AndroidView.View? {
  self.as_view_group().get_child_at(index)
}

///|
/// Ask all of the children of this view to measure themselves, taking into account both the MeasureSpec requirements for this view and its padding.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#measureChildren(int,%20int)>
pub fn RecyclerView::measure_children(
  self : RecyclerView,
  width_measure_spec : Int32,
  height_measure_spec : Int32,
) -> Unit {
  self.as_view_group().measure_children(width_measure_spec, height_measure_spec)
}

///|
/// Ask one of the children of this view to measure itself, taking into account both the MeasureSpec requirements for this view and its padding.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#measureChild(android.view.View,%20int,%20int)>
pub fn[T : @AndroidView.IsView] RecyclerView::measure_child(
  self : RecyclerView,
  child : T,
  parent_width_measure_spec : Int32,
  parent_height_measure_spec : Int32,
) -> Unit {
  self
  .as_view_group()
  .measure_child(child, parent_width_measure_spec, parent_height_measure_spec)
}

///|
/// Ask one of the children of this view to measure itself, taking into account both the MeasureSpec requirements for this view and its padding and margins.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#measureChildWithMargins(android.view.View,%20int,%20int,%20int,%20int)>
pub fn[T : @AndroidView.IsView] RecyclerView::measure_child_with_margins(
  self : RecyclerView,
  child : T,
  parent_width_measure_spec : Int32,
  width_used : Int32,
  parent_height_measure_spec : Int32,
  height_used : Int32,
) -> Unit {
  self
  .as_view_group()
  .measure_child_with_margins(
    child, parent_width_measure_spec, width_used, parent_height_measure_spec, height_used,
  )
}

///|
/// Removes any pending animations for views that have been removed.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#clearDisappearingChildren()>
pub fn RecyclerView::clear_disappearing_children(self : RecyclerView) -> Unit {
  self.as_view_group().clear_disappearing_children()
}

///|
/// This method tells the ViewGroup that the given View object, which should have this ViewGroup as its parent, should be kept around (re-displayed when the ViewGroup draws its children)
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#startViewTransition(android.view.View)>
pub fn[T : @AndroidView.IsView] RecyclerView::start_view_transition(
  self : RecyclerView,
  view : T,
) -> Unit {
  self.as_view_group().start_view_transition(view)
}

///|
/// This method should always be called following an earlier call to `#startViewTransition(View)`.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#endViewTransition(android.view.View)>
pub fn[T : @AndroidView.IsView] RecyclerView::end_view_transition(
  self : RecyclerView,
  view : T,
) -> Unit {
  self.as_view_group().end_view_transition(view)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#gatherTransparentRegion(android.graphics.Region)>
pub fn[T : @AndroidGraphics.IsRegion] RecyclerView::gather_transparent_region(
  self : RecyclerView,
  region : T,
) -> Bool {
  self.as_view_group().gather_transparent_region(region)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#requestTransparentRegion(android.view.View)>
pub fn[T : @AndroidView.IsView] RecyclerView::request_transparent_region(
  self : RecyclerView,
  child : T,
) -> Unit {
  self.as_view_group().request_transparent_region(child)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchApplyWindowInsets(android.view.WindowInsets)>
pub fn[T : @AndroidView.IsWindowInsets] RecyclerView::dispatch_apply_window_insets(
  self : RecyclerView,
  insets : T,
) -> @AndroidView.WindowInsets? {
  self.as_view_group().dispatch_apply_window_insets(insets)
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setWindowInsetsAnimationCallback(android.view.WindowInsetsAnimation.Callback)>
pub fn[T : @AndroidView.IsWindowInsetsAnimation_Callback] RecyclerView::set_window_insets_animation_callback(
  self : RecyclerView,
  callback : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view_group().set_window_insets_animation_callback(callback)
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchWindowInsetsAnimationPrepare(android.view.WindowInsetsAnimation)>
pub fn[T : @AndroidView.IsWindowInsetsAnimation] RecyclerView::dispatch_window_insets_animation_prepare(
  self : RecyclerView,
  animation : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view_group().dispatch_window_insets_animation_prepare(animation)
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchWindowInsetsAnimationStart(android.view.WindowInsetsAnimation,%20android.view.WindowInsetsAnimation.Bounds)>
pub fn[
  T0 : @AndroidView.IsWindowInsetsAnimation,
  T1 : @AndroidView.IsWindowInsetsAnimation_Bounds,
] RecyclerView::dispatch_window_insets_animation_start(
  self : RecyclerView,
  animation : T0,
  bounds : T1,
) -> @AndroidView.WindowInsetsAnimation_Bounds raise @JniRuntime.JniError {
  self.as_view_group().dispatch_window_insets_animation_start(animation, bounds)
}

///|
/// signature: (Landroid/view/WindowInsets;Ljava/util/List<Landroid/view/WindowInsetsAnimation;>;)Landroid/view/WindowInsets;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchWindowInsetsAnimationProgress(android.view.WindowInsets,%20java.util.List)>
pub fn[T0 : @AndroidView.IsWindowInsets, T1 : @JavaUtil.IsList] RecyclerView::dispatch_window_insets_animation_progress(
  self : RecyclerView,
  insets : T0,
  running_animations : T1,
) -> @AndroidView.WindowInsets raise @JniRuntime.JniError {
  self
  .as_view_group()
  .dispatch_window_insets_animation_progress(insets, running_animations)
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchWindowInsetsAnimationEnd(android.view.WindowInsetsAnimation)>
pub fn[T : @AndroidView.IsWindowInsetsAnimation] RecyclerView::dispatch_window_insets_animation_end(
  self : RecyclerView,
  animation : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view_group().dispatch_window_insets_animation_end(animation)
}

///|
/// Handle the scroll capture search request by checking this view if applicable, then to each child view.
/// signature: (Landroid/graphics/Rect;Landroid/graphics/Point;Ljava/util/function/Consumer<Landroid/view/ScrollCaptureTarget;>;)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchScrollCaptureSearch(android.graphics.Rect,%20android.graphics.Point,%20java.util.function.Consumer)>
pub fn[
  T0 : @AndroidGraphics.IsRect,
  T1 : @AndroidGraphics.IsPoint,
  T2 : @JavaUtilFunction.IsConsumer,
] RecyclerView::dispatch_scroll_capture_search(
  self : RecyclerView,
  local_visible_rect : T0,
  window_offset : T1,
  targets : T2,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_view_group()
  .dispatch_scroll_capture_search(local_visible_rect, window_offset, targets)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#drawableStateChanged()>
pub fn RecyclerView::drawable_state_changed(self : RecyclerView) -> Unit {
  self.as_view_group().drawable_state_changed()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#jumpDrawablesToCurrentState()>
pub fn RecyclerView::jump_drawables_to_current_state(
  self : RecyclerView,
) -> Unit {
  self.as_view_group().jump_drawables_to_current_state()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onCreateDrawableState(int)>
pub fn RecyclerView::on_create_drawable_state(
  self : RecyclerView,
  extra_space : Int32,
) -> @JniRuntime.JIntArray? {
  self.as_view_group().on_create_drawable_state(extra_space)
}

///|
/// Sets whether this ViewGroup's drawable states also include its children's drawable states.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setAddStatesFromChildren(boolean)>
pub fn RecyclerView::set_add_states_from_children(
  self : RecyclerView,
  adds_states : Bool,
) -> Unit {
  self.as_view_group().set_add_states_from_children(adds_states)
}

///|
/// Returns whether this ViewGroup's drawable states also include its children's drawable states.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addStatesFromChildren()>
pub fn RecyclerView::add_states_from_children(self : RecyclerView) -> Bool {
  self.as_view_group().add_states_from_children()
}

///|
/// If `#addStatesFromChildren` is true, refreshes this group's drawable state (to include the states from its children).
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#childDrawableStateChanged(android.view.View)>
pub fn[T : @AndroidView.IsView] RecyclerView::child_drawable_state_changed(
  self : RecyclerView,
  child : T,
) -> Unit {
  self.as_view_group().child_drawable_state_changed(child)
}

///|
/// Return true if the pressed state should be delayed for children or descendants of this ViewGroup.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#shouldDelayChildPressedState()>
pub fn RecyclerView::should_delay_child_pressed_state(
  self : RecyclerView,
) -> Bool {
  self.as_view_group().should_delay_child_pressed_state()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onStartNestedScroll(android.view.View,%20android.view.View,%20int)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsView] RecyclerView::on_start_nested_scroll(
  self : RecyclerView,
  child : T0,
  target : T1,
  nested_scroll_axes : Int32,
) -> Bool {
  self.as_view_group().on_start_nested_scroll(child, target, nested_scroll_axes)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onNestedScrollAccepted(android.view.View,%20android.view.View,%20int)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsView] RecyclerView::on_nested_scroll_accepted(
  self : RecyclerView,
  child : T0,
  target : T1,
  axes : Int32,
) -> Unit {
  self.as_view_group().on_nested_scroll_accepted(child, target, axes)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onStopNestedScroll(android.view.View)>
pub fn[T : @AndroidView.IsView] RecyclerView::on_stop_nested_scroll(
  self : RecyclerView,
  child : T,
) -> Unit {
  self.as_view_group().on_stop_nested_scroll(child)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onNestedScroll(android.view.View,%20int,%20int,%20int,%20int)>
pub fn[T : @AndroidView.IsView] RecyclerView::on_nested_scroll(
  self : RecyclerView,
  target : T,
  dx_consumed : Int32,
  dy_consumed : Int32,
  dx_unconsumed : Int32,
  dy_unconsumed : Int32,
) -> Unit {
  self
  .as_view_group()
  .on_nested_scroll(
    target, dx_consumed, dy_consumed, dx_unconsumed, dy_unconsumed,
  )
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onNestedPreScroll(android.view.View,%20int,%20int,%20int[])>
pub fn[T : @AndroidView.IsView] RecyclerView::on_nested_pre_scroll(
  self : RecyclerView,
  target : T,
  dx : Int32,
  dy : Int32,
  consumed : @JniRuntime.JIntArray,
) -> Unit {
  self.as_view_group().on_nested_pre_scroll(target, dx, dy, consumed)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onNestedFling(android.view.View,%20float,%20float,%20boolean)>
pub fn[T : @AndroidView.IsView] RecyclerView::on_nested_fling(
  self : RecyclerView,
  target : T,
  velocity_x : Float,
  velocity_y : Float,
  consumed : Bool,
) -> Bool {
  self.as_view_group().on_nested_fling(target, velocity_x, velocity_y, consumed)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onNestedPreFling(android.view.View,%20float,%20float)>
pub fn[T : @AndroidView.IsView] RecyclerView::on_nested_pre_fling(
  self : RecyclerView,
  target : T,
  velocity_x : Float,
  velocity_y : Float,
) -> Bool {
  self.as_view_group().on_nested_pre_fling(target, velocity_x, velocity_y)
}

///|
/// Return the current axes of nested scrolling for this ViewGroup.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getNestedScrollAxes()>
pub fn RecyclerView::nested_scroll_axes(self : RecyclerView) -> Int32 {
  self.as_view_group().nested_scroll_axes()
}

///|
/// The implementation calls `#dispatchCreateViewTranslationRequest` for all the child views.
/// signature: (Ljava/util/Map<Landroid/view/autofill/AutofillId;[J>;[ILandroid/view/translation/TranslationCapability;Ljava/util/List<Landroid/view/translation/ViewTranslationRequest;>;)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchCreateViewTranslationRequest(java.util.Map,%20int[],%20android.view.translation.TranslationCapability,%20java.util.List)>
pub fn[
  T0 : @JavaUtil.IsMap,
  T2 : @AndroidViewTranslation.IsTranslationCapability,
  T3 : @JavaUtil.IsList,
] RecyclerView::dispatch_create_view_translation_request(
  self : RecyclerView,
  view_ids : T0,
  supported_formats : @JniRuntime.JIntArray,
  capability : T2?,
  requests : T3,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_view_group()
  .dispatch_create_view_translation_request(
    view_ids, supported_formats, capability, requests,
  )
}

///|
/// Walk up the View hierarchy to find the nearest `OnBackInvokedDispatcher`.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#findOnBackInvokedDispatcherForChild(android.view.View,%20android.view.View)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsView] RecyclerView::find_on_back_invoked_dispatcher_for_child(
  self : RecyclerView,
  child : T0,
  requester : T1,
) -> @AndroidWindow.OnBackInvokedDispatcher? raise @JniRuntime.JniError {
  self
  .as_view_group()
  .find_on_back_invoked_dispatcher_for_child(child, requester)
}

///|
/// Indicates whether layout was requested on this view parent.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#isLayoutRequested()>
pub fn RecyclerView::is_layout_requested(self : RecyclerView) -> Bool {
  self.as_view_parent().is_layout_requested()
}

///|
/// Returns the parent if it exists, or null.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#getParent()>
pub fn RecyclerView::parent(self : RecyclerView) -> @AndroidView.ViewParent? {
  self.as_view_parent().parent()
}

///|
/// Find the nearest keyboard navigation cluster in the specified direction.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#keyboardNavigationClusterSearch(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] RecyclerView::keyboard_navigation_cluster_search(
  self : RecyclerView,
  current_cluster : T,
  direction : Int32,
) -> @AndroidView.View? {
  self
  .as_view_parent()
  .keyboard_navigation_cluster_search(current_cluster, direction)
}

///|
/// Have the parent populate the specified context menu if it has anything to add (and then recurse on its parent).
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#createContextMenu(android.view.ContextMenu)>
pub fn[T : @AndroidView.IsContextMenu] RecyclerView::create_context_menu(
  self : RecyclerView,
  menu : T,
) -> Unit {
  self.as_view_parent().create_context_menu(menu)
}

///|
/// Ask that a new dispatch of `View#fitSystemWindows(Rect)` View.fitSystemWindows(Rect)} be performed.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#requestFitSystemWindows()>
pub fn RecyclerView::request_fit_system_windows(self : RecyclerView) -> Unit {
  self.as_view_parent().request_fit_system_windows()
}

///|
/// Gets the parent of a given View for accessibility.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#getParentForAccessibility()>
pub fn RecyclerView::parent_for_accessibility(
  self : RecyclerView,
) -> @AndroidView.ViewParent? {
  self.as_view_parent().parent_for_accessibility()
}

///|
/// Tells if this view parent can resolve the layout direction.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#canResolveLayoutDirection()>
pub fn RecyclerView::can_resolve_layout_direction(self : RecyclerView) -> Bool {
  self.as_view_parent().can_resolve_layout_direction()
}

///|
/// Tells if this view parent layout direction is resolved.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#isLayoutDirectionResolved()>
pub fn RecyclerView::is_layout_direction_resolved(self : RecyclerView) -> Bool {
  self.as_view_parent().is_layout_direction_resolved()
}

///|
/// Return this view parent layout direction.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#getLayoutDirection()>
pub fn RecyclerView::layout_direction(self : RecyclerView) -> Int32 {
  self.as_view_parent().layout_direction()
}

///|
/// Tells if this view parent can resolve the text direction.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#canResolveTextDirection()>
pub fn RecyclerView::can_resolve_text_direction(self : RecyclerView) -> Bool {
  self.as_view_parent().can_resolve_text_direction()
}

///|
/// Tells if this view parent text direction is resolved.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#isTextDirectionResolved()>
pub fn RecyclerView::is_text_direction_resolved(self : RecyclerView) -> Bool {
  self.as_view_parent().is_text_direction_resolved()
}

///|
/// Return this view parent text direction.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#getTextDirection()>
pub fn RecyclerView::text_direction(self : RecyclerView) -> Int32 {
  self.as_view_parent().text_direction()
}

///|
/// Tells if this view parent can resolve the text alignment.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#canResolveTextAlignment()>
pub fn RecyclerView::can_resolve_text_alignment(self : RecyclerView) -> Bool {
  self.as_view_parent().can_resolve_text_alignment()
}

///|
/// Tells if this view parent text alignment is resolved.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#isTextAlignmentResolved()>
pub fn RecyclerView::is_text_alignment_resolved(self : RecyclerView) -> Bool {
  self.as_view_parent().is_text_alignment_resolved()
}

///|
/// Return this view parent text alignment.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#getTextAlignment()>
pub fn RecyclerView::text_alignment(self : RecyclerView) -> Int32 {
  self.as_view_parent().text_alignment()
}

///|
/// Returns the ordered list of resource ID that are considered when resolving attribute values for this `View`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAttributeResolutionStack(int)>
pub fn RecyclerView::get_attribute_resolution_stack(
  self : RecyclerView,
  attribute : Int32,
) -> @JniRuntime.JIntArray raise @JniRuntime.JniError {
  self.as_view().get_attribute_resolution_stack(attribute)
}

///|
/// Returns the mapping of attribute resource ID to source resource ID where the attribute value was set.
/// signature: ()Ljava/util/Map<Ljava/lang/Integer;Ljava/lang/Integer;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAttributeSourceResourceMap()>
pub fn RecyclerView::attribute_source_resource_map(
  self : RecyclerView,
) -> @JavaUtil.Map[@JavaLang.Integer, @JavaLang.Integer] raise @JniRuntime.JniError {
  self.as_view().attribute_source_resource_map()
}

///|
/// Returns the resource ID for the style specified using `style="..."` in the `AttributeSet`'s backing XML element or `Resources#ID_NULL` otherwise if not specified or otherwise not applicable.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getExplicitStyle()>
pub fn RecyclerView::explicit_style(
  self : RecyclerView,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().explicit_style()
}

///|
/// Returns `true` when the View is attached and the system developer setting to show the layout bounds is enabled or `false` otherwise.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isShowingLayoutBounds()>
pub fn RecyclerView::is_showing_layout_bounds(
  self : RecyclerView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_showing_layout_bounds()
}

///|
/// Stores debugging information about attributes.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#saveAttributeDataForStyleable(android.content.Context,%20int[],%20android.util.AttributeSet,%20android.content.res.TypedArray,%20int,%20int)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T2 : @AndroidUtil.IsAttributeSet,
  T3 : @AndroidContentRes.IsTypedArray,
] RecyclerView::save_attribute_data_for_styleable(
  self : RecyclerView,
  context : T0,
  styleable : @JniRuntime.JIntArray,
  attrs : T2?,
  t : T3,
  def_style_attr : Int32,
  def_style_res : Int32,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_view()
  .save_attribute_data_for_styleable(
    context, styleable, attrs, t, def_style_attr, def_style_res,
  )
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#toString()>
pub fn RecyclerView::to_string_(self : RecyclerView) -> String? {
  self.as_view().to_string_()
}

///|
/// Returns the size of the vertical faded edges used to indicate that more content in this view is visible.
/// Docs: <https://developer.android.com/reference/android/view/View#getVerticalFadingEdgeLength()>
pub fn RecyclerView::vertical_fading_edge_length(self : RecyclerView) -> Int32 {
  self.as_view().vertical_fading_edge_length()
}

///|
/// Set the size of the faded edge used to indicate that more content in this view is available.
/// Docs: <https://developer.android.com/reference/android/view/View#setFadingEdgeLength(int)>
pub fn RecyclerView::set_fading_edge_length(
  self : RecyclerView,
  length : Int32,
) -> Unit {
  self.as_view().set_fading_edge_length(length)
}

///|
/// Clears the request and callback previously set through `View#setPendingCredentialRequest`.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#clearPendingCredentialRequest()>
pub fn RecyclerView::clear_pending_credential_request(
  self : RecyclerView,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().clear_pending_credential_request()
}

///|
/// Sets a `CredentialManager` request to retrieve credentials, when the user focuses on this given view.
/// signature: (Landroid/credentials/GetCredentialRequest;Landroid/os/OutcomeReceiver<Landroid/credentials/GetCredentialResponse;Landroid/credentials/GetCredentialException;>;)V
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setPendingCredentialRequest(android.credentials.GetCredentialRequest,%20android.os.OutcomeReceiver)>
pub fn[
  T0 : @AndroidCredentials.IsGetCredentialRequest,
  T1 : @AndroidOs.IsOutcomeReceiver,
] RecyclerView::set_pending_credential_request(
  self : RecyclerView,
  request : T0,
  callback : T1,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_pending_credential_request(request, callback)
}

///|
/// Returns the size of the horizontal faded edges used to indicate that more content in this view is visible.
/// Docs: <https://developer.android.com/reference/android/view/View#getHorizontalFadingEdgeLength()>
pub fn RecyclerView::horizontal_fading_edge_length(
  self : RecyclerView,
) -> Int32 {
  self.as_view().horizontal_fading_edge_length()
}

///|
/// Returns the width of the vertical scrollbar.
/// Docs: <https://developer.android.com/reference/android/view/View#getVerticalScrollbarWidth()>
pub fn RecyclerView::vertical_scrollbar_width(self : RecyclerView) -> Int32 {
  self.as_view().vertical_scrollbar_width()
}

///|
/// Returns the height of the horizontal scrollbar.
/// Docs: <https://developer.android.com/reference/android/view/View#getHorizontalScrollbarHeight()>
pub fn RecyclerView::horizontal_scrollbar_height(self : RecyclerView) -> Int32 {
  self.as_view().horizontal_scrollbar_height()
}

///|
/// Defines the vertical scrollbar thumb drawable
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setVerticalScrollbarThumbDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] RecyclerView::set_vertical_scrollbar_thumb_drawable(
  self : RecyclerView,
  drawable : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_vertical_scrollbar_thumb_drawable(drawable)
}

///|
/// Defines the vertical scrollbar track drawable
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setVerticalScrollbarTrackDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] RecyclerView::set_vertical_scrollbar_track_drawable(
  self : RecyclerView,
  drawable : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_vertical_scrollbar_track_drawable(drawable)
}

///|
/// Defines the horizontal thumb drawable
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setHorizontalScrollbarThumbDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] RecyclerView::set_horizontal_scrollbar_thumb_drawable(
  self : RecyclerView,
  drawable : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_horizontal_scrollbar_thumb_drawable(drawable)
}

///|
/// Defines the horizontal track drawable
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setHorizontalScrollbarTrackDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] RecyclerView::set_horizontal_scrollbar_track_drawable(
  self : RecyclerView,
  drawable : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_horizontal_scrollbar_track_drawable(drawable)
}

///|
/// Returns the currently configured Drawable for the thumb of the vertical scroll bar if it exists, null otherwise.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getVerticalScrollbarThumbDrawable()>
pub fn RecyclerView::vertical_scrollbar_thumb_drawable(
  self : RecyclerView,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  self.as_view().vertical_scrollbar_thumb_drawable()
}

///|
/// Returns the currently configured Drawable for the track of the vertical scroll bar if it exists, null otherwise.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getVerticalScrollbarTrackDrawable()>
pub fn RecyclerView::vertical_scrollbar_track_drawable(
  self : RecyclerView,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  self.as_view().vertical_scrollbar_track_drawable()
}

///|
/// Returns the currently configured Drawable for the thumb of the horizontal scroll bar if it exists, null otherwise.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHorizontalScrollbarThumbDrawable()>
pub fn RecyclerView::horizontal_scrollbar_thumb_drawable(
  self : RecyclerView,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  self.as_view().horizontal_scrollbar_thumb_drawable()
}

///|
/// Returns the currently configured Drawable for the track of the horizontal scroll bar if it exists, null otherwise.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHorizontalScrollbarTrackDrawable()>
pub fn RecyclerView::horizontal_scrollbar_track_drawable(
  self : RecyclerView,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  self.as_view().horizontal_scrollbar_track_drawable()
}

///|
/// Set the position of the vertical scroll bar.
/// Docs: <https://developer.android.com/reference/android/view/View#setVerticalScrollbarPosition(int)>
pub fn RecyclerView::set_vertical_scrollbar_position(
  self : RecyclerView,
  position : Int32,
) -> Unit {
  self.as_view().set_vertical_scrollbar_position(position)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#getVerticalScrollbarPosition()>
pub fn RecyclerView::vertical_scrollbar_position(self : RecyclerView) -> Int32 {
  self.as_view().vertical_scrollbar_position()
}

///|
/// Sets the state of all scroll indicators.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollIndicators(int)>
pub fn RecyclerView::set_scroll_indicators(
  self : RecyclerView,
  indicators : Int32,
) -> Unit {
  self.as_view().set_scroll_indicators(indicators)
}

///|
/// Sets the state of the scroll indicators specified by the mask.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollIndicators(int,%20int)>
pub fn RecyclerView::set_scroll_indicators_int(
  self : RecyclerView,
  indicators : Int32,
  mask : Int32,
) -> Unit {
  self.as_view().set_scroll_indicators_int(indicators, mask)
}

///|
/// Returns a bitmask representing the enabled scroll indicators.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollIndicators()>
pub fn RecyclerView::scroll_indicators(self : RecyclerView) -> Int32 {
  self.as_view().scroll_indicators()
}

///|
/// Register a callback to be invoked when the scroll X or Y positions of this view change.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnScrollChangeListener(android.view.View.OnScrollChangeListener)>
pub fn[T : @AndroidView.IsView_OnScrollChangeListener] RecyclerView::set_on_scroll_change_listener(
  self : RecyclerView,
  l : T,
) -> Unit {
  self.as_view().set_on_scroll_change_listener(l)
}

///|
/// Register a callback to be invoked when focus of this view changed.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnFocusChangeListener(android.view.View.OnFocusChangeListener)>
pub fn[T : @AndroidView.IsView_OnFocusChangeListener] RecyclerView::set_on_focus_change_listener(
  self : RecyclerView,
  l : T,
) -> Unit {
  self.as_view().set_on_focus_change_listener(l)
}

///|
/// Add a listener that will be called when the bounds of the view change due to layout processing.
/// Docs: <https://developer.android.com/reference/android/view/View#addOnLayoutChangeListener(android.view.View.OnLayoutChangeListener)>
pub fn[T : @AndroidView.IsView_OnLayoutChangeListener] RecyclerView::add_on_layout_change_listener(
  self : RecyclerView,
  listener : T,
) -> Unit {
  self.as_view().add_on_layout_change_listener(listener)
}

///|
/// Remove a listener for layout changes.
/// Docs: <https://developer.android.com/reference/android/view/View#removeOnLayoutChangeListener(android.view.View.OnLayoutChangeListener)>
pub fn[T : @AndroidView.IsView_OnLayoutChangeListener] RecyclerView::remove_on_layout_change_listener(
  self : RecyclerView,
  listener : T,
) -> Unit {
  self.as_view().remove_on_layout_change_listener(listener)
}

///|
/// Add a listener for attach state changes.
/// Docs: <https://developer.android.com/reference/android/view/View#addOnAttachStateChangeListener(android.view.View.OnAttachStateChangeListener)>
pub fn[T : @AndroidView.IsView_OnAttachStateChangeListener] RecyclerView::add_on_attach_state_change_listener(
  self : RecyclerView,
  listener : T,
) -> Unit {
  self.as_view().add_on_attach_state_change_listener(listener)
}

///|
/// Remove a listener for attach state changes.
/// Docs: <https://developer.android.com/reference/android/view/View#removeOnAttachStateChangeListener(android.view.View.OnAttachStateChangeListener)>
pub fn[T : @AndroidView.IsView_OnAttachStateChangeListener] RecyclerView::remove_on_attach_state_change_listener(
  self : RecyclerView,
  listener : T,
) -> Unit {
  self.as_view().remove_on_attach_state_change_listener(listener)
}

///|
/// Returns the focus-change callback registered for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getOnFocusChangeListener()>
pub fn RecyclerView::on_focus_change_listener(
  self : RecyclerView,
) -> @AndroidView.View_OnFocusChangeListener? {
  self.as_view().on_focus_change_listener()
}

///|
/// Register a callback to be invoked when this view is clicked.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnClickListener(android.view.View.OnClickListener)>
pub fn[T : @AndroidView.IsView_OnClickListener] RecyclerView::set_on_click_listener(
  self : RecyclerView,
  l : T?,
) -> Unit {
  self.as_view().set_on_click_listener(l)
}

///|
/// Return whether this view has an attached OnClickListener.
/// Docs: <https://developer.android.com/reference/android/view/View#hasOnClickListeners()>
pub fn RecyclerView::has_on_click_listeners(self : RecyclerView) -> Bool {
  self.as_view().has_on_click_listeners()
}

///|
/// Register a callback to be invoked when this view is clicked and held.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnLongClickListener(android.view.View.OnLongClickListener)>
pub fn[T : @AndroidView.IsView_OnLongClickListener] RecyclerView::set_on_long_click_listener(
  self : RecyclerView,
  l : T?,
) -> Unit {
  self.as_view().set_on_long_click_listener(l)
}

///|
/// Return whether this view has an attached OnLongClickListener.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#hasOnLongClickListeners()>
pub fn RecyclerView::has_on_long_click_listeners(
  self : RecyclerView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().has_on_long_click_listeners()
}

///|
/// Register a callback to be invoked when this view is context clicked.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnContextClickListener(android.view.View.OnContextClickListener)>
pub fn[T : @AndroidView.IsView_OnContextClickListener] RecyclerView::set_on_context_click_listener(
  self : RecyclerView,
  l : T?,
) -> Unit {
  self.as_view().set_on_context_click_listener(l)
}

///|
/// Register a callback to be invoked when the context menu for this view is being built.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnCreateContextMenuListener(android.view.View.OnCreateContextMenuListener)>
pub fn[T : @AndroidView.IsView_OnCreateContextMenuListener] RecyclerView::set_on_create_context_menu_listener(
  self : RecyclerView,
  l : T,
) -> Unit {
  self.as_view().set_on_create_context_menu_listener(l)
}

///|
/// Call this view's OnClickListener, if it is defined.
/// Docs: <https://developer.android.com/reference/android/view/View#performClick()>
pub fn RecyclerView::perform_click(self : RecyclerView) -> Bool {
  self.as_view().perform_click()
}

///|
/// Directly call any attached OnClickListener.
/// Docs: <https://developer.android.com/reference/android/view/View#callOnClick()>
pub fn RecyclerView::call_on_click(self : RecyclerView) -> Bool {
  self.as_view().call_on_click()
}

///|
/// Calls this view's OnLongClickListener, if it is defined.
/// Docs: <https://developer.android.com/reference/android/view/View#performLongClick()>
pub fn RecyclerView::perform_long_click(self : RecyclerView) -> Bool {
  self.as_view().perform_long_click()
}

///|
/// Calls this view's OnLongClickListener, if it is defined.
/// Docs: <https://developer.android.com/reference/android/view/View#performLongClick(float,%20float)>
pub fn RecyclerView::perform_long_click_float_float(
  self : RecyclerView,
  x : Float,
  y : Float,
) -> Bool {
  self.as_view().perform_long_click_float_float(x, y)
}

///|
/// Call this view's OnContextClickListener, if it is defined.
/// Docs: <https://developer.android.com/reference/android/view/View#performContextClick(float,%20float)>
pub fn RecyclerView::perform_context_click_float_float(
  self : RecyclerView,
  x : Float,
  y : Float,
) -> Bool {
  self.as_view().perform_context_click_float_float(x, y)
}

///|
/// Call this view's OnContextClickListener, if it is defined.
/// Docs: <https://developer.android.com/reference/android/view/View#performContextClick()>
pub fn RecyclerView::perform_context_click(self : RecyclerView) -> Bool {
  self.as_view().perform_context_click()
}

///|
/// Shows the context menu for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#showContextMenu()>
pub fn RecyclerView::show_context_menu(self : RecyclerView) -> Bool {
  self.as_view().show_context_menu()
}

///|
/// Shows the context menu for this view anchored to the specified view-relative coordinate.
/// Docs: <https://developer.android.com/reference/android/view/View#showContextMenu(float,%20float)>
pub fn RecyclerView::show_context_menu_float_float(
  self : RecyclerView,
  x : Float,
  y : Float,
) -> Bool {
  self.as_view().show_context_menu_float_float(x, y)
}

///|
/// Start an action mode with the default type `ActionMode#TYPE_PRIMARY`.
/// Docs: <https://developer.android.com/reference/android/view/View#startActionMode(android.view.ActionMode.Callback)>
pub fn[T : @AndroidView.IsActionMode_Callback] RecyclerView::start_action_mode(
  self : RecyclerView,
  callback : T,
) -> @AndroidView.ActionMode? {
  self.as_view().start_action_mode(callback)
}

///|
/// Start an action mode with the given type.
/// Docs: <https://developer.android.com/reference/android/view/View#startActionMode(android.view.ActionMode.Callback,%20int)>
pub fn[T : @AndroidView.IsActionMode_Callback] RecyclerView::start_action_mode_int(
  self : RecyclerView,
  callback : T,
  type_ : Int32,
) -> @AndroidView.ActionMode? {
  self.as_view().start_action_mode_int(callback, type_)
}

///|
/// Register a callback to be invoked when a hardware key is pressed in this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnKeyListener(android.view.View.OnKeyListener)>
pub fn[T : @AndroidView.IsView_OnKeyListener] RecyclerView::set_on_key_listener(
  self : RecyclerView,
  l : T,
) -> Unit {
  self.as_view().set_on_key_listener(l)
}

///|
/// Register a callback to be invoked when a touch event is sent to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnTouchListener(android.view.View.OnTouchListener)>
pub fn[T : @AndroidView.IsView_OnTouchListener] RecyclerView::set_on_touch_listener(
  self : RecyclerView,
  l : T,
) -> Unit {
  self.as_view().set_on_touch_listener(l)
}

///|
/// Register a callback to be invoked when a generic motion event is sent to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnGenericMotionListener(android.view.View.OnGenericMotionListener)>
pub fn[T : @AndroidView.IsView_OnGenericMotionListener] RecyclerView::set_on_generic_motion_listener(
  self : RecyclerView,
  l : T,
) -> Unit {
  self.as_view().set_on_generic_motion_listener(l)
}

///|
/// Register a callback to be invoked when a hover event is sent to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnHoverListener(android.view.View.OnHoverListener)>
pub fn[T : @AndroidView.IsView_OnHoverListener] RecyclerView::set_on_hover_listener(
  self : RecyclerView,
  l : T,
) -> Unit {
  self.as_view().set_on_hover_listener(l)
}

///|
/// Register a drag event listener callback object for this View.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnDragListener(android.view.View.OnDragListener)>
pub fn[T : @AndroidView.IsView_OnDragListener] RecyclerView::set_on_drag_listener(
  self : RecyclerView,
  l : T,
) -> Unit {
  self.as_view().set_on_drag_listener(l)
}

///|
/// Sets this view's preference for reveal behavior when it gains focus.
/// Docs: <https://developer.android.com/reference/android/view/View#setRevealOnFocusHint(boolean)>
pub fn RecyclerView::set_reveal_on_focus_hint(
  self : RecyclerView,
  reveal_on_focus : Bool,
) -> Unit {
  self.as_view().set_reveal_on_focus_hint(reveal_on_focus)
}

///|
/// Returns this view's preference for reveal behavior when it gains focus.
/// Docs: <https://developer.android.com/reference/android/view/View#getRevealOnFocusHint()>
pub fn RecyclerView::reveal_on_focus_hint(self : RecyclerView) -> Bool {
  self.as_view().reveal_on_focus_hint()
}

///|
/// Request that a rectangle of this view be visible on the screen, scrolling if necessary just enough.
/// Docs: <https://developer.android.com/reference/android/view/View#requestRectangleOnScreen(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] RecyclerView::request_rectangle_on_screen(
  self : RecyclerView,
  rectangle : T,
) -> Bool {
  self.as_view().request_rectangle_on_screen(rectangle)
}

///|
/// Request that a rectangle of this view be visible on the screen, scrolling if necessary just enough.
/// Docs: <https://developer.android.com/reference/android/view/View#requestRectangleOnScreen(android.graphics.Rect,%20boolean)>
pub fn[T : @AndroidGraphics.IsRect] RecyclerView::request_rectangle_on_screen_bool(
  self : RecyclerView,
  rectangle : T,
  immediate : Bool,
) -> Bool {
  self.as_view().request_rectangle_on_screen_bool(rectangle, immediate)
}

///|
/// Returns true if this view is focusable or if it contains a reachable View for which `#hasFocusable()` returns `true`.
/// Docs: <https://developer.android.com/reference/android/view/View#hasFocusable()>
pub fn RecyclerView::has_focusable(self : RecyclerView) -> Bool {
  self.as_view().has_focusable()
}

///|
/// Returns true if this view is focusable or if it contains a reachable View for which `#hasExplicitFocusable()` returns `true`.
/// Docs: <https://developer.android.com/reference/android/view/View#hasExplicitFocusable()>
pub fn RecyclerView::has_explicit_focusable(self : RecyclerView) -> Bool {
  self.as_view().has_explicit_focusable()
}

///|
/// Called by the view system when the focus state of this view changes.
/// Docs: <https://developer.android.com/reference/android/view/View#onFocusChanged(boolean,%20int,%20android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] RecyclerView::on_focus_changed(
  self : RecyclerView,
  gain_focus : Bool,
  direction : Int32,
  previously_focused_rect : T?,
) -> Unit {
  self
  .as_view()
  .on_focus_changed(gain_focus, direction, previously_focused_rect)
}

///|
/// Visually distinct portion of a window with window-like semantics are considered panes for accessibility purposes.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityPaneTitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] RecyclerView::set_accessibility_pane_title(
  self : RecyclerView,
  accessibility_pane_title : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_accessibility_pane_title(accessibility_pane_title)
}

///|
/// Get the title of the pane for purposes of accessibility.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAccessibilityPaneTitle()>
pub fn RecyclerView::accessibility_pane_title(
  self : RecyclerView,
) -> @JavaLang.CharSequence? raise @JniRuntime.JniError {
  self.as_view().accessibility_pane_title()
}

///|
/// Sends an accessibility event of the given type.
/// Docs: <https://developer.android.com/reference/android/view/View#sendAccessibilityEvent(int)>
pub fn RecyclerView::send_accessibility_event(
  self : RecyclerView,
  event_type : Int32,
) -> Unit {
  self.as_view().send_accessibility_event(event_type)
}

///|
/// Convenience method for sending a `AccessibilityEvent#TYPE_ANNOUNCEMENT` `AccessibilityEvent` to suggest that an accessibility service announce the specified text to its users.
/// Docs: <https://developer.android.com/reference/android/view/View#announceForAccessibility(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] RecyclerView::announce_for_accessibility(
  self : RecyclerView,
  text : T,
) -> Unit {
  self.as_view().announce_for_accessibility(text)
}

///|
/// Called when assist structure is being retrieved from a view as part of `android.app.Activity#onProvideAssistData Activity.onProvideAssistData`.
/// Docs: <https://developer.android.com/reference/android/view/View#onProvideStructure(android.view.ViewStructure)>
pub fn[T : @AndroidView.IsViewStructure] RecyclerView::on_provide_structure(
  self : RecyclerView,
  structure : T,
) -> Unit {
  self.as_view().on_provide_structure(structure)
}

///|
/// Populates a `ViewStructure` to fullfil an autofill request.
/// Docs: <https://developer.android.com/reference/android/view/View#onProvideAutofillStructure(android.view.ViewStructure,%20int)>
pub fn[T : @AndroidView.IsViewStructure] RecyclerView::on_provide_autofill_structure(
  self : RecyclerView,
  structure : T,
  flags : Int32,
) -> Unit {
  self.as_view().on_provide_autofill_structure(structure, flags)
}

///|
/// Populates a `ViewStructure` for content capture.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#onProvideContentCaptureStructure(android.view.ViewStructure,%20int)>
pub fn[T : @AndroidView.IsViewStructure] RecyclerView::on_provide_content_capture_structure(
  self : RecyclerView,
  structure : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().on_provide_content_capture_structure(structure, flags)
}

///|
/// Called when assist structure is being retrieved from a view as part of `android.app.Activity#onProvideAssistData Activity.onProvideAssistData` to generate additional virtual structure
/// Docs: <https://developer.android.com/reference/android/view/View#onProvideVirtualStructure(android.view.ViewStructure)>
pub fn[T : @AndroidView.IsViewStructure] RecyclerView::on_provide_virtual_structure(
  self : RecyclerView,
  structure : T,
) -> Unit {
  self.as_view().on_provide_virtual_structure(structure)
}

///|
/// Populates a `ViewStructure` containing virtual children to fullfil an autofill request.
/// Docs: <https://developer.android.com/reference/android/view/View#onProvideAutofillVirtualStructure(android.view.ViewStructure,%20int)>
pub fn[T : @AndroidView.IsViewStructure] RecyclerView::on_provide_autofill_virtual_structure(
  self : RecyclerView,
  structure : T,
  flags : Int32,
) -> Unit {
  self.as_view().on_provide_autofill_virtual_structure(structure, flags)
}

///|
/// Sets the listener to be `#performReceiveContent used` to handle insertion of content into this view.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setOnReceiveContentListener(java.lang.String[],%20android.view.OnReceiveContentListener)>
pub fn[T : @AndroidView.IsOnReceiveContentListener] RecyclerView::set_on_receive_content_listener(
  self : RecyclerView,
  mime_types : @JniRuntime.JObjectArray[@JavaLang.JString]?,
  listener : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_on_receive_content_listener(mime_types, listener)
}

///|
/// Receives the given content.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#performReceiveContent(android.view.ContentInfo)>
pub fn[T : @AndroidView.IsContentInfo] RecyclerView::perform_receive_content(
  self : RecyclerView,
  payload : T,
) -> @AndroidView.ContentInfo? raise @JniRuntime.JniError {
  self.as_view().perform_receive_content(payload)
}

///|
/// Implements the default behavior for receiving content for this type of view.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#onReceiveContent(android.view.ContentInfo)>
pub fn[T : @AndroidView.IsContentInfo] RecyclerView::on_receive_content(
  self : RecyclerView,
  payload : T,
) -> @AndroidView.ContentInfo? raise @JniRuntime.JniError {
  self.as_view().on_receive_content(payload)
}

///|
/// Returns the MIME types accepted by `#performReceiveContent` for this view, as configured via `#setOnReceiveContentListener`.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getReceiveContentMimeTypes()>
pub fn RecyclerView::receive_content_mime_types(
  self : RecyclerView,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? raise @JniRuntime.JniError {
  self.as_view().receive_content_mime_types()
}

///|
/// Automatically fills the content of this view with the `value`.
/// Docs: <https://developer.android.com/reference/android/view/View#autofill(android.view.autofill.AutofillValue)>
pub fn[T : @AndroidViewAutofill.IsAutofillValue] RecyclerView::autofill_autofill_value(
  self : RecyclerView,
  value : T,
) -> Unit {
  self.as_view().autofill_autofill_value(value)
}

///|
/// Automatically fills the content of the virtual children within this view.
/// signature: (Landroid/util/SparseArray<Landroid/view/autofill/AutofillValue;>;)V
/// Docs: <https://developer.android.com/reference/android/view/View#autofill(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] RecyclerView::autofill(
  self : RecyclerView,
  values : T,
) -> Unit {
  self.as_view().autofill(values)
}

///|
/// Gets the unique, logical identifier of this view in the activity, for autofill purposes.
/// Docs: <https://developer.android.com/reference/android/view/View#getAutofillId()>
pub fn RecyclerView::autofill_id(
  self : RecyclerView,
) -> @AndroidViewAutofill.AutofillId? {
  self.as_view().autofill_id()
}

///|
/// Returns the `GetCredentialRequest` associated with the view.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getPendingCredentialRequest()>
pub fn RecyclerView::pending_credential_request(
  self : RecyclerView,
) -> @AndroidCredentials.GetCredentialRequest? raise @JniRuntime.JniError {
  self.as_view().pending_credential_request()
}

///|
/// Returns the callback that has previously been set up on this view through the `#setPendingCredentialRequest` API.
/// signature: ()Landroid/os/OutcomeReceiver<Landroid/credentials/GetCredentialResponse;Landroid/credentials/GetCredentialException;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getPendingCredentialCallback()>
pub fn RecyclerView::pending_credential_callback(
  self : RecyclerView,
) -> @AndroidOs.OutcomeReceiver[
  @AndroidCredentials.GetCredentialResponse,
  @AndroidCredentials.GetCredentialException,
]? raise @JniRuntime.JniError {
  self.as_view().pending_credential_callback()
}

///|
/// Sets the unique, logical identifier of this view in the activity, for autofill purposes.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAutofillId(android.view.autofill.AutofillId)>
pub fn[T : @AndroidViewAutofill.IsAutofillId] RecyclerView::set_autofill_id(
  self : RecyclerView,
  id : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_autofill_id(id)
}

///|
/// Describes the autofill type of this view, so an `android.service.autofill.AutofillService` can create the proper `AutofillValue` when autofilling the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getAutofillType()>
pub fn RecyclerView::autofill_type(self : RecyclerView) -> Int32 {
  self.as_view().autofill_type()
}

///|
/// Gets the hints that help an `android.service.autofill.AutofillService` determine how to autofill the view with the user's data.
/// Docs: <https://developer.android.com/reference/android/view/View#getAutofillHints()>
pub fn RecyclerView::autofill_hints(
  self : RecyclerView,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  self.as_view().autofill_hints()
}

///|
/// Gets the `View`'s current autofill value.
/// Docs: <https://developer.android.com/reference/android/view/View#getAutofillValue()>
pub fn RecyclerView::autofill_value(
  self : RecyclerView,
) -> @AndroidViewAutofill.AutofillValue? {
  self.as_view().autofill_value()
}

///|
/// Gets the mode for determining whether this view is important for autofill.
/// Docs: <https://developer.android.com/reference/android/view/View#getImportantForAutofill()>
pub fn RecyclerView::important_for_autofill(self : RecyclerView) -> Int32 {
  self.as_view().important_for_autofill()
}

///|
/// Sets the mode for determining whether this view is considered important for autofill.
/// Docs: <https://developer.android.com/reference/android/view/View#setImportantForAutofill(int)>
pub fn RecyclerView::set_important_for_autofill(
  self : RecyclerView,
  mode : Int32,
) -> Unit {
  self.as_view().set_important_for_autofill(mode)
}

///|
/// Hints the Android System whether the `android.app.assist.AssistStructure.ViewNode` associated with this view is considered important for autofill purposes.
/// Docs: <https://developer.android.com/reference/android/view/View#isImportantForAutofill()>
pub fn RecyclerView::is_important_for_autofill(self : RecyclerView) -> Bool {
  self.as_view().is_important_for_autofill()
}

///|
/// Sets content sensitivity mode to determine whether this view displays sensitive content (e.g.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setContentSensitivity(int)>
pub fn RecyclerView::set_content_sensitivity(
  self : RecyclerView,
  mode : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_content_sensitivity(mode)
}

///|
/// Gets content sensitivity mode to determine whether this view displays sensitive content.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getContentSensitivity()>
pub fn RecyclerView::content_sensitivity(
  self : RecyclerView,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().content_sensitivity()
}

///|
/// Returns whether this view displays sensitive content, based on the value explicitly set by `#setContentSensitivity(int)`.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isContentSensitive()>
pub fn RecyclerView::is_content_sensitive(
  self : RecyclerView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_content_sensitive()
}

///|
/// Gets the mode for determining whether this view is important for content capture.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getImportantForContentCapture()>
pub fn RecyclerView::important_for_content_capture(
  self : RecyclerView,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().important_for_content_capture()
}

///|
/// Sets the mode for determining whether this view is considered important for content capture.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setImportantForContentCapture(int)>
pub fn RecyclerView::set_important_for_content_capture(
  self : RecyclerView,
  mode : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_important_for_content_capture(mode)
}

///|
/// Hints the Android System whether this view is considered important for content capture, based on the value explicitly set by `#setImportantForContentCapture(int)` and heuristics when
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isImportantForContentCapture()>
pub fn RecyclerView::is_important_for_content_capture(
  self : RecyclerView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_important_for_content_capture()
}

///|
/// Sets the (optional) `ContentCaptureSession` associated with this view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setContentCaptureSession(android.view.contentcapture.ContentCaptureSession)>
pub fn[T : @AndroidViewContentcapture.IsContentCaptureSession] RecyclerView::set_content_capture_session(
  self : RecyclerView,
  content_capture_session : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_content_capture_session(content_capture_session)
}

///|
/// Gets the session used to notify content capture events.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getContentCaptureSession()>
pub fn RecyclerView::content_capture_session(
  self : RecyclerView,
) -> @AndroidViewContentcapture.ContentCaptureSession? raise @JniRuntime.JniError {
  self.as_view().content_capture_session()
}

///|
/// Computes whether this virtual autofill view is visible to the user.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isVisibleToUserForAutofill(int)>
pub fn RecyclerView::is_visible_to_user_for_autofill(
  self : RecyclerView,
  virtual_id : Int32,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_visible_to_user_for_autofill(virtual_id)
}

///|
/// Returns the delegate for implementing accessibility support via composition.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAccessibilityDelegate()>
pub fn RecyclerView::accessibility_delegate(
  self : RecyclerView,
) -> @AndroidView.View_AccessibilityDelegate? raise @JniRuntime.JniError {
  self.as_view().accessibility_delegate()
}

///|
/// Sets a delegate for implementing accessibility support via composition (as opposed to inheritance).
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityDelegate(android.view.View.AccessibilityDelegate)>
pub fn[T : @AndroidView.IsView_AccessibilityDelegate] RecyclerView::set_accessibility_delegate(
  self : RecyclerView,
  delegate : T?,
) -> Unit {
  self.as_view().set_accessibility_delegate(delegate)
}

///|
/// Returns the `View`'s state description.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getStateDescription()>
pub fn RecyclerView::state_description(
  self : RecyclerView,
) -> @JavaLang.CharSequence? raise @JniRuntime.JniError {
  self.as_view().state_description()
}

///|
/// Returns the `View`'s content description.
/// Docs: <https://developer.android.com/reference/android/view/View#getContentDescription()>
pub fn RecyclerView::content_description(
  self : RecyclerView,
) -> @JavaLang.CharSequence? {
  self.as_view().content_description()
}

///|
/// Sets the `View`'s state description.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setStateDescription(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] RecyclerView::set_state_description(
  self : RecyclerView,
  state_description : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_state_description(state_description)
}

///|
/// Sets the `View`'s content description.
/// Docs: <https://developer.android.com/reference/android/view/View#setContentDescription(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] RecyclerView::set_content_description(
  self : RecyclerView,
  content_description : T,
) -> Unit {
  self.as_view().set_content_description(content_description)
}

///|
/// Sets the id of a view that screen readers are requested to visit after this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityTraversalBefore(int)>
pub fn RecyclerView::set_accessibility_traversal_before(
  self : RecyclerView,
  before_id : Int32,
) -> Unit {
  self.as_view().set_accessibility_traversal_before(before_id)
}

///|
/// Gets the id of a view before which this one is visited in accessibility traversal.
/// Docs: <https://developer.android.com/reference/android/view/View#getAccessibilityTraversalBefore()>
pub fn RecyclerView::accessibility_traversal_before(
  self : RecyclerView,
) -> Int32 {
  self.as_view().accessibility_traversal_before()
}

///|
/// Sets the id of a view that screen readers are requested to visit before this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityTraversalAfter(int)>
pub fn RecyclerView::set_accessibility_traversal_after(
  self : RecyclerView,
  after_id : Int32,
) -> Unit {
  self.as_view().set_accessibility_traversal_after(after_id)
}

///|
/// Gets the id of a view after which this one is visited in accessibility traversal.
/// Docs: <https://developer.android.com/reference/android/view/View#getAccessibilityTraversalAfter()>
pub fn RecyclerView::accessibility_traversal_after(
  self : RecyclerView,
) -> Int32 {
  self.as_view().accessibility_traversal_after()
}

///|
/// Gets the id of a view for which this view serves as a label for accessibility purposes.
/// Docs: <https://developer.android.com/reference/android/view/View#getLabelFor()>
pub fn RecyclerView::label_for(self : RecyclerView) -> Int32 {
  self.as_view().label_for()
}

///|
/// Sets the id of a view for which this view serves as a label for accessibility purposes.
/// Docs: <https://developer.android.com/reference/android/view/View#setLabelFor(int)>
pub fn RecyclerView::set_label_for(self : RecyclerView, id : Int32) -> Unit {
  self.as_view().set_label_for(id)
}

///|
/// Returns true if this view has focus
/// Docs: <https://developer.android.com/reference/android/view/View#isFocused()>
pub fn RecyclerView::is_focused(self : RecyclerView) -> Bool {
  self.as_view().is_focused()
}

///|
/// Indicates whether this view is one of the set of scrollable containers in its window.
/// Docs: <https://developer.android.com/reference/android/view/View#isScrollContainer()>
pub fn RecyclerView::is_scroll_container(self : RecyclerView) -> Bool {
  self.as_view().is_scroll_container()
}

///|
/// Change whether this view is one of the set of scrollable containers in its window.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollContainer(boolean)>
pub fn RecyclerView::set_scroll_container(
  self : RecyclerView,
  is_scroll_container : Bool,
) -> Unit {
  self.as_view().set_scroll_container(is_scroll_container)
}

///|
/// Returns the quality of the drawing cache.
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingCacheQuality()>
pub fn RecyclerView::drawing_cache_quality(self : RecyclerView) -> Int32 {
  self.as_view().drawing_cache_quality()
}

///|
/// Set the drawing cache quality of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setDrawingCacheQuality(int)>
pub fn RecyclerView::set_drawing_cache_quality(
  self : RecyclerView,
  quality : Int32,
) -> Unit {
  self.as_view().set_drawing_cache_quality(quality)
}

///|
/// Returns whether the screen should remain on, corresponding to the current value of `#KEEP_SCREEN_ON`.
/// Docs: <https://developer.android.com/reference/android/view/View#getKeepScreenOn()>
pub fn RecyclerView::keep_screen_on(self : RecyclerView) -> Bool {
  self.as_view().keep_screen_on()
}

///|
/// Controls whether the screen should remain on, modifying the value of `#KEEP_SCREEN_ON`.
/// Docs: <https://developer.android.com/reference/android/view/View#setKeepScreenOn(boolean)>
pub fn RecyclerView::set_keep_screen_on(
  self : RecyclerView,
  keep_screen_on : Bool,
) -> Unit {
  self.as_view().set_keep_screen_on(keep_screen_on)
}

///|
/// Gets the id of the view to use when the next focus is `#FOCUS_LEFT`.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextFocusLeftId()>
pub fn RecyclerView::next_focus_left_id(self : RecyclerView) -> Int32 {
  self.as_view().next_focus_left_id()
}

///|
/// Sets the id of the view to use when the next focus is `#FOCUS_LEFT`.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextFocusLeftId(int)>
pub fn RecyclerView::set_next_focus_left_id(
  self : RecyclerView,
  next_focus_left_id : Int32,
) -> Unit {
  self.as_view().set_next_focus_left_id(next_focus_left_id)
}

///|
/// Gets the id of the view to use when the next focus is `#FOCUS_RIGHT`.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextFocusRightId()>
pub fn RecyclerView::next_focus_right_id(self : RecyclerView) -> Int32 {
  self.as_view().next_focus_right_id()
}

///|
/// Sets the id of the view to use when the next focus is `#FOCUS_RIGHT`.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextFocusRightId(int)>
pub fn RecyclerView::set_next_focus_right_id(
  self : RecyclerView,
  next_focus_right_id : Int32,
) -> Unit {
  self.as_view().set_next_focus_right_id(next_focus_right_id)
}

///|
/// Gets the id of the view to use when the next focus is `#FOCUS_UP`.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextFocusUpId()>
pub fn RecyclerView::next_focus_up_id(self : RecyclerView) -> Int32 {
  self.as_view().next_focus_up_id()
}

///|
/// Sets the id of the view to use when the next focus is `#FOCUS_UP`.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextFocusUpId(int)>
pub fn RecyclerView::set_next_focus_up_id(
  self : RecyclerView,
  next_focus_up_id : Int32,
) -> Unit {
  self.as_view().set_next_focus_up_id(next_focus_up_id)
}

///|
/// Gets the id of the view to use when the next focus is `#FOCUS_DOWN`.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextFocusDownId()>
pub fn RecyclerView::next_focus_down_id(self : RecyclerView) -> Int32 {
  self.as_view().next_focus_down_id()
}

///|
/// Sets the id of the view to use when the next focus is `#FOCUS_DOWN`.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextFocusDownId(int)>
pub fn RecyclerView::set_next_focus_down_id(
  self : RecyclerView,
  next_focus_down_id : Int32,
) -> Unit {
  self.as_view().set_next_focus_down_id(next_focus_down_id)
}

///|
/// Gets the id of the view to use when the next focus is `#FOCUS_FORWARD`.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextFocusForwardId()>
pub fn RecyclerView::next_focus_forward_id(self : RecyclerView) -> Int32 {
  self.as_view().next_focus_forward_id()
}

///|
/// Sets the id of the view to use when the next focus is `#FOCUS_FORWARD`.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextFocusForwardId(int)>
pub fn RecyclerView::set_next_focus_forward_id(
  self : RecyclerView,
  next_focus_forward_id : Int32,
) -> Unit {
  self.as_view().set_next_focus_forward_id(next_focus_forward_id)
}

///|
/// Gets the id of the root of the next keyboard navigation cluster.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextClusterForwardId()>
pub fn RecyclerView::next_cluster_forward_id(self : RecyclerView) -> Int32 {
  self.as_view().next_cluster_forward_id()
}

///|
/// Sets the id of the view to use as the root of the next keyboard navigation cluster.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextClusterForwardId(int)>
pub fn RecyclerView::set_next_cluster_forward_id(
  self : RecyclerView,
  next_cluster_forward_id : Int32,
) -> Unit {
  self.as_view().set_next_cluster_forward_id(next_cluster_forward_id)
}

///|
/// Returns the visibility of this view and all of its ancestors
/// Docs: <https://developer.android.com/reference/android/view/View#isShown()>
pub fn RecyclerView::is_shown(self : RecyclerView) -> Bool {
  self.as_view().is_shown()
}

///|
/// Called by the view hierarchy when the content insets for a window have changed, to allow it to adjust its content to fit within those windows.
/// Docs: <https://developer.android.com/reference/android/view/View#fitSystemWindows(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] RecyclerView::fit_system_windows(
  self : RecyclerView,
  insets : T,
) -> Bool {
  self.as_view().fit_system_windows(insets)
}

///|
/// Called when the view should apply `WindowInsets` according to its internal policy.
/// Docs: <https://developer.android.com/reference/android/view/View#onApplyWindowInsets(android.view.WindowInsets)>
pub fn[T : @AndroidView.IsWindowInsets] RecyclerView::on_apply_window_insets(
  self : RecyclerView,
  insets : T,
) -> @AndroidView.WindowInsets? {
  self.as_view().on_apply_window_insets(insets)
}

///|
/// Set an `OnApplyWindowInsetsListener` to take over the policy for applying window insets to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnApplyWindowInsetsListener(android.view.View.OnApplyWindowInsetsListener)>
pub fn[T : @AndroidView.IsView_OnApplyWindowInsetsListener] RecyclerView::set_on_apply_window_insets_listener(
  self : RecyclerView,
  listener : T,
) -> Unit {
  self.as_view().set_on_apply_window_insets_listener(listener)
}

///|
/// Sets a list of areas within this view's post-layout coordinate space where the system should not intercept touch or other pointing device gestures.
/// signature: (Ljava/util/List<Landroid/graphics/Rect;>;)V
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setSystemGestureExclusionRects(java.util.List)>
pub fn[T : @JavaUtil.IsList] RecyclerView::set_system_gesture_exclusion_rects(
  self : RecyclerView,
  rects : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_system_gesture_exclusion_rects(rects)
}

///|
/// Retrieve the list of areas within this view's post-layout coordinate space where the system should not intercept touch or other pointing device gestures.
/// signature: ()Ljava/util/List<Landroid/graphics/Rect;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getSystemGestureExclusionRects()>
pub fn RecyclerView::system_gesture_exclusion_rects(
  self : RecyclerView,
) -> @JavaUtil.List[@AndroidGraphics.Rect] raise @JniRuntime.JniError {
  self.as_view().system_gesture_exclusion_rects()
}

///|
/// Set a preference to keep the bounds of this view clear from floating windows above this view's window.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setPreferKeepClear(boolean)>
pub fn RecyclerView::set_prefer_keep_clear(
  self : RecyclerView,
  prefer_keep_clear : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_prefer_keep_clear(prefer_keep_clear)
}

///|
/// Retrieve the preference for this view to be kept clear.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isPreferKeepClear()>
pub fn RecyclerView::is_prefer_keep_clear(
  self : RecyclerView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_prefer_keep_clear()
}

///|
/// Set a preference to keep the provided rects clear from floating windows above this view's window.
/// signature: (Ljava/util/List<Landroid/graphics/Rect;>;)V
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setPreferKeepClearRects(java.util.List)>
pub fn[T : @JavaUtil.IsList] RecyclerView::set_prefer_keep_clear_rects(
  self : RecyclerView,
  rects : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_prefer_keep_clear_rects(rects)
}

///|
/// signature: ()Ljava/util/List<Landroid/graphics/Rect;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getPreferKeepClearRects()>
pub fn RecyclerView::prefer_keep_clear_rects(
  self : RecyclerView,
) -> @JavaUtil.List[@AndroidGraphics.Rect] raise @JniRuntime.JniError {
  self.as_view().prefer_keep_clear_rects()
}

///|
/// Set the amount of offset applied to this view's stylus handwriting bounds.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setHandwritingBoundsOffsets(float,%20float,%20float,%20float)>
pub fn RecyclerView::set_handwriting_bounds_offsets(
  self : RecyclerView,
  offset_left : Float,
  offset_top : Float,
  offset_right : Float,
  offset_bottom : Float,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_view()
  .set_handwriting_bounds_offsets(
    offset_left, offset_top, offset_right, offset_bottom,
  )
}

///|
/// Return the amount of offset applied to the left edge of this view's handwriting bounds, in the unit of pixel.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHandwritingBoundsOffsetLeft()>
pub fn RecyclerView::handwriting_bounds_offset_left(
  self : RecyclerView,
) -> Float raise @JniRuntime.JniError {
  self.as_view().handwriting_bounds_offset_left()
}

///|
/// Return the amount of offset applied to the top edge of this view's handwriting bounds, in the unit of pixel.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHandwritingBoundsOffsetTop()>
pub fn RecyclerView::handwriting_bounds_offset_top(
  self : RecyclerView,
) -> Float raise @JniRuntime.JniError {
  self.as_view().handwriting_bounds_offset_top()
}

///|
/// Return the amount of offset applied to the right edge of this view's handwriting bounds, in the unit of pixel.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHandwritingBoundsOffsetRight()>
pub fn RecyclerView::handwriting_bounds_offset_right(
  self : RecyclerView,
) -> Float raise @JniRuntime.JniError {
  self.as_view().handwriting_bounds_offset_right()
}

///|
/// Return the amount of offset applied to the bottom edge of this view's handwriting bounds, in the unit of pixel.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHandwritingBoundsOffsetBottom()>
pub fn RecyclerView::handwriting_bounds_offset_bottom(
  self : RecyclerView,
) -> Float raise @JniRuntime.JniError {
  self.as_view().handwriting_bounds_offset_bottom()
}

///|
/// Sets a callback which should be called when a stylus `MotionEvent` occurs within this view's bounds.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setHandwritingDelegatorCallback(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] RecyclerView::set_handwriting_delegator_callback(
  self : RecyclerView,
  callback : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_handwriting_delegator_callback(callback)
}

///|
/// Returns the callback set by `#setHandwritingDelegatorCallback` which should be called when a stylus `MotionEvent` occurs within this view's bounds.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHandwritingDelegatorCallback()>
pub fn RecyclerView::handwriting_delegator_callback(
  self : RecyclerView,
) -> @JavaLang.Runnable? raise @JniRuntime.JniError {
  self.as_view().handwriting_delegator_callback()
}

///|
/// Specifies that this view may act as a handwriting initiation delegator for a delegate editor view from the specified package.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAllowedHandwritingDelegatePackage(java.lang.String)>
pub fn RecyclerView::set_allowed_handwriting_delegate_package(
  self : RecyclerView,
  allowed_package_name : String?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_allowed_handwriting_delegate_package(allowed_package_name)
}

///|
/// Returns the allowed package for delegate editor views for which this view may act as a handwriting delegator, as set by `#setAllowedHandwritingDelegatePackage`.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAllowedHandwritingDelegatePackageName()>
pub fn RecyclerView::allowed_handwriting_delegate_package_name(
  self : RecyclerView,
) -> String? raise @JniRuntime.JniError {
  self.as_view().allowed_handwriting_delegate_package_name()
}

///|
/// Sets this view to be a handwriting delegate.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setIsHandwritingDelegate(boolean)>
pub fn RecyclerView::set_is_handwriting_delegate(
  self : RecyclerView,
  is_handwriting_delegate : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_is_handwriting_delegate(is_handwriting_delegate)
}

///|
/// Returns whether this view has been set as a handwriting delegate by #setIsHandwritingDelegate}.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isHandwritingDelegate()>
pub fn RecyclerView::is_handwriting_delegate(
  self : RecyclerView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_handwriting_delegate()
}

///|
/// Specifies that a view from the specified package may act as a handwriting delegator for this delegate editor view.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAllowedHandwritingDelegatorPackage(java.lang.String)>
pub fn RecyclerView::set_allowed_handwriting_delegator_package(
  self : RecyclerView,
  allowed_package_name : String?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_allowed_handwriting_delegator_package(allowed_package_name)
}

///|
/// Returns the allowed package for views which may act as a handwriting delegator for this delegate editor view, as set by `#setAllowedHandwritingDelegatorPackage`.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAllowedHandwritingDelegatorPackageName()>
pub fn RecyclerView::allowed_handwriting_delegator_package_name(
  self : RecyclerView,
) -> String? raise @JniRuntime.JniError {
  self.as_view().allowed_handwriting_delegator_package_name()
}

///|
/// Sets flags configuring the handwriting delegation behavior for this delegate editor view.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setHandwritingDelegateFlags(int)>
pub fn RecyclerView::set_handwriting_delegate_flags(
  self : RecyclerView,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_handwriting_delegate_flags(flags)
}

///|
/// Returns flags configuring the handwriting delegation behavior for this delegate editor view, as set by `#setHandwritingDelegateFlags`.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHandwritingDelegateFlags()>
pub fn RecyclerView::handwriting_delegate_flags(
  self : RecyclerView,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().handwriting_delegate_flags()
}

///|
/// Gets the coordinates of this view in the coordinate space of the `Surface` that contains the view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getLocationInSurface(int[])>
pub fn RecyclerView::get_location_in_surface(
  self : RecyclerView,
  location : @JniRuntime.JIntArray,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().get_location_in_surface(location)
}

///|
/// Provide original WindowInsets that are dispatched to the view hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#getRootWindowInsets()>
pub fn RecyclerView::root_window_insets(
  self : RecyclerView,
) -> @AndroidView.WindowInsets? {
  self.as_view().root_window_insets()
}

///|
/// Retrieves the single `WindowInsetsController` of the window this view is attached to.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowInsetsController()>
pub fn RecyclerView::window_insets_controller(
  self : RecyclerView,
) -> @AndroidView.WindowInsetsController? raise @JniRuntime.JniError {
  self.as_view().window_insets_controller()
}

///|
/// Walk up the View hierarchy to find the nearest `OnBackInvokedDispatcher`.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#findOnBackInvokedDispatcher()>
pub fn RecyclerView::find_on_back_invoked_dispatcher(
  self : RecyclerView,
) -> @AndroidWindow.OnBackInvokedDispatcher? raise @JniRuntime.JniError {
  self.as_view().find_on_back_invoked_dispatcher()
}

///|
/// Compute insets that should be consumed by this view and the ones that should propagate to those under it.
/// Docs: <https://developer.android.com/reference/android/view/View#computeSystemWindowInsets(android.view.WindowInsets,%20android.graphics.Rect)>
pub fn[T0 : @AndroidView.IsWindowInsets, T1 : @AndroidGraphics.IsRect] RecyclerView::compute_system_window_insets(
  self : RecyclerView,
  in_ : T0,
  out_local_insets : T1,
) -> @AndroidView.WindowInsets? {
  self.as_view().compute_system_window_insets(in_, out_local_insets)
}

///|
/// Sets whether or not this view should account for system screen decorations such as the status bar and inset its content; that is, controlling whether the default implementation of `#fitSystemWindows(Rect)`
/// Docs: <https://developer.android.com/reference/android/view/View#setFitsSystemWindows(boolean)>
pub fn RecyclerView::set_fits_system_windows(
  self : RecyclerView,
  fit_system_windows : Bool,
) -> Unit {
  self.as_view().set_fits_system_windows(fit_system_windows)
}

///|
/// Check for state of `#setFitsSystemWindows(boolean)`.
/// Docs: <https://developer.android.com/reference/android/view/View#getFitsSystemWindows()>
pub fn RecyclerView::fits_system_windows(self : RecyclerView) -> Bool {
  self.as_view().fits_system_windows()
}

///|
/// Ask that a new dispatch of `#onApplyWindowInsets(WindowInsets)` be performed.
/// Docs: <https://developer.android.com/reference/android/view/View#requestApplyInsets()>
pub fn RecyclerView::request_apply_insets(self : RecyclerView) -> Unit {
  self.as_view().request_apply_insets()
}

///|
/// Returns the visibility status for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getVisibility()>
pub fn RecyclerView::visibility(self : RecyclerView) -> Int32 {
  self.as_view().visibility()
}

///|
/// Set the visibility state of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setVisibility(int)>
pub fn RecyclerView::set_visibility(
  self : RecyclerView,
  visibility : Int32,
) -> Unit {
  self.as_view().set_visibility(visibility)
}

///|
/// Returns the enabled status for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isEnabled()>
pub fn RecyclerView::is_enabled(self : RecyclerView) -> Bool {
  self.as_view().is_enabled()
}

///|
/// Set the enabled state of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setEnabled(boolean)>
pub fn RecyclerView::set_enabled(self : RecyclerView, enabled : Bool) -> Unit {
  self.as_view().set_enabled(enabled)
}

///|
/// Set whether this view can receive the focus.
/// Docs: <https://developer.android.com/reference/android/view/View#setFocusable(boolean)>
pub fn RecyclerView::set_focusable(
  self : RecyclerView,
  focusable : Bool,
) -> Unit {
  self.as_view().set_focusable(focusable)
}

///|
/// Sets whether this view can receive focus.
/// Docs: <https://developer.android.com/reference/android/view/View#setFocusable(int)>
pub fn RecyclerView::set_focusable_int(
  self : RecyclerView,
  focusable : Int32,
) -> Unit {
  self.as_view().set_focusable_int(focusable)
}

///|
/// Set whether this view can receive focus while in touch mode.
/// Docs: <https://developer.android.com/reference/android/view/View#setFocusableInTouchMode(boolean)>
pub fn RecyclerView::set_focusable_in_touch_mode(
  self : RecyclerView,
  focusable_in_touch_mode : Bool,
) -> Unit {
  self.as_view().set_focusable_in_touch_mode(focusable_in_touch_mode)
}

///|
/// Sets the hints that help an `android.service.autofill.AutofillService` determine how to autofill the view with the user's data.
/// Docs: <https://developer.android.com/reference/android/view/View#setAutofillHints(java.lang.String[])>
pub fn RecyclerView::set_autofill_hints(
  self : RecyclerView,
  autofill_hints : @JniRuntime.JObjectArray[@JavaLang.JString]?,
) -> Unit {
  self.as_view().set_autofill_hints(autofill_hints)
}

///|
/// Set whether this view should have sound effects enabled for events such as clicking and touching.
/// Docs: <https://developer.android.com/reference/android/view/View#setSoundEffectsEnabled(boolean)>
pub fn RecyclerView::set_sound_effects_enabled(
  self : RecyclerView,
  sound_effects_enabled : Bool,
) -> Unit {
  self.as_view().set_sound_effects_enabled(sound_effects_enabled)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#isSoundEffectsEnabled()>
pub fn RecyclerView::is_sound_effects_enabled(self : RecyclerView) -> Bool {
  self.as_view().is_sound_effects_enabled()
}

///|
/// Set whether this view should have haptic feedback for events such as long presses.
/// Docs: <https://developer.android.com/reference/android/view/View#setHapticFeedbackEnabled(boolean)>
pub fn RecyclerView::set_haptic_feedback_enabled(
  self : RecyclerView,
  haptic_feedback_enabled : Bool,
) -> Unit {
  self.as_view().set_haptic_feedback_enabled(haptic_feedback_enabled)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#isHapticFeedbackEnabled()>
pub fn RecyclerView::is_haptic_feedback_enabled(self : RecyclerView) -> Bool {
  self.as_view().is_haptic_feedback_enabled()
}

///|
/// Set the layout direction for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setLayoutDirection(int)>
pub fn RecyclerView::set_layout_direction(
  self : RecyclerView,
  layout_direction : Int32,
) -> Unit {
  self.as_view().set_layout_direction(layout_direction)
}

///|
/// Set whether this view is currently tracking transient state that the framework should attempt to preserve when possible.
/// Docs: <https://developer.android.com/reference/android/view/View#setHasTransientState(boolean)>
pub fn RecyclerView::set_has_transient_state(
  self : RecyclerView,
  has_transient_state : Bool,
) -> Unit {
  self.as_view().set_has_transient_state(has_transient_state)
}

///|
/// Returns true if this view has been through at least one layout since it was last attached to or detached from a window.
/// Docs: <https://developer.android.com/reference/android/view/View#isLaidOut()>
pub fn RecyclerView::is_laid_out(self : RecyclerView) -> Bool {
  self.as_view().is_laid_out()
}

///|
/// If this view doesn't do any drawing on its own, set this flag to allow further optimizations.
/// Docs: <https://developer.android.com/reference/android/view/View#setWillNotDraw(boolean)>
pub fn RecyclerView::set_will_not_draw(
  self : RecyclerView,
  will_not_draw : Bool,
) -> Unit {
  self.as_view().set_will_not_draw(will_not_draw)
}

///|
/// Returns whether or not this View draws on its own.
/// Docs: <https://developer.android.com/reference/android/view/View#willNotDraw()>
pub fn RecyclerView::will_not_draw(self : RecyclerView) -> Bool {
  self.as_view().will_not_draw()
}

///|
/// When a View's drawing cache is enabled, drawing is redirected to an offscreen bitmap.
/// Docs: <https://developer.android.com/reference/android/view/View#setWillNotCacheDrawing(boolean)>
pub fn RecyclerView::set_will_not_cache_drawing(
  self : RecyclerView,
  will_not_cache_drawing : Bool,
) -> Unit {
  self.as_view().set_will_not_cache_drawing(will_not_cache_drawing)
}

///|
/// Returns whether or not this View can cache its drawing or not.
/// Docs: <https://developer.android.com/reference/android/view/View#willNotCacheDrawing()>
pub fn RecyclerView::will_not_cache_drawing(self : RecyclerView) -> Bool {
  self.as_view().will_not_cache_drawing()
}

///|
/// Indicates whether this view reacts to click events or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isClickable()>
pub fn RecyclerView::is_clickable(self : RecyclerView) -> Bool {
  self.as_view().is_clickable()
}

///|
/// Enables or disables click events for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setClickable(boolean)>
pub fn RecyclerView::set_clickable(
  self : RecyclerView,
  clickable : Bool,
) -> Unit {
  self.as_view().set_clickable(clickable)
}

///|
/// Enables or disables click events for this view when disabled.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAllowClickWhenDisabled(boolean)>
pub fn RecyclerView::set_allow_click_when_disabled(
  self : RecyclerView,
  clickable_when_disabled : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_allow_click_when_disabled(clickable_when_disabled)
}

///|
/// Indicates whether this view reacts to long click events or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isLongClickable()>
pub fn RecyclerView::is_long_clickable(self : RecyclerView) -> Bool {
  self.as_view().is_long_clickable()
}

///|
/// Enables or disables long click events for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setLongClickable(boolean)>
pub fn RecyclerView::set_long_clickable(
  self : RecyclerView,
  long_clickable : Bool,
) -> Unit {
  self.as_view().set_long_clickable(long_clickable)
}

///|
/// Indicates whether this view reacts to context clicks or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isContextClickable()>
pub fn RecyclerView::is_context_clickable(self : RecyclerView) -> Bool {
  self.as_view().is_context_clickable()
}

///|
/// Enables or disables context clicking for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setContextClickable(boolean)>
pub fn RecyclerView::set_context_clickable(
  self : RecyclerView,
  context_clickable : Bool,
) -> Unit {
  self.as_view().set_context_clickable(context_clickable)
}

///|
/// Sets the pressed state for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setPressed(boolean)>
pub fn RecyclerView::set_pressed(self : RecyclerView, pressed : Bool) -> Unit {
  self.as_view().set_pressed(pressed)
}

///|
/// Indicates whether the view is currently in pressed state.
/// Docs: <https://developer.android.com/reference/android/view/View#isPressed()>
pub fn RecyclerView::is_pressed(self : RecyclerView) -> Bool {
  self.as_view().is_pressed()
}

///|
/// Indicates whether this view will save its state (that is, whether its `#onSaveInstanceState` method will be called).
/// Docs: <https://developer.android.com/reference/android/view/View#isSaveEnabled()>
pub fn RecyclerView::is_save_enabled(self : RecyclerView) -> Bool {
  self.as_view().is_save_enabled()
}

///|
/// Controls whether the saving of this view's state is enabled (that is, whether its `#onSaveInstanceState` method will be called).
/// Docs: <https://developer.android.com/reference/android/view/View#setSaveEnabled(boolean)>
pub fn RecyclerView::set_save_enabled(
  self : RecyclerView,
  enabled : Bool,
) -> Unit {
  self.as_view().set_save_enabled(enabled)
}

///|
/// Gets whether the framework should discard touches when the view's window is obscured by another visible window at the touched location.
/// Docs: <https://developer.android.com/reference/android/view/View#getFilterTouchesWhenObscured()>
pub fn RecyclerView::filter_touches_when_obscured(self : RecyclerView) -> Bool {
  self.as_view().filter_touches_when_obscured()
}

///|
/// Sets whether the framework should discard touches when the view's window is obscured by another visible window at the touched location.
/// Docs: <https://developer.android.com/reference/android/view/View#setFilterTouchesWhenObscured(boolean)>
pub fn RecyclerView::set_filter_touches_when_obscured(
  self : RecyclerView,
  enabled : Bool,
) -> Unit {
  self.as_view().set_filter_touches_when_obscured(enabled)
}

///|
/// Indicates whether the entire hierarchy under this view will save its state when a state saving traversal occurs from its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#isSaveFromParentEnabled()>
pub fn RecyclerView::is_save_from_parent_enabled(self : RecyclerView) -> Bool {
  self.as_view().is_save_from_parent_enabled()
}

///|
/// Controls whether the entire hierarchy under this view will save its state when a state saving traversal occurs from its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#setSaveFromParentEnabled(boolean)>
pub fn RecyclerView::set_save_from_parent_enabled(
  self : RecyclerView,
  enabled : Bool,
) -> Unit {
  self.as_view().set_save_from_parent_enabled(enabled)
}

///|
/// Returns whether this View is currently able to take focus.
/// Docs: <https://developer.android.com/reference/android/view/View#isFocusable()>
pub fn RecyclerView::is_focusable(self : RecyclerView) -> Bool {
  self.as_view().is_focusable()
}

///|
/// Returns the focusable setting for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getFocusable()>
pub fn RecyclerView::focusable(self : RecyclerView) -> Int32 {
  self.as_view().focusable()
}

///|
/// When a view is focusable, it may not want to take focus when in touch mode.
/// Docs: <https://developer.android.com/reference/android/view/View#isFocusableInTouchMode()>
pub fn RecyclerView::is_focusable_in_touch_mode(self : RecyclerView) -> Bool {
  self.as_view().is_focusable_in_touch_mode()
}

///|
/// Returns whether the view should be treated as a focusable unit by screen reader accessibility tools.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isScreenReaderFocusable()>
pub fn RecyclerView::is_screen_reader_focusable(
  self : RecyclerView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_screen_reader_focusable()
}

///|
/// Sets whether this View should be a focusable element for screen readers and include non-focusable Views from its subtree when providing feedback.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setScreenReaderFocusable(boolean)>
pub fn RecyclerView::set_screen_reader_focusable(
  self : RecyclerView,
  screen_reader_focusable : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_screen_reader_focusable(screen_reader_focusable)
}

///|
/// Gets whether this view is a heading for accessibility purposes.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isAccessibilityHeading()>
pub fn RecyclerView::is_accessibility_heading(
  self : RecyclerView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_accessibility_heading()
}

///|
/// Set if view is a heading for a section of content for accessibility purposes.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityHeading(boolean)>
pub fn RecyclerView::set_accessibility_heading(
  self : RecyclerView,
  is_heading : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_accessibility_heading(is_heading)
}

///|
/// Find the nearest view in the specified direction that can take focus.
/// Docs: <https://developer.android.com/reference/android/view/View#focusSearch(int)>
pub fn RecyclerView::focus_search(
  self : RecyclerView,
  direction : Int32,
) -> @AndroidView.View? {
  self.as_view().focus_search(direction)
}

///|
/// Returns whether this View is a root of a keyboard navigation cluster.
/// Docs: <https://developer.android.com/reference/android/view/View#isKeyboardNavigationCluster()>
pub fn RecyclerView::is_keyboard_navigation_cluster(
  self : RecyclerView,
) -> Bool {
  self.as_view().is_keyboard_navigation_cluster()
}

///|
/// Set whether this view is a root of a keyboard navigation cluster.
/// Docs: <https://developer.android.com/reference/android/view/View#setKeyboardNavigationCluster(boolean)>
pub fn RecyclerView::set_keyboard_navigation_cluster(
  self : RecyclerView,
  is_cluster : Bool,
) -> Unit {
  self.as_view().set_keyboard_navigation_cluster(is_cluster)
}

///|
/// Returns whether this View should receive focus when the focus is restored for the view hierarchy containing this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isFocusedByDefault()>
pub fn RecyclerView::is_focused_by_default(self : RecyclerView) -> Bool {
  self.as_view().is_focused_by_default()
}

///|
/// Sets whether this View should receive focus when the focus is restored for the view hierarchy containing this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setFocusedByDefault(boolean)>
pub fn RecyclerView::set_focused_by_default(
  self : RecyclerView,
  is_focused_by_default : Bool,
) -> Unit {
  self.as_view().set_focused_by_default(is_focused_by_default)
}

///|
/// Sets whether this View should use a default focus highlight when it gets focused but doesn't have `android.R.attr#state_focused` defined in its background.
/// Docs: <https://developer.android.com/reference/android/view/View#setDefaultFocusHighlightEnabled(boolean)>
pub fn RecyclerView::set_default_focus_highlight_enabled(
  self : RecyclerView,
  default_focus_highlight_enabled : Bool,
) -> Unit {
  self
  .as_view()
  .set_default_focus_highlight_enabled(default_focus_highlight_enabled)
}

///|
/// Returns whether this View should use a default focus highlight when it gets focused but doesn't have `android.R.attr#state_focused` defined in its background.
/// Docs: <https://developer.android.com/reference/android/view/View#getDefaultFocusHighlightEnabled()>
pub fn RecyclerView::default_focus_highlight_enabled(
  self : RecyclerView,
) -> Bool {
  self.as_view().default_focus_highlight_enabled()
}

///|
/// Find and return all focusable views that are descendants of this view, possibly including this view if it is focusable itself.
/// signature: (I)Ljava/util/ArrayList<Landroid/view/View;>;
/// Docs: <https://developer.android.com/reference/android/view/View#getFocusables(int)>
pub fn RecyclerView::get_focusables(
  self : RecyclerView,
  direction : Int32,
) -> @JavaUtil.ArrayList[@AndroidView.View]? {
  self.as_view().get_focusables(direction)
}

///|
/// Add any focusable views that are descendants of this view (possibly including this view if it is focusable itself) to views.
/// signature: (Ljava/util/ArrayList<Landroid/view/View;>;I)V
/// Docs: <https://developer.android.com/reference/android/view/View#addFocusables(java.util.ArrayList,%20int)>
pub fn[T : @JavaUtil.IsArrayList] RecyclerView::add_focusables(
  self : RecyclerView,
  views : T,
  direction : Int32,
) -> Unit {
  self.as_view().add_focusables(views, direction)
}

///|
/// Find and return all touchable views that are descendants of this view, possibly including this view if it is touchable itself.
/// signature: ()Ljava/util/ArrayList<Landroid/view/View;>;
/// Docs: <https://developer.android.com/reference/android/view/View#getTouchables()>
pub fn RecyclerView::touchables(
  self : RecyclerView,
) -> @JavaUtil.ArrayList[@AndroidView.View]? {
  self.as_view().touchables()
}

///|
/// Returns whether this View is accessibility focused.
/// Docs: <https://developer.android.com/reference/android/view/View#isAccessibilityFocused()>
pub fn RecyclerView::is_accessibility_focused(self : RecyclerView) -> Bool {
  self.as_view().is_accessibility_focused()
}

///|
/// Call this to try to give focus to a specific view or to one of its descendants.
/// Docs: <https://developer.android.com/reference/android/view/View#requestFocus()>
pub fn RecyclerView::request_focus(self : RecyclerView) -> Bool {
  self.as_view().request_focus()
}

///|
/// Call this to try to give focus to a specific view or to one of its descendants and give it a hint about what direction focus is heading.
/// Docs: <https://developer.android.com/reference/android/view/View#requestFocus(int)>
pub fn RecyclerView::request_focus_int(
  self : RecyclerView,
  direction : Int32,
) -> Bool {
  self.as_view().request_focus_int(direction)
}

///|
/// Call this to try to give focus to a specific view or to one of its descendants.
/// Docs: <https://developer.android.com/reference/android/view/View#requestFocusFromTouch()>
pub fn RecyclerView::request_focus_from_touch(self : RecyclerView) -> Bool {
  self.as_view().request_focus_from_touch()
}

///|
/// Gets the mode for determining whether this View is important for accessibility.
/// Docs: <https://developer.android.com/reference/android/view/View#getImportantForAccessibility()>
pub fn RecyclerView::important_for_accessibility(self : RecyclerView) -> Int32 {
  self.as_view().important_for_accessibility()
}

///|
/// Sets the live region mode for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityLiveRegion(int)>
pub fn RecyclerView::set_accessibility_live_region(
  self : RecyclerView,
  mode : Int32,
) -> Unit {
  self.as_view().set_accessibility_live_region(mode)
}

///|
/// Gets the live region mode for this View.
/// Docs: <https://developer.android.com/reference/android/view/View#getAccessibilityLiveRegion()>
pub fn RecyclerView::accessibility_live_region(self : RecyclerView) -> Int32 {
  self.as_view().accessibility_live_region()
}

///|
/// Sets how to determine whether this view is important for accessibility which is if it fires accessibility events and if it is reported to accessibility services that query the screen.
/// Docs: <https://developer.android.com/reference/android/view/View#setImportantForAccessibility(int)>
pub fn RecyclerView::set_important_for_accessibility(
  self : RecyclerView,
  mode : Int32,
) -> Unit {
  self.as_view().set_important_for_accessibility(mode)
}

///|
/// Computes whether this view should be exposed for accessibility.
/// Docs: <https://developer.android.com/reference/android/view/View#isImportantForAccessibility()>
pub fn RecyclerView::is_important_for_accessibility(
  self : RecyclerView,
) -> Bool {
  self.as_view().is_important_for_accessibility()
}

///|
/// Whether this view should restrict accessibility service access only to services that have the `android.accessibilityservice.AccessibilityServiceInfo#isAccessibilityTool` property set
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isAccessibilityDataSensitive()>
pub fn RecyclerView::is_accessibility_data_sensitive(
  self : RecyclerView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_accessibility_data_sensitive()
}

///|
/// Specifies whether this view should only allow interactions from `android.accessibilityservice.AccessibilityService`s with the `android.accessibilityservice.AccessibilityServiceInfo#isAccessibilityTool`
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityDataSensitive(int)>
pub fn RecyclerView::set_accessibility_data_sensitive(
  self : RecyclerView,
  accessibility_data_sensitive : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_accessibility_data_sensitive(accessibility_data_sensitive)
}

///|
/// Changes the visibility of this View without triggering any other changes.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setTransitionVisibility(int)>
pub fn RecyclerView::set_transition_visibility(
  self : RecyclerView,
  visibility : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_transition_visibility(visibility)
}

///|
/// Report an accessibility action to this view's parents for delegated processing.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchNestedPrePerformAccessibilityAction(int,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] RecyclerView::dispatch_nested_pre_perform_accessibility_action(
  self : RecyclerView,
  action : Int32,
  arguments : T?,
) -> Bool {
  self
  .as_view()
  .dispatch_nested_pre_perform_accessibility_action(action, arguments)
}

///|
/// Performs the specified accessibility action on the view.
/// Docs: <https://developer.android.com/reference/android/view/View#performAccessibilityAction(int,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] RecyclerView::perform_accessibility_action(
  self : RecyclerView,
  action : Int32,
  arguments : T?,
) -> Bool {
  self.as_view().perform_accessibility_action(action, arguments)
}

///|
/// Tells whether the `View` is in the state between `#onStartTemporaryDetach()` and `#onFinishTemporaryDetach()`.
/// Docs: <https://developer.android.com/reference/android/view/View#isTemporarilyDetached()>
pub fn RecyclerView::is_temporarily_detached(self : RecyclerView) -> Bool {
  self.as_view().is_temporarily_detached()
}

///|
/// This is called when a container is going to temporarily detach a child, with `ViewGroup#detachViewFromParent(View) ViewGroup.detachViewFromParent`.
/// Docs: <https://developer.android.com/reference/android/view/View#onStartTemporaryDetach()>
pub fn RecyclerView::on_start_temporary_detach(self : RecyclerView) -> Unit {
  self.as_view().on_start_temporary_detach()
}

///|
/// Called after `#onStartTemporaryDetach` when the container is done changing the view.
/// Docs: <https://developer.android.com/reference/android/view/View#onFinishTemporaryDetach()>
pub fn RecyclerView::on_finish_temporary_detach(self : RecyclerView) -> Unit {
  self.as_view().on_finish_temporary_detach()
}

///|
/// Return the global `KeyEvent.DispatcherState KeyEvent.DispatcherState` for this view's window.
/// Docs: <https://developer.android.com/reference/android/view/View#getKeyDispatcherState()>
pub fn RecyclerView::key_dispatcher_state(
  self : RecyclerView,
) -> @AndroidView.KeyEvent_DispatcherState? {
  self.as_view().key_dispatcher_state()
}

///|
/// Filter the touch event to apply security policies.
/// Docs: <https://developer.android.com/reference/android/view/View#onFilterTouchEventForSecurity(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] RecyclerView::on_filter_touch_event_for_security(
  self : RecyclerView,
  event : T,
) -> Bool {
  self.as_view().on_filter_touch_event_for_security(event)
}

///|
/// Dispatch a generic motion event.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchGenericMotionEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] RecyclerView::dispatch_generic_motion_event(
  self : RecyclerView,
  event : T,
) -> Bool {
  self.as_view().dispatch_generic_motion_event(event)
}

///|
/// Called when the window containing this view gains or loses focus.
/// Docs: <https://developer.android.com/reference/android/view/View#onWindowFocusChanged(boolean)>
pub fn RecyclerView::on_window_focus_changed(
  self : RecyclerView,
  has_window_focus : Bool,
) -> Unit {
  self.as_view().on_window_focus_changed(has_window_focus)
}

///|
/// Returns true if this view is in a window that currently has window focus.
/// Docs: <https://developer.android.com/reference/android/view/View#hasWindowFocus()>
pub fn RecyclerView::has_window_focus(self : RecyclerView) -> Bool {
  self.as_view().has_window_focus()
}

///|
/// Called when the visibility of the view or an ancestor of the view has changed.
/// Docs: <https://developer.android.com/reference/android/view/View#onVisibilityChanged(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] RecyclerView::on_visibility_changed(
  self : RecyclerView,
  changed_view : T,
  visibility : Int32,
) -> Unit {
  self.as_view().on_visibility_changed(changed_view, visibility)
}

///|
/// Gives this view a hint about whether is displayed or not.
/// Docs: <https://developer.android.com/reference/android/view/View#onDisplayHint(int)>
pub fn RecyclerView::on_display_hint(self : RecyclerView, hint : Int32) -> Unit {
  self.as_view().on_display_hint(hint)
}

///|
/// Called when the window containing has change its visibility (between `#GONE`, `#INVISIBLE`, and `#VISIBLE`).
/// Docs: <https://developer.android.com/reference/android/view/View#onWindowVisibilityChanged(int)>
pub fn RecyclerView::on_window_visibility_changed(
  self : RecyclerView,
  visibility : Int32,
) -> Unit {
  self.as_view().on_window_visibility_changed(visibility)
}

///|
/// Called when the user-visibility of this View is potentially affected by a change to this view itself, an ancestor view or the window this view is attached to.
/// Docs: <https://developer.android.com/reference/android/view/View#onVisibilityAggregated(boolean)>
pub fn RecyclerView::on_visibility_aggregated(
  self : RecyclerView,
  is_visible : Bool,
) -> Unit {
  self.as_view().on_visibility_aggregated(is_visible)
}

///|
/// Returns the current visibility of the window this view is attached to (either `#GONE`, `#INVISIBLE`, or `#VISIBLE`).
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowVisibility()>
pub fn RecyclerView::window_visibility(self : RecyclerView) -> Int32 {
  self.as_view().window_visibility()
}

///|
/// Retrieve the overall visible display size in which the window this view is attached to has been positioned in.
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowVisibleDisplayFrame(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] RecyclerView::get_window_visible_display_frame(
  self : RecyclerView,
  out_rect : T,
) -> Unit {
  self.as_view().get_window_visible_display_frame(out_rect)
}

///|
/// Called when the current configuration of the resources being used by the application have changed.
/// Docs: <https://developer.android.com/reference/android/view/View#onConfigurationChanged(android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] RecyclerView::on_configuration_changed(
  self : RecyclerView,
  new_config : T,
) -> Unit {
  self.as_view().on_configuration_changed(new_config)
}

///|
/// Returns the touch mode state associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isInTouchMode()>
pub fn RecyclerView::is_in_touch_mode(self : RecyclerView) -> Bool {
  self.as_view().is_in_touch_mode()
}

///|
/// Returns the context the view is running in, through which it can access the current theme, resources, etc.
/// Docs: <https://developer.android.com/reference/android/view/View#getContext()>
pub fn RecyclerView::context(self : RecyclerView) -> @AndroidContent.Context {
  self.as_view().context()
}

///|
/// Handle a key event before it is processed by any input method associated with the view hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#onKeyPreIme(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] RecyclerView::on_key_pre_ime(
  self : RecyclerView,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_view().on_key_pre_ime(key_code, event)
}

///|
/// Default implementation of `KeyEvent.Callback#onKeyDown(int, KeyEvent)` KeyEvent.Callback.onKeyDown()}: perform press of the view when `KeyEvent#KEYCODE_DPAD_CENTER` or `KeyEvent#KEYCODE_ENTER` is
/// Docs: <https://developer.android.com/reference/android/view/View#onKeyDown(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] RecyclerView::on_key_down(
  self : RecyclerView,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_view().on_key_down(key_code, event)
}

///|
/// Default implementation of `KeyEvent.Callback#onKeyLongPress(int, KeyEvent)` KeyEvent.Callback.onKeyLongPress()}: always returns false (doesn't handle the event).
/// Docs: <https://developer.android.com/reference/android/view/View#onKeyLongPress(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] RecyclerView::on_key_long_press(
  self : RecyclerView,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_view().on_key_long_press(key_code, event)
}

///|
/// Default implementation of `KeyEvent.Callback#onKeyUp(int, KeyEvent)` KeyEvent.Callback.onKeyUp()}: perform clicking of the view when `KeyEvent#KEYCODE_DPAD_CENTER`, `KeyEvent#KEYCODE_ENTER` or
/// Docs: <https://developer.android.com/reference/android/view/View#onKeyUp(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] RecyclerView::on_key_up(
  self : RecyclerView,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_view().on_key_up(key_code, event)
}

///|
/// Default implementation of `KeyEvent.Callback#onKeyMultiple(int, int, KeyEvent)` KeyEvent.Callback.onKeyMultiple()}: always returns false (doesn't handle the event).
/// Docs: <https://developer.android.com/reference/android/view/View#onKeyMultiple(int,%20int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] RecyclerView::on_key_multiple(
  self : RecyclerView,
  key_code : Int32,
  repeat_count : Int32,
  event : T,
) -> Bool {
  self.as_view().on_key_multiple(key_code, repeat_count, event)
}

///|
/// Called on the focused view when a key shortcut event is not handled.
/// Docs: <https://developer.android.com/reference/android/view/View#onKeyShortcut(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] RecyclerView::on_key_shortcut(
  self : RecyclerView,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_view().on_key_shortcut(key_code, event)
}

///|
/// Check whether the called view is a text editor, in which case it would make sense to automatically display a soft input window for it.
/// Docs: <https://developer.android.com/reference/android/view/View#onCheckIsTextEditor()>
pub fn RecyclerView::on_check_is_text_editor(self : RecyclerView) -> Bool {
  self.as_view().on_check_is_text_editor()
}

///|
/// Called by the `android.view.inputmethod.InputMethodManager` when a view who is not the current input connection target is trying to make a call on the manager.
/// Docs: <https://developer.android.com/reference/android/view/View#checkInputConnectionProxy(android.view.View)>
pub fn[T : @AndroidView.IsView] RecyclerView::check_input_connection_proxy(
  self : RecyclerView,
  view : T,
) -> Bool {
  self.as_view().check_input_connection_proxy(view)
}

///|
/// Views should implement this if they have extra information to associate with the context menu.
/// Docs: <https://developer.android.com/reference/android/view/View#getContextMenuInfo()>
pub fn RecyclerView::context_menu_info(
  self : RecyclerView,
) -> @AndroidView.ContextMenu_ContextMenuInfo? {
  self.as_view().context_menu_info()
}

///|
/// Views should implement this if the view itself is going to add items to the context menu.
/// Docs: <https://developer.android.com/reference/android/view/View#onCreateContextMenu(android.view.ContextMenu)>
pub fn[T : @AndroidView.IsContextMenu] RecyclerView::on_create_context_menu(
  self : RecyclerView,
  menu : T,
) -> Unit {
  self.as_view().on_create_context_menu(menu)
}

///|
/// Implement this method to handle trackball motion events.
/// Docs: <https://developer.android.com/reference/android/view/View#onTrackballEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] RecyclerView::on_trackball_event(
  self : RecyclerView,
  event : T,
) -> Bool {
  self.as_view().on_trackball_event(event)
}

///|
/// Implement this method to handle hover events.
/// Docs: <https://developer.android.com/reference/android/view/View#onHoverEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] RecyclerView::on_hover_event(
  self : RecyclerView,
  event : T,
) -> Bool {
  self.as_view().on_hover_event(event)
}

///|
/// Returns true if the view is currently hovered.
/// Docs: <https://developer.android.com/reference/android/view/View#isHovered()>
pub fn RecyclerView::is_hovered(self : RecyclerView) -> Bool {
  self.as_view().is_hovered()
}

///|
/// Sets whether the view is currently hovered.
/// Docs: <https://developer.android.com/reference/android/view/View#setHovered(boolean)>
pub fn RecyclerView::set_hovered(self : RecyclerView, hovered : Bool) -> Unit {
  self.as_view().set_hovered(hovered)
}

///|
/// Implement this method to handle hover state changes.
/// Docs: <https://developer.android.com/reference/android/view/View#onHoverChanged(boolean)>
pub fn RecyclerView::on_hover_changed(
  self : RecyclerView,
  hovered : Bool,
) -> Unit {
  self.as_view().on_hover_changed(hovered)
}

///|
/// Cancels a pending long press.
/// Docs: <https://developer.android.com/reference/android/view/View#cancelLongPress()>
pub fn RecyclerView::cancel_long_press(self : RecyclerView) -> Unit {
  self.as_view().cancel_long_press()
}

///|
/// Sets the TouchDelegate for this View.
/// Docs: <https://developer.android.com/reference/android/view/View#setTouchDelegate(android.view.TouchDelegate)>
pub fn[T : @AndroidView.IsTouchDelegate] RecyclerView::set_touch_delegate(
  self : RecyclerView,
  delegate : T,
) -> Unit {
  self.as_view().set_touch_delegate(delegate)
}

///|
/// Gets the TouchDelegate for this View.
/// Docs: <https://developer.android.com/reference/android/view/View#getTouchDelegate()>
pub fn RecyclerView::touch_delegate(
  self : RecyclerView,
) -> @AndroidView.TouchDelegate? {
  self.as_view().touch_delegate()
}

///|
/// Request unbuffered dispatch of the given stream of MotionEvents to this View.
/// Docs: <https://developer.android.com/reference/android/view/View#requestUnbufferedDispatch(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] RecyclerView::request_unbuffered_dispatch(
  self : RecyclerView,
  event : T,
) -> Unit {
  self.as_view().request_unbuffered_dispatch(event)
}

///|
/// Request unbuffered dispatch of the given event source class to this view.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#requestUnbufferedDispatch(int)>
pub fn RecyclerView::request_unbuffered_dispatch_int(
  self : RecyclerView,
  source : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().request_unbuffered_dispatch_int(source)
}

///|
/// Change the view's z order in the tree, so it's on top of other sibling views.
/// Docs: <https://developer.android.com/reference/android/view/View#bringToFront()>
pub fn RecyclerView::bring_to_front(self : RecyclerView) -> Unit {
  self.as_view().bring_to_front()
}

///|
/// This is called in response to an internal scroll in this view (i.e., the view scrolled its own contents).
/// Docs: <https://developer.android.com/reference/android/view/View#onScrollChanged(int,%20int,%20int,%20int)>
pub fn RecyclerView::on_scroll_changed(
  self : RecyclerView,
  l : Int32,
  t : Int32,
  oldl : Int32,
  oldt : Int32,
) -> Unit {
  self.as_view().on_scroll_changed(l, t, oldl, oldt)
}

///|
/// Set the horizontal scrolled position of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollX(int)>
pub fn RecyclerView::set_scroll_x(self : RecyclerView, value : Int32) -> Unit {
  self.as_view().set_scroll_x(value)
}

///|
/// Set the vertical scrolled position of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollY(int)>
pub fn RecyclerView::set_scroll_y(self : RecyclerView, value : Int32) -> Unit {
  self.as_view().set_scroll_y(value)
}

///|
/// Return the scrolled left position of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollX()>
pub fn RecyclerView::scroll_x(self : RecyclerView) -> Int32 {
  self.as_view().scroll_x()
}

///|
/// Return the scrolled top position of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollY()>
pub fn RecyclerView::scroll_y(self : RecyclerView) -> Int32 {
  self.as_view().scroll_y()
}

///|
/// Return the width of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#getWidth()>
pub fn RecyclerView::width(self : RecyclerView) -> Int32 {
  self.as_view().width()
}

///|
/// Return the height of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#getHeight()>
pub fn RecyclerView::height(self : RecyclerView) -> Int32 {
  self.as_view().height()
}

///|
/// Return the visible drawing bounds of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingRect(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] RecyclerView::get_drawing_rect(
  self : RecyclerView,
  out_rect : T,
) -> Unit {
  self.as_view().get_drawing_rect(out_rect)
}

///|
/// Like `#getMeasuredWidthAndState()`, but only returns the raw width component (that is the result is masked by `#MEASURED_SIZE_MASK`).
/// Docs: <https://developer.android.com/reference/android/view/View#getMeasuredWidth()>
pub fn RecyclerView::measured_width(self : RecyclerView) -> Int32 {
  self.as_view().measured_width()
}

///|
/// Return the full width measurement information for this view as computed by the most recent call to `#measure(int, int)`.
/// Docs: <https://developer.android.com/reference/android/view/View#getMeasuredWidthAndState()>
pub fn RecyclerView::measured_width_and_state(self : RecyclerView) -> Int32 {
  self.as_view().measured_width_and_state()
}

///|
/// Like `#getMeasuredHeightAndState()`, but only returns the raw height component (that is the result is masked by `#MEASURED_SIZE_MASK`).
/// Docs: <https://developer.android.com/reference/android/view/View#getMeasuredHeight()>
pub fn RecyclerView::measured_height(self : RecyclerView) -> Int32 {
  self.as_view().measured_height()
}

///|
/// Return the full height measurement information for this view as computed by the most recent call to `#measure(int, int)`.
/// Docs: <https://developer.android.com/reference/android/view/View#getMeasuredHeightAndState()>
pub fn RecyclerView::measured_height_and_state(self : RecyclerView) -> Int32 {
  self.as_view().measured_height_and_state()
}

///|
/// Return only the state bits of `#getMeasuredWidthAndState()` and `#getMeasuredHeightAndState()`, combined into one integer.
/// Docs: <https://developer.android.com/reference/android/view/View#getMeasuredState()>
pub fn RecyclerView::measured_state(self : RecyclerView) -> Int32 {
  self.as_view().measured_state()
}

///|
/// The transform matrix of this view, which is calculated based on the current rotation, scale, and pivot properties.
/// Docs: <https://developer.android.com/reference/android/view/View#getMatrix()>
pub fn RecyclerView::matrix(self : RecyclerView) -> @AndroidGraphics.Matrix? {
  self.as_view().matrix()
}

///|
/// Gets the distance along the Z axis from the camera to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getCameraDistance()>
pub fn RecyclerView::camera_distance(self : RecyclerView) -> Float {
  self.as_view().camera_distance()
}

///|
/// Sets the distance along the Z axis (orthogonal to the X/Y plane on which views are drawn) from the camera to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setCameraDistance(float)>
pub fn RecyclerView::set_camera_distance(
  self : RecyclerView,
  distance : Float,
) -> Unit {
  self.as_view().set_camera_distance(distance)
}

///|
/// The degrees that the view is rotated around the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#getRotation()>
pub fn RecyclerView::rotation(self : RecyclerView) -> Float {
  self.as_view().rotation()
}

///|
/// Sets the degrees that the view is rotated around the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#setRotation(float)>
pub fn RecyclerView::set_rotation(
  self : RecyclerView,
  rotation : Float,
) -> Unit {
  self.as_view().set_rotation(rotation)
}

///|
/// The degrees that the view is rotated around the vertical axis through the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#getRotationY()>
pub fn RecyclerView::rotation_y(self : RecyclerView) -> Float {
  self.as_view().rotation_y()
}

///|
/// Sets the degrees that the view is rotated around the vertical axis through the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#setRotationY(float)>
pub fn RecyclerView::set_rotation_y(
  self : RecyclerView,
  rotation_y : Float,
) -> Unit {
  self.as_view().set_rotation_y(rotation_y)
}

///|
/// The degrees that the view is rotated around the horizontal axis through the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#getRotationX()>
pub fn RecyclerView::rotation_x(self : RecyclerView) -> Float {
  self.as_view().rotation_x()
}

///|
/// Sets the degrees that the view is rotated around the horizontal axis through the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#setRotationX(float)>
pub fn RecyclerView::set_rotation_x(
  self : RecyclerView,
  rotation_x : Float,
) -> Unit {
  self.as_view().set_rotation_x(rotation_x)
}

///|
/// The amount that the view is scaled in x around the pivot point, as a proportion of the view's unscaled width.
/// Docs: <https://developer.android.com/reference/android/view/View#getScaleX()>
pub fn RecyclerView::scale_x(self : RecyclerView) -> Float {
  self.as_view().scale_x()
}

///|
/// Sets the amount that the view is scaled in x around the pivot point, as a proportion of the view's unscaled width.
/// Docs: <https://developer.android.com/reference/android/view/View#setScaleX(float)>
pub fn RecyclerView::set_scale_x(self : RecyclerView, scale_x : Float) -> Unit {
  self.as_view().set_scale_x(scale_x)
}

///|
/// The amount that the view is scaled in y around the pivot point, as a proportion of the view's unscaled height.
/// Docs: <https://developer.android.com/reference/android/view/View#getScaleY()>
pub fn RecyclerView::scale_y(self : RecyclerView) -> Float {
  self.as_view().scale_y()
}

///|
/// Sets the amount that the view is scaled in Y around the pivot point, as a proportion of the view's unscaled width.
/// Docs: <https://developer.android.com/reference/android/view/View#setScaleY(float)>
pub fn RecyclerView::set_scale_y(self : RecyclerView, scale_y : Float) -> Unit {
  self.as_view().set_scale_y(scale_y)
}

///|
/// The x location of the point around which the view is `#setRotation(float) rotated` and `#setScaleX(float) scaled`.
/// Docs: <https://developer.android.com/reference/android/view/View#getPivotX()>
pub fn RecyclerView::pivot_x(self : RecyclerView) -> Float {
  self.as_view().pivot_x()
}

///|
/// Sets the x location of the point around which the view is `#setRotation(float) rotated` and `#setScaleX(float) scaled`.
/// Docs: <https://developer.android.com/reference/android/view/View#setPivotX(float)>
pub fn RecyclerView::set_pivot_x(self : RecyclerView, pivot_x : Float) -> Unit {
  self.as_view().set_pivot_x(pivot_x)
}

///|
/// The y location of the point around which the view is `#setRotation(float) rotated` and `#setScaleY(float) scaled`.
/// Docs: <https://developer.android.com/reference/android/view/View#getPivotY()>
pub fn RecyclerView::pivot_y(self : RecyclerView) -> Float {
  self.as_view().pivot_y()
}

///|
/// Sets the y location of the point around which the view is `#setRotation(float) rotated` and `#setScaleY(float) scaled`.
/// Docs: <https://developer.android.com/reference/android/view/View#setPivotY(float)>
pub fn RecyclerView::set_pivot_y(self : RecyclerView, pivot_y : Float) -> Unit {
  self.as_view().set_pivot_y(pivot_y)
}

///|
/// Returns whether or not a pivot has been set by a call to `#setPivotX(float)` or `#setPivotY(float)`.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isPivotSet()>
pub fn RecyclerView::is_pivot_set(
  self : RecyclerView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_pivot_set()
}

///|
/// Clears any pivot previously set by a call to `#setPivotX(float)` or `#setPivotY(float)`.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#resetPivot()>
pub fn RecyclerView::reset_pivot(
  self : RecyclerView,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().reset_pivot()
}

///|
/// The opacity of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getAlpha()>
pub fn RecyclerView::alpha(self : RecyclerView) -> Float {
  self.as_view().alpha()
}

///|
/// Sets the behavior for overlapping rendering for this view (see #hasOverlappingRendering()} for more details on this behavior).
/// Docs: <https://developer.android.com/reference/android/view/View#forceHasOverlappingRendering(boolean)>
pub fn RecyclerView::force_has_overlapping_rendering(
  self : RecyclerView,
  has_overlapping_rendering : Bool,
) -> Unit {
  self.as_view().force_has_overlapping_rendering(has_overlapping_rendering)
}

///|
/// Returns the value for overlapping rendering that is used internally.
/// Docs: <https://developer.android.com/reference/android/view/View#getHasOverlappingRendering()>
pub fn RecyclerView::get_has_overlapping_rendering(self : RecyclerView) -> Bool {
  self.as_view().get_has_overlapping_rendering()
}

///|
/// Returns whether this View has content which overlaps.
/// Docs: <https://developer.android.com/reference/android/view/View#hasOverlappingRendering()>
pub fn RecyclerView::has_overlapping_rendering(self : RecyclerView) -> Bool {
  self.as_view().has_overlapping_rendering()
}

///|
/// Sets the opacity of the view to a value from 0 to 1, where 0 means the view is completely transparent and 1 means the view is completely opaque.
/// Docs: <https://developer.android.com/reference/android/view/View#setAlpha(float)>
pub fn RecyclerView::set_alpha(self : RecyclerView, alpha : Float) -> Unit {
  self.as_view().set_alpha(alpha)
}

///|
/// This property is intended only for use by the Fade transition, which animates it to produce a visual translucency that does not side-effect (or get affected by) the real alpha property.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setTransitionAlpha(float)>
pub fn RecyclerView::set_transition_alpha(
  self : RecyclerView,
  alpha : Float,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_transition_alpha(alpha)
}

///|
/// This property is intended only for use by the Fade transition, which animates it to produce a visual translucency that does not side-effect (or get affected by) the real alpha property.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getTransitionAlpha()>
pub fn RecyclerView::transition_alpha(
  self : RecyclerView,
) -> Float raise @JniRuntime.JniError {
  self.as_view().transition_alpha()
}

///|
/// Sets whether or not to allow force dark to apply to this view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setForceDarkAllowed(boolean)>
pub fn RecyclerView::set_force_dark_allowed(
  self : RecyclerView,
  allow : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_force_dark_allowed(allow)
}

///|
/// See `#setForceDarkAllowed(boolean)`
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isForceDarkAllowed()>
pub fn RecyclerView::is_force_dark_allowed(
  self : RecyclerView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_force_dark_allowed()
}

///|
/// Top position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#getTop()>
pub fn RecyclerView::top(self : RecyclerView) -> Int32 {
  self.as_view().top()
}

///|
/// Sets the top position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#setTop(int)>
pub fn RecyclerView::set_top(self : RecyclerView, top : Int32) -> Unit {
  self.as_view().set_top(top)
}

///|
/// Bottom position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#getBottom()>
pub fn RecyclerView::bottom(self : RecyclerView) -> Int32 {
  self.as_view().bottom()
}

///|
/// True if this view has changed since the last time being drawn.
/// Docs: <https://developer.android.com/reference/android/view/View#isDirty()>
pub fn RecyclerView::is_dirty(self : RecyclerView) -> Bool {
  self.as_view().is_dirty()
}

///|
/// Sets the bottom position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#setBottom(int)>
pub fn RecyclerView::set_bottom(self : RecyclerView, bottom : Int32) -> Unit {
  self.as_view().set_bottom(bottom)
}

///|
/// Left position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#getLeft()>
pub fn RecyclerView::left(self : RecyclerView) -> Int32 {
  self.as_view().left()
}

///|
/// Sets the left position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#setLeft(int)>
pub fn RecyclerView::set_left(self : RecyclerView, left : Int32) -> Unit {
  self.as_view().set_left(left)
}

///|
/// Right position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#getRight()>
pub fn RecyclerView::right(self : RecyclerView) -> Int32 {
  self.as_view().right()
}

///|
/// Sets the right position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#setRight(int)>
pub fn RecyclerView::set_right(self : RecyclerView, right : Int32) -> Unit {
  self.as_view().set_right(right)
}

///|
/// The visual x position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#getX()>
pub fn RecyclerView::x(self : RecyclerView) -> Float {
  self.as_view().x()
}

///|
/// Sets the visual x position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#setX(float)>
pub fn RecyclerView::set_x(self : RecyclerView, x : Float) -> Unit {
  self.as_view().set_x(x)
}

///|
/// The visual y position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#getY()>
pub fn RecyclerView::y(self : RecyclerView) -> Float {
  self.as_view().y()
}

///|
/// Sets the visual y position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#setY(float)>
pub fn RecyclerView::set_y(self : RecyclerView, y : Float) -> Unit {
  self.as_view().set_y(y)
}

///|
/// The visual z position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#getZ()>
pub fn RecyclerView::z(self : RecyclerView) -> Float {
  self.as_view().z()
}

///|
/// Sets the visual z position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#setZ(float)>
pub fn RecyclerView::set_z(self : RecyclerView, z : Float) -> Unit {
  self.as_view().set_z(z)
}

///|
/// The base elevation of this view relative to its parent, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#getElevation()>
pub fn RecyclerView::elevation(self : RecyclerView) -> Float {
  self.as_view().elevation()
}

///|
/// Sets the base elevation of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#setElevation(float)>
pub fn RecyclerView::set_elevation(
  self : RecyclerView,
  elevation : Float,
) -> Unit {
  self.as_view().set_elevation(elevation)
}

///|
/// The horizontal location of this view relative to its `#getLeft() left` position.
/// Docs: <https://developer.android.com/reference/android/view/View#getTranslationX()>
pub fn RecyclerView::translation_x(self : RecyclerView) -> Float {
  self.as_view().translation_x()
}

///|
/// Sets the horizontal location of this view relative to its `#getLeft() left` position.
/// Docs: <https://developer.android.com/reference/android/view/View#setTranslationX(float)>
pub fn RecyclerView::set_translation_x(
  self : RecyclerView,
  translation_x : Float,
) -> Unit {
  self.as_view().set_translation_x(translation_x)
}

///|
/// The vertical location of this view relative to its `#getTop() top` position.
/// Docs: <https://developer.android.com/reference/android/view/View#getTranslationY()>
pub fn RecyclerView::translation_y(self : RecyclerView) -> Float {
  self.as_view().translation_y()
}

///|
/// Sets the vertical location of this view relative to its `#getTop() top` position.
/// Docs: <https://developer.android.com/reference/android/view/View#setTranslationY(float)>
pub fn RecyclerView::set_translation_y(
  self : RecyclerView,
  translation_y : Float,
) -> Unit {
  self.as_view().set_translation_y(translation_y)
}

///|
/// The depth location of this view relative to its `#getElevation() elevation`.
/// Docs: <https://developer.android.com/reference/android/view/View#getTranslationZ()>
pub fn RecyclerView::translation_z(self : RecyclerView) -> Float {
  self.as_view().translation_z()
}

///|
/// Sets the depth location of this view relative to its `#getElevation() elevation`.
/// Docs: <https://developer.android.com/reference/android/view/View#setTranslationZ(float)>
pub fn RecyclerView::set_translation_z(
  self : RecyclerView,
  translation_z : Float,
) -> Unit {
  self.as_view().set_translation_z(translation_z)
}

///|
/// Changes the transformation matrix on the view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAnimationMatrix(android.graphics.Matrix)>
pub fn[T : @AndroidGraphics.IsMatrix] RecyclerView::set_animation_matrix(
  self : RecyclerView,
  matrix : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_animation_matrix(matrix)
}

///|
/// Return the current transformation matrix of the view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAnimationMatrix()>
pub fn RecyclerView::animation_matrix(
  self : RecyclerView,
) -> @AndroidGraphics.Matrix? raise @JniRuntime.JniError {
  self.as_view().animation_matrix()
}

///|
/// Returns whether the Outline should be used to clip the contents of the View.
/// Docs: <https://developer.android.com/reference/android/view/View#getClipToOutline()>
pub fn RecyclerView::clip_to_outline(self : RecyclerView) -> Bool {
  self.as_view().clip_to_outline()
}

///|
/// Sets whether the View's Outline should be used to clip the contents of the View.
/// Docs: <https://developer.android.com/reference/android/view/View#setClipToOutline(boolean)>
pub fn RecyclerView::set_clip_to_outline(
  self : RecyclerView,
  clip_to_outline : Bool,
) -> Unit {
  self.as_view().set_clip_to_outline(clip_to_outline)
}

///|
/// Sets the `ViewOutlineProvider` of the view, which generates the Outline that defines the shape of the shadow it casts, and enables outline clipping.
/// Docs: <https://developer.android.com/reference/android/view/View#setOutlineProvider(android.view.ViewOutlineProvider)>
pub fn[T : @AndroidView.IsViewOutlineProvider] RecyclerView::set_outline_provider(
  self : RecyclerView,
  provider : T,
) -> Unit {
  self.as_view().set_outline_provider(provider)
}

///|
/// Returns the current `ViewOutlineProvider` of the view, which generates the Outline that defines the shape of the shadow it casts, and enables outline clipping.
/// Docs: <https://developer.android.com/reference/android/view/View#getOutlineProvider()>
pub fn RecyclerView::outline_provider(
  self : RecyclerView,
) -> @AndroidView.ViewOutlineProvider? {
  self.as_view().outline_provider()
}

///|
/// Called to rebuild this View's Outline from its `ViewOutlineProvider outline provider`
/// Docs: <https://developer.android.com/reference/android/view/View#invalidateOutline()>
pub fn RecyclerView::invalidate_outline(self : RecyclerView) -> Unit {
  self.as_view().invalidate_outline()
}

///|
/// Sets the color of the spot shadow that is drawn when the view has a positive Z or elevation value.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setOutlineSpotShadowColor(int)>
pub fn RecyclerView::set_outline_spot_shadow_color(
  self : RecyclerView,
  color : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_outline_spot_shadow_color(color)
}

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getOutlineSpotShadowColor()>
pub fn RecyclerView::outline_spot_shadow_color(
  self : RecyclerView,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().outline_spot_shadow_color()
}

///|
/// Sets the color of the ambient shadow that is drawn when the view has a positive Z or elevation value.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setOutlineAmbientShadowColor(int)>
pub fn RecyclerView::set_outline_ambient_shadow_color(
  self : RecyclerView,
  color : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_outline_ambient_shadow_color(color)
}

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getOutlineAmbientShadowColor()>
pub fn RecyclerView::outline_ambient_shadow_color(
  self : RecyclerView,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().outline_ambient_shadow_color()
}

///|
/// Hit rectangle in parent's coordinates
/// Docs: <https://developer.android.com/reference/android/view/View#getHitRect(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] RecyclerView::get_hit_rect(
  self : RecyclerView,
  out_rect : T,
) -> Unit {
  self.as_view().get_hit_rect(out_rect)
}

///|
/// When a view has focus and the user navigates away from it, the next view is searched for starting from the rectangle filled in by this method.
/// Docs: <https://developer.android.com/reference/android/view/View#getFocusedRect(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] RecyclerView::get_focused_rect(
  self : RecyclerView,
  r : T,
) -> Unit {
  self.as_view().get_focused_rect(r)
}

///|
/// Sets `r` to the coordinates of the non-clipped area of this view in the coordinate space of the view's root view.
/// Docs: <https://developer.android.com/reference/android/view/View#getGlobalVisibleRect(android.graphics.Rect,%20android.graphics.Point)>
pub fn[T0 : @AndroidGraphics.IsRect, T1 : @AndroidGraphics.IsPoint] RecyclerView::get_global_visible_rect_point(
  self : RecyclerView,
  r : T0,
  global_offset : T1,
) -> Bool {
  self.as_view().get_global_visible_rect_point(r, global_offset)
}

///|
/// Sets `r` to the coordinates of the non-clipped area of this view in the coordinate space of the view's root view.
/// Docs: <https://developer.android.com/reference/android/view/View#getGlobalVisibleRect(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] RecyclerView::get_global_visible_rect(
  self : RecyclerView,
  r : T,
) -> Bool {
  self.as_view().get_global_visible_rect(r)
}

///|
/// Sets `r` to the coordinates of the non-clipped area of this view relative to the top left corner of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getLocalVisibleRect(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] RecyclerView::get_local_visible_rect(
  self : RecyclerView,
  r : T,
) -> Bool {
  self.as_view().get_local_visible_rect(r)
}

///|
/// Offset this view's vertical location by the specified number of pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#offsetTopAndBottom(int)>
pub fn RecyclerView::offset_top_and_bottom(
  self : RecyclerView,
  offset : Int32,
) -> Unit {
  self.as_view().offset_top_and_bottom(offset)
}

///|
/// Offset this view's horizontal location by the specified amount of pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#offsetLeftAndRight(int)>
pub fn RecyclerView::offset_left_and_right(
  self : RecyclerView,
  offset : Int32,
) -> Unit {
  self.as_view().offset_left_and_right(offset)
}

///|
/// Get the LayoutParams associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getLayoutParams()>
pub fn RecyclerView::layout_params(
  self : RecyclerView,
) -> @AndroidView.ViewGroup_LayoutParams? {
  self.as_view().layout_params()
}

///|
/// Set the layout parameters associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setLayoutParams(android.view.ViewGroup.LayoutParams)>
pub fn[T : @AndroidView.IsViewGroup_LayoutParams] RecyclerView::set_layout_params(
  self : RecyclerView,
  params : T,
) -> Unit {
  self.as_view().set_layout_params(params)
}

///|
/// Trigger the scrollbars to draw.
/// Docs: <https://developer.android.com/reference/android/view/View#awakenScrollBars()>
pub fn RecyclerView::awaken_scroll_bars(self : RecyclerView) -> Bool {
  self.as_view().awaken_scroll_bars()
}

///|
/// Trigger the scrollbars to draw.
/// Docs: <https://developer.android.com/reference/android/view/View#awakenScrollBars(int)>
pub fn RecyclerView::awaken_scroll_bars_int(
  self : RecyclerView,
  start_delay : Int32,
) -> Bool {
  self.as_view().awaken_scroll_bars_int(start_delay)
}

///|
/// Trigger the scrollbars to draw.
/// Docs: <https://developer.android.com/reference/android/view/View#awakenScrollBars(int,%20boolean)>
pub fn RecyclerView::awaken_scroll_bars_int_bool(
  self : RecyclerView,
  start_delay : Int32,
  invalidate : Bool,
) -> Bool {
  self.as_view().awaken_scroll_bars_int_bool(start_delay, invalidate)
}

///|
/// Mark the area defined by dirty as needing to be drawn.
/// Docs: <https://developer.android.com/reference/android/view/View#invalidate(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] RecyclerView::invalidate_rect(
  self : RecyclerView,
  dirty : T,
) -> Unit {
  self.as_view().invalidate_rect(dirty)
}

///|
/// Mark the area defined by the rect (l,t,r,b) as needing to be drawn.
/// Docs: <https://developer.android.com/reference/android/view/View#invalidate(int,%20int,%20int,%20int)>
pub fn RecyclerView::invalidate_int_int_int_int(
  self : RecyclerView,
  l : Int32,
  t : Int32,
  r : Int32,
  b : Int32,
) -> Unit {
  self.as_view().invalidate_int_int_int_int(l, t, r, b)
}

///|
/// Invalidate the whole view.
/// Docs: <https://developer.android.com/reference/android/view/View#invalidate()>
pub fn RecyclerView::invalidate(self : RecyclerView) -> Unit {
  self.as_view().invalidate()
}

///|
/// Indicates whether this View is opaque.
/// Docs: <https://developer.android.com/reference/android/view/View#isOpaque()>
pub fn RecyclerView::is_opaque(self : RecyclerView) -> Bool {
  self.as_view().is_opaque()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#getHandler()>
pub fn RecyclerView::handler(self : RecyclerView) -> @AndroidOs.Handler? {
  self.as_view().handler()
}

///|
/// Causes the Runnable to be added to the message queue.
/// Docs: <https://developer.android.com/reference/android/view/View#post(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] RecyclerView::post(
  self : RecyclerView,
  action : T,
) -> Bool {
  self.as_view().post(action)
}

///|
/// Causes the Runnable to be added to the message queue, to be run after the specified amount of time elapses.
/// Docs: <https://developer.android.com/reference/android/view/View#postDelayed(java.lang.Runnable,%20long)>
pub fn[T : @JavaLang.IsRunnable] RecyclerView::post_delayed(
  self : RecyclerView,
  action : T,
  delay_millis : Int64,
) -> Bool {
  self.as_view().post_delayed(action, delay_millis)
}

///|
/// Causes the Runnable to execute on the next animation time step.
/// Docs: <https://developer.android.com/reference/android/view/View#postOnAnimation(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] RecyclerView::post_on_animation(
  self : RecyclerView,
  action : T,
) -> Unit {
  self.as_view().post_on_animation(action)
}

///|
/// Causes the Runnable to execute on the next animation time step, after the specified amount of time elapses.
/// Docs: <https://developer.android.com/reference/android/view/View#postOnAnimationDelayed(java.lang.Runnable,%20long)>
pub fn[T : @JavaLang.IsRunnable] RecyclerView::post_on_animation_delayed(
  self : RecyclerView,
  action : T,
  delay_millis : Int64,
) -> Unit {
  self.as_view().post_on_animation_delayed(action, delay_millis)
}

///|
/// Removes the specified Runnable from the message queue.
/// Docs: <https://developer.android.com/reference/android/view/View#removeCallbacks(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] RecyclerView::remove_callbacks(
  self : RecyclerView,
  action : T,
) -> Bool {
  self.as_view().remove_callbacks(action)
}

///|
/// Cause an invalidate to happen on a subsequent cycle through the event loop.
/// Docs: <https://developer.android.com/reference/android/view/View#postInvalidate()>
pub fn RecyclerView::post_invalidate(self : RecyclerView) -> Unit {
  self.as_view().post_invalidate()
}

///|
/// Cause an invalidate of the specified area to happen on a subsequent cycle through the event loop.
/// Docs: <https://developer.android.com/reference/android/view/View#postInvalidate(int,%20int,%20int,%20int)>
pub fn RecyclerView::post_invalidate_int_int_int_int(
  self : RecyclerView,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit {
  self.as_view().post_invalidate_int_int_int_int(left, top, right, bottom)
}

///|
/// Cause an invalidate to happen on a subsequent cycle through the event loop.
/// Docs: <https://developer.android.com/reference/android/view/View#postInvalidateDelayed(long)>
pub fn RecyclerView::post_invalidate_delayed(
  self : RecyclerView,
  delay_milliseconds : Int64,
) -> Unit {
  self.as_view().post_invalidate_delayed(delay_milliseconds)
}

///|
/// Cause an invalidate of the specified area to happen on a subsequent cycle through the event loop.
/// Docs: <https://developer.android.com/reference/android/view/View#postInvalidateDelayed(long,%20int,%20int,%20int,%20int)>
pub fn RecyclerView::post_invalidate_delayed_int_int_int_int(
  self : RecyclerView,
  delay_milliseconds : Int64,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit {
  self
  .as_view()
  .post_invalidate_delayed_int_int_int_int(
    delay_milliseconds, left, top, right, bottom,
  )
}

///|
/// Cause an invalidate to happen on the next animation time step, typically the next display frame.
/// Docs: <https://developer.android.com/reference/android/view/View#postInvalidateOnAnimation()>
pub fn RecyclerView::post_invalidate_on_animation(self : RecyclerView) -> Unit {
  self.as_view().post_invalidate_on_animation()
}

///|
/// Cause an invalidate of the specified area to happen on the next animation time step, typically the next display frame.
/// Docs: <https://developer.android.com/reference/android/view/View#postInvalidateOnAnimation(int,%20int,%20int,%20int)>
pub fn RecyclerView::post_invalidate_on_animation_int_int_int_int(
  self : RecyclerView,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit {
  self
  .as_view()
  .post_invalidate_on_animation_int_int_int_int(left, top, right, bottom)
}

///|
/// Called by a parent to request that a child update its values for mScrollX and mScrollY if necessary.
/// Docs: <https://developer.android.com/reference/android/view/View#computeScroll()>
pub fn RecyclerView::compute_scroll(self : RecyclerView) -> Unit {
  self.as_view().compute_scroll()
}

///|
/// Indicate whether the horizontal edges are faded when the view is scrolled horizontally.
/// Docs: <https://developer.android.com/reference/android/view/View#isHorizontalFadingEdgeEnabled()>
pub fn RecyclerView::is_horizontal_fading_edge_enabled(
  self : RecyclerView,
) -> Bool {
  self.as_view().is_horizontal_fading_edge_enabled()
}

///|
/// Define whether the horizontal edges should be faded when this view is scrolled horizontally.
/// Docs: <https://developer.android.com/reference/android/view/View#setHorizontalFadingEdgeEnabled(boolean)>
pub fn RecyclerView::set_horizontal_fading_edge_enabled(
  self : RecyclerView,
  horizontal_fading_edge_enabled : Bool,
) -> Unit {
  self
  .as_view()
  .set_horizontal_fading_edge_enabled(horizontal_fading_edge_enabled)
}

///|
/// Indicate whether the vertical edges are faded when the view is scrolled horizontally.
/// Docs: <https://developer.android.com/reference/android/view/View#isVerticalFadingEdgeEnabled()>
pub fn RecyclerView::is_vertical_fading_edge_enabled(
  self : RecyclerView,
) -> Bool {
  self.as_view().is_vertical_fading_edge_enabled()
}

///|
/// Define whether the vertical edges should be faded when this view is scrolled vertically.
/// Docs: <https://developer.android.com/reference/android/view/View#setVerticalFadingEdgeEnabled(boolean)>
pub fn RecyclerView::set_vertical_fading_edge_enabled(
  self : RecyclerView,
  vertical_fading_edge_enabled : Bool,
) -> Unit {
  self.as_view().set_vertical_fading_edge_enabled(vertical_fading_edge_enabled)
}

///|
/// Returns the strength, or intensity, of the top faded edge.
/// Docs: <https://developer.android.com/reference/android/view/View#getTopFadingEdgeStrength()>
pub fn RecyclerView::top_fading_edge_strength(self : RecyclerView) -> Float {
  self.as_view().top_fading_edge_strength()
}

///|
/// Returns the strength, or intensity, of the bottom faded edge.
/// Docs: <https://developer.android.com/reference/android/view/View#getBottomFadingEdgeStrength()>
pub fn RecyclerView::bottom_fading_edge_strength(self : RecyclerView) -> Float {
  self.as_view().bottom_fading_edge_strength()
}

///|
/// Returns the strength, or intensity, of the left faded edge.
/// Docs: <https://developer.android.com/reference/android/view/View#getLeftFadingEdgeStrength()>
pub fn RecyclerView::left_fading_edge_strength(self : RecyclerView) -> Float {
  self.as_view().left_fading_edge_strength()
}

///|
/// Returns the strength, or intensity, of the right faded edge.
/// Docs: <https://developer.android.com/reference/android/view/View#getRightFadingEdgeStrength()>
pub fn RecyclerView::right_fading_edge_strength(self : RecyclerView) -> Float {
  self.as_view().right_fading_edge_strength()
}

///|
/// Indicate whether the horizontal scrollbar should be drawn or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isHorizontalScrollBarEnabled()>
pub fn RecyclerView::is_horizontal_scroll_bar_enabled(
  self : RecyclerView,
) -> Bool {
  self.as_view().is_horizontal_scroll_bar_enabled()
}

///|
/// Define whether the horizontal scrollbar should be drawn or not.
/// Docs: <https://developer.android.com/reference/android/view/View#setHorizontalScrollBarEnabled(boolean)>
pub fn RecyclerView::set_horizontal_scroll_bar_enabled(
  self : RecyclerView,
  horizontal_scroll_bar_enabled : Bool,
) -> Unit {
  self
  .as_view()
  .set_horizontal_scroll_bar_enabled(horizontal_scroll_bar_enabled)
}

///|
/// Indicate whether the vertical scrollbar should be drawn or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isVerticalScrollBarEnabled()>
pub fn RecyclerView::is_vertical_scroll_bar_enabled(
  self : RecyclerView,
) -> Bool {
  self.as_view().is_vertical_scroll_bar_enabled()
}

///|
/// Define whether the vertical scrollbar should be drawn or not.
/// Docs: <https://developer.android.com/reference/android/view/View#setVerticalScrollBarEnabled(boolean)>
pub fn RecyclerView::set_vertical_scroll_bar_enabled(
  self : RecyclerView,
  vertical_scroll_bar_enabled : Bool,
) -> Unit {
  self.as_view().set_vertical_scroll_bar_enabled(vertical_scroll_bar_enabled)
}

///|
/// Define whether scrollbars will fade when the view is not scrolling.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollbarFadingEnabled(boolean)>
pub fn RecyclerView::set_scrollbar_fading_enabled(
  self : RecyclerView,
  fade_scrollbars : Bool,
) -> Unit {
  self.as_view().set_scrollbar_fading_enabled(fade_scrollbars)
}

///|
/// Returns true if scrollbars will fade when this view is not scrolling
/// Docs: <https://developer.android.com/reference/android/view/View#isScrollbarFadingEnabled()>
pub fn RecyclerView::is_scrollbar_fading_enabled(self : RecyclerView) -> Bool {
  self.as_view().is_scrollbar_fading_enabled()
}

///|
/// Returns the delay before scrollbars fade.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollBarDefaultDelayBeforeFade()>
pub fn RecyclerView::scroll_bar_default_delay_before_fade(
  self : RecyclerView,
) -> Int32 {
  self.as_view().scroll_bar_default_delay_before_fade()
}

///|
/// Define the delay before scrollbars fade.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollBarDefaultDelayBeforeFade(int)>
pub fn RecyclerView::set_scroll_bar_default_delay_before_fade(
  self : RecyclerView,
  scroll_bar_default_delay_before_fade : Int32,
) -> Unit {
  self
  .as_view()
  .set_scroll_bar_default_delay_before_fade(
    scroll_bar_default_delay_before_fade,
  )
}

///|
/// Returns the scrollbar fade duration.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollBarFadeDuration()>
pub fn RecyclerView::scroll_bar_fade_duration(self : RecyclerView) -> Int32 {
  self.as_view().scroll_bar_fade_duration()
}

///|
/// Define the scrollbar fade duration.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollBarFadeDuration(int)>
pub fn RecyclerView::set_scroll_bar_fade_duration(
  self : RecyclerView,
  scroll_bar_fade_duration : Int32,
) -> Unit {
  self.as_view().set_scroll_bar_fade_duration(scroll_bar_fade_duration)
}

///|
/// Returns the scrollbar size.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollBarSize()>
pub fn RecyclerView::scroll_bar_size(self : RecyclerView) -> Int32 {
  self.as_view().scroll_bar_size()
}

///|
/// Define the scrollbar size.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollBarSize(int)>
pub fn RecyclerView::set_scroll_bar_size(
  self : RecyclerView,
  scroll_bar_size : Int32,
) -> Unit {
  self.as_view().set_scroll_bar_size(scroll_bar_size)
}

///|
/// Specify the style of the scrollbars.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollBarStyle(int)>
pub fn RecyclerView::set_scroll_bar_style(
  self : RecyclerView,
  style : Int32,
) -> Unit {
  self.as_view().set_scroll_bar_style(style)
}

///|
/// Returns the current scrollbar style.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollBarStyle()>
pub fn RecyclerView::scroll_bar_style(self : RecyclerView) -> Int32 {
  self.as_view().scroll_bar_style()
}

///|
/// Check if this view can be scrolled horizontally in a certain direction.
/// Docs: <https://developer.android.com/reference/android/view/View#canScrollHorizontally(int)>
pub fn RecyclerView::can_scroll_horizontally(
  self : RecyclerView,
  direction : Int32,
) -> Bool {
  self.as_view().can_scroll_horizontally(direction)
}

///|
/// Check if this view can be scrolled vertically in a certain direction.
/// Docs: <https://developer.android.com/reference/android/view/View#canScrollVertically(int)>
pub fn RecyclerView::can_scroll_vertically(
  self : RecyclerView,
  direction : Int32,
) -> Bool {
  self.as_view().can_scroll_vertically(direction)
}

///|
/// Request the drawing of the horizontal and the vertical scrollbar.
/// Docs: <https://developer.android.com/reference/android/view/View#onDrawScrollBars(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] RecyclerView::on_draw_scroll_bars(
  self : RecyclerView,
  canvas : T,
) -> Unit {
  self.as_view().on_draw_scroll_bars(canvas)
}

///|
/// This method is called whenever the state of the screen this view is attached to changes.
/// Docs: <https://developer.android.com/reference/android/view/View#onScreenStateChanged(int)>
pub fn RecyclerView::on_screen_state_changed(
  self : RecyclerView,
  screen_state : Int32,
) -> Unit {
  self.as_view().on_screen_state_changed(screen_state)
}

///|
/// Called when any RTL property (layout direction or text direction or text alignment) has been changed.
/// Docs: <https://developer.android.com/reference/android/view/View#onRtlPropertiesChanged(int)>
pub fn RecyclerView::on_rtl_properties_changed(
  self : RecyclerView,
  layout_direction : Int32,
) -> Unit {
  self.as_view().on_rtl_properties_changed(layout_direction)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowAttachCount()>
pub fn RecyclerView::window_attach_count(self : RecyclerView) -> Int32 {
  self.as_view().window_attach_count()
}

///|
/// Retrieve a unique token identifying the window this view is attached to.
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowToken()>
pub fn RecyclerView::window_token(self : RecyclerView) -> @AndroidOs.IBinder? {
  self.as_view().window_token()
}

///|
/// Retrieve the `WindowId` for the window this view is currently attached to.
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowId()>
pub fn RecyclerView::window_id(self : RecyclerView) -> @AndroidView.WindowId? {
  self.as_view().window_id()
}

///|
/// Retrieve a unique token identifying the top-level "real" window of the window that this view is attached to.
/// Docs: <https://developer.android.com/reference/android/view/View#getApplicationWindowToken()>
pub fn RecyclerView::application_window_token(
  self : RecyclerView,
) -> @AndroidOs.IBinder? {
  self.as_view().application_window_token()
}

///|
/// Gets the logical display to which the view's window has been attached.
/// Docs: <https://developer.android.com/reference/android/view/View#getDisplay()>
pub fn RecyclerView::display(self : RecyclerView) -> @AndroidView.Display? {
  self.as_view().display()
}

///|
/// Cancel any deferred high-level input events that were previously posted to the event queue.
/// Docs: <https://developer.android.com/reference/android/view/View#cancelPendingInputEvents()>
pub fn RecyclerView::cancel_pending_input_events(self : RecyclerView) -> Unit {
  self.as_view().cancel_pending_input_events()
}

///|
/// Called as the result of a call to `#cancelPendingInputEvents()` on this view or a parent view.
/// Docs: <https://developer.android.com/reference/android/view/View#onCancelPendingInputEvents()>
pub fn RecyclerView::on_cancel_pending_input_events(
  self : RecyclerView,
) -> Unit {
  self.as_view().on_cancel_pending_input_events()
}

///|
/// Store this view hierarchy's frozen state into the given container.
/// signature: (Landroid/util/SparseArray<Landroid/os/Parcelable;>;)V
/// Docs: <https://developer.android.com/reference/android/view/View#saveHierarchyState(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] RecyclerView::save_hierarchy_state(
  self : RecyclerView,
  container : T,
) -> Unit {
  self.as_view().save_hierarchy_state(container)
}

///|
/// Restore this view hierarchy's frozen state from the given container.
/// signature: (Landroid/util/SparseArray<Landroid/os/Parcelable;>;)V
/// Docs: <https://developer.android.com/reference/android/view/View#restoreHierarchyState(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] RecyclerView::restore_hierarchy_state(
  self : RecyclerView,
  container : T,
) -> Unit {
  self.as_view().restore_hierarchy_state(container)
}

///|
/// Return the time at which the drawing of the view hierarchy started.
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingTime()>
pub fn RecyclerView::drawing_time(self : RecyclerView) -> Int64 {
  self.as_view().drawing_time()
}

///|
/// Enables or disables the duplication of the parent's state into this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setDuplicateParentStateEnabled(boolean)>
pub fn RecyclerView::set_duplicate_parent_state_enabled(
  self : RecyclerView,
  enabled : Bool,
) -> Unit {
  self.as_view().set_duplicate_parent_state_enabled(enabled)
}

///|
/// Indicates whether this duplicates its drawable state from its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#isDuplicateParentStateEnabled()>
pub fn RecyclerView::is_duplicate_parent_state_enabled(
  self : RecyclerView,
) -> Bool {
  self.as_view().is_duplicate_parent_state_enabled()
}

///|
/// Specifies the type of layer backing this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setLayerType(int,%20android.graphics.Paint)>
pub fn[T : @AndroidGraphics.IsPaint] RecyclerView::set_layer_type(
  self : RecyclerView,
  layer_type : Int32,
  paint : T?,
) -> Unit {
  self.as_view().set_layer_type(layer_type, paint)
}

///|
/// Configure the `android.graphics.RenderEffect` to apply to this View.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setRenderEffect(android.graphics.RenderEffect)>
pub fn[T : @AndroidGraphics.IsRenderEffect] RecyclerView::set_render_effect(
  self : RecyclerView,
  render_effect : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_render_effect(render_effect)
}

///|
/// Updates the `Paint` object used with the current layer (used only if the current layer type is not set to `#LAYER_TYPE_NONE`).
/// Docs: <https://developer.android.com/reference/android/view/View#setLayerPaint(android.graphics.Paint)>
pub fn[T : @AndroidGraphics.IsPaint] RecyclerView::set_layer_paint(
  self : RecyclerView,
  paint : T?,
) -> Unit {
  self.as_view().set_layer_paint(paint)
}

///|
/// Indicates what type of layer is currently associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getLayerType()>
pub fn RecyclerView::layer_type(self : RecyclerView) -> Int32 {
  self.as_view().layer_type()
}

///|
/// Forces this view's layer to be created and this view to be rendered into its layer.
/// Docs: <https://developer.android.com/reference/android/view/View#buildLayer()>
pub fn RecyclerView::build_layer(self : RecyclerView) -> Unit {
  self.as_view().build_layer()
}

///|
/// Enables or disables the drawing cache.
/// Docs: <https://developer.android.com/reference/android/view/View#setDrawingCacheEnabled(boolean)>
pub fn RecyclerView::set_drawing_cache_enabled(
  self : RecyclerView,
  enabled : Bool,
) -> Unit {
  self.as_view().set_drawing_cache_enabled(enabled)
}

///|
/// Indicates whether the drawing cache is enabled for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isDrawingCacheEnabled()>
pub fn RecyclerView::is_drawing_cache_enabled(self : RecyclerView) -> Bool {
  self.as_view().is_drawing_cache_enabled()
}

///|
/// Calling this method is equivalent to calling getDrawingCache(false).
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingCache()>
pub fn RecyclerView::drawing_cache(
  self : RecyclerView,
) -> @AndroidGraphics.Bitmap? {
  self.as_view().drawing_cache()
}

///|
/// Returns the bitmap in which this view drawing is cached.
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingCache(boolean)>
pub fn RecyclerView::get_drawing_cache(
  self : RecyclerView,
  auto_scale : Bool,
) -> @AndroidGraphics.Bitmap? {
  self.as_view().get_drawing_cache(auto_scale)
}

///|
/// Frees the resources used by the drawing cache.
/// Docs: <https://developer.android.com/reference/android/view/View#destroyDrawingCache()>
pub fn RecyclerView::destroy_drawing_cache(self : RecyclerView) -> Unit {
  self.as_view().destroy_drawing_cache()
}

///|
/// Setting a solid background color for the drawing cache's bitmaps will improve performance and memory usage.
/// Docs: <https://developer.android.com/reference/android/view/View#setDrawingCacheBackgroundColor(int)>
pub fn RecyclerView::set_drawing_cache_background_color(
  self : RecyclerView,
  color : Int32,
) -> Unit {
  self.as_view().set_drawing_cache_background_color(color)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingCacheBackgroundColor()>
pub fn RecyclerView::drawing_cache_background_color(
  self : RecyclerView,
) -> Int32 {
  self.as_view().drawing_cache_background_color()
}

///|
/// Calling this method is equivalent to calling buildDrawingCache(false).
/// Docs: <https://developer.android.com/reference/android/view/View#buildDrawingCache()>
pub fn RecyclerView::build_drawing_cache(self : RecyclerView) -> Unit {
  self.as_view().build_drawing_cache()
}

///|
/// Forces the drawing cache to be built if the drawing cache is invalid.
/// Docs: <https://developer.android.com/reference/android/view/View#buildDrawingCache(boolean)>
pub fn RecyclerView::build_drawing_cache_bool(
  self : RecyclerView,
  auto_scale : Bool,
) -> Unit {
  self.as_view().build_drawing_cache_bool(auto_scale)
}

///|
/// Indicates whether this View is currently in edit mode.
/// Docs: <https://developer.android.com/reference/android/view/View#isInEditMode()>
pub fn RecyclerView::is_in_edit_mode(self : RecyclerView) -> Bool {
  self.as_view().is_in_edit_mode()
}

///|
/// If the View draws content inside its padding and enables fading edges, it needs to support padding offsets.
/// Docs: <https://developer.android.com/reference/android/view/View#isPaddingOffsetRequired()>
pub fn RecyclerView::is_padding_offset_required(self : RecyclerView) -> Bool {
  self.as_view().is_padding_offset_required()
}

///|
/// Amount by which to extend the left fading region.
/// Docs: <https://developer.android.com/reference/android/view/View#getLeftPaddingOffset()>
pub fn RecyclerView::left_padding_offset(self : RecyclerView) -> Int32 {
  self.as_view().left_padding_offset()
}

///|
/// Amount by which to extend the right fading region.
/// Docs: <https://developer.android.com/reference/android/view/View#getRightPaddingOffset()>
pub fn RecyclerView::right_padding_offset(self : RecyclerView) -> Int32 {
  self.as_view().right_padding_offset()
}

///|
/// Amount by which to extend the top fading region.
/// Docs: <https://developer.android.com/reference/android/view/View#getTopPaddingOffset()>
pub fn RecyclerView::top_padding_offset(self : RecyclerView) -> Int32 {
  self.as_view().top_padding_offset()
}

///|
/// Amount by which to extend the bottom fading region.
/// Docs: <https://developer.android.com/reference/android/view/View#getBottomPaddingOffset()>
pub fn RecyclerView::bottom_padding_offset(self : RecyclerView) -> Int32 {
  self.as_view().bottom_padding_offset()
}

///|
/// Indicates whether this view is attached to a hardware accelerated window or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isHardwareAccelerated()>
pub fn RecyclerView::is_hardware_accelerated(self : RecyclerView) -> Bool {
  self.as_view().is_hardware_accelerated()
}

///|
/// Sets a rectangular area on this view to which the view will be clipped when it is drawn.
/// Docs: <https://developer.android.com/reference/android/view/View#setClipBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] RecyclerView::set_clip_bounds(
  self : RecyclerView,
  clip_bounds : T,
) -> Unit {
  self.as_view().set_clip_bounds(clip_bounds)
}

///|
/// Returns a copy of the current `#setClipBounds(Rect) clipBounds`.
/// Docs: <https://developer.android.com/reference/android/view/View#getClipBounds()>
pub fn RecyclerView::clip_bounds(self : RecyclerView) -> @AndroidGraphics.Rect? {
  self.as_view().clip_bounds()
}

///|
/// Populates an output rectangle with the clip bounds of the view, returning `true` if successful or `false` if the view's clip bounds are `null`.
/// Docs: <https://developer.android.com/reference/android/view/View#getClipBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] RecyclerView::get_clip_bounds(
  self : RecyclerView,
  out_rect : T,
) -> Bool {
  self.as_view().get_clip_bounds(out_rect)
}

///|
/// Override this if your view is known to always be drawn on top of a solid color background, and needs to draw fading edges.
/// Docs: <https://developer.android.com/reference/android/view/View#getSolidColor()>
pub fn RecyclerView::solid_color(self : RecyclerView) -> Int32 {
  self.as_view().solid_color()
}

///|
/// Assign a size and position to this view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setLeftTopRightBottom(int,%20int,%20int,%20int)>
pub fn RecyclerView::set_left_top_right_bottom(
  self : RecyclerView,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_left_top_right_bottom(left, top, right, bottom)
}

///|
/// Finalize inflating a view from XML.
/// Docs: <https://developer.android.com/reference/android/view/View#onFinishInflate()>
pub fn RecyclerView::on_finish_inflate(self : RecyclerView) -> Unit {
  self.as_view().on_finish_inflate()
}

///|
/// Returns the resources associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getResources()>
pub fn RecyclerView::resources(
  self : RecyclerView,
) -> @AndroidContentRes.Resources {
  self.as_view().resources()
}

///|
/// Invalidates the specified Drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#invalidateDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] RecyclerView::invalidate_drawable(
  self : RecyclerView,
  drawable : T,
) -> Unit {
  self.as_view().invalidate_drawable(drawable)
}

///|
/// Schedules an action on a drawable to occur at a specified time.
/// Docs: <https://developer.android.com/reference/android/view/View#scheduleDrawable(android.graphics.drawable.Drawable,%20java.lang.Runnable,%20long)>
pub fn[T0 : @AndroidGraphicsDrawable.IsDrawable, T1 : @JavaLang.IsRunnable] RecyclerView::schedule_drawable(
  self : RecyclerView,
  who : T0,
  what : T1,
  when : Int64,
) -> Unit {
  self.as_view().schedule_drawable(who, what, when)
}

///|
/// Cancels a scheduled action on a drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#unscheduleDrawable(android.graphics.drawable.Drawable,%20java.lang.Runnable)>
pub fn[T0 : @AndroidGraphicsDrawable.IsDrawable, T1 : @JavaLang.IsRunnable] RecyclerView::unschedule_drawable_runnable(
  self : RecyclerView,
  who : T0,
  what : T1,
) -> Unit {
  self.as_view().unschedule_drawable_runnable(who, what)
}

///|
/// Unschedule any events associated with the given Drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#unscheduleDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] RecyclerView::unschedule_drawable(
  self : RecyclerView,
  who : T,
) -> Unit {
  self.as_view().unschedule_drawable(who)
}

///|
/// If your view subclass is displaying its own Drawable objects, it should override this function and return true for any Drawable it is displaying.
/// Docs: <https://developer.android.com/reference/android/view/View#verifyDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] RecyclerView::verify_drawable(
  self : RecyclerView,
  who : T,
) -> Bool {
  self.as_view().verify_drawable(who)
}

///|
/// This function is called whenever the view hotspot changes and needs to be propagated to drawables or child views managed by the view.
/// Docs: <https://developer.android.com/reference/android/view/View#drawableHotspotChanged(float,%20float)>
pub fn RecyclerView::drawable_hotspot_changed(
  self : RecyclerView,
  x : Float,
  y : Float,
) -> Unit {
  self.as_view().drawable_hotspot_changed(x, y)
}

///|
/// Call this to force a view to update its drawable state.
/// Docs: <https://developer.android.com/reference/android/view/View#refreshDrawableState()>
pub fn RecyclerView::refresh_drawable_state(self : RecyclerView) -> Unit {
  self.as_view().refresh_drawable_state()
}

///|
/// Return an array of resource IDs of the drawable states representing the current state of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawableState()>
pub fn RecyclerView::drawable_state(
  self : RecyclerView,
) -> @JniRuntime.JIntArray? {
  self.as_view().drawable_state()
}

///|
/// Sets the background color for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setBackgroundColor(int)>
pub fn RecyclerView::set_background_color(
  self : RecyclerView,
  color : Int32,
) -> Unit {
  self.as_view().set_background_color(color)
}

///|
/// Set the background to a given resource.
/// Docs: <https://developer.android.com/reference/android/view/View#setBackgroundResource(int)>
pub fn RecyclerView::set_background_resource(
  self : RecyclerView,
  resid : Int32,
) -> Unit {
  self.as_view().set_background_resource(resid)
}

///|
/// Set the background to a given Drawable, or remove the background.
/// Docs: <https://developer.android.com/reference/android/view/View#setBackground(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] RecyclerView::set_background(
  self : RecyclerView,
  background : T,
) -> Unit {
  self.as_view().set_background(background)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#setBackgroundDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] RecyclerView::set_background_drawable(
  self : RecyclerView,
  background : T,
) -> Unit {
  self.as_view().set_background_drawable(background)
}

///|
/// Gets the background drawable
/// Docs: <https://developer.android.com/reference/android/view/View#getBackground()>
pub fn RecyclerView::background(
  self : RecyclerView,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_view().background()
}

///|
/// Applies a tint to the background drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#setBackgroundTintList(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] RecyclerView::set_background_tint_list(
  self : RecyclerView,
  tint : T?,
) -> Unit {
  self.as_view().set_background_tint_list(tint)
}

///|
/// Return the tint applied to the background drawable, if specified.
/// Docs: <https://developer.android.com/reference/android/view/View#getBackgroundTintList()>
pub fn RecyclerView::background_tint_list(
  self : RecyclerView,
) -> @AndroidContentRes.ColorStateList? {
  self.as_view().background_tint_list()
}

///|
/// Specifies the blending mode used to apply the tint specified by `#setBackgroundTintList(ColorStateList)`} to the background drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#setBackgroundTintMode(android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] RecyclerView::set_background_tint_mode(
  self : RecyclerView,
  tint_mode : T?,
) -> Unit {
  self.as_view().set_background_tint_mode(tint_mode)
}

///|
/// Specifies the blending mode used to apply the tint specified by `#setBackgroundTintList(ColorStateList)`} to the background drawable.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setBackgroundTintBlendMode(android.graphics.BlendMode)>
pub fn[T : @AndroidGraphics.IsBlendMode] RecyclerView::set_background_tint_blend_mode(
  self : RecyclerView,
  blend_mode : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_background_tint_blend_mode(blend_mode)
}

///|
/// Return the blending mode used to apply the tint to the background drawable, if specified.
/// Docs: <https://developer.android.com/reference/android/view/View#getBackgroundTintMode()>
pub fn RecyclerView::background_tint_mode(
  self : RecyclerView,
) -> @AndroidGraphics.PorterDuff_Mode? {
  self.as_view().background_tint_mode()
}

///|
/// Return the blending mode used to apply the tint to the background drawable, if specified.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getBackgroundTintBlendMode()>
pub fn RecyclerView::background_tint_blend_mode(
  self : RecyclerView,
) -> @AndroidGraphics.BlendMode? raise @JniRuntime.JniError {
  self.as_view().background_tint_blend_mode()
}

///|
/// Returns the drawable used as the foreground of this View.
/// Docs: <https://developer.android.com/reference/android/view/View#getForeground()>
pub fn RecyclerView::foreground(
  self : RecyclerView,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_view().foreground()
}

///|
/// Supply a Drawable that is to be rendered on top of all of the content in the view.
/// Docs: <https://developer.android.com/reference/android/view/View#setForeground(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] RecyclerView::set_foreground(
  self : RecyclerView,
  foreground : T,
) -> Unit {
  self.as_view().set_foreground(foreground)
}

///|
/// Describes how the foreground is positioned.
/// Docs: <https://developer.android.com/reference/android/view/View#getForegroundGravity()>
pub fn RecyclerView::foreground_gravity(self : RecyclerView) -> Int32 {
  self.as_view().foreground_gravity()
}

///|
/// Describes how the foreground is positioned.
/// Docs: <https://developer.android.com/reference/android/view/View#setForegroundGravity(int)>
pub fn RecyclerView::set_foreground_gravity(
  self : RecyclerView,
  gravity : Int32,
) -> Unit {
  self.as_view().set_foreground_gravity(gravity)
}

///|
/// Applies a tint to the foreground drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#setForegroundTintList(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] RecyclerView::set_foreground_tint_list(
  self : RecyclerView,
  tint : T?,
) -> Unit {
  self.as_view().set_foreground_tint_list(tint)
}

///|
/// Return the tint applied to the foreground drawable, if specified.
/// Docs: <https://developer.android.com/reference/android/view/View#getForegroundTintList()>
pub fn RecyclerView::foreground_tint_list(
  self : RecyclerView,
) -> @AndroidContentRes.ColorStateList? {
  self.as_view().foreground_tint_list()
}

///|
/// Specifies the blending mode used to apply the tint specified by `#setForegroundTintList(ColorStateList)`} to the background drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#setForegroundTintMode(android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] RecyclerView::set_foreground_tint_mode(
  self : RecyclerView,
  tint_mode : T?,
) -> Unit {
  self.as_view().set_foreground_tint_mode(tint_mode)
}

///|
/// Specifies the blending mode used to apply the tint specified by `#setForegroundTintList(ColorStateList)`} to the background drawable.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setForegroundTintBlendMode(android.graphics.BlendMode)>
pub fn[T : @AndroidGraphics.IsBlendMode] RecyclerView::set_foreground_tint_blend_mode(
  self : RecyclerView,
  blend_mode : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_foreground_tint_blend_mode(blend_mode)
}

///|
/// Return the blending mode used to apply the tint to the foreground drawable, if specified.
/// Docs: <https://developer.android.com/reference/android/view/View#getForegroundTintMode()>
pub fn RecyclerView::foreground_tint_mode(
  self : RecyclerView,
) -> @AndroidGraphics.PorterDuff_Mode? {
  self.as_view().foreground_tint_mode()
}

///|
/// Return the blending mode used to apply the tint to the foreground drawable, if specified.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getForegroundTintBlendMode()>
pub fn RecyclerView::foreground_tint_blend_mode(
  self : RecyclerView,
) -> @AndroidGraphics.BlendMode? raise @JniRuntime.JniError {
  self.as_view().foreground_tint_blend_mode()
}

///|
/// Draw any foreground content for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#onDrawForeground(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] RecyclerView::on_draw_foreground(
  self : RecyclerView,
  canvas : T,
) -> Unit {
  self.as_view().on_draw_foreground(canvas)
}

///|
/// Sets the padding. The view may add on the space required to display the scrollbars, depending on the style and visibility of the scrollbars.
/// Docs: <https://developer.android.com/reference/android/view/View#setPadding(int,%20int,%20int,%20int)>
pub fn RecyclerView::set_padding(
  self : RecyclerView,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit {
  self.as_view().set_padding(left, top, right, bottom)
}

///|
/// Sets the relative padding.
/// Docs: <https://developer.android.com/reference/android/view/View#setPaddingRelative(int,%20int,%20int,%20int)>
pub fn RecyclerView::set_padding_relative(
  self : RecyclerView,
  start : Int32,
  top : Int32,
  end : Int32,
  bottom : Int32,
) -> Unit {
  self.as_view().set_padding_relative(start, top, end, bottom)
}

///|
/// A `View` can be inflated from an XML layout.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getSourceLayoutResId()>
pub fn RecyclerView::source_layout_res_id(
  self : RecyclerView,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().source_layout_res_id()
}

///|
/// Returns the top padding of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingTop()>
pub fn RecyclerView::padding_top(self : RecyclerView) -> Int32 {
  self.as_view().padding_top()
}

///|
/// Returns the bottom padding of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingBottom()>
pub fn RecyclerView::padding_bottom(self : RecyclerView) -> Int32 {
  self.as_view().padding_bottom()
}

///|
/// Returns the left padding of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingLeft()>
pub fn RecyclerView::padding_left(self : RecyclerView) -> Int32 {
  self.as_view().padding_left()
}

///|
/// Returns the start padding of this view depending on its resolved layout direction.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingStart()>
pub fn RecyclerView::padding_start(self : RecyclerView) -> Int32 {
  self.as_view().padding_start()
}

///|
/// Returns the right padding of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingRight()>
pub fn RecyclerView::padding_right(self : RecyclerView) -> Int32 {
  self.as_view().padding_right()
}

///|
/// Returns the end padding of this view depending on its resolved layout direction.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingEnd()>
pub fn RecyclerView::padding_end(self : RecyclerView) -> Int32 {
  self.as_view().padding_end()
}

///|
/// Return if the padding has been set through relative values `#setPaddingRelative(int, int, int, int)` or through
/// Docs: <https://developer.android.com/reference/android/view/View#isPaddingRelative()>
pub fn RecyclerView::is_padding_relative(self : RecyclerView) -> Bool {
  self.as_view().is_padding_relative()
}

///|
/// Changes the selection state of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setSelected(boolean)>
pub fn RecyclerView::set_selected(self : RecyclerView, selected : Bool) -> Unit {
  self.as_view().set_selected(selected)
}

///|
/// Indicates the selection state of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isSelected()>
pub fn RecyclerView::is_selected(self : RecyclerView) -> Bool {
  self.as_view().is_selected()
}

///|
/// Changes the activated state of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setActivated(boolean)>
pub fn RecyclerView::set_activated(
  self : RecyclerView,
  activated : Bool,
) -> Unit {
  self.as_view().set_activated(activated)
}

///|
/// Indicates the activation state of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isActivated()>
pub fn RecyclerView::is_activated(self : RecyclerView) -> Bool {
  self.as_view().is_activated()
}

///|
/// Returns the ViewTreeObserver for this view's hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#getViewTreeObserver()>
pub fn RecyclerView::view_tree_observer(
  self : RecyclerView,
) -> @AndroidView.ViewTreeObserver? {
  self.as_view().view_tree_observer()
}

///|
/// Finds the topmost view in the current view hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#getRootView()>
pub fn RecyclerView::root_view(self : RecyclerView) -> @AndroidView.View? {
  self.as_view().root_view()
}

///|
/// Modifies the input matrix such that it maps view-local coordinates to on-screen coordinates.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#transformMatrixToGlobal(android.graphics.Matrix)>
pub fn[T : @AndroidGraphics.IsMatrix] RecyclerView::transform_matrix_to_global(
  self : RecyclerView,
  matrix : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().transform_matrix_to_global(matrix)
}

///|
/// Modifies the input matrix such that it maps on-screen coordinates to view-local coordinates.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#transformMatrixToLocal(android.graphics.Matrix)>
pub fn[T : @AndroidGraphics.IsMatrix] RecyclerView::transform_matrix_to_local(
  self : RecyclerView,
  matrix : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().transform_matrix_to_local(matrix)
}

///|
/// Gets the coordinates of this view in the coordinate space of the device screen, irrespective of system decorations and whether the system is in multi-window mode.
/// Docs: <https://developer.android.com/reference/android/view/View#getLocationOnScreen(int[])>
pub fn RecyclerView::get_location_on_screen(
  self : RecyclerView,
  out_location : @JniRuntime.JIntArray,
) -> Unit {
  self.as_view().get_location_on_screen(out_location)
}

///|
/// Gets the coordinates of this view in the coordinate space of the window that contains the view, irrespective of system decorations.
/// Docs: <https://developer.android.com/reference/android/view/View#getLocationInWindow(int[])>
pub fn RecyclerView::get_location_in_window(
  self : RecyclerView,
  out_location : @JniRuntime.JIntArray,
) -> Unit {
  self.as_view().get_location_in_window(out_location)
}

///|
/// Finds the first descendant view with the given ID, the view itself if the ID matches `#getId()`, or `null` if the ID is invalid (< 0) or there is no matching view in the hierarchy.
/// signature: <T:Landroid/view/View;>(I)TT;
/// Docs: <https://developer.android.com/reference/android/view/View#findViewById(int)>
pub fn RecyclerView::find_view_by_id(
  self : RecyclerView,
  id : Int32,
) -> @AndroidView.View? {
  self.as_view().find_view_by_id(id)
}

///|
/// Finds the first descendant view with the given ID, the view itself if the ID matches `#getId()`, or throws an IllegalArgumentException if the ID is invalid or there is no matching view
/// signature: <T:Landroid/view/View;>(I)TT;
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#requireViewById(int)>
pub fn RecyclerView::require_view_by_id(
  self : RecyclerView,
  id : Int32,
) -> @AndroidView.View raise @JniRuntime.JniError {
  self.as_view().require_view_by_id(id)
}

///|
/// Look for a child view with the given tag.
/// signature: <T:Landroid/view/View;>(Ljava/lang/Object;)TT;
/// Docs: <https://developer.android.com/reference/android/view/View#findViewWithTag(java.lang.Object)>
pub fn[W : @JavaLang.IsObject] RecyclerView::find_view_with_tag(
  self : RecyclerView,
  tag : W,
) -> @AndroidView.View? {
  self.as_view().find_view_with_tag(tag)
}

///|
/// Sets the identifier for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setId(int)>
pub fn RecyclerView::set_id(self : RecyclerView, id : Int32) -> Unit {
  self.as_view().set_id(id)
}

///|
/// Returns this view's identifier.
/// Docs: <https://developer.android.com/reference/android/view/View#getId()>
pub fn RecyclerView::id(self : RecyclerView) -> Int32 {
  self.as_view().id()
}

///|
/// Get the identifier used for this view by the drawing system.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getUniqueDrawingId()>
pub fn RecyclerView::unique_drawing_id(
  self : RecyclerView,
) -> Int64 raise @JniRuntime.JniError {
  self.as_view().unique_drawing_id()
}

///|
/// Returns this view's tag.
/// Docs: <https://developer.android.com/reference/android/view/View#getTag()>
pub fn RecyclerView::tag(self : RecyclerView) -> @JavaLang.Object? {
  self.as_view().tag()
}

///|
/// Sets the tag associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setTag(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] RecyclerView::set_tag(
  self : RecyclerView,
  tag : T,
) -> Unit {
  self.as_view().set_tag(tag)
}

///|
/// Returns the tag associated with this view and the specified key.
/// Docs: <https://developer.android.com/reference/android/view/View#getTag(int)>
pub fn RecyclerView::get_tag(
  self : RecyclerView,
  key : Int32,
) -> @JavaLang.Object? {
  self.as_view().get_tag(key)
}

///|
/// Sets a tag associated with this view and a key.
/// Docs: <https://developer.android.com/reference/android/view/View#setTag(int,%20java.lang.Object)>
pub fn[T : @JavaLang.IsObject] RecyclerView::set_tag_int_object(
  self : RecyclerView,
  key : Int32,
  tag : T,
) -> Unit {
  self.as_view().set_tag_int_object(key, tag)
}

///|
/// Returns whether the view hierarchy is currently undergoing a layout pass.
/// Docs: <https://developer.android.com/reference/android/view/View#isInLayout()>
pub fn RecyclerView::is_in_layout(self : RecyclerView) -> Bool {
  self.as_view().is_in_layout()
}

///|
/// Forces this view to be laid out during the next layout pass.
/// Docs: <https://developer.android.com/reference/android/view/View#forceLayout()>
pub fn RecyclerView::force_layout(self : RecyclerView) -> Unit {
  self.as_view().force_layout()
}

///|
/// This is called to find out how big a view should be.
/// Docs: <https://developer.android.com/reference/android/view/View#measure(int,%20int)>
pub fn RecyclerView::measure(
  self : RecyclerView,
  width_measure_spec : Int32,
  height_measure_spec : Int32,
) -> Unit {
  self.as_view().measure(width_measure_spec, height_measure_spec)
}

///|
/// This method must be called by `#onMeasure(int, int)` to store the measured width and measured height.
/// Docs: <https://developer.android.com/reference/android/view/View#setMeasuredDimension(int,%20int)>
pub fn RecyclerView::set_measured_dimension(
  self : RecyclerView,
  measured_width : Int32,
  measured_height : Int32,
) -> Unit {
  self.as_view().set_measured_dimension(measured_width, measured_height)
}

///|
/// Returns the suggested minimum height that the view should use.
/// Docs: <https://developer.android.com/reference/android/view/View#getSuggestedMinimumHeight()>
pub fn RecyclerView::suggested_minimum_height(self : RecyclerView) -> Int32 {
  self.as_view().suggested_minimum_height()
}

///|
/// Returns the suggested minimum width that the view should use.
/// Docs: <https://developer.android.com/reference/android/view/View#getSuggestedMinimumWidth()>
pub fn RecyclerView::suggested_minimum_width(self : RecyclerView) -> Int32 {
  self.as_view().suggested_minimum_width()
}

///|
/// Returns the minimum height of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getMinimumHeight()>
pub fn RecyclerView::minimum_height(self : RecyclerView) -> Int32 {
  self.as_view().minimum_height()
}

///|
/// Sets the minimum height of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#setMinimumHeight(int)>
pub fn RecyclerView::set_minimum_height(
  self : RecyclerView,
  min_height : Int32,
) -> Unit {
  self.as_view().set_minimum_height(min_height)
}

///|
/// Returns the minimum width of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getMinimumWidth()>
pub fn RecyclerView::minimum_width(self : RecyclerView) -> Int32 {
  self.as_view().minimum_width()
}

///|
/// Sets the minimum width of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#setMinimumWidth(int)>
pub fn RecyclerView::set_minimum_width(
  self : RecyclerView,
  min_width : Int32,
) -> Unit {
  self.as_view().set_minimum_width(min_width)
}

///|
/// Cancels any animations for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#clearAnimation()>
pub fn RecyclerView::clear_animation(self : RecyclerView) -> Unit {
  self.as_view().clear_animation()
}

///|
/// Invoked by a parent ViewGroup to notify the start of the animation currently associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#onAnimationStart()>
pub fn RecyclerView::on_animation_start(self : RecyclerView) -> Unit {
  self.as_view().on_animation_start()
}

///|
/// Invoked by a parent ViewGroup to notify the end of the animation currently associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#onAnimationEnd()>
pub fn RecyclerView::on_animation_end(self : RecyclerView) -> Unit {
  self.as_view().on_animation_end()
}

///|
/// Invoked if there is a Transform that involves alpha.
/// Docs: <https://developer.android.com/reference/android/view/View#onSetAlpha(int)>
pub fn RecyclerView::on_set_alpha(self : RecyclerView, alpha : Int32) -> Bool {
  self.as_view().on_set_alpha(alpha)
}

///|
/// Play a sound effect for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#playSoundEffect(int)>
pub fn RecyclerView::play_sound_effect(
  self : RecyclerView,
  sound_constant : Int32,
) -> Unit {
  self.as_view().play_sound_effect(sound_constant)
}

///|
/// BZZZTT!!1!
/// Docs: <https://developer.android.com/reference/android/view/View#performHapticFeedback(int)>
pub fn RecyclerView::perform_haptic_feedback(
  self : RecyclerView,
  feedback_constant : Int32,
) -> Bool {
  self.as_view().perform_haptic_feedback(feedback_constant)
}

///|
/// BZZZTT!!1!
/// Docs: <https://developer.android.com/reference/android/view/View#performHapticFeedback(int,%20int)>
pub fn RecyclerView::perform_haptic_feedback_int(
  self : RecyclerView,
  feedback_constant : Int32,
  flags : Int32,
) -> Bool {
  self.as_view().perform_haptic_feedback_int(feedback_constant, flags)
}

///|
/// Request that the visibility of the status bar or other screen/window decorations be changed.
/// Docs: <https://developer.android.com/reference/android/view/View#setSystemUiVisibility(int)>
pub fn RecyclerView::set_system_ui_visibility(
  self : RecyclerView,
  visibility : Int32,
) -> Unit {
  self.as_view().set_system_ui_visibility(visibility)
}

///|
/// Returns the last `#setSystemUiVisibility(int)` that this view has requested.
/// Docs: <https://developer.android.com/reference/android/view/View#getSystemUiVisibility()>
pub fn RecyclerView::system_ui_visibility(self : RecyclerView) -> Int32 {
  self.as_view().system_ui_visibility()
}

///|
/// Returns the current system UI visibility that is currently set for the entire window.
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowSystemUiVisibility()>
pub fn RecyclerView::window_system_ui_visibility(self : RecyclerView) -> Int32 {
  self.as_view().window_system_ui_visibility()
}

///|
/// Override to find out when the window's requested system UI visibility has changed, that is the value returned by `#getWindowSystemUiVisibility()`.
/// Docs: <https://developer.android.com/reference/android/view/View#onWindowSystemUiVisibilityChanged(int)>
pub fn RecyclerView::on_window_system_ui_visibility_changed(
  self : RecyclerView,
  visible : Int32,
) -> Unit {
  self.as_view().on_window_system_ui_visibility_changed(visible)
}

///|
/// Set a listener to receive callbacks when the visibility of the system bar changes.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnSystemUiVisibilityChangeListener(android.view.View.OnSystemUiVisibilityChangeListener)>
pub fn[T : @AndroidView.IsView_OnSystemUiVisibilityChangeListener] RecyclerView::set_on_system_ui_visibility_change_listener(
  self : RecyclerView,
  l : T,
) -> Unit {
  self.as_view().set_on_system_ui_visibility_change_listener(l)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#startDrag(android.content.ClipData,%20android.view.View.DragShadowBuilder,%20java.lang.Object,%20int)>
pub fn[
  T0 : @AndroidContent.IsClipData,
  T1 : @AndroidView.IsView_DragShadowBuilder,
  T2 : @JavaLang.IsObject,
] RecyclerView::start_drag(
  self : RecyclerView,
  data : T0,
  shadow_builder : T1,
  my_local_state : T2,
  flags : Int32,
) -> Bool {
  self.as_view().start_drag(data, shadow_builder, my_local_state, flags)
}

///|
/// Starts a drag and drop operation.
/// Docs: <https://developer.android.com/reference/android/view/View#startDragAndDrop(android.content.ClipData,%20android.view.View.DragShadowBuilder,%20java.lang.Object,%20int)>
pub fn[
  T0 : @AndroidContent.IsClipData,
  T1 : @AndroidView.IsView_DragShadowBuilder,
  T2 : @JavaLang.IsObject,
] RecyclerView::start_drag_and_drop(
  self : RecyclerView,
  data : T0,
  shadow_builder : T1,
  my_local_state : T2,
  flags : Int32,
) -> Bool {
  self
  .as_view()
  .start_drag_and_drop(data, shadow_builder, my_local_state, flags)
}

///|
/// Cancels an ongoing drag and drop operation.
/// Docs: <https://developer.android.com/reference/android/view/View#cancelDragAndDrop()>
pub fn RecyclerView::cancel_drag_and_drop(self : RecyclerView) -> Unit {
  self.as_view().cancel_drag_and_drop()
}

///|
/// Updates the drag shadow for the ongoing drag and drop operation.
/// Docs: <https://developer.android.com/reference/android/view/View#updateDragShadow(android.view.View.DragShadowBuilder)>
pub fn[T : @AndroidView.IsView_DragShadowBuilder] RecyclerView::update_drag_shadow(
  self : RecyclerView,
  shadow_builder : T,
) -> Unit {
  self.as_view().update_drag_shadow(shadow_builder)
}

///|
/// Handles drag events sent by the system following a call to `android.view.View#startDragAndDrop(ClipData,DragShadowBuilder,Object,int)` startDragAndDrop()}.
/// Docs: <https://developer.android.com/reference/android/view/View#onDragEvent(android.view.DragEvent)>
pub fn[T : @AndroidView.IsDragEvent] RecyclerView::on_drag_event(
  self : RecyclerView,
  event : T,
) -> Bool {
  self.as_view().on_drag_event(event)
}

///|
/// Scroll the view with standard behavior for scrolling beyond the normal content boundaries.
/// Docs: <https://developer.android.com/reference/android/view/View#overScrollBy(int,%20int,%20int,%20int,%20int,%20int,%20int,%20int,%20boolean)>
pub fn RecyclerView::over_scroll_by(
  self : RecyclerView,
  delta_x : Int32,
  delta_y : Int32,
  scroll_x : Int32,
  scroll_y : Int32,
  scroll_range_x : Int32,
  scroll_range_y : Int32,
  max_over_scroll_x : Int32,
  max_over_scroll_y : Int32,
  is_touch_event : Bool,
) -> Bool {
  self
  .as_view()
  .over_scroll_by(
    delta_x, delta_y, scroll_x, scroll_y, scroll_range_x, scroll_range_y, max_over_scroll_x,
    max_over_scroll_y, is_touch_event,
  )
}

///|
/// Called by `#overScrollBy(int, int, int, int, int, int, int, int, boolean)` to respond to the results of an over-scroll operation.
/// Docs: <https://developer.android.com/reference/android/view/View#onOverScrolled(int,%20int,%20boolean,%20boolean)>
pub fn RecyclerView::on_over_scrolled(
  self : RecyclerView,
  scroll_x : Int32,
  scroll_y : Int32,
  clamped_x : Bool,
  clamped_y : Bool,
) -> Unit {
  self.as_view().on_over_scrolled(scroll_x, scroll_y, clamped_x, clamped_y)
}

///|
/// Returns the over-scroll mode for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getOverScrollMode()>
pub fn RecyclerView::over_scroll_mode(self : RecyclerView) -> Int32 {
  self.as_view().over_scroll_mode()
}

///|
/// Set the over-scroll mode for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOverScrollMode(int)>
pub fn RecyclerView::set_over_scroll_mode(
  self : RecyclerView,
  over_scroll_mode : Int32,
) -> Unit {
  self.as_view().set_over_scroll_mode(over_scroll_mode)
}

///|
/// Set the text direction.
/// Docs: <https://developer.android.com/reference/android/view/View#setTextDirection(int)>
pub fn RecyclerView::set_text_direction(
  self : RecyclerView,
  text_direction : Int32,
) -> Unit {
  self.as_view().set_text_direction(text_direction)
}

///|
/// Set the text alignment.
/// Docs: <https://developer.android.com/reference/android/view/View#setTextAlignment(int)>
pub fn RecyclerView::set_text_alignment(
  self : RecyclerView,
  text_alignment : Int32,
) -> Unit {
  self.as_view().set_text_alignment(text_alignment)
}

///|
/// Set the pointer icon to be used for a mouse pointer in the current view.
/// Docs: <https://developer.android.com/reference/android/view/View#setPointerIcon(android.view.PointerIcon)>
pub fn[T : @AndroidView.IsPointerIcon] RecyclerView::set_pointer_icon(
  self : RecyclerView,
  pointer_icon : T,
) -> Unit {
  self.as_view().set_pointer_icon(pointer_icon)
}

///|
/// Gets the mouse pointer icon for the current view.
/// Docs: <https://developer.android.com/reference/android/view/View#getPointerIcon()>
pub fn RecyclerView::pointer_icon(
  self : RecyclerView,
) -> @AndroidView.PointerIcon? {
  self.as_view().pointer_icon()
}

///|
/// Checks pointer capture status.
/// Docs: <https://developer.android.com/reference/android/view/View#hasPointerCapture()>
pub fn RecyclerView::has_pointer_capture(self : RecyclerView) -> Bool {
  self.as_view().has_pointer_capture()
}

///|
/// Requests pointer capture mode.
/// Docs: <https://developer.android.com/reference/android/view/View#requestPointerCapture()>
pub fn RecyclerView::request_pointer_capture(self : RecyclerView) -> Unit {
  self.as_view().request_pointer_capture()
}

///|
/// Releases the pointer capture.
/// Docs: <https://developer.android.com/reference/android/view/View#releasePointerCapture()>
pub fn RecyclerView::release_pointer_capture(self : RecyclerView) -> Unit {
  self.as_view().release_pointer_capture()
}

///|
/// Called when the window has just acquired or lost pointer capture.
/// Docs: <https://developer.android.com/reference/android/view/View#onPointerCaptureChange(boolean)>
pub fn RecyclerView::on_pointer_capture_change(
  self : RecyclerView,
  has_capture : Bool,
) -> Unit {
  self.as_view().on_pointer_capture_change(has_capture)
}

///|
/// Implement this method to handle captured pointer events
/// Docs: <https://developer.android.com/reference/android/view/View#onCapturedPointerEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] RecyclerView::on_captured_pointer_event(
  self : RecyclerView,
  event : T,
) -> Bool {
  self.as_view().on_captured_pointer_event(event)
}

///|
/// Set a listener to receive callbacks when the pointer capture state of a view changes.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnCapturedPointerListener(android.view.View.OnCapturedPointerListener)>
pub fn[T : @AndroidView.IsView_OnCapturedPointerListener] RecyclerView::set_on_captured_pointer_listener(
  self : RecyclerView,
  l : T,
) -> Unit {
  self.as_view().set_on_captured_pointer_listener(l)
}

///|
/// This method returns a ViewPropertyAnimator object, which can be used to animate specific properties on this View.
/// Docs: <https://developer.android.com/reference/android/view/View#animate()>
pub fn RecyclerView::animate(
  self : RecyclerView,
) -> @AndroidView.ViewPropertyAnimator? {
  self.as_view().animate()
}

///|
/// Sets the name of the View to be used to identify Views in Transitions.
/// Docs: <https://developer.android.com/reference/android/view/View#setTransitionName(java.lang.String)>
pub fn RecyclerView::set_transition_name(
  self : RecyclerView,
  transition_name : String,
) -> Unit {
  self.as_view().set_transition_name(transition_name)
}

///|
/// Returns the name of the View to be used to identify Views in Transitions.
/// Docs: <https://developer.android.com/reference/android/view/View#getTransitionName()>
pub fn RecyclerView::transition_name(self : RecyclerView) -> String? {
  self.as_view().transition_name()
}

///|
/// Returns the current scroll capture hint for this view.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollCaptureHint()>
pub fn RecyclerView::scroll_capture_hint(
  self : RecyclerView,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().scroll_capture_hint()
}

///|
/// Sets the scroll capture hint for this View.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollCaptureHint(int)>
pub fn RecyclerView::set_scroll_capture_hint(
  self : RecyclerView,
  hint : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_scroll_capture_hint(hint)
}

///|
/// Sets the callback to receive scroll capture requests.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollCaptureCallback(android.view.ScrollCaptureCallback)>
pub fn[T : @AndroidView.IsScrollCaptureCallback] RecyclerView::set_scroll_capture_callback(
  self : RecyclerView,
  callback : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_scroll_capture_callback(callback)
}

///|
/// Called when scroll capture is requested, to search for appropriate content to scroll.
/// signature: (Landroid/graphics/Rect;Landroid/graphics/Point;Ljava/util/function/Consumer<Landroid/view/ScrollCaptureTarget;>;)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#onScrollCaptureSearch(android.graphics.Rect,%20android.graphics.Point,%20java.util.function.Consumer)>
pub fn[
  T0 : @AndroidGraphics.IsRect,
  T1 : @AndroidGraphics.IsPoint,
  T2 : @JavaUtilFunction.IsConsumer,
] RecyclerView::on_scroll_capture_search(
  self : RecyclerView,
  local_visible_rect : T0,
  window_offset : T1,
  targets : T2,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_view()
  .on_scroll_capture_search(local_visible_rect, window_offset, targets)
}

///|
/// Sets the tooltip text which will be displayed in a small popup next to the view.
/// Docs: <https://developer.android.com/reference/android/view/View#setTooltipText(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] RecyclerView::set_tooltip_text(
  self : RecyclerView,
  tooltip_text : T,
) -> Unit {
  self.as_view().set_tooltip_text(tooltip_text)
}

///|
/// Returns the view's tooltip text.
/// Docs: <https://developer.android.com/reference/android/view/View#getTooltipText()>
pub fn RecyclerView::tooltip_text(
  self : RecyclerView,
) -> @JavaLang.CharSequence? {
  self.as_view().tooltip_text()
}

///|
/// Adds a listener which will receive unhandled `KeyEvent`s.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#addOnUnhandledKeyEventListener(android.view.View.OnUnhandledKeyEventListener)>
pub fn[T : @AndroidView.IsView_OnUnhandledKeyEventListener] RecyclerView::add_on_unhandled_key_event_listener(
  self : RecyclerView,
  listener : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().add_on_unhandled_key_event_listener(listener)
}

///|
/// Removes a listener which will receive unhandled `KeyEvent`s.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#removeOnUnhandledKeyEventListener(android.view.View.OnUnhandledKeyEventListener)>
pub fn[T : @AndroidView.IsView_OnUnhandledKeyEventListener] RecyclerView::remove_on_unhandled_key_event_listener(
  self : RecyclerView,
  listener : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().remove_on_unhandled_key_event_listener(listener)
}

///|
/// Sets whether this view is a credential for Credential Manager purposes.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setIsCredential(boolean)>
pub fn RecyclerView::set_is_credential(
  self : RecyclerView,
  is_credential : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_is_credential(is_credential)
}

///|
/// Gets the mode for determining whether this view is a credential.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isCredential()>
pub fn RecyclerView::is_credential(
  self : RecyclerView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_credential()
}

///|
/// Set whether this view enables automatic handwriting initiation.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAutoHandwritingEnabled(boolean)>
pub fn RecyclerView::set_auto_handwriting_enabled(
  self : RecyclerView,
  enabled : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_auto_handwriting_enabled(enabled)
}

///|
/// Return whether the View allows automatic handwriting initiation.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isAutoHandwritingEnabled()>
pub fn RecyclerView::is_auto_handwriting_enabled(
  self : RecyclerView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_auto_handwriting_enabled()
}

///|
/// Collects a `ViewTranslationRequest` which represents the content to be translated in the view.
/// signature: ([ILjava/util/function/Consumer<Landroid/view/translation/ViewTranslationRequest;>;)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#onCreateViewTranslationRequest(int[],%20java.util.function.Consumer)>
pub fn[T : @JavaUtilFunction.IsConsumer] RecyclerView::on_create_view_translation_request(
  self : RecyclerView,
  supported_formats : @JniRuntime.JIntArray,
  requests_collector : T,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_view()
  .on_create_view_translation_request(supported_formats, requests_collector)
}

///|
/// Collects `ViewTranslationRequest`s which represents the content to be translated for the virtual views in the host view.
/// signature: ([J[ILjava/util/function/Consumer<Landroid/view/translation/ViewTranslationRequest;>;)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#onCreateVirtualViewTranslationRequests(long[],%20int[],%20java.util.function.Consumer)>
pub fn[T : @JavaUtilFunction.IsConsumer] RecyclerView::on_create_virtual_view_translation_requests(
  self : RecyclerView,
  virtual_ids : @JniRuntime.JLongArray,
  supported_formats : @JniRuntime.JIntArray,
  requests_collector : T,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_view()
  .on_create_virtual_view_translation_requests(
    virtual_ids, supported_formats, requests_collector,
  )
}

///|
/// Sets a `ViewTranslationCallback` that is used to display/hide the translated information.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setViewTranslationCallback(android.view.translation.ViewTranslationCallback)>
pub fn[T : @AndroidViewTranslation.IsViewTranslationCallback] RecyclerView::set_view_translation_callback(
  self : RecyclerView,
  callback : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_view_translation_callback(callback)
}

///|
/// Clear the `ViewTranslationCallback` from this view.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#clearViewTranslationCallback()>
pub fn RecyclerView::clear_view_translation_callback(
  self : RecyclerView,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().clear_view_translation_callback()
}

///|
/// Returns the `ViewTranslationResponse` associated with this view.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getViewTranslationResponse()>
pub fn RecyclerView::view_translation_response(
  self : RecyclerView,
) -> @AndroidViewTranslation.ViewTranslationResponse? raise @JniRuntime.JniError {
  self.as_view().view_translation_response()
}

///|
/// Called when the content from `View#onCreateViewTranslationRequest` had been translated by the TranslationService.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#onViewTranslationResponse(android.view.translation.ViewTranslationResponse)>
pub fn[T : @AndroidViewTranslation.IsViewTranslationResponse] RecyclerView::on_view_translation_response(
  self : RecyclerView,
  response : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().on_view_translation_response(response)
}

///|
/// Called when the content from `View#onCreateVirtualViewTranslationRequests` had been translated by the TranslationService.
/// signature: (Landroid/util/LongSparseArray<Landroid/view/translation/ViewTranslationResponse;>;)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#onVirtualViewTranslationResponses(android.util.LongSparseArray)>
pub fn[T : @AndroidUtil.IsLongSparseArray] RecyclerView::on_virtual_view_translation_responses(
  self : RecyclerView,
  response : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().on_virtual_view_translation_responses(response)
}

///|
/// Called to generate a `DisplayHash` for this view.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#generateDisplayHash(java.lang.String,%20android.graphics.Rect,%20java.util.concurrent.Executor,%20android.view.displayhash.DisplayHashResultCallback)>
pub fn[
  T1 : @AndroidGraphics.IsRect,
  T2 : @JavaUtilConcurrent.IsExecutor,
  T3 : @AndroidViewDisplayhash.IsDisplayHashResultCallback,
] RecyclerView::generate_display_hash(
  self : RecyclerView,
  hash_algorithm : String,
  bounds : T1?,
  executor : T2,
  callback : T3,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_view()
  .generate_display_hash(hash_algorithm, bounds, executor, callback)
}

///|
/// The AttachedSurfaceControl itself is not a View, it is just the interface to the windowing-system object that contains the entire view hierarchy.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getRootSurfaceControl()>
pub fn RecyclerView::root_surface_control(
  self : RecyclerView,
) -> @AndroidView.AttachedSurfaceControl? raise @JniRuntime.JniError {
  self.as_view().root_surface_control()
}

///|
/// Set the current velocity of the View, we only track positive value.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setFrameContentVelocity(float)>
pub fn RecyclerView::set_frame_content_velocity(
  self : RecyclerView,
  pixels_per_second : Float,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_frame_content_velocity(pixels_per_second)
}

///|
/// Get the current velocity of the View.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getFrameContentVelocity()>
pub fn RecyclerView::frame_content_velocity(
  self : RecyclerView,
) -> Float raise @JniRuntime.JniError {
  self.as_view().frame_content_velocity()
}

///|
/// You can set the preferred frame rate for a View using a positive number or by specifying the preferred frame rate category using constants, including REQUESTED_FRAME_RATE_CATEGORY_NO_PREFERENCE,
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setRequestedFrameRate(float)>
pub fn RecyclerView::set_requested_frame_rate(
  self : RecyclerView,
  frame_rate : Float,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_requested_frame_rate(frame_rate)
}

///|
/// Get the current preferred frame rate of the View.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getRequestedFrameRate()>
pub fn RecyclerView::requested_frame_rate(
  self : RecyclerView,
) -> Float raise @JniRuntime.JniError {
  self.as_view().requested_frame_rate()
}
