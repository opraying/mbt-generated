///|
/// NestedScrollView is just like `ScrollView`, but it supports acting as both a nested scrolling parent and child on both new and old versions of Android.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/NestedScrollView>
/// java: androidx.core.widget.NestedScrollView
pub struct NestedScrollView(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NestedScrollView with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NestedScrollView with fn from_jobject(obj) {
  NestedScrollView(obj)
}

///|
pub impl @JniRuntime.JavaObject for NestedScrollView with fn static_class_name() {
  Some(b"androidx/core/widget/NestedScrollView")
}

///|
pub impl Eq for NestedScrollView with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NestedScrollView with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NestedScrollView with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NestedScrollView with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NestedScrollView with Eq::{equal, not_equal}

///|
pub extend NestedScrollView with Hash::{hash_combine, hash}

///|
pub extend NestedScrollView with Show::{output, to_string}

///|
pub impl @debug.Debug for NestedScrollView with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NestedScrollView",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NestedScrollView with @debug.Debug::{to_repr}

///|
pub(open) trait IsNestedScrollView {
  fn as_nested_scroll_view(Self) -> NestedScrollView
}

///|
pub impl IsNestedScrollView for NestedScrollView with fn as_nested_scroll_view(
  self,
) {
  self
}

///|
pub extend NestedScrollView with IsNestedScrollView::{as_nested_scroll_view}

///|
pub impl @AndroidGraphicsDrawable.IsDrawable_Callback for NestedScrollView with fn as_drawable_callback(
  self,
) {
  @AndroidGraphicsDrawable.Drawable_Callback::from_jobject(self.0)
}

///|
pub extend NestedScrollView with @AndroidGraphicsDrawable.IsDrawable_Callback::{
  as_drawable_callback,
}

///|
pub impl @AndroidView.IsKeyEvent_Callback for NestedScrollView with fn as_key_event_callback(
  self,
) {
  @AndroidView.KeyEvent_Callback::from_jobject(self.0)
}

///|
pub extend NestedScrollView with @AndroidView.IsKeyEvent_Callback::{
  as_key_event_callback,
}

///|
pub impl @AndroidView.IsView for NestedScrollView with fn as_view(self) {
  @AndroidView.View::from_jobject(self.0)
}

///|
pub extend NestedScrollView with @AndroidView.IsView::{as_view}

///|
pub impl @AndroidView.IsViewGroup for NestedScrollView with fn as_view_group(
  self,
) {
  @AndroidView.ViewGroup::from_jobject(self.0)
}

///|
pub extend NestedScrollView with @AndroidView.IsViewGroup::{as_view_group}

///|
pub impl @AndroidView.IsViewManager for NestedScrollView with fn as_view_manager(
  self,
) {
  @AndroidView.ViewManager::from_jobject(self.0)
}

///|
pub extend NestedScrollView with @AndroidView.IsViewManager::{as_view_manager}

///|
pub impl @AndroidView.IsViewParent for NestedScrollView with fn as_view_parent(
  self,
) {
  @AndroidView.ViewParent::from_jobject(self.0)
}

///|
pub extend NestedScrollView with @AndroidView.IsViewParent::{as_view_parent}

///|
pub impl @AndroidViewAccessibility.IsAccessibilityEventSource for NestedScrollView with fn as_accessibility_event_source(
  self,
) {
  @AndroidViewAccessibility.AccessibilityEventSource::from_jobject(self.0)
}

///|
pub extend NestedScrollView with @AndroidViewAccessibility.IsAccessibilityEventSource::{
  as_accessibility_event_source,
}

///|
pub impl @AndroidWidget.IsFrameLayout for NestedScrollView with fn as_frame_layout(
  self,
) {
  @AndroidWidget.FrameLayout::from_jobject(self.0)
}

///|
pub extend NestedScrollView with @AndroidWidget.IsFrameLayout::{as_frame_layout}

///|
pub impl @AndroidxCoreView.IsNestedScrollingChild for NestedScrollView with fn as_nested_scrolling_child(
  self,
) {
  @AndroidxCoreView.NestedScrollingChild::from_jobject(self.0)
}

///|
pub extend NestedScrollView with @AndroidxCoreView.IsNestedScrollingChild::{
  as_nested_scrolling_child,
}

///|
pub impl @AndroidxCoreView.IsNestedScrollingChild2 for NestedScrollView with fn as_nested_scrolling_child2(
  self,
) {
  @AndroidxCoreView.NestedScrollingChild2::from_jobject(self.0)
}

///|
pub extend NestedScrollView with @AndroidxCoreView.IsNestedScrollingChild2::{
  as_nested_scrolling_child2,
}

///|
pub impl @AndroidxCoreView.IsNestedScrollingChild3 for NestedScrollView with fn as_nested_scrolling_child3(
  self,
) {
  @AndroidxCoreView.NestedScrollingChild3::from_jobject(self.0)
}

///|
pub extend NestedScrollView with @AndroidxCoreView.IsNestedScrollingChild3::{
  as_nested_scrolling_child3,
}

///|
pub impl @AndroidxCoreView.IsNestedScrollingParent for NestedScrollView with fn as_nested_scrolling_parent(
  self,
) {
  @AndroidxCoreView.NestedScrollingParent::from_jobject(self.0)
}

///|
pub extend NestedScrollView with @AndroidxCoreView.IsNestedScrollingParent::{
  as_nested_scrolling_parent,
}

///|
pub impl @AndroidxCoreView.IsNestedScrollingParent2 for NestedScrollView with fn as_nested_scrolling_parent2(
  self,
) {
  @AndroidxCoreView.NestedScrollingParent2::from_jobject(self.0)
}

///|
pub extend NestedScrollView with @AndroidxCoreView.IsNestedScrollingParent2::{
  as_nested_scrolling_parent2,
}

///|
pub impl @AndroidxCoreView.IsNestedScrollingParent3 for NestedScrollView with fn as_nested_scrolling_parent3(
  self,
) {
  @AndroidxCoreView.NestedScrollingParent3::from_jobject(self.0)
}

///|
pub extend NestedScrollView with @AndroidxCoreView.IsNestedScrollingParent3::{
  as_nested_scrolling_parent3,
}

///|
pub impl @AndroidxCoreView.IsScrollingView for NestedScrollView with fn as_scrolling_view(
  self,
) {
  @AndroidxCoreView.ScrollingView::from_jobject(self.0)
}

///|
pub extend NestedScrollView with @AndroidxCoreView.IsScrollingView::{
  as_scrolling_view,
}

///|
pub impl @JavaLang.IsObject for NestedScrollView with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NestedScrollView with @JavaLang.IsObject::{as_object}

///|
let f_nested_scroll_view__m_edge_glow_bottom : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/core/widget/NestedScrollView", b"mEdgeGlowBottom", b"Landroid/widget/EdgeEffect;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/NestedScrollView#mEdgeGlowBottom>
pub fn NestedScrollView::get_m_edge_glow_bottom(
  self : NestedScrollView,
) -> @AndroidWidget.EdgeEffect? {
  match f_nested_scroll_view__m_edge_glow_bottom.get_obj(self.0) {
    None => None
    Some(obj) => Some(@AndroidWidget.EdgeEffect::from_jobject(obj))
  }
}

///|
pub fn NestedScrollView::set_m_edge_glow_bottom(
  self : NestedScrollView,
  value : @AndroidWidget.EdgeEffect,
) -> Unit {
  f_nested_scroll_view__m_edge_glow_bottom.set_obj(
    self.0,
    Some(value.as_jobject()),
  )
}

///|
let f_nested_scroll_view__m_edge_glow_top : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/core/widget/NestedScrollView", b"mEdgeGlowTop", b"Landroid/widget/EdgeEffect;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/NestedScrollView#mEdgeGlowTop>
pub fn NestedScrollView::get_m_edge_glow_top(
  self : NestedScrollView,
) -> @AndroidWidget.EdgeEffect? {
  match f_nested_scroll_view__m_edge_glow_top.get_obj(self.0) {
    None => None
    Some(obj) => Some(@AndroidWidget.EdgeEffect::from_jobject(obj))
  }
}

///|
pub fn NestedScrollView::set_m_edge_glow_top(
  self : NestedScrollView,
  value : @AndroidWidget.EdgeEffect,
) -> Unit {
  f_nested_scroll_view__m_edge_glow_top.set_obj(
    self.0,
    Some(value.as_jobject()),
  )
}

///|
let m_nested_scroll_view__add_view_layout_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/NestedScrollView", b"addView", b"(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/NestedScrollView#addView(android.view.View,%20int,%20android.view.ViewGroup.LayoutParams)>
pub fn[T0 : @AndroidView.IsView, T2 : @AndroidView.IsViewGroup_LayoutParams] NestedScrollView::add_view_layout_params(
  self : NestedScrollView,
  child : T0,
  index : Int32,
  params : T2,
) -> Unit {
  let args = m_nested_scroll_view__add_view_layout_params.borrow_args(3)
  let held0 = child.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, index)
  let held2 = params.as_view_group_layout_params().as_jobject()
  args.set_obj(2, held2)
  m_nested_scroll_view__add_view_layout_params.invoke_void(self.0, args)
  m_nested_scroll_view__add_view_layout_params.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
}

///|
let m_nested_scroll_view__add_view_layout_params_void : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/NestedScrollView", b"addView", b"(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/NestedScrollView#addView(android.view.View,%20android.view.ViewGroup.LayoutParams)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsViewGroup_LayoutParams] NestedScrollView::add_view_layout_params_void(
  self : NestedScrollView,
  child : T0,
  params : T1,
) -> Unit {
  m_nested_scroll_view__add_view_layout_params_void.invoke_void_obj_obj(
    self.0,
    child.as_view().as_jobject(),
    params.as_view_group_layout_params().as_jobject(),
  )
}

///|
let m_nested_scroll_view__add_view_ret_void : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/NestedScrollView", b"addView", b"(Landroid/view/View;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/NestedScrollView#addView(android.view.View)>
pub fn[T : @AndroidView.IsView] NestedScrollView::add_view_ret_void(
  self : NestedScrollView,
  child : T,
) -> Unit {
  m_nested_scroll_view__add_view_ret_void.invoke_void_obj(
    self.0,
    child.as_view().as_jobject(),
  )
}

///|
let m_nested_scroll_view__add_view_ret_void_void : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/NestedScrollView", b"addView", b"(Landroid/view/View;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/NestedScrollView#addView(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] NestedScrollView::add_view_ret_void_void(
  self : NestedScrollView,
  child : T,
  index : Int32,
) -> Unit {
  m_nested_scroll_view__add_view_ret_void_void.invoke_void_obj_i32(
    self.0,
    child.as_view().as_jobject(),
    index,
  )
}

///|
let m_nested_scroll_view__arrow_scroll : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/NestedScrollView", b"arrowScroll", b"(I)Z", false,
)

///|
/// Handle scrolling in response to an up or down arrow click.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/NestedScrollView#arrowScroll(int)>
pub fn NestedScrollView::arrow_scroll(
  self : NestedScrollView,
  direction : Int32,
) -> Bool {
  let value = m_nested_scroll_view__arrow_scroll.invoke_bool_i32(
    self.0,
    direction,
  )
  value
}

///|
let m_nested_scroll_view__bottom_fading_edge_strength : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/NestedScrollView", b"getBottomFadingEdgeStrength", b"()F",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/NestedScrollView#getBottomFadingEdgeStrength()>
pub fn NestedScrollView::bottom_fading_edge_strength(
  self : NestedScrollView,
) -> Float {
  let value = m_nested_scroll_view__bottom_fading_edge_strength.invoke_f32_0(
    self.0,
  )
  value
}

///|
let m_nested_scroll_view__compute_horizontal_scroll_extent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/NestedScrollView", b"computeHorizontalScrollExtent", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/NestedScrollView#computeHorizontalScrollExtent()>
pub fn NestedScrollView::compute_horizontal_scroll_extent(
  self : NestedScrollView,
) -> Int32 {
  let value = m_nested_scroll_view__compute_horizontal_scroll_extent.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_nested_scroll_view__compute_horizontal_scroll_offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/NestedScrollView", b"computeHorizontalScrollOffset", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/NestedScrollView#computeHorizontalScrollOffset()>
pub fn NestedScrollView::compute_horizontal_scroll_offset(
  self : NestedScrollView,
) -> Int32 {
  let value = m_nested_scroll_view__compute_horizontal_scroll_offset.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_nested_scroll_view__compute_horizontal_scroll_range : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/NestedScrollView", b"computeHorizontalScrollRange", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/NestedScrollView#computeHorizontalScrollRange()>
pub fn NestedScrollView::compute_horizontal_scroll_range(
  self : NestedScrollView,
) -> Int32 {
  let value = m_nested_scroll_view__compute_horizontal_scroll_range.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_nested_scroll_view__compute_scroll : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/NestedScrollView", b"computeScroll", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/NestedScrollView#computeScroll()>
pub fn NestedScrollView::compute_scroll(self : NestedScrollView) -> Unit {
  m_nested_scroll_view__compute_scroll.invoke_void_0(self.0)
}

///|
let m_nested_scroll_view__compute_scroll_delta_to_get_child_rect_on_screen : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/NestedScrollView", b"computeScrollDeltaToGetChildRectOnScreen",
  b"(Landroid/graphics/Rect;)I", false,
)

///|
/// Compute the amount to scroll in the Y direction in order to get a rectangle completely on the screen (or, if taller than the screen, at least the first screen size chunk of it).
/// Docs: <https://developer.android.com/reference/androidx/core/widget/NestedScrollView#computeScrollDeltaToGetChildRectOnScreen(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] NestedScrollView::compute_scroll_delta_to_get_child_rect_on_screen(
  self : NestedScrollView,
  rect : T,
) -> Int32 {
  let value = m_nested_scroll_view__compute_scroll_delta_to_get_child_rect_on_screen.invoke_i32_obj(
    self.0,
    rect.as_rect().as_jobject(),
  )
  value
}

///|
let m_nested_scroll_view__compute_vertical_scroll_extent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/NestedScrollView", b"computeVerticalScrollExtent", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/NestedScrollView#computeVerticalScrollExtent()>
pub fn NestedScrollView::compute_vertical_scroll_extent(
  self : NestedScrollView,
) -> Int32 {
  let value = m_nested_scroll_view__compute_vertical_scroll_extent.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_nested_scroll_view__compute_vertical_scroll_offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/NestedScrollView", b"computeVerticalScrollOffset", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/NestedScrollView#computeVerticalScrollOffset()>
pub fn NestedScrollView::compute_vertical_scroll_offset(
  self : NestedScrollView,
) -> Int32 {
  let value = m_nested_scroll_view__compute_vertical_scroll_offset.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_nested_scroll_view__compute_vertical_scroll_range : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/NestedScrollView", b"computeVerticalScrollRange", b"()I",
  false,
)

///|
/// The scroll range of a scroll view is the overall height of all of its children.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/NestedScrollView#computeVerticalScrollRange()>
pub fn NestedScrollView::compute_vertical_scroll_range(
  self : NestedScrollView,
) -> Int32 {
  let value = m_nested_scroll_view__compute_vertical_scroll_range.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_nested_scroll_view__dispatch_key_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/NestedScrollView", b"dispatchKeyEvent", b"(Landroid/view/KeyEvent;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/NestedScrollView#dispatchKeyEvent(android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] NestedScrollView::dispatch_key_event(
  self : NestedScrollView,
  event : T,
) -> Bool {
  let value = m_nested_scroll_view__dispatch_key_event.invoke_bool_obj(
    self.0,
    event.as_key_event().as_jobject(),
  )
  value
}

///|
let m_nested_scroll_view__dispatch_nested_fling : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/NestedScrollView", b"dispatchNestedFling", b"(FFZ)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/NestedScrollView#dispatchNestedFling(float,%20float,%20boolean)>
pub fn NestedScrollView::dispatch_nested_fling(
  self : NestedScrollView,
  velocity_x : Float,
  velocity_y : Float,
  consumed : Bool,
) -> Bool {
  let args = m_nested_scroll_view__dispatch_nested_fling.borrow_args(3)
  args.set_f32(0, velocity_x)
  args.set_f32(1, velocity_y)
  args.set_bool(2, consumed)
  let value = m_nested_scroll_view__dispatch_nested_fling.invoke_bool(
    self.0,
    args,
  )
  m_nested_scroll_view__dispatch_nested_fling.release_args()
  value
}

///|
let m_nested_scroll_view__dispatch_nested_pre_fling : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/NestedScrollView", b"dispatchNestedPreFling", b"(FF)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/NestedScrollView#dispatchNestedPreFling(float,%20float)>
pub fn NestedScrollView::dispatch_nested_pre_fling(
  self : NestedScrollView,
  velocity_x : Float,
  velocity_y : Float,
) -> Bool {
  let args = m_nested_scroll_view__dispatch_nested_pre_fling.borrow_args(2)
  args.set_f32(0, velocity_x)
  args.set_f32(1, velocity_y)
  let value = m_nested_scroll_view__dispatch_nested_pre_fling.invoke_bool(
    self.0,
    args,
  )
  m_nested_scroll_view__dispatch_nested_pre_fling.release_args()
  value
}

///|
let m_nested_scroll_view__dispatch_nested_pre_scroll : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/NestedScrollView", b"dispatchNestedPreScroll", b"(II[I[I)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/NestedScrollView#dispatchNestedPreScroll(int,%20int,%20int[],%20int[])>
pub fn NestedScrollView::dispatch_nested_pre_scroll(
  self : NestedScrollView,
  dx : Int32,
  dy : Int32,
  consumed : @JniRuntime.JIntArray?,
  offset_in_window : @JniRuntime.JIntArray?,
) -> Bool {
  let args = m_nested_scroll_view__dispatch_nested_pre_scroll.borrow_args(4)
  args.set_i32(0, dx)
  args.set_i32(1, dy)
  let held2 = match consumed {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(2, held2)
  let held3 = match offset_in_window {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(3, held3)
  let value = m_nested_scroll_view__dispatch_nested_pre_scroll.invoke_bool(
    self.0,
    args,
  )
  m_nested_scroll_view__dispatch_nested_pre_scroll.release_args()
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  value
}

///|
let m_nested_scroll_view__dispatch_nested_pre_scroll_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/NestedScrollView", b"dispatchNestedPreScroll", b"(II[I[II)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/NestedScrollView#dispatchNestedPreScroll(int,%20int,%20int[],%20int[],%20int)>
pub fn NestedScrollView::dispatch_nested_pre_scroll_int(
  self : NestedScrollView,
  dx : Int32,
  dy : Int32,
  consumed : @JniRuntime.JIntArray?,
  offset_in_window : @JniRuntime.JIntArray?,
  type_ : Int32,
) -> Bool {
  let args = m_nested_scroll_view__dispatch_nested_pre_scroll_int.borrow_args(5)
  args.set_i32(0, dx)
  args.set_i32(1, dy)
  let held2 = match consumed {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(2, held2)
  let held3 = match offset_in_window {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(3, held3)
  args.set_i32(4, type_)
  let value = m_nested_scroll_view__dispatch_nested_pre_scroll_int.invoke_bool(
    self.0,
    args,
  )
  m_nested_scroll_view__dispatch_nested_pre_scroll_int.release_args()
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  value
}

///|
let m_nested_scroll_view__dispatch_nested_scroll : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/NestedScrollView", b"dispatchNestedScroll", b"(IIII[I)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/NestedScrollView#dispatchNestedScroll(int,%20int,%20int,%20int,%20int[])>
pub fn NestedScrollView::dispatch_nested_scroll(
  self : NestedScrollView,
  dx_consumed : Int32,
  dy_consumed : Int32,
  dx_unconsumed : Int32,
  dy_unconsumed : Int32,
  offset_in_window : @JniRuntime.JIntArray?,
) -> Bool {
  let args = m_nested_scroll_view__dispatch_nested_scroll.borrow_args(5)
  args.set_i32(0, dx_consumed)
  args.set_i32(1, dy_consumed)
  args.set_i32(2, dx_unconsumed)
  args.set_i32(3, dy_unconsumed)
  let held4 = match offset_in_window {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(4, held4)
  let value = m_nested_scroll_view__dispatch_nested_scroll.invoke_bool(
    self.0,
    args,
  )
  m_nested_scroll_view__dispatch_nested_scroll.release_args()
  @JniRuntime.keepalive(held4)
  value
}

///|
let m_nested_scroll_view__dispatch_nested_scroll_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/NestedScrollView", b"dispatchNestedScroll", b"(IIII[II)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/NestedScrollView#dispatchNestedScroll(int,%20int,%20int,%20int,%20int[],%20int)>
pub fn NestedScrollView::dispatch_nested_scroll_int(
  self : NestedScrollView,
  dx_consumed : Int32,
  dy_consumed : Int32,
  dx_unconsumed : Int32,
  dy_unconsumed : Int32,
  offset_in_window : @JniRuntime.JIntArray?,
  type_ : Int32,
) -> Bool {
  let args = m_nested_scroll_view__dispatch_nested_scroll_int.borrow_args(6)
  args.set_i32(0, dx_consumed)
  args.set_i32(1, dy_consumed)
  args.set_i32(2, dx_unconsumed)
  args.set_i32(3, dy_unconsumed)
  let held4 = match offset_in_window {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(4, held4)
  args.set_i32(5, type_)
  let value = m_nested_scroll_view__dispatch_nested_scroll_int.invoke_bool(
    self.0,
    args,
  )
  m_nested_scroll_view__dispatch_nested_scroll_int.release_args()
  @JniRuntime.keepalive(held4)
  value
}

///|
let m_nested_scroll_view__dispatch_nested_scroll_int_array_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/NestedScrollView", b"dispatchNestedScroll", b"(IIII[II[I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/NestedScrollView#dispatchNestedScroll(int,%20int,%20int,%20int,%20int[],%20int,%20int[])>
pub fn NestedScrollView::dispatch_nested_scroll_int_array_int(
  self : NestedScrollView,
  dx_consumed : Int32,
  dy_consumed : Int32,
  dx_unconsumed : Int32,
  dy_unconsumed : Int32,
  offset_in_window : @JniRuntime.JIntArray?,
  type_ : Int32,
  consumed : @JniRuntime.JIntArray,
) -> Unit {
  let args = m_nested_scroll_view__dispatch_nested_scroll_int_array_int.borrow_args(
    7,
  )
  args.set_i32(0, dx_consumed)
  args.set_i32(1, dy_consumed)
  args.set_i32(2, dx_unconsumed)
  args.set_i32(3, dy_unconsumed)
  let held4 = match offset_in_window {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(4, held4)
  args.set_i32(5, type_)
  let held6 = consumed.as_jobject()
  args.set_obj(6, held6)
  m_nested_scroll_view__dispatch_nested_scroll_int_array_int.invoke_void(
    self.0,
    args,
  )
  m_nested_scroll_view__dispatch_nested_scroll_int_array_int.release_args()
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held6)
}

///|
let m_nested_scroll_view__draw : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/NestedScrollView", b"draw", b"(Landroid/graphics/Canvas;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/NestedScrollView#draw(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] NestedScrollView::draw(
  self : NestedScrollView,
  canvas : T,
) -> Unit {
  m_nested_scroll_view__draw.invoke_void_obj(
    self.0,
    canvas.as_canvas().as_jobject(),
  )
}

///|
let m_nested_scroll_view__execute_key_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/NestedScrollView", b"executeKeyEvent", b"(Landroid/view/KeyEvent;)Z",
  false,
)

///|
/// You can call this function yourself to have the scroll view perform scrolling from a key event, just as if the event had been dispatched to it by the view hierarchy.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/NestedScrollView#executeKeyEvent(android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] NestedScrollView::execute_key_event(
  self : NestedScrollView,
  event : T,
) -> Bool {
  let value = m_nested_scroll_view__execute_key_event.invoke_bool_obj(
    self.0,
    event.as_key_event().as_jobject(),
  )
  value
}

///|
let m_nested_scroll_view__fling : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/NestedScrollView", b"fling", b"(I)V", false,
)

///|
/// Fling the scroll view
/// Docs: <https://developer.android.com/reference/androidx/core/widget/NestedScrollView#fling(int)>
pub fn NestedScrollView::fling(
  self : NestedScrollView,
  velocity_y : Int32,
) -> Unit {
  m_nested_scroll_view__fling.invoke_void_i32(self.0, velocity_y)
}

///|
let m_nested_scroll_view__full_scroll : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/NestedScrollView", b"fullScroll", b"(I)Z", false,
)

///|
/// Handles scrolling in response to a "home/end" shortcut press.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/NestedScrollView#fullScroll(int)>
pub fn NestedScrollView::full_scroll(
  self : NestedScrollView,
  direction : Int32,
) -> Bool {
  let value = m_nested_scroll_view__full_scroll.invoke_bool_i32(
    self.0,
    direction,
  )
  value
}

///|
let m_nested_scroll_view__has_nested_scrolling_parent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/NestedScrollView", b"hasNestedScrollingParent", b"()Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/NestedScrollView#hasNestedScrollingParent()>
pub fn NestedScrollView::has_nested_scrolling_parent(
  self : NestedScrollView,
) -> Bool {
  let value = m_nested_scroll_view__has_nested_scrolling_parent.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_nested_scroll_view__has_nested_scrolling_parent_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/NestedScrollView", b"hasNestedScrollingParent", b"(I)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/NestedScrollView#hasNestedScrollingParent(int)>
pub fn NestedScrollView::has_nested_scrolling_parent_int(
  self : NestedScrollView,
  type_ : Int32,
) -> Bool {
  let value = m_nested_scroll_view__has_nested_scrolling_parent_int.invoke_bool_i32(
    self.0,
    type_,
  )
  value
}

///|
let m_nested_scroll_view__is_fill_viewport : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/NestedScrollView", b"isFillViewport", b"()Z", false,
)

///|
/// Indicates whether this ScrollView's content is stretched to fill the viewport.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/NestedScrollView#isFillViewport()>
pub fn NestedScrollView::is_fill_viewport(self : NestedScrollView) -> Bool {
  let value = m_nested_scroll_view__is_fill_viewport.invoke_bool_0(self.0)
  value
}

///|
let m_nested_scroll_view__is_nested_scrolling_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/NestedScrollView", b"isNestedScrollingEnabled", b"()Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/NestedScrollView#isNestedScrollingEnabled()>
pub fn NestedScrollView::is_nested_scrolling_enabled(
  self : NestedScrollView,
) -> Bool {
  let value = m_nested_scroll_view__is_nested_scrolling_enabled.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_nested_scroll_view__is_smooth_scrolling_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/NestedScrollView", b"isSmoothScrollingEnabled", b"()Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/NestedScrollView#isSmoothScrollingEnabled()>
pub fn NestedScrollView::is_smooth_scrolling_enabled(
  self : NestedScrollView,
) -> Bool {
  let value = m_nested_scroll_view__is_smooth_scrolling_enabled.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_nested_scroll_view__max_scroll_amount : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/NestedScrollView", b"getMaxScrollAmount", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/NestedScrollView#getMaxScrollAmount()>
pub fn NestedScrollView::max_scroll_amount(self : NestedScrollView) -> Int32 {
  let value = m_nested_scroll_view__max_scroll_amount.invoke_i32_0(self.0)
  value
}

///|
let m_nested_scroll_view__measure_child : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/NestedScrollView", b"measureChild", b"(Landroid/view/View;II)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/NestedScrollView#measureChild(android.view.View,%20int,%20int)>
pub fn[T : @AndroidView.IsView] NestedScrollView::measure_child(
  self : NestedScrollView,
  child : T,
  parent_width_measure_spec : Int32,
  parent_height_measure_spec : Int32,
) -> Unit {
  m_nested_scroll_view__measure_child.invoke_void_obj_i32_i32(
    self.0,
    child.as_view().as_jobject(),
    parent_width_measure_spec,
    parent_height_measure_spec,
  )
}

///|
let m_nested_scroll_view__measure_child_with_margins : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/NestedScrollView", b"measureChildWithMargins", b"(Landroid/view/View;IIII)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/NestedScrollView#measureChildWithMargins(android.view.View,%20int,%20int,%20int,%20int)>
pub fn[T : @AndroidView.IsView] NestedScrollView::measure_child_with_margins(
  self : NestedScrollView,
  child : T,
  parent_width_measure_spec : Int32,
  width_used : Int32,
  parent_height_measure_spec : Int32,
  height_used : Int32,
) -> Unit {
  let args = m_nested_scroll_view__measure_child_with_margins.borrow_args(5)
  let held0 = child.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, parent_width_measure_spec)
  args.set_i32(2, width_used)
  args.set_i32(3, parent_height_measure_spec)
  args.set_i32(4, height_used)
  m_nested_scroll_view__measure_child_with_margins.invoke_void(self.0, args)
  m_nested_scroll_view__measure_child_with_margins.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_nested_scroll_view__nested_scroll_axes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/NestedScrollView", b"getNestedScrollAxes", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/NestedScrollView#getNestedScrollAxes()>
pub fn NestedScrollView::nested_scroll_axes(self : NestedScrollView) -> Int32 {
  let value = m_nested_scroll_view__nested_scroll_axes.invoke_i32_0(self.0)
  value
}

///|
let m_nested_scroll_view__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/NestedScrollView", b"<init>", b"(Landroid/content/Context;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/NestedScrollView#NestedScrollView(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] NestedScrollView::new(
  context : T,
) -> NestedScrollView {
  let made = m_nested_scroll_view__new.invoke_new_obj(
    context.as_context().as_jobject(),
  )
  match made {
    Some(obj) => NestedScrollView::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NestedScrollView::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_nested_scroll_view__new_attribute_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/NestedScrollView", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/NestedScrollView#NestedScrollView(android.content.Context,%20android.util.AttributeSet)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] NestedScrollView::new_attribute_set(
  context : T0,
  attrs : T1?,
) -> NestedScrollView {
  let args = m_nested_scroll_view__new_attribute_set.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = match attrs {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_attribute_set().as_jobject()
  }
  args.set_obj(1, held1)
  let made = m_nested_scroll_view__new_attribute_set.invoke_new(args)
  m_nested_scroll_view__new_attribute_set.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => NestedScrollView::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NestedScrollView::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_nested_scroll_view__new_attribute_set_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/NestedScrollView", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/NestedScrollView#NestedScrollView(android.content.Context,%20android.util.AttributeSet,%20int)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] NestedScrollView::new_attribute_set_int(
  context : T0,
  attrs : T1?,
  def_style_attr : Int32,
) -> NestedScrollView {
  let args = m_nested_scroll_view__new_attribute_set_int.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = match attrs {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_attribute_set().as_jobject()
  }
  args.set_obj(1, held1)
  args.set_i32(2, def_style_attr)
  let made = m_nested_scroll_view__new_attribute_set_int.invoke_new(args)
  m_nested_scroll_view__new_attribute_set_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => NestedScrollView::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NestedScrollView::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_nested_scroll_view__on_attached_to_window : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/NestedScrollView", b"onAttachedToWindow", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/NestedScrollView#onAttachedToWindow()>
pub fn NestedScrollView::on_attached_to_window(self : NestedScrollView) -> Unit {
  m_nested_scroll_view__on_attached_to_window.invoke_void_0(self.0)
}

///|
let m_nested_scroll_view__on_generic_motion_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/NestedScrollView", b"onGenericMotionEvent", b"(Landroid/view/MotionEvent;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/NestedScrollView#onGenericMotionEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] NestedScrollView::on_generic_motion_event(
  self : NestedScrollView,
  motion_event : T,
) -> Bool {
  let value = m_nested_scroll_view__on_generic_motion_event.invoke_bool_obj(
    self.0,
    motion_event.as_motion_event().as_jobject(),
  )
  value
}

///|
let m_nested_scroll_view__on_intercept_touch_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/NestedScrollView", b"onInterceptTouchEvent", b"(Landroid/view/MotionEvent;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/NestedScrollView#onInterceptTouchEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] NestedScrollView::on_intercept_touch_event(
  self : NestedScrollView,
  ev : T,
) -> Bool {
  let value = m_nested_scroll_view__on_intercept_touch_event.invoke_bool_obj(
    self.0,
    ev.as_motion_event().as_jobject(),
  )
  value
}

///|
let m_nested_scroll_view__on_layout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/NestedScrollView", b"onLayout", b"(ZIIII)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/NestedScrollView#onLayout(boolean,%20int,%20int,%20int,%20int)>
pub fn NestedScrollView::on_layout(
  self : NestedScrollView,
  changed : Bool,
  l : Int32,
  t : Int32,
  r : Int32,
  b : Int32,
) -> Unit {
  let args = m_nested_scroll_view__on_layout.borrow_args(5)
  args.set_bool(0, changed)
  args.set_i32(1, l)
  args.set_i32(2, t)
  args.set_i32(3, r)
  args.set_i32(4, b)
  m_nested_scroll_view__on_layout.invoke_void(self.0, args)
  m_nested_scroll_view__on_layout.release_args()
}

///|
let m_nested_scroll_view__on_measure : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/NestedScrollView", b"onMeasure", b"(II)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/NestedScrollView#onMeasure(int,%20int)>
pub fn NestedScrollView::on_measure(
  self : NestedScrollView,
  width_measure_spec : Int32,
  height_measure_spec : Int32,
) -> Unit {
  m_nested_scroll_view__on_measure.invoke_void_i32_i32(
    self.0,
    width_measure_spec,
    height_measure_spec,
  )
}

///|
let m_nested_scroll_view__on_nested_fling : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/NestedScrollView", b"onNestedFling", b"(Landroid/view/View;FFZ)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/NestedScrollView#onNestedFling(android.view.View,%20float,%20float,%20boolean)>
pub fn[T : @AndroidView.IsView] NestedScrollView::on_nested_fling(
  self : NestedScrollView,
  target : T,
  velocity_x : Float,
  velocity_y : Float,
  consumed : Bool,
) -> Bool {
  let args = m_nested_scroll_view__on_nested_fling.borrow_args(4)
  let held0 = target.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_f32(1, velocity_x)
  args.set_f32(2, velocity_y)
  args.set_bool(3, consumed)
  let value = m_nested_scroll_view__on_nested_fling.invoke_bool(self.0, args)
  m_nested_scroll_view__on_nested_fling.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_nested_scroll_view__on_nested_pre_fling : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/NestedScrollView", b"onNestedPreFling", b"(Landroid/view/View;FF)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/NestedScrollView#onNestedPreFling(android.view.View,%20float,%20float)>
pub fn[T : @AndroidView.IsView] NestedScrollView::on_nested_pre_fling(
  self : NestedScrollView,
  target : T,
  velocity_x : Float,
  velocity_y : Float,
) -> Bool {
  let args = m_nested_scroll_view__on_nested_pre_fling.borrow_args(3)
  let held0 = target.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_f32(1, velocity_x)
  args.set_f32(2, velocity_y)
  let value = m_nested_scroll_view__on_nested_pre_fling.invoke_bool(
    self.0,
    args,
  )
  m_nested_scroll_view__on_nested_pre_fling.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_nested_scroll_view__on_nested_pre_scroll : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/NestedScrollView", b"onNestedPreScroll", b"(Landroid/view/View;II[I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/NestedScrollView#onNestedPreScroll(android.view.View,%20int,%20int,%20int[])>
pub fn[T : @AndroidView.IsView] NestedScrollView::on_nested_pre_scroll(
  self : NestedScrollView,
  target : T,
  dx : Int32,
  dy : Int32,
  consumed : @JniRuntime.JIntArray,
) -> Unit {
  let args = m_nested_scroll_view__on_nested_pre_scroll.borrow_args(4)
  let held0 = target.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, dx)
  args.set_i32(2, dy)
  let held3 = consumed.as_jobject()
  args.set_obj(3, held3)
  m_nested_scroll_view__on_nested_pre_scroll.invoke_void(self.0, args)
  m_nested_scroll_view__on_nested_pre_scroll.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
}

///|
let m_nested_scroll_view__on_nested_pre_scroll_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/NestedScrollView", b"onNestedPreScroll", b"(Landroid/view/View;II[II)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/NestedScrollView#onNestedPreScroll(android.view.View,%20int,%20int,%20int[],%20int)>
pub fn[T : @AndroidView.IsView] NestedScrollView::on_nested_pre_scroll_int(
  self : NestedScrollView,
  target : T,
  dx : Int32,
  dy : Int32,
  consumed : @JniRuntime.JIntArray,
  type_ : Int32,
) -> Unit {
  let args = m_nested_scroll_view__on_nested_pre_scroll_int.borrow_args(5)
  let held0 = target.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, dx)
  args.set_i32(2, dy)
  let held3 = consumed.as_jobject()
  args.set_obj(3, held3)
  args.set_i32(4, type_)
  m_nested_scroll_view__on_nested_pre_scroll_int.invoke_void(self.0, args)
  m_nested_scroll_view__on_nested_pre_scroll_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
}

///|
let m_nested_scroll_view__on_nested_scroll : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/NestedScrollView", b"onNestedScroll", b"(Landroid/view/View;IIII)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/NestedScrollView#onNestedScroll(android.view.View,%20int,%20int,%20int,%20int)>
pub fn[T : @AndroidView.IsView] NestedScrollView::on_nested_scroll(
  self : NestedScrollView,
  target : T,
  dx_consumed : Int32,
  dy_consumed : Int32,
  dx_unconsumed : Int32,
  dy_unconsumed : Int32,
) -> Unit {
  let args = m_nested_scroll_view__on_nested_scroll.borrow_args(5)
  let held0 = target.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, dx_consumed)
  args.set_i32(2, dy_consumed)
  args.set_i32(3, dx_unconsumed)
  args.set_i32(4, dy_unconsumed)
  m_nested_scroll_view__on_nested_scroll.invoke_void(self.0, args)
  m_nested_scroll_view__on_nested_scroll.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_nested_scroll_view__on_nested_scroll_accepted : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/NestedScrollView", b"onNestedScrollAccepted", b"(Landroid/view/View;Landroid/view/View;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/NestedScrollView#onNestedScrollAccepted(android.view.View,%20android.view.View,%20int)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsView] NestedScrollView::on_nested_scroll_accepted(
  self : NestedScrollView,
  child : T0,
  target : T1,
  axes : Int32,
) -> Unit {
  let args = m_nested_scroll_view__on_nested_scroll_accepted.borrow_args(3)
  let held0 = child.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = target.as_view().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, axes)
  m_nested_scroll_view__on_nested_scroll_accepted.invoke_void(self.0, args)
  m_nested_scroll_view__on_nested_scroll_accepted.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_nested_scroll_view__on_nested_scroll_accepted_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/NestedScrollView", b"onNestedScrollAccepted", b"(Landroid/view/View;Landroid/view/View;II)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/NestedScrollView#onNestedScrollAccepted(android.view.View,%20android.view.View,%20int,%20int)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsView] NestedScrollView::on_nested_scroll_accepted_int(
  self : NestedScrollView,
  child : T0,
  target : T1,
  axes : Int32,
  type_ : Int32,
) -> Unit {
  let args = m_nested_scroll_view__on_nested_scroll_accepted_int.borrow_args(4)
  let held0 = child.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = target.as_view().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, axes)
  args.set_i32(3, type_)
  m_nested_scroll_view__on_nested_scroll_accepted_int.invoke_void(self.0, args)
  m_nested_scroll_view__on_nested_scroll_accepted_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_nested_scroll_view__on_nested_scroll_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/NestedScrollView", b"onNestedScroll", b"(Landroid/view/View;IIIII)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/NestedScrollView#onNestedScroll(android.view.View,%20int,%20int,%20int,%20int,%20int)>
pub fn[T : @AndroidView.IsView] NestedScrollView::on_nested_scroll_int(
  self : NestedScrollView,
  target : T,
  dx_consumed : Int32,
  dy_consumed : Int32,
  dx_unconsumed : Int32,
  dy_unconsumed : Int32,
  type_ : Int32,
) -> Unit {
  let args = m_nested_scroll_view__on_nested_scroll_int.borrow_args(6)
  let held0 = target.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, dx_consumed)
  args.set_i32(2, dy_consumed)
  args.set_i32(3, dx_unconsumed)
  args.set_i32(4, dy_unconsumed)
  args.set_i32(5, type_)
  m_nested_scroll_view__on_nested_scroll_int.invoke_void(self.0, args)
  m_nested_scroll_view__on_nested_scroll_int.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_nested_scroll_view__on_nested_scroll_int_array_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/NestedScrollView", b"onNestedScroll", b"(Landroid/view/View;IIIII[I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/NestedScrollView#onNestedScroll(android.view.View,%20int,%20int,%20int,%20int,%20int,%20int[])>
pub fn[T : @AndroidView.IsView] NestedScrollView::on_nested_scroll_int_array_int(
  self : NestedScrollView,
  target : T,
  dx_consumed : Int32,
  dy_consumed : Int32,
  dx_unconsumed : Int32,
  dy_unconsumed : Int32,
  type_ : Int32,
  consumed : @JniRuntime.JIntArray,
) -> Unit {
  let args = m_nested_scroll_view__on_nested_scroll_int_array_int.borrow_args(7)
  let held0 = target.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, dx_consumed)
  args.set_i32(2, dy_consumed)
  args.set_i32(3, dx_unconsumed)
  args.set_i32(4, dy_unconsumed)
  args.set_i32(5, type_)
  let held6 = consumed.as_jobject()
  args.set_obj(6, held6)
  m_nested_scroll_view__on_nested_scroll_int_array_int.invoke_void(self.0, args)
  m_nested_scroll_view__on_nested_scroll_int_array_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held6)
}

///|
let m_nested_scroll_view__on_over_scrolled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/NestedScrollView", b"onOverScrolled", b"(IIZZ)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/NestedScrollView#onOverScrolled(int,%20int,%20boolean,%20boolean)>
pub fn NestedScrollView::on_over_scrolled(
  self : NestedScrollView,
  scroll_x : Int32,
  scroll_y : Int32,
  clamped_x : Bool,
  clamped_y : Bool,
) -> Unit {
  let args = m_nested_scroll_view__on_over_scrolled.borrow_args(4)
  args.set_i32(0, scroll_x)
  args.set_i32(1, scroll_y)
  args.set_bool(2, clamped_x)
  args.set_bool(3, clamped_y)
  m_nested_scroll_view__on_over_scrolled.invoke_void(self.0, args)
  m_nested_scroll_view__on_over_scrolled.release_args()
}

///|
let m_nested_scroll_view__on_request_focus_in_descendants : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/NestedScrollView", b"onRequestFocusInDescendants", b"(ILandroid/graphics/Rect;)Z",
  false,
)

///|
/// When looking for focus in children of a scroll view, need to be a little more careful not to give focus to something that is scrolled off screen.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/NestedScrollView#onRequestFocusInDescendants(int,%20android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] NestedScrollView::on_request_focus_in_descendants(
  self : NestedScrollView,
  direction : Int32,
  previously_focused_rect : T,
) -> Bool {
  let args = m_nested_scroll_view__on_request_focus_in_descendants.borrow_args(
    2,
  )
  args.set_i32(0, direction)
  let held1 = previously_focused_rect.as_rect().as_jobject()
  args.set_obj(1, held1)
  let value = m_nested_scroll_view__on_request_focus_in_descendants.invoke_bool(
    self.0,
    args,
  )
  m_nested_scroll_view__on_request_focus_in_descendants.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_nested_scroll_view__on_restore_instance_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/NestedScrollView", b"onRestoreInstanceState", b"(Landroid/os/Parcelable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/NestedScrollView#onRestoreInstanceState(android.os.Parcelable)>
pub fn[T : @AndroidOs.IsParcelable] NestedScrollView::on_restore_instance_state(
  self : NestedScrollView,
  state : T,
) -> Unit {
  m_nested_scroll_view__on_restore_instance_state.invoke_void_obj(
    self.0,
    state.as_parcelable().as_jobject(),
  )
}

///|
let m_nested_scroll_view__on_save_instance_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/NestedScrollView", b"onSaveInstanceState", b"()Landroid/os/Parcelable;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/NestedScrollView#onSaveInstanceState()>
pub fn NestedScrollView::on_save_instance_state(
  self : NestedScrollView,
) -> @AndroidOs.Parcelable {
  let value = m_nested_scroll_view__on_save_instance_state.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable::from_jobject(obj)
  }
}

///|
let m_nested_scroll_view__on_scroll_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/NestedScrollView", b"onScrollChanged", b"(IIII)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/NestedScrollView#onScrollChanged(int,%20int,%20int,%20int)>
pub fn NestedScrollView::on_scroll_changed(
  self : NestedScrollView,
  l : Int32,
  t : Int32,
  oldl : Int32,
  oldt : Int32,
) -> Unit {
  m_nested_scroll_view__on_scroll_changed.invoke_void_i32_i32_i32_i32(
    self.0,
    l,
    t,
    oldl,
    oldt,
  )
}

///|
let m_nested_scroll_view__on_size_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/NestedScrollView", b"onSizeChanged", b"(IIII)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/NestedScrollView#onSizeChanged(int,%20int,%20int,%20int)>
pub fn NestedScrollView::on_size_changed(
  self : NestedScrollView,
  w : Int32,
  h : Int32,
  oldw : Int32,
  oldh : Int32,
) -> Unit {
  m_nested_scroll_view__on_size_changed.invoke_void_i32_i32_i32_i32(
    self.0,
    w,
    h,
    oldw,
    oldh,
  )
}

///|
let m_nested_scroll_view__on_start_nested_scroll : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/NestedScrollView", b"onStartNestedScroll", b"(Landroid/view/View;Landroid/view/View;I)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/NestedScrollView#onStartNestedScroll(android.view.View,%20android.view.View,%20int)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsView] NestedScrollView::on_start_nested_scroll(
  self : NestedScrollView,
  child : T0,
  target : T1,
  axes : Int32,
) -> Bool {
  let args = m_nested_scroll_view__on_start_nested_scroll.borrow_args(3)
  let held0 = child.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = target.as_view().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, axes)
  let value = m_nested_scroll_view__on_start_nested_scroll.invoke_bool(
    self.0,
    args,
  )
  m_nested_scroll_view__on_start_nested_scroll.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_nested_scroll_view__on_start_nested_scroll_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/NestedScrollView", b"onStartNestedScroll", b"(Landroid/view/View;Landroid/view/View;II)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/NestedScrollView#onStartNestedScroll(android.view.View,%20android.view.View,%20int,%20int)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsView] NestedScrollView::on_start_nested_scroll_int(
  self : NestedScrollView,
  child : T0,
  target : T1,
  axes : Int32,
  type_ : Int32,
) -> Bool {
  let args = m_nested_scroll_view__on_start_nested_scroll_int.borrow_args(4)
  let held0 = child.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = target.as_view().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, axes)
  args.set_i32(3, type_)
  let value = m_nested_scroll_view__on_start_nested_scroll_int.invoke_bool(
    self.0,
    args,
  )
  m_nested_scroll_view__on_start_nested_scroll_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_nested_scroll_view__on_stop_nested_scroll : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/NestedScrollView", b"onStopNestedScroll", b"(Landroid/view/View;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/NestedScrollView#onStopNestedScroll(android.view.View)>
pub fn[T : @AndroidView.IsView] NestedScrollView::on_stop_nested_scroll(
  self : NestedScrollView,
  target : T,
) -> Unit {
  m_nested_scroll_view__on_stop_nested_scroll.invoke_void_obj(
    self.0,
    target.as_view().as_jobject(),
  )
}

///|
let m_nested_scroll_view__on_stop_nested_scroll_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/NestedScrollView", b"onStopNestedScroll", b"(Landroid/view/View;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/NestedScrollView#onStopNestedScroll(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] NestedScrollView::on_stop_nested_scroll_int(
  self : NestedScrollView,
  target : T,
  type_ : Int32,
) -> Unit {
  m_nested_scroll_view__on_stop_nested_scroll_int.invoke_void_obj_i32(
    self.0,
    target.as_view().as_jobject(),
    type_,
  )
}

///|
let m_nested_scroll_view__on_touch_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/NestedScrollView", b"onTouchEvent", b"(Landroid/view/MotionEvent;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/NestedScrollView#onTouchEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] NestedScrollView::on_touch_event(
  self : NestedScrollView,
  motion_event : T,
) -> Bool {
  let value = m_nested_scroll_view__on_touch_event.invoke_bool_obj(
    self.0,
    motion_event.as_motion_event().as_jobject(),
  )
  value
}

///|
let m_nested_scroll_view__page_scroll : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/NestedScrollView", b"pageScroll", b"(I)Z", false,
)

///|
/// Handles scrolling in response to a "page up/down" shortcut press.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/NestedScrollView#pageScroll(int)>
pub fn NestedScrollView::page_scroll(
  self : NestedScrollView,
  direction : Int32,
) -> Bool {
  let value = m_nested_scroll_view__page_scroll.invoke_bool_i32(
    self.0,
    direction,
  )
  value
}

///|
let m_nested_scroll_view__request_child_focus : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/NestedScrollView", b"requestChildFocus", b"(Landroid/view/View;Landroid/view/View;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/NestedScrollView#requestChildFocus(android.view.View,%20android.view.View)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsView] NestedScrollView::request_child_focus(
  self : NestedScrollView,
  child : T0,
  focused : T1,
) -> Unit {
  m_nested_scroll_view__request_child_focus.invoke_void_obj_obj(
    self.0,
    child.as_view().as_jobject(),
    focused.as_view().as_jobject(),
  )
}

///|
let m_nested_scroll_view__request_child_rectangle_on_screen : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/NestedScrollView", b"requestChildRectangleOnScreen", b"(Landroid/view/View;Landroid/graphics/Rect;Z)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/NestedScrollView#requestChildRectangleOnScreen(android.view.View,%20android.graphics.Rect,%20boolean)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidGraphics.IsRect] NestedScrollView::request_child_rectangle_on_screen(
  self : NestedScrollView,
  child : T0,
  rectangle : T1,
  immediate : Bool,
) -> Bool {
  let args = m_nested_scroll_view__request_child_rectangle_on_screen.borrow_args(
    3,
  )
  let held0 = child.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = rectangle.as_rect().as_jobject()
  args.set_obj(1, held1)
  args.set_bool(2, immediate)
  let value = m_nested_scroll_view__request_child_rectangle_on_screen.invoke_bool(
    self.0,
    args,
  )
  m_nested_scroll_view__request_child_rectangle_on_screen.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_nested_scroll_view__request_disallow_intercept_touch_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/NestedScrollView", b"requestDisallowInterceptTouchEvent",
  b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/NestedScrollView#requestDisallowInterceptTouchEvent(boolean)>
pub fn NestedScrollView::request_disallow_intercept_touch_event(
  self : NestedScrollView,
  disallow_intercept : Bool,
) -> Unit {
  m_nested_scroll_view__request_disallow_intercept_touch_event.invoke_void_bool(
    self.0,
    disallow_intercept,
  )
}

///|
let m_nested_scroll_view__request_layout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/NestedScrollView", b"requestLayout", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/NestedScrollView#requestLayout()>
pub fn NestedScrollView::request_layout(self : NestedScrollView) -> Unit {
  m_nested_scroll_view__request_layout.invoke_void_0(self.0)
}

///|
let m_nested_scroll_view__scroll_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/NestedScrollView", b"scrollTo", b"(II)V", false,
)

///|
/// This version also clamps the scrolling to the bounds of our child.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/NestedScrollView#scrollTo(int,%20int)>
pub fn NestedScrollView::scroll_to(
  self : NestedScrollView,
  x : Int32,
  y : Int32,
) -> Unit {
  m_nested_scroll_view__scroll_to.invoke_void_i32_i32(self.0, x, y)
}

///|
let m_nested_scroll_view__set_fill_viewport : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/NestedScrollView", b"setFillViewport", b"(Z)V", false,
)

///|
/// Set whether this ScrollView should stretch its content height to fill the viewport or not.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/NestedScrollView#setFillViewport(boolean)>
pub fn NestedScrollView::set_fill_viewport(
  self : NestedScrollView,
  fill_viewport : Bool,
) -> Unit {
  m_nested_scroll_view__set_fill_viewport.invoke_void_bool(
    self.0,
    fill_viewport,
  )
}

///|
let m_nested_scroll_view__set_nested_scrolling_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/NestedScrollView", b"setNestedScrollingEnabled", b"(Z)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/NestedScrollView#setNestedScrollingEnabled(boolean)>
pub fn NestedScrollView::set_nested_scrolling_enabled(
  self : NestedScrollView,
  enabled : Bool,
) -> Unit {
  m_nested_scroll_view__set_nested_scrolling_enabled.invoke_void_bool(
    self.0,
    enabled,
  )
}

///|
let m_nested_scroll_view__set_on_scroll_change_listener_on_scroll_change_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/NestedScrollView", b"setOnScrollChangeListener", b"(Landroidx/core/widget/NestedScrollView$OnScrollChangeListener;)V",
  false,
)

///|
/// Register a callback to be invoked when the scroll X or Y positions of this view change.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/NestedScrollView#setOnScrollChangeListener(androidx.core.widget.NestedScrollView.OnScrollChangeListener)>
pub fn[T : IsNestedScrollView_OnScrollChangeListener] NestedScrollView::set_on_scroll_change_listener_on_scroll_change_listener(
  self : NestedScrollView,
  l : T,
) -> Unit {
  m_nested_scroll_view__set_on_scroll_change_listener_on_scroll_change_listener.invoke_void_obj(
    self.0,
    l.as_nested_scroll_view_on_scroll_change_listener().as_jobject(),
  )
}

///|
let m_nested_scroll_view__set_smooth_scrolling_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/NestedScrollView", b"setSmoothScrollingEnabled", b"(Z)V",
  false,
)

///|
/// Set whether arrow scrolling will animate its transition.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/NestedScrollView#setSmoothScrollingEnabled(boolean)>
pub fn NestedScrollView::set_smooth_scrolling_enabled(
  self : NestedScrollView,
  smooth_scrolling_enabled : Bool,
) -> Unit {
  m_nested_scroll_view__set_smooth_scrolling_enabled.invoke_void_bool(
    self.0,
    smooth_scrolling_enabled,
  )
}

///|
let m_nested_scroll_view__should_delay_child_pressed_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/NestedScrollView", b"shouldDelayChildPressedState", b"()Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/NestedScrollView#shouldDelayChildPressedState()>
pub fn NestedScrollView::should_delay_child_pressed_state(
  self : NestedScrollView,
) -> Bool {
  let value = m_nested_scroll_view__should_delay_child_pressed_state.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_nested_scroll_view__smooth_scroll_by : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/NestedScrollView", b"smoothScrollBy", b"(II)V", false,
)

///|
/// Like `View#scrollBy`, but scroll smoothly instead of immediately.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/NestedScrollView#smoothScrollBy(int,%20int)>
pub fn NestedScrollView::smooth_scroll_by(
  self : NestedScrollView,
  dx : Int32,
  dy : Int32,
) -> Unit {
  m_nested_scroll_view__smooth_scroll_by.invoke_void_i32_i32(self.0, dx, dy)
}

///|
let m_nested_scroll_view__smooth_scroll_by_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/NestedScrollView", b"smoothScrollBy", b"(III)V", false,
)

///|
/// Like `View#scrollBy`, but scroll smoothly instead of immediately.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/NestedScrollView#smoothScrollBy(int,%20int,%20int)>
pub fn NestedScrollView::smooth_scroll_by_int(
  self : NestedScrollView,
  dx : Int32,
  dy : Int32,
  scroll_duration_ms : Int32,
) -> Unit {
  let args = m_nested_scroll_view__smooth_scroll_by_int.borrow_args(3)
  args.set_i32(0, dx)
  args.set_i32(1, dy)
  args.set_i32(2, scroll_duration_ms)
  m_nested_scroll_view__smooth_scroll_by_int.invoke_void(self.0, args)
  m_nested_scroll_view__smooth_scroll_by_int.release_args()
}

///|
let m_nested_scroll_view__smooth_scroll_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/NestedScrollView", b"smoothScrollTo", b"(II)V", false,
)

///|
/// Like `#scrollTo`, but scroll smoothly instead of immediately.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/NestedScrollView#smoothScrollTo(int,%20int)>
pub fn NestedScrollView::smooth_scroll_to(
  self : NestedScrollView,
  x : Int32,
  y : Int32,
) -> Unit {
  m_nested_scroll_view__smooth_scroll_to.invoke_void_i32_i32(self.0, x, y)
}

///|
let m_nested_scroll_view__smooth_scroll_to_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/NestedScrollView", b"smoothScrollTo", b"(III)V", false,
)

///|
/// Like `#scrollTo`, but scroll smoothly instead of immediately.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/NestedScrollView#smoothScrollTo(int,%20int,%20int)>
pub fn NestedScrollView::smooth_scroll_to_int(
  self : NestedScrollView,
  x : Int32,
  y : Int32,
  scroll_duration_ms : Int32,
) -> Unit {
  let args = m_nested_scroll_view__smooth_scroll_to_int.borrow_args(3)
  args.set_i32(0, x)
  args.set_i32(1, y)
  args.set_i32(2, scroll_duration_ms)
  m_nested_scroll_view__smooth_scroll_to_int.invoke_void(self.0, args)
  m_nested_scroll_view__smooth_scroll_to_int.release_args()
}

///|
let m_nested_scroll_view__start_nested_scroll : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/NestedScrollView", b"startNestedScroll", b"(I)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/NestedScrollView#startNestedScroll(int)>
pub fn NestedScrollView::start_nested_scroll(
  self : NestedScrollView,
  axes : Int32,
) -> Bool {
  let value = m_nested_scroll_view__start_nested_scroll.invoke_bool_i32(
    self.0,
    axes,
  )
  value
}

///|
let m_nested_scroll_view__start_nested_scroll_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/NestedScrollView", b"startNestedScroll", b"(II)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/NestedScrollView#startNestedScroll(int,%20int)>
pub fn NestedScrollView::start_nested_scroll_int(
  self : NestedScrollView,
  axes : Int32,
  type_ : Int32,
) -> Bool {
  let args = m_nested_scroll_view__start_nested_scroll_int.borrow_args(2)
  args.set_i32(0, axes)
  args.set_i32(1, type_)
  let value = m_nested_scroll_view__start_nested_scroll_int.invoke_bool(
    self.0,
    args,
  )
  m_nested_scroll_view__start_nested_scroll_int.release_args()
  value
}

///|
let m_nested_scroll_view__stop_nested_scroll : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/NestedScrollView", b"stopNestedScroll", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/NestedScrollView#stopNestedScroll()>
pub fn NestedScrollView::stop_nested_scroll(self : NestedScrollView) -> Unit {
  m_nested_scroll_view__stop_nested_scroll.invoke_void_0(self.0)
}

///|
let m_nested_scroll_view__stop_nested_scroll_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/NestedScrollView", b"stopNestedScroll", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/NestedScrollView#stopNestedScroll(int)>
pub fn NestedScrollView::stop_nested_scroll_int(
  self : NestedScrollView,
  type_ : Int32,
) -> Unit {
  m_nested_scroll_view__stop_nested_scroll_int.invoke_void_i32(self.0, type_)
}

///|
let m_nested_scroll_view__top_fading_edge_strength : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/NestedScrollView", b"getTopFadingEdgeStrength", b"()F",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/NestedScrollView#getTopFadingEdgeStrength()>
pub fn NestedScrollView::top_fading_edge_strength(
  self : NestedScrollView,
) -> Float {
  let value = m_nested_scroll_view__top_fading_edge_strength.invoke_f32_0(
    self.0,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] NestedScrollView::cast(
  obj : T,
) -> NestedScrollView? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Describes how the foreground is positioned.
/// Docs: <https://developer.android.com/reference/android/widget/FrameLayout#setForegroundGravity(int)>
pub fn NestedScrollView::set_foreground_gravity(
  self : NestedScrollView,
  foreground_gravity : Int32,
) -> Unit {
  self.as_frame_layout().set_foreground_gravity(foreground_gravity)
}

///|
/// Returns a set of layout parameters with a width of `android.view.ViewGroup.LayoutParams#MATCH_PARENT`, and a height of `android.view.ViewGroup.LayoutParams#MATCH_PARENT`.
/// Docs: <https://developer.android.com/reference/android/widget/FrameLayout#generateDefaultLayoutParams()>
pub fn NestedScrollView::generate_default_layout_params(
  self : NestedScrollView,
) -> @AndroidWidget.FrameLayout_LayoutParams? {
  self.as_frame_layout().generate_default_layout_params()
}

///|
/// Sets whether to consider all children, or just those in the VISIBLE or INVISIBLE state, when measuring.
/// Docs: <https://developer.android.com/reference/android/widget/FrameLayout#setMeasureAllChildren(boolean)>
pub fn NestedScrollView::set_measure_all_children(
  self : NestedScrollView,
  measure_all : Bool,
) -> Unit {
  self.as_frame_layout().set_measure_all_children(measure_all)
}

///|
/// Determines whether all children, or just those in the VISIBLE or INVISIBLE state, are considered when measuring.
/// Docs: <https://developer.android.com/reference/android/widget/FrameLayout#getConsiderGoneChildrenWhenMeasuring()>
pub fn NestedScrollView::consider_gone_children_when_measuring(
  self : NestedScrollView,
) -> Bool {
  self.as_frame_layout().consider_gone_children_when_measuring()
}

///|
/// Determines whether all children, or just those in the VISIBLE or INVISIBLE state, are considered when measuring.
/// Docs: <https://developer.android.com/reference/android/widget/FrameLayout#getMeasureAllChildren()>
pub fn NestedScrollView::measure_all_children(self : NestedScrollView) -> Bool {
  self.as_frame_layout().measure_all_children()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/FrameLayout#generateLayoutParams(android.util.AttributeSet)>
pub fn[T : @AndroidUtil.IsAttributeSet] NestedScrollView::generate_layout_params(
  self : NestedScrollView,
  attrs : T,
) -> @AndroidWidget.FrameLayout_LayoutParams? {
  self.as_frame_layout().generate_layout_params(attrs)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/FrameLayout#checkLayoutParams(android.view.ViewGroup.LayoutParams)>
pub fn[T : @AndroidView.IsViewGroup_LayoutParams] NestedScrollView::check_layout_params(
  self : NestedScrollView,
  p : T,
) -> Bool {
  self.as_frame_layout().check_layout_params(p)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/FrameLayout#generateLayoutParams(android.view.ViewGroup.LayoutParams)>
pub fn[T : @AndroidView.IsViewGroup_LayoutParams] NestedScrollView::generate_layout_params_layout_params(
  self : NestedScrollView,
  lp : T,
) -> @AndroidView.ViewGroup_LayoutParams? {
  self.as_frame_layout().generate_layout_params_layout_params(lp)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/FrameLayout#getAccessibilityClassName()>
pub fn NestedScrollView::accessibility_class_name(
  self : NestedScrollView,
) -> @JavaLang.CharSequence? {
  self.as_frame_layout().accessibility_class_name()
}

///|
/// Gets the descendant focusability of this view group.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getDescendantFocusability()>
pub fn NestedScrollView::descendant_focusability(
  self : NestedScrollView,
) -> Int32 {
  self.as_view_group().descendant_focusability()
}

///|
/// Set the descendant focusability of this view group.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setDescendantFocusability(int)>
pub fn NestedScrollView::set_descendant_focusability(
  self : NestedScrollView,
  focusability : Int32,
) -> Unit {
  self.as_view_group().set_descendant_focusability(focusability)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#focusableViewAvailable(android.view.View)>
pub fn[T : @AndroidView.IsView] NestedScrollView::focusable_view_available(
  self : NestedScrollView,
  v : T,
) -> Unit {
  self.as_view_group().focusable_view_available(v)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#showContextMenuForChild(android.view.View)>
pub fn[T : @AndroidView.IsView] NestedScrollView::show_context_menu_for_child(
  self : NestedScrollView,
  original_view : T,
) -> Bool {
  self.as_view_group().show_context_menu_for_child(original_view)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#showContextMenuForChild(android.view.View,%20float,%20float)>
pub fn[T : @AndroidView.IsView] NestedScrollView::show_context_menu_for_child_float_float(
  self : NestedScrollView,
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
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsActionMode_Callback] NestedScrollView::start_action_mode_for_child(
  self : NestedScrollView,
  original_view : T0,
  callback : T1,
) -> @AndroidView.ActionMode? {
  self.as_view_group().start_action_mode_for_child(original_view, callback)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#startActionModeForChild(android.view.View,%20android.view.ActionMode.Callback,%20int)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsActionMode_Callback] NestedScrollView::start_action_mode_for_child_int(
  self : NestedScrollView,
  original_view : T0,
  callback : T1,
  type_ : Int32,
) -> @AndroidView.ActionMode? {
  self
  .as_view_group()
  .start_action_mode_for_child_int(original_view, callback, type_)
}

///|
/// Find the nearest view in the specified direction that wants to take focus.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#focusSearch(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] NestedScrollView::focus_search_view_int(
  self : NestedScrollView,
  focused : T,
  direction : Int32,
) -> @AndroidView.View? {
  self.as_view_group().focus_search_view_int(focused, direction)
}

///|
/// Called when a child view has changed whether or not it is tracking transient state.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#childHasTransientStateChanged(android.view.View,%20boolean)>
pub fn[T : @AndroidView.IsView] NestedScrollView::child_has_transient_state_changed(
  self : NestedScrollView,
  child : T,
  child_has_transient_state : Bool,
) -> Unit {
  self
  .as_view_group()
  .child_has_transient_state_changed(child, child_has_transient_state)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#hasTransientState()>
pub fn NestedScrollView::has_transient_state(self : NestedScrollView) -> Bool {
  self.as_view_group().has_transient_state()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchUnhandledMove(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] NestedScrollView::dispatch_unhandled_move(
  self : NestedScrollView,
  focused : T,
  direction : Int32,
) -> Bool {
  self.as_view_group().dispatch_unhandled_move(focused, direction)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#clearChildFocus(android.view.View)>
pub fn[T : @AndroidView.IsView] NestedScrollView::clear_child_focus(
  self : NestedScrollView,
  child : T,
) -> Unit {
  self.as_view_group().clear_child_focus(child)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#clearFocus()>
pub fn NestedScrollView::clear_focus(self : NestedScrollView) -> Unit {
  self.as_view_group().clear_focus()
}

///|
/// Returns the focused child of this view, if any.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getFocusedChild()>
pub fn NestedScrollView::focused_child(
  self : NestedScrollView,
) -> @AndroidView.View? {
  self.as_view_group().focused_child()
}

///|
/// Returns true if this view has or contains focus
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#hasFocus()>
pub fn NestedScrollView::has_focus(self : NestedScrollView) -> Bool {
  self.as_view_group().has_focus()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#findFocus()>
pub fn NestedScrollView::find_focus(
  self : NestedScrollView,
) -> @AndroidView.View? {
  self.as_view_group().find_focus()
}

///|
/// signature: (Ljava/util/ArrayList<Landroid/view/View;>;II)V
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addFocusables(java.util.ArrayList,%20int,%20int)>
pub fn[T : @JavaUtil.IsArrayList] NestedScrollView::add_focusables_int(
  self : NestedScrollView,
  views : T,
  direction : Int32,
  focusable_mode : Int32,
) -> Unit {
  self.as_view_group().add_focusables_int(views, direction, focusable_mode)
}

///|
/// signature: (Ljava/util/Collection<Landroid/view/View;>;I)V
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addKeyboardNavigationClusters(java.util.Collection,%20int)>
pub fn[T : @JavaUtil.IsCollection] NestedScrollView::add_keyboard_navigation_clusters(
  self : NestedScrollView,
  views : T,
  direction : Int32,
) -> Unit {
  self.as_view_group().add_keyboard_navigation_clusters(views, direction)
}

///|
/// Set whether this ViewGroup should ignore focus requests for itself and its children.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setTouchscreenBlocksFocus(boolean)>
pub fn NestedScrollView::set_touchscreen_blocks_focus(
  self : NestedScrollView,
  touchscreen_blocks_focus : Bool,
) -> Unit {
  self.as_view_group().set_touchscreen_blocks_focus(touchscreen_blocks_focus)
}

///|
/// Check whether this ViewGroup should ignore focus requests for itself and its children.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getTouchscreenBlocksFocus()>
pub fn NestedScrollView::touchscreen_blocks_focus(
  self : NestedScrollView,
) -> Bool {
  self.as_view_group().touchscreen_blocks_focus()
}

///|
/// signature: (Ljava/util/ArrayList<Landroid/view/View;>;Ljava/lang/CharSequence;I)V
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#findViewsWithText(java.util.ArrayList,%20java.lang.CharSequence,%20int)>
pub fn[T0 : @JavaUtil.IsArrayList, T1 : @JavaLang.ToCharSequence] NestedScrollView::find_views_with_text(
  self : NestedScrollView,
  out_views : T0,
  text : T1,
  flags : Int32,
) -> Unit {
  self.as_view_group().find_views_with_text(out_views, text, flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchWindowFocusChanged(boolean)>
pub fn NestedScrollView::dispatch_window_focus_changed(
  self : NestedScrollView,
  has_focus : Bool,
) -> Unit {
  self.as_view_group().dispatch_window_focus_changed(has_focus)
}

///|
/// signature: (Ljava/util/ArrayList<Landroid/view/View;>;)V
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addTouchables(java.util.ArrayList)>
pub fn[T : @JavaUtil.IsArrayList] NestedScrollView::add_touchables(
  self : NestedScrollView,
  views : T,
) -> Unit {
  self.as_view_group().add_touchables(views)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchDisplayHint(int)>
pub fn NestedScrollView::dispatch_display_hint(
  self : NestedScrollView,
  hint : Int32,
) -> Unit {
  self.as_view_group().dispatch_display_hint(hint)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchVisibilityChanged(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] NestedScrollView::dispatch_visibility_changed(
  self : NestedScrollView,
  changed_view : T,
  visibility : Int32,
) -> Unit {
  self.as_view_group().dispatch_visibility_changed(changed_view, visibility)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchWindowVisibilityChanged(int)>
pub fn NestedScrollView::dispatch_window_visibility_changed(
  self : NestedScrollView,
  visibility : Int32,
) -> Unit {
  self.as_view_group().dispatch_window_visibility_changed(visibility)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchConfigurationChanged(android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] NestedScrollView::dispatch_configuration_changed(
  self : NestedScrollView,
  new_config : T,
) -> Unit {
  self.as_view_group().dispatch_configuration_changed(new_config)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#recomputeViewAttributes(android.view.View)>
pub fn[T : @AndroidView.IsView] NestedScrollView::recompute_view_attributes(
  self : NestedScrollView,
  child : T,
) -> Unit {
  self.as_view_group().recompute_view_attributes(child)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#bringChildToFront(android.view.View)>
pub fn[T : @AndroidView.IsView] NestedScrollView::bring_child_to_front(
  self : NestedScrollView,
  child : T,
) -> Unit {
  self.as_view_group().bring_child_to_front(child)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchDragEvent(android.view.DragEvent)>
pub fn[T : @AndroidView.IsDragEvent] NestedScrollView::dispatch_drag_event(
  self : NestedScrollView,
  event : T,
) -> Bool {
  self.as_view_group().dispatch_drag_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchWindowSystemUiVisiblityChanged(int)>
pub fn NestedScrollView::dispatch_window_system_ui_visiblity_changed(
  self : NestedScrollView,
  visible : Int32,
) -> Unit {
  self.as_view_group().dispatch_window_system_ui_visiblity_changed(visible)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchSystemUiVisibilityChanged(int)>
pub fn NestedScrollView::dispatch_system_ui_visibility_changed(
  self : NestedScrollView,
  visible : Int32,
) -> Unit {
  self.as_view_group().dispatch_system_ui_visibility_changed(visible)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchKeyEventPreIme(android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] NestedScrollView::dispatch_key_event_pre_ime(
  self : NestedScrollView,
  event : T,
) -> Bool {
  self.as_view_group().dispatch_key_event_pre_ime(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchKeyShortcutEvent(android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] NestedScrollView::dispatch_key_shortcut_event(
  self : NestedScrollView,
  event : T,
) -> Bool {
  self.as_view_group().dispatch_key_shortcut_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchTrackballEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] NestedScrollView::dispatch_trackball_event(
  self : NestedScrollView,
  event : T,
) -> Bool {
  self.as_view_group().dispatch_trackball_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchCapturedPointerEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] NestedScrollView::dispatch_captured_pointer_event(
  self : NestedScrollView,
  event : T,
) -> Bool {
  self.as_view_group().dispatch_captured_pointer_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchPointerCaptureChanged(boolean)>
pub fn NestedScrollView::dispatch_pointer_capture_changed(
  self : NestedScrollView,
  has_capture : Bool,
) -> Unit {
  self.as_view_group().dispatch_pointer_capture_changed(has_capture)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onResolvePointerIcon(android.view.MotionEvent,%20int)>
pub fn[T : @AndroidView.IsMotionEvent] NestedScrollView::on_resolve_pointer_icon(
  self : NestedScrollView,
  event : T,
  pointer_index : Int32,
) -> @AndroidView.PointerIcon? {
  self.as_view_group().on_resolve_pointer_icon(event, pointer_index)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchHoverEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] NestedScrollView::dispatch_hover_event(
  self : NestedScrollView,
  event : T,
) -> Bool {
  self.as_view_group().dispatch_hover_event(event)
}

///|
/// signature: (Ljava/util/ArrayList<Landroid/view/View;>;)V
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addChildrenForAccessibility(java.util.ArrayList)>
pub fn[T : @JavaUtil.IsArrayList] NestedScrollView::add_children_for_accessibility(
  self : NestedScrollView,
  out_children : T,
) -> Unit {
  self.as_view_group().add_children_for_accessibility(out_children)
}

///|
/// Implement this method to intercept hover events before they are handled by child views.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onInterceptHoverEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] NestedScrollView::on_intercept_hover_event(
  self : NestedScrollView,
  event : T,
) -> Bool {
  self.as_view_group().on_intercept_hover_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchGenericPointerEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] NestedScrollView::dispatch_generic_pointer_event(
  self : NestedScrollView,
  event : T,
) -> Bool {
  self.as_view_group().dispatch_generic_pointer_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchGenericFocusedEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] NestedScrollView::dispatch_generic_focused_event(
  self : NestedScrollView,
  event : T,
) -> Bool {
  self.as_view_group().dispatch_generic_focused_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchTouchEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] NestedScrollView::dispatch_touch_event(
  self : NestedScrollView,
  ev : T,
) -> Bool {
  self.as_view_group().dispatch_touch_event(ev)
}

///|
/// Enable or disable the splitting of MotionEvents to multiple children during touch event dispatch.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setMotionEventSplittingEnabled(boolean)>
pub fn NestedScrollView::set_motion_event_splitting_enabled(
  self : NestedScrollView,
  split : Bool,
) -> Unit {
  self.as_view_group().set_motion_event_splitting_enabled(split)
}

///|
/// Returns true if MotionEvents dispatched to this ViewGroup can be split to multiple children.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#isMotionEventSplittingEnabled()>
pub fn NestedScrollView::is_motion_event_splitting_enabled(
  self : NestedScrollView,
) -> Bool {
  self.as_view_group().is_motion_event_splitting_enabled()
}

///|
/// Returns true if this ViewGroup should be considered as a single entity for removal when executing an Activity transition.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#isTransitionGroup()>
pub fn NestedScrollView::is_transition_group(self : NestedScrollView) -> Bool {
  self.as_view_group().is_transition_group()
}

///|
/// Changes whether or not this ViewGroup should be treated as a single entity during Activity Transitions.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setTransitionGroup(boolean)>
pub fn NestedScrollView::set_transition_group(
  self : NestedScrollView,
  is_transition_group : Bool,
) -> Unit {
  self.as_view_group().set_transition_group(is_transition_group)
}

///|
/// Looks for a view to give focus to respecting the setting specified by `#getDescendantFocusability()`.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#requestFocus(int,%20android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] NestedScrollView::request_focus_int_rect(
  self : NestedScrollView,
  direction : Int32,
  previously_focused_rect : T,
) -> Bool {
  self
  .as_view_group()
  .request_focus_int_rect(direction, previously_focused_rect)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#restoreDefaultFocus()>
pub fn NestedScrollView::restore_default_focus(self : NestedScrollView) -> Bool {
  self.as_view_group().restore_default_focus()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchStartTemporaryDetach()>
pub fn NestedScrollView::dispatch_start_temporary_detach(
  self : NestedScrollView,
) -> Unit {
  self.as_view_group().dispatch_start_temporary_detach()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchFinishTemporaryDetach()>
pub fn NestedScrollView::dispatch_finish_temporary_detach(
  self : NestedScrollView,
) -> Unit {
  self.as_view_group().dispatch_finish_temporary_detach()
}

///|
/// Dispatch creation of `ViewStructure` down the hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchProvideStructure(android.view.ViewStructure)>
pub fn[T : @AndroidView.IsViewStructure] NestedScrollView::dispatch_provide_structure(
  self : NestedScrollView,
  structure : T,
) -> Unit {
  self.as_view_group().dispatch_provide_structure(structure)
}

///|
/// This implementation adds in all child views of the view group, in addition to calling the default `View` implementation.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchProvideAutofillStructure(android.view.ViewStructure,%20int)>
pub fn[T : @AndroidView.IsViewStructure] NestedScrollView::dispatch_provide_autofill_structure(
  self : NestedScrollView,
  structure : T,
  flags : Int32,
) -> Unit {
  self.as_view_group().dispatch_provide_autofill_structure(structure, flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#notifySubtreeAccessibilityStateChanged(android.view.View,%20android.view.View,%20int)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsView] NestedScrollView::notify_subtree_accessibility_state_changed(
  self : NestedScrollView,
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
pub fn[T0 : @AndroidView.IsView, T2 : @AndroidOs.IsBundle] NestedScrollView::on_nested_pre_perform_accessibility_action(
  self : NestedScrollView,
  target : T0,
  action : Int32,
  args_ : T2,
) -> Bool {
  self
  .as_view_group()
  .on_nested_pre_perform_accessibility_action(target, action, args_)
}

///|
/// signature: (Landroid/util/SparseArray<Landroid/os/Parcelable;>;)V
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchSaveInstanceState(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] NestedScrollView::dispatch_save_instance_state(
  self : NestedScrollView,
  container : T,
) -> Unit {
  self.as_view_group().dispatch_save_instance_state(container)
}

///|
/// Perform dispatching of a `#saveHierarchyState(android.util.SparseArray)` freeze()} to only this view, not to its children.
/// signature: (Landroid/util/SparseArray<Landroid/os/Parcelable;>;)V
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchFreezeSelfOnly(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] NestedScrollView::dispatch_freeze_self_only(
  self : NestedScrollView,
  container : T,
) -> Unit {
  self.as_view_group().dispatch_freeze_self_only(container)
}

///|
/// signature: (Landroid/util/SparseArray<Landroid/os/Parcelable;>;)V
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchRestoreInstanceState(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] NestedScrollView::dispatch_restore_instance_state(
  self : NestedScrollView,
  container : T,
) -> Unit {
  self.as_view_group().dispatch_restore_instance_state(container)
}

///|
/// Perform dispatching of a `#restoreHierarchyState(android.util.SparseArray)` to only this view, not to its children.
/// signature: (Landroid/util/SparseArray<Landroid/os/Parcelable;>;)V
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchThawSelfOnly(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] NestedScrollView::dispatch_thaw_self_only(
  self : NestedScrollView,
  container : T,
) -> Unit {
  self.as_view_group().dispatch_thaw_self_only(container)
}

///|
/// Enables or disables the drawing cache for each child of this view group.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setChildrenDrawingCacheEnabled(boolean)>
pub fn NestedScrollView::set_children_drawing_cache_enabled(
  self : NestedScrollView,
  enabled : Bool,
) -> Unit {
  self.as_view_group().set_children_drawing_cache_enabled(enabled)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchDraw(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] NestedScrollView::dispatch_draw(
  self : NestedScrollView,
  canvas : T,
) -> Unit {
  self.as_view_group().dispatch_draw(canvas)
}

///|
/// Returns the ViewGroupOverlay for this view group, creating it if it does not yet exist.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getOverlay()>
pub fn NestedScrollView::overlay(
  self : NestedScrollView,
) -> @AndroidView.ViewGroupOverlay? {
  self.as_view_group().overlay()
}

///|
/// Converts drawing order position to container position.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getChildDrawingOrder(int,%20int)>
pub fn NestedScrollView::get_child_drawing_order(
  self : NestedScrollView,
  child_count : Int32,
  drawing_position : Int32,
) -> Int32 {
  self.as_view_group().get_child_drawing_order(child_count, drawing_position)
}

///|
/// Converts drawing order position to container position.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getChildDrawingOrder(int)>
pub fn NestedScrollView::get_child_drawing_order_ret_int(
  self : NestedScrollView,
  drawing_position : Int32,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view_group().get_child_drawing_order_ret_int(drawing_position)
}

///|
/// Draw one child of this View Group.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#drawChild(android.graphics.Canvas,%20android.view.View,%20long)>
pub fn[T0 : @AndroidGraphics.IsCanvas, T1 : @AndroidView.IsView] NestedScrollView::draw_child(
  self : NestedScrollView,
  canvas : T0,
  child : T1,
  drawing_time : Int64,
) -> Bool {
  self.as_view_group().draw_child(canvas, child, drawing_time)
}

///|
/// Returns whether this group's children are clipped to their bounds before drawing.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getClipChildren()>
pub fn NestedScrollView::clip_children(self : NestedScrollView) -> Bool {
  self.as_view_group().clip_children()
}

///|
/// By default, children are clipped to their bounds before drawing.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setClipChildren(boolean)>
pub fn NestedScrollView::set_clip_children(
  self : NestedScrollView,
  clip_children : Bool,
) -> Unit {
  self.as_view_group().set_clip_children(clip_children)
}

///|
/// Sets whether this ViewGroup will clip its children to its padding and resize (but not clip) any EdgeEffect to the padded region, if padding is present.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setClipToPadding(boolean)>
pub fn NestedScrollView::set_clip_to_padding(
  self : NestedScrollView,
  clip_to_padding : Bool,
) -> Unit {
  self.as_view_group().set_clip_to_padding(clip_to_padding)
}

///|
/// Returns whether this ViewGroup will clip its children to its padding, and resize (but not clip) any EdgeEffect to the padded region, if padding is present.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getClipToPadding()>
pub fn NestedScrollView::clip_to_padding(self : NestedScrollView) -> Bool {
  self.as_view_group().clip_to_padding()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchSetSelected(boolean)>
pub fn NestedScrollView::dispatch_set_selected(
  self : NestedScrollView,
  selected : Bool,
) -> Unit {
  self.as_view_group().dispatch_set_selected(selected)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchSetActivated(boolean)>
pub fn NestedScrollView::dispatch_set_activated(
  self : NestedScrollView,
  activated : Bool,
) -> Unit {
  self.as_view_group().dispatch_set_activated(activated)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchSetPressed(boolean)>
pub fn NestedScrollView::dispatch_set_pressed(
  self : NestedScrollView,
  pressed : Bool,
) -> Unit {
  self.as_view_group().dispatch_set_pressed(pressed)
}

///|
/// Dispatches drawable hotspot changes to child views that meet at least one of the following criteria: Returns `false` from both `View#isClickable()` and `View#isLongClickable()` Requests
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchDrawableHotspotChanged(float,%20float)>
pub fn NestedScrollView::dispatch_drawable_hotspot_changed(
  self : NestedScrollView,
  x : Float,
  y : Float,
) -> Unit {
  self.as_view_group().dispatch_drawable_hotspot_changed(x, y)
}

///|
/// When this property is set to true, this ViewGroup supports static transformations on children; this causes `#getChildStaticTransformation(View, android.view.animation.Transformation)`
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setStaticTransformationsEnabled(boolean)>
pub fn NestedScrollView::set_static_transformations_enabled(
  self : NestedScrollView,
  enabled : Bool,
) -> Unit {
  self.as_view_group().set_static_transformations_enabled(enabled)
}

///|
/// Adds a child view with this ViewGroup's default layout parameters and the specified width and height.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addView(android.view.View,%20int,%20int)>
pub fn[T : @AndroidView.IsView] NestedScrollView::add_view_int_int(
  self : NestedScrollView,
  child : T,
  width : Int32,
  height : Int32,
) -> Unit {
  self.as_view_group().add_view_int_int(child, width, height)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#updateViewLayout(android.view.View,%20android.view.ViewGroup.LayoutParams)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsViewGroup_LayoutParams] NestedScrollView::update_view_layout(
  self : NestedScrollView,
  view : T0,
  params : T1,
) -> Unit {
  self.as_view_group().update_view_layout(view, params)
}

///|
/// Register a callback to be invoked when a child is added to or removed from this view.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setOnHierarchyChangeListener(android.view.ViewGroup.OnHierarchyChangeListener)>
pub fn[T : @AndroidView.IsViewGroup_OnHierarchyChangeListener] NestedScrollView::set_on_hierarchy_change_listener(
  self : NestedScrollView,
  listener : T,
) -> Unit {
  self.as_view_group().set_on_hierarchy_change_listener(listener)
}

///|
/// Called when a new child is added to this ViewGroup.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onViewAdded(android.view.View)>
pub fn[T : @AndroidView.IsView] NestedScrollView::on_view_added(
  self : NestedScrollView,
  child : T,
) -> Unit {
  self.as_view_group().on_view_added(child)
}

///|
/// Called when a child view is removed from this ViewGroup.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onViewRemoved(android.view.View)>
pub fn[T : @AndroidView.IsView] NestedScrollView::on_view_removed(
  self : NestedScrollView,
  child : T,
) -> Unit {
  self.as_view_group().on_view_removed(child)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onDetachedFromWindow()>
pub fn NestedScrollView::on_detached_from_window(
  self : NestedScrollView,
) -> Unit {
  self.as_view_group().on_detached_from_window()
}

///|
/// Adds a view during layout.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addViewInLayout(android.view.View,%20int,%20android.view.ViewGroup.LayoutParams)>
pub fn[T0 : @AndroidView.IsView, T2 : @AndroidView.IsViewGroup_LayoutParams] NestedScrollView::add_view_in_layout(
  self : NestedScrollView,
  child : T0,
  index : Int32,
  params : T2,
) -> Bool {
  self.as_view_group().add_view_in_layout(child, index, params)
}

///|
/// Adds a view during layout.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addViewInLayout(android.view.View,%20int,%20android.view.ViewGroup.LayoutParams,%20boolean)>
pub fn[T0 : @AndroidView.IsView, T2 : @AndroidView.IsViewGroup_LayoutParams] NestedScrollView::add_view_in_layout_bool(
  self : NestedScrollView,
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
pub fn[T : @AndroidView.IsView] NestedScrollView::cleanup_layout_state(
  self : NestedScrollView,
  child : T,
) -> Unit {
  self.as_view_group().cleanup_layout_state(child)
}

///|
/// Subclasses should override this method to set layout animation parameters on the supplied child.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#attachLayoutAnimationParameters(android.view.View,%20android.view.ViewGroup.LayoutParams,%20int,%20int)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsViewGroup_LayoutParams] NestedScrollView::attach_layout_animation_parameters(
  self : NestedScrollView,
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
pub fn[T : @AndroidView.IsView] NestedScrollView::remove_view(
  self : NestedScrollView,
  view : T,
) -> Unit {
  self.as_view_group().remove_view(view)
}

///|
/// Removes a view during layout.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#removeViewInLayout(android.view.View)>
pub fn[T : @AndroidView.IsView] NestedScrollView::remove_view_in_layout(
  self : NestedScrollView,
  view : T,
) -> Unit {
  self.as_view_group().remove_view_in_layout(view)
}

///|
/// Removes a range of views during layout.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#removeViewsInLayout(int,%20int)>
pub fn NestedScrollView::remove_views_in_layout(
  self : NestedScrollView,
  start : Int32,
  count : Int32,
) -> Unit {
  self.as_view_group().remove_views_in_layout(start, count)
}

///|
/// Removes the view at the specified position in the group.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#removeViewAt(int)>
pub fn NestedScrollView::remove_view_at(
  self : NestedScrollView,
  index : Int32,
) -> Unit {
  self.as_view_group().remove_view_at(index)
}

///|
/// Removes the specified range of views from the group.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#removeViews(int,%20int)>
pub fn NestedScrollView::remove_views(
  self : NestedScrollView,
  start : Int32,
  count : Int32,
) -> Unit {
  self.as_view_group().remove_views(start, count)
}

///|
/// Call this method to remove all child views from the ViewGroup.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#removeAllViews()>
pub fn NestedScrollView::remove_all_views(self : NestedScrollView) -> Unit {
  self.as_view_group().remove_all_views()
}

///|
/// Called by a ViewGroup subclass to remove child views from itself, when it must first know its size on screen before it can calculate how many child views it will render.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#removeAllViewsInLayout()>
pub fn NestedScrollView::remove_all_views_in_layout(
  self : NestedScrollView,
) -> Unit {
  self.as_view_group().remove_all_views_in_layout()
}

///|
/// Finishes the removal of a detached view.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#removeDetachedView(android.view.View,%20boolean)>
pub fn[T : @AndroidView.IsView] NestedScrollView::remove_detached_view(
  self : NestedScrollView,
  child : T,
  animate : Bool,
) -> Unit {
  self.as_view_group().remove_detached_view(child, animate)
}

///|
/// Attaches a view to this view group.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#attachViewToParent(android.view.View,%20int,%20android.view.ViewGroup.LayoutParams)>
pub fn[T0 : @AndroidView.IsView, T2 : @AndroidView.IsViewGroup_LayoutParams] NestedScrollView::attach_view_to_parent(
  self : NestedScrollView,
  child : T0,
  index : Int32,
  params : T2,
) -> Unit {
  self.as_view_group().attach_view_to_parent(child, index, params)
}

///|
/// Detaches a view from its parent.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#detachViewFromParent(android.view.View)>
pub fn[T : @AndroidView.IsView] NestedScrollView::detach_view_from_parent(
  self : NestedScrollView,
  child : T,
) -> Unit {
  self.as_view_group().detach_view_from_parent(child)
}

///|
/// Detaches a view from its parent.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#detachViewFromParent(int)>
pub fn NestedScrollView::detach_view_from_parent_int(
  self : NestedScrollView,
  index : Int32,
) -> Unit {
  self.as_view_group().detach_view_from_parent_int(index)
}

///|
/// Detaches a range of views from their parents.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#detachViewsFromParent(int,%20int)>
pub fn NestedScrollView::detach_views_from_parent(
  self : NestedScrollView,
  start : Int32,
  count : Int32,
) -> Unit {
  self.as_view_group().detach_views_from_parent(start, count)
}

///|
/// Detaches all views from the parent.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#detachAllViewsFromParent()>
pub fn NestedScrollView::detach_all_views_from_parent(
  self : NestedScrollView,
) -> Unit {
  self.as_view_group().detach_all_views_from_parent()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onDescendantInvalidated(android.view.View,%20android.view.View)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsView] NestedScrollView::on_descendant_invalidated(
  self : NestedScrollView,
  child : T0,
  target : T1,
) -> Unit {
  self.as_view_group().on_descendant_invalidated(child, target)
}

///|
/// Don't call or override this method.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#invalidateChild(android.view.View,%20android.graphics.Rect)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidGraphics.IsRect] NestedScrollView::invalidate_child(
  self : NestedScrollView,
  child : T0,
  dirty : T1,
) -> Unit {
  self.as_view_group().invalidate_child(child, dirty)
}

///|
/// Don't call or override this method.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#invalidateChildInParent(int[],%20android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] NestedScrollView::invalidate_child_in_parent(
  self : NestedScrollView,
  location : @JniRuntime.JIntArray,
  dirty : T,
) -> @AndroidView.ViewParent? {
  self.as_view_group().invalidate_child_in_parent(location, dirty)
}

///|
/// Offset a rectangle that is in a descendant's coordinate space into our coordinate space.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#offsetDescendantRectToMyCoords(android.view.View,%20android.graphics.Rect)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidGraphics.IsRect] NestedScrollView::offset_descendant_rect_to_my_coords(
  self : NestedScrollView,
  descendant : T0,
  rect : T1,
) -> Unit {
  self.as_view_group().offset_descendant_rect_to_my_coords(descendant, rect)
}

///|
/// Offset a rectangle that is in our coordinate space into an ancestor's coordinate space.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#offsetRectIntoDescendantCoords(android.view.View,%20android.graphics.Rect)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidGraphics.IsRect] NestedScrollView::offset_rect_into_descendant_coords(
  self : NestedScrollView,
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
] NestedScrollView::get_child_visible_rect(
  self : NestedScrollView,
  child : T0,
  r : T1,
  offset : T2,
) -> Bool {
  self.as_view_group().get_child_visible_rect(child, r, offset)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#layout(int,%20int,%20int,%20int)>
pub fn NestedScrollView::layout(
  self : NestedScrollView,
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
pub fn NestedScrollView::can_animate(self : NestedScrollView) -> Bool {
  self.as_view_group().can_animate()
}

///|
/// Runs the layout animation.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#startLayoutAnimation()>
pub fn NestedScrollView::start_layout_animation(
  self : NestedScrollView,
) -> Unit {
  self.as_view_group().start_layout_animation()
}

///|
/// Schedules the layout animation to be played after the next layout pass of this view group.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#scheduleLayoutAnimation()>
pub fn NestedScrollView::schedule_layout_animation(
  self : NestedScrollView,
) -> Unit {
  self.as_view_group().schedule_layout_animation()
}

///|
/// Indicates whether the children's drawing cache is used during a layout animation.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#isAnimationCacheEnabled()>
pub fn NestedScrollView::is_animation_cache_enabled(
  self : NestedScrollView,
) -> Bool {
  self.as_view_group().is_animation_cache_enabled()
}

///|
/// Enables or disables the children's drawing cache during a layout animation.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setAnimationCacheEnabled(boolean)>
pub fn NestedScrollView::set_animation_cache_enabled(
  self : NestedScrollView,
  enabled : Bool,
) -> Unit {
  self.as_view_group().set_animation_cache_enabled(enabled)
}

///|
/// Indicates whether this ViewGroup will always try to draw its children using their drawing cache.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#isAlwaysDrawnWithCacheEnabled()>
pub fn NestedScrollView::is_always_drawn_with_cache_enabled(
  self : NestedScrollView,
) -> Bool {
  self.as_view_group().is_always_drawn_with_cache_enabled()
}

///|
/// Indicates whether this ViewGroup will always try to draw its children using their drawing cache.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setAlwaysDrawnWithCacheEnabled(boolean)>
pub fn NestedScrollView::set_always_drawn_with_cache_enabled(
  self : NestedScrollView,
  always : Bool,
) -> Unit {
  self.as_view_group().set_always_drawn_with_cache_enabled(always)
}

///|
/// Indicates whether the ViewGroup is currently drawing its children using their drawing cache.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#isChildrenDrawnWithCacheEnabled()>
pub fn NestedScrollView::is_children_drawn_with_cache_enabled(
  self : NestedScrollView,
) -> Bool {
  self.as_view_group().is_children_drawn_with_cache_enabled()
}

///|
/// Tells the ViewGroup to draw its children using their drawing cache.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setChildrenDrawnWithCacheEnabled(boolean)>
pub fn NestedScrollView::set_children_drawn_with_cache_enabled(
  self : NestedScrollView,
  enabled : Bool,
) -> Unit {
  self.as_view_group().set_children_drawn_with_cache_enabled(enabled)
}

///|
/// Indicates whether the ViewGroup is drawing its children in the order defined by `#getChildDrawingOrder(int, int)`.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#isChildrenDrawingOrderEnabled()>
pub fn NestedScrollView::is_children_drawing_order_enabled(
  self : NestedScrollView,
) -> Bool {
  self.as_view_group().is_children_drawing_order_enabled()
}

///|
/// Tells the ViewGroup whether to draw its children in the order defined by the method `#getChildDrawingOrder(int, int)`.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setChildrenDrawingOrderEnabled(boolean)>
pub fn NestedScrollView::set_children_drawing_order_enabled(
  self : NestedScrollView,
  enabled : Bool,
) -> Unit {
  self.as_view_group().set_children_drawing_order_enabled(enabled)
}

///|
/// Returns an integer indicating what types of drawing caches are kept in memory.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getPersistentDrawingCache()>
pub fn NestedScrollView::persistent_drawing_cache(
  self : NestedScrollView,
) -> Int32 {
  self.as_view_group().persistent_drawing_cache()
}

///|
/// Indicates what types of drawing caches should be kept in memory after they have been created.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setPersistentDrawingCache(int)>
pub fn NestedScrollView::set_persistent_drawing_cache(
  self : NestedScrollView,
  drawing_cache_to_keep : Int32,
) -> Unit {
  self.as_view_group().set_persistent_drawing_cache(drawing_cache_to_keep)
}

///|
/// Returns the basis of alignment during layout operations on this ViewGroup: either `#LAYOUT_MODE_CLIP_BOUNDS` or `#LAYOUT_MODE_OPTICAL_BOUNDS`.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getLayoutMode()>
pub fn NestedScrollView::layout_mode(self : NestedScrollView) -> Int32 {
  self.as_view_group().layout_mode()
}

///|
/// Sets the basis of alignment during the layout of this ViewGroup.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setLayoutMode(int)>
pub fn NestedScrollView::set_layout_mode(
  self : NestedScrollView,
  layout_mode : Int32,
) -> Unit {
  self.as_view_group().set_layout_mode(layout_mode)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#debug(int)>
pub fn NestedScrollView::debug(self : NestedScrollView, depth : Int32) -> Unit {
  self.as_view_group().debug(depth)
}

///|
/// Returns the position in the group of the specified child view.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#indexOfChild(android.view.View)>
pub fn[T : @AndroidView.IsView] NestedScrollView::index_of_child(
  self : NestedScrollView,
  child : T,
) -> Int32 {
  self.as_view_group().index_of_child(child)
}

///|
/// Returns the number of children in the group.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getChildCount()>
pub fn NestedScrollView::child_count(self : NestedScrollView) -> Int32 {
  self.as_view_group().child_count()
}

///|
/// Returns the view at the specified position in the group.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getChildAt(int)>
pub fn NestedScrollView::get_child_at(
  self : NestedScrollView,
  index : Int32,
) -> @AndroidView.View? {
  self.as_view_group().get_child_at(index)
}

///|
/// Ask all of the children of this view to measure themselves, taking into account both the MeasureSpec requirements for this view and its padding.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#measureChildren(int,%20int)>
pub fn NestedScrollView::measure_children(
  self : NestedScrollView,
  width_measure_spec : Int32,
  height_measure_spec : Int32,
) -> Unit {
  self.as_view_group().measure_children(width_measure_spec, height_measure_spec)
}

///|
/// Removes any pending animations for views that have been removed.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#clearDisappearingChildren()>
pub fn NestedScrollView::clear_disappearing_children(
  self : NestedScrollView,
) -> Unit {
  self.as_view_group().clear_disappearing_children()
}

///|
/// This method tells the ViewGroup that the given View object, which should have this ViewGroup as its parent, should be kept around (re-displayed when the ViewGroup draws its children)
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#startViewTransition(android.view.View)>
pub fn[T : @AndroidView.IsView] NestedScrollView::start_view_transition(
  self : NestedScrollView,
  view : T,
) -> Unit {
  self.as_view_group().start_view_transition(view)
}

///|
/// This method should always be called following an earlier call to `#startViewTransition(View)`.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#endViewTransition(android.view.View)>
pub fn[T : @AndroidView.IsView] NestedScrollView::end_view_transition(
  self : NestedScrollView,
  view : T,
) -> Unit {
  self.as_view_group().end_view_transition(view)
}

///|
/// Tells this ViewGroup to suppress all layout() calls until layout suppression is disabled with a later call to suppressLayout(false).
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#suppressLayout(boolean)>
pub fn NestedScrollView::suppress_layout(
  self : NestedScrollView,
  suppress : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view_group().suppress_layout(suppress)
}

///|
/// Returns whether layout calls on this container are currently being suppressed, due to an earlier call to `#suppressLayout(boolean)`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#isLayoutSuppressed()>
pub fn NestedScrollView::is_layout_suppressed(
  self : NestedScrollView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view_group().is_layout_suppressed()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#gatherTransparentRegion(android.graphics.Region)>
pub fn[T : @AndroidGraphics.IsRegion] NestedScrollView::gather_transparent_region(
  self : NestedScrollView,
  region : T,
) -> Bool {
  self.as_view_group().gather_transparent_region(region)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#requestTransparentRegion(android.view.View)>
pub fn[T : @AndroidView.IsView] NestedScrollView::request_transparent_region(
  self : NestedScrollView,
  child : T,
) -> Unit {
  self.as_view_group().request_transparent_region(child)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchApplyWindowInsets(android.view.WindowInsets)>
pub fn[T : @AndroidView.IsWindowInsets] NestedScrollView::dispatch_apply_window_insets(
  self : NestedScrollView,
  insets : T,
) -> @AndroidView.WindowInsets? {
  self.as_view_group().dispatch_apply_window_insets(insets)
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setWindowInsetsAnimationCallback(android.view.WindowInsetsAnimation.Callback)>
pub fn[T : @AndroidView.IsWindowInsetsAnimation_Callback] NestedScrollView::set_window_insets_animation_callback(
  self : NestedScrollView,
  callback : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view_group().set_window_insets_animation_callback(callback)
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchWindowInsetsAnimationPrepare(android.view.WindowInsetsAnimation)>
pub fn[T : @AndroidView.IsWindowInsetsAnimation] NestedScrollView::dispatch_window_insets_animation_prepare(
  self : NestedScrollView,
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
] NestedScrollView::dispatch_window_insets_animation_start(
  self : NestedScrollView,
  animation : T0,
  bounds : T1,
) -> @AndroidView.WindowInsetsAnimation_Bounds raise @JniRuntime.JniError {
  self.as_view_group().dispatch_window_insets_animation_start(animation, bounds)
}

///|
/// signature: (Landroid/view/WindowInsets;Ljava/util/List<Landroid/view/WindowInsetsAnimation;>;)Landroid/view/WindowInsets;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchWindowInsetsAnimationProgress(android.view.WindowInsets,%20java.util.List)>
pub fn[T0 : @AndroidView.IsWindowInsets, T1 : @JavaUtil.IsList] NestedScrollView::dispatch_window_insets_animation_progress(
  self : NestedScrollView,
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
pub fn[T : @AndroidView.IsWindowInsetsAnimation] NestedScrollView::dispatch_window_insets_animation_end(
  self : NestedScrollView,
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
] NestedScrollView::dispatch_scroll_capture_search(
  self : NestedScrollView,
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
pub fn NestedScrollView::drawable_state_changed(
  self : NestedScrollView,
) -> Unit {
  self.as_view_group().drawable_state_changed()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#jumpDrawablesToCurrentState()>
pub fn NestedScrollView::jump_drawables_to_current_state(
  self : NestedScrollView,
) -> Unit {
  self.as_view_group().jump_drawables_to_current_state()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onCreateDrawableState(int)>
pub fn NestedScrollView::on_create_drawable_state(
  self : NestedScrollView,
  extra_space : Int32,
) -> @JniRuntime.JIntArray? {
  self.as_view_group().on_create_drawable_state(extra_space)
}

///|
/// Sets whether this ViewGroup's drawable states also include its children's drawable states.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setAddStatesFromChildren(boolean)>
pub fn NestedScrollView::set_add_states_from_children(
  self : NestedScrollView,
  adds_states : Bool,
) -> Unit {
  self.as_view_group().set_add_states_from_children(adds_states)
}

///|
/// Returns whether this ViewGroup's drawable states also include its children's drawable states.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addStatesFromChildren()>
pub fn NestedScrollView::add_states_from_children(
  self : NestedScrollView,
) -> Bool {
  self.as_view_group().add_states_from_children()
}

///|
/// If `#addStatesFromChildren` is true, refreshes this group's drawable state (to include the states from its children).
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#childDrawableStateChanged(android.view.View)>
pub fn[T : @AndroidView.IsView] NestedScrollView::child_drawable_state_changed(
  self : NestedScrollView,
  child : T,
) -> Unit {
  self.as_view_group().child_drawable_state_changed(child)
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
] NestedScrollView::dispatch_create_view_translation_request(
  self : NestedScrollView,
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
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsView] NestedScrollView::find_on_back_invoked_dispatcher_for_child(
  self : NestedScrollView,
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
pub fn NestedScrollView::is_layout_requested(self : NestedScrollView) -> Bool {
  self.as_view_parent().is_layout_requested()
}

///|
/// Returns the parent if it exists, or null.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#getParent()>
pub fn NestedScrollView::parent(
  self : NestedScrollView,
) -> @AndroidView.ViewParent? {
  self.as_view_parent().parent()
}

///|
/// Find the nearest keyboard navigation cluster in the specified direction.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#keyboardNavigationClusterSearch(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] NestedScrollView::keyboard_navigation_cluster_search(
  self : NestedScrollView,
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
pub fn[T : @AndroidView.IsContextMenu] NestedScrollView::create_context_menu(
  self : NestedScrollView,
  menu : T,
) -> Unit {
  self.as_view_parent().create_context_menu(menu)
}

///|
/// Ask that a new dispatch of `View#fitSystemWindows(Rect)` View.fitSystemWindows(Rect)} be performed.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#requestFitSystemWindows()>
pub fn NestedScrollView::request_fit_system_windows(
  self : NestedScrollView,
) -> Unit {
  self.as_view_parent().request_fit_system_windows()
}

///|
/// Gets the parent of a given View for accessibility.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#getParentForAccessibility()>
pub fn NestedScrollView::parent_for_accessibility(
  self : NestedScrollView,
) -> @AndroidView.ViewParent? {
  self.as_view_parent().parent_for_accessibility()
}

///|
/// Tells if this view parent can resolve the layout direction.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#canResolveLayoutDirection()>
pub fn NestedScrollView::can_resolve_layout_direction(
  self : NestedScrollView,
) -> Bool {
  self.as_view_parent().can_resolve_layout_direction()
}

///|
/// Tells if this view parent layout direction is resolved.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#isLayoutDirectionResolved()>
pub fn NestedScrollView::is_layout_direction_resolved(
  self : NestedScrollView,
) -> Bool {
  self.as_view_parent().is_layout_direction_resolved()
}

///|
/// Return this view parent layout direction.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#getLayoutDirection()>
pub fn NestedScrollView::layout_direction(self : NestedScrollView) -> Int32 {
  self.as_view_parent().layout_direction()
}

///|
/// Tells if this view parent can resolve the text direction.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#canResolveTextDirection()>
pub fn NestedScrollView::can_resolve_text_direction(
  self : NestedScrollView,
) -> Bool {
  self.as_view_parent().can_resolve_text_direction()
}

///|
/// Tells if this view parent text direction is resolved.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#isTextDirectionResolved()>
pub fn NestedScrollView::is_text_direction_resolved(
  self : NestedScrollView,
) -> Bool {
  self.as_view_parent().is_text_direction_resolved()
}

///|
/// Return this view parent text direction.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#getTextDirection()>
pub fn NestedScrollView::text_direction(self : NestedScrollView) -> Int32 {
  self.as_view_parent().text_direction()
}

///|
/// Tells if this view parent can resolve the text alignment.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#canResolveTextAlignment()>
pub fn NestedScrollView::can_resolve_text_alignment(
  self : NestedScrollView,
) -> Bool {
  self.as_view_parent().can_resolve_text_alignment()
}

///|
/// Tells if this view parent text alignment is resolved.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#isTextAlignmentResolved()>
pub fn NestedScrollView::is_text_alignment_resolved(
  self : NestedScrollView,
) -> Bool {
  self.as_view_parent().is_text_alignment_resolved()
}

///|
/// Return this view parent text alignment.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#getTextAlignment()>
pub fn NestedScrollView::text_alignment(self : NestedScrollView) -> Int32 {
  self.as_view_parent().text_alignment()
}

///|
/// Returns the ordered list of resource ID that are considered when resolving attribute values for this `View`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAttributeResolutionStack(int)>
pub fn NestedScrollView::get_attribute_resolution_stack(
  self : NestedScrollView,
  attribute : Int32,
) -> @JniRuntime.JIntArray raise @JniRuntime.JniError {
  self.as_view().get_attribute_resolution_stack(attribute)
}

///|
/// Returns the mapping of attribute resource ID to source resource ID where the attribute value was set.
/// signature: ()Ljava/util/Map<Ljava/lang/Integer;Ljava/lang/Integer;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAttributeSourceResourceMap()>
pub fn NestedScrollView::attribute_source_resource_map(
  self : NestedScrollView,
) -> @JavaUtil.Map[@JavaLang.Integer, @JavaLang.Integer] raise @JniRuntime.JniError {
  self.as_view().attribute_source_resource_map()
}

///|
/// Returns the resource ID for the style specified using `style="..."` in the `AttributeSet`'s backing XML element or `Resources#ID_NULL` otherwise if not specified or otherwise not applicable.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getExplicitStyle()>
pub fn NestedScrollView::explicit_style(
  self : NestedScrollView,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().explicit_style()
}

///|
/// Returns `true` when the View is attached and the system developer setting to show the layout bounds is enabled or `false` otherwise.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isShowingLayoutBounds()>
pub fn NestedScrollView::is_showing_layout_bounds(
  self : NestedScrollView,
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
] NestedScrollView::save_attribute_data_for_styleable(
  self : NestedScrollView,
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
pub fn NestedScrollView::to_string_(self : NestedScrollView) -> String? {
  self.as_view().to_string_()
}

///|
/// Returns the size of the vertical faded edges used to indicate that more content in this view is visible.
/// Docs: <https://developer.android.com/reference/android/view/View#getVerticalFadingEdgeLength()>
pub fn NestedScrollView::vertical_fading_edge_length(
  self : NestedScrollView,
) -> Int32 {
  self.as_view().vertical_fading_edge_length()
}

///|
/// Set the size of the faded edge used to indicate that more content in this view is available.
/// Docs: <https://developer.android.com/reference/android/view/View#setFadingEdgeLength(int)>
pub fn NestedScrollView::set_fading_edge_length(
  self : NestedScrollView,
  length : Int32,
) -> Unit {
  self.as_view().set_fading_edge_length(length)
}

///|
/// Clears the request and callback previously set through `View#setPendingCredentialRequest`.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#clearPendingCredentialRequest()>
pub fn NestedScrollView::clear_pending_credential_request(
  self : NestedScrollView,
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
] NestedScrollView::set_pending_credential_request(
  self : NestedScrollView,
  request : T0,
  callback : T1,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_pending_credential_request(request, callback)
}

///|
/// Returns the size of the horizontal faded edges used to indicate that more content in this view is visible.
/// Docs: <https://developer.android.com/reference/android/view/View#getHorizontalFadingEdgeLength()>
pub fn NestedScrollView::horizontal_fading_edge_length(
  self : NestedScrollView,
) -> Int32 {
  self.as_view().horizontal_fading_edge_length()
}

///|
/// Returns the width of the vertical scrollbar.
/// Docs: <https://developer.android.com/reference/android/view/View#getVerticalScrollbarWidth()>
pub fn NestedScrollView::vertical_scrollbar_width(
  self : NestedScrollView,
) -> Int32 {
  self.as_view().vertical_scrollbar_width()
}

///|
/// Returns the height of the horizontal scrollbar.
/// Docs: <https://developer.android.com/reference/android/view/View#getHorizontalScrollbarHeight()>
pub fn NestedScrollView::horizontal_scrollbar_height(
  self : NestedScrollView,
) -> Int32 {
  self.as_view().horizontal_scrollbar_height()
}

///|
/// Defines the vertical scrollbar thumb drawable
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setVerticalScrollbarThumbDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] NestedScrollView::set_vertical_scrollbar_thumb_drawable(
  self : NestedScrollView,
  drawable : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_vertical_scrollbar_thumb_drawable(drawable)
}

///|
/// Defines the vertical scrollbar track drawable
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setVerticalScrollbarTrackDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] NestedScrollView::set_vertical_scrollbar_track_drawable(
  self : NestedScrollView,
  drawable : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_vertical_scrollbar_track_drawable(drawable)
}

///|
/// Defines the horizontal thumb drawable
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setHorizontalScrollbarThumbDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] NestedScrollView::set_horizontal_scrollbar_thumb_drawable(
  self : NestedScrollView,
  drawable : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_horizontal_scrollbar_thumb_drawable(drawable)
}

///|
/// Defines the horizontal track drawable
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setHorizontalScrollbarTrackDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] NestedScrollView::set_horizontal_scrollbar_track_drawable(
  self : NestedScrollView,
  drawable : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_horizontal_scrollbar_track_drawable(drawable)
}

///|
/// Returns the currently configured Drawable for the thumb of the vertical scroll bar if it exists, null otherwise.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getVerticalScrollbarThumbDrawable()>
pub fn NestedScrollView::vertical_scrollbar_thumb_drawable(
  self : NestedScrollView,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  self.as_view().vertical_scrollbar_thumb_drawable()
}

///|
/// Returns the currently configured Drawable for the track of the vertical scroll bar if it exists, null otherwise.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getVerticalScrollbarTrackDrawable()>
pub fn NestedScrollView::vertical_scrollbar_track_drawable(
  self : NestedScrollView,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  self.as_view().vertical_scrollbar_track_drawable()
}

///|
/// Returns the currently configured Drawable for the thumb of the horizontal scroll bar if it exists, null otherwise.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHorizontalScrollbarThumbDrawable()>
pub fn NestedScrollView::horizontal_scrollbar_thumb_drawable(
  self : NestedScrollView,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  self.as_view().horizontal_scrollbar_thumb_drawable()
}

///|
/// Returns the currently configured Drawable for the track of the horizontal scroll bar if it exists, null otherwise.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHorizontalScrollbarTrackDrawable()>
pub fn NestedScrollView::horizontal_scrollbar_track_drawable(
  self : NestedScrollView,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  self.as_view().horizontal_scrollbar_track_drawable()
}

///|
/// Set the position of the vertical scroll bar.
/// Docs: <https://developer.android.com/reference/android/view/View#setVerticalScrollbarPosition(int)>
pub fn NestedScrollView::set_vertical_scrollbar_position(
  self : NestedScrollView,
  position : Int32,
) -> Unit {
  self.as_view().set_vertical_scrollbar_position(position)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#getVerticalScrollbarPosition()>
pub fn NestedScrollView::vertical_scrollbar_position(
  self : NestedScrollView,
) -> Int32 {
  self.as_view().vertical_scrollbar_position()
}

///|
/// Sets the state of all scroll indicators.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollIndicators(int)>
pub fn NestedScrollView::set_scroll_indicators(
  self : NestedScrollView,
  indicators : Int32,
) -> Unit {
  self.as_view().set_scroll_indicators(indicators)
}

///|
/// Sets the state of the scroll indicators specified by the mask.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollIndicators(int,%20int)>
pub fn NestedScrollView::set_scroll_indicators_int(
  self : NestedScrollView,
  indicators : Int32,
  mask : Int32,
) -> Unit {
  self.as_view().set_scroll_indicators_int(indicators, mask)
}

///|
/// Returns a bitmask representing the enabled scroll indicators.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollIndicators()>
pub fn NestedScrollView::scroll_indicators(self : NestedScrollView) -> Int32 {
  self.as_view().scroll_indicators()
}

///|
/// Register a callback to be invoked when the scroll X or Y positions of this view change.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnScrollChangeListener(android.view.View.OnScrollChangeListener)>
pub fn[T : @AndroidView.IsView_OnScrollChangeListener] NestedScrollView::set_on_scroll_change_listener(
  self : NestedScrollView,
  l : T,
) -> Unit {
  self.as_view().set_on_scroll_change_listener(l)
}

///|
/// Register a callback to be invoked when focus of this view changed.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnFocusChangeListener(android.view.View.OnFocusChangeListener)>
pub fn[T : @AndroidView.IsView_OnFocusChangeListener] NestedScrollView::set_on_focus_change_listener(
  self : NestedScrollView,
  l : T,
) -> Unit {
  self.as_view().set_on_focus_change_listener(l)
}

///|
/// Add a listener that will be called when the bounds of the view change due to layout processing.
/// Docs: <https://developer.android.com/reference/android/view/View#addOnLayoutChangeListener(android.view.View.OnLayoutChangeListener)>
pub fn[T : @AndroidView.IsView_OnLayoutChangeListener] NestedScrollView::add_on_layout_change_listener(
  self : NestedScrollView,
  listener : T,
) -> Unit {
  self.as_view().add_on_layout_change_listener(listener)
}

///|
/// Remove a listener for layout changes.
/// Docs: <https://developer.android.com/reference/android/view/View#removeOnLayoutChangeListener(android.view.View.OnLayoutChangeListener)>
pub fn[T : @AndroidView.IsView_OnLayoutChangeListener] NestedScrollView::remove_on_layout_change_listener(
  self : NestedScrollView,
  listener : T,
) -> Unit {
  self.as_view().remove_on_layout_change_listener(listener)
}

///|
/// Add a listener for attach state changes.
/// Docs: <https://developer.android.com/reference/android/view/View#addOnAttachStateChangeListener(android.view.View.OnAttachStateChangeListener)>
pub fn[T : @AndroidView.IsView_OnAttachStateChangeListener] NestedScrollView::add_on_attach_state_change_listener(
  self : NestedScrollView,
  listener : T,
) -> Unit {
  self.as_view().add_on_attach_state_change_listener(listener)
}

///|
/// Remove a listener for attach state changes.
/// Docs: <https://developer.android.com/reference/android/view/View#removeOnAttachStateChangeListener(android.view.View.OnAttachStateChangeListener)>
pub fn[T : @AndroidView.IsView_OnAttachStateChangeListener] NestedScrollView::remove_on_attach_state_change_listener(
  self : NestedScrollView,
  listener : T,
) -> Unit {
  self.as_view().remove_on_attach_state_change_listener(listener)
}

///|
/// Returns the focus-change callback registered for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getOnFocusChangeListener()>
pub fn NestedScrollView::on_focus_change_listener(
  self : NestedScrollView,
) -> @AndroidView.View_OnFocusChangeListener? {
  self.as_view().on_focus_change_listener()
}

///|
/// Register a callback to be invoked when this view is clicked.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnClickListener(android.view.View.OnClickListener)>
pub fn[T : @AndroidView.IsView_OnClickListener] NestedScrollView::set_on_click_listener(
  self : NestedScrollView,
  l : T?,
) -> Unit {
  self.as_view().set_on_click_listener(l)
}

///|
/// Return whether this view has an attached OnClickListener.
/// Docs: <https://developer.android.com/reference/android/view/View#hasOnClickListeners()>
pub fn NestedScrollView::has_on_click_listeners(
  self : NestedScrollView,
) -> Bool {
  self.as_view().has_on_click_listeners()
}

///|
/// Register a callback to be invoked when this view is clicked and held.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnLongClickListener(android.view.View.OnLongClickListener)>
pub fn[T : @AndroidView.IsView_OnLongClickListener] NestedScrollView::set_on_long_click_listener(
  self : NestedScrollView,
  l : T?,
) -> Unit {
  self.as_view().set_on_long_click_listener(l)
}

///|
/// Return whether this view has an attached OnLongClickListener.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#hasOnLongClickListeners()>
pub fn NestedScrollView::has_on_long_click_listeners(
  self : NestedScrollView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().has_on_long_click_listeners()
}

///|
/// Register a callback to be invoked when this view is context clicked.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnContextClickListener(android.view.View.OnContextClickListener)>
pub fn[T : @AndroidView.IsView_OnContextClickListener] NestedScrollView::set_on_context_click_listener(
  self : NestedScrollView,
  l : T?,
) -> Unit {
  self.as_view().set_on_context_click_listener(l)
}

///|
/// Register a callback to be invoked when the context menu for this view is being built.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnCreateContextMenuListener(android.view.View.OnCreateContextMenuListener)>
pub fn[T : @AndroidView.IsView_OnCreateContextMenuListener] NestedScrollView::set_on_create_context_menu_listener(
  self : NestedScrollView,
  l : T,
) -> Unit {
  self.as_view().set_on_create_context_menu_listener(l)
}

///|
/// Call this view's OnClickListener, if it is defined.
/// Docs: <https://developer.android.com/reference/android/view/View#performClick()>
pub fn NestedScrollView::perform_click(self : NestedScrollView) -> Bool {
  self.as_view().perform_click()
}

///|
/// Directly call any attached OnClickListener.
/// Docs: <https://developer.android.com/reference/android/view/View#callOnClick()>
pub fn NestedScrollView::call_on_click(self : NestedScrollView) -> Bool {
  self.as_view().call_on_click()
}

///|
/// Calls this view's OnLongClickListener, if it is defined.
/// Docs: <https://developer.android.com/reference/android/view/View#performLongClick()>
pub fn NestedScrollView::perform_long_click(self : NestedScrollView) -> Bool {
  self.as_view().perform_long_click()
}

///|
/// Calls this view's OnLongClickListener, if it is defined.
/// Docs: <https://developer.android.com/reference/android/view/View#performLongClick(float,%20float)>
pub fn NestedScrollView::perform_long_click_float_float(
  self : NestedScrollView,
  x : Float,
  y : Float,
) -> Bool {
  self.as_view().perform_long_click_float_float(x, y)
}

///|
/// Call this view's OnContextClickListener, if it is defined.
/// Docs: <https://developer.android.com/reference/android/view/View#performContextClick(float,%20float)>
pub fn NestedScrollView::perform_context_click_float_float(
  self : NestedScrollView,
  x : Float,
  y : Float,
) -> Bool {
  self.as_view().perform_context_click_float_float(x, y)
}

///|
/// Call this view's OnContextClickListener, if it is defined.
/// Docs: <https://developer.android.com/reference/android/view/View#performContextClick()>
pub fn NestedScrollView::perform_context_click(self : NestedScrollView) -> Bool {
  self.as_view().perform_context_click()
}

///|
/// Shows the context menu for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#showContextMenu()>
pub fn NestedScrollView::show_context_menu(self : NestedScrollView) -> Bool {
  self.as_view().show_context_menu()
}

///|
/// Shows the context menu for this view anchored to the specified view-relative coordinate.
/// Docs: <https://developer.android.com/reference/android/view/View#showContextMenu(float,%20float)>
pub fn NestedScrollView::show_context_menu_float_float(
  self : NestedScrollView,
  x : Float,
  y : Float,
) -> Bool {
  self.as_view().show_context_menu_float_float(x, y)
}

///|
/// Start an action mode with the default type `ActionMode#TYPE_PRIMARY`.
/// Docs: <https://developer.android.com/reference/android/view/View#startActionMode(android.view.ActionMode.Callback)>
pub fn[T : @AndroidView.IsActionMode_Callback] NestedScrollView::start_action_mode(
  self : NestedScrollView,
  callback : T,
) -> @AndroidView.ActionMode? {
  self.as_view().start_action_mode(callback)
}

///|
/// Start an action mode with the given type.
/// Docs: <https://developer.android.com/reference/android/view/View#startActionMode(android.view.ActionMode.Callback,%20int)>
pub fn[T : @AndroidView.IsActionMode_Callback] NestedScrollView::start_action_mode_int(
  self : NestedScrollView,
  callback : T,
  type_ : Int32,
) -> @AndroidView.ActionMode? {
  self.as_view().start_action_mode_int(callback, type_)
}

///|
/// Register a callback to be invoked when a hardware key is pressed in this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnKeyListener(android.view.View.OnKeyListener)>
pub fn[T : @AndroidView.IsView_OnKeyListener] NestedScrollView::set_on_key_listener(
  self : NestedScrollView,
  l : T,
) -> Unit {
  self.as_view().set_on_key_listener(l)
}

///|
/// Register a callback to be invoked when a touch event is sent to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnTouchListener(android.view.View.OnTouchListener)>
pub fn[T : @AndroidView.IsView_OnTouchListener] NestedScrollView::set_on_touch_listener(
  self : NestedScrollView,
  l : T,
) -> Unit {
  self.as_view().set_on_touch_listener(l)
}

///|
/// Register a callback to be invoked when a generic motion event is sent to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnGenericMotionListener(android.view.View.OnGenericMotionListener)>
pub fn[T : @AndroidView.IsView_OnGenericMotionListener] NestedScrollView::set_on_generic_motion_listener(
  self : NestedScrollView,
  l : T,
) -> Unit {
  self.as_view().set_on_generic_motion_listener(l)
}

///|
/// Register a callback to be invoked when a hover event is sent to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnHoverListener(android.view.View.OnHoverListener)>
pub fn[T : @AndroidView.IsView_OnHoverListener] NestedScrollView::set_on_hover_listener(
  self : NestedScrollView,
  l : T,
) -> Unit {
  self.as_view().set_on_hover_listener(l)
}

///|
/// Register a drag event listener callback object for this View.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnDragListener(android.view.View.OnDragListener)>
pub fn[T : @AndroidView.IsView_OnDragListener] NestedScrollView::set_on_drag_listener(
  self : NestedScrollView,
  l : T,
) -> Unit {
  self.as_view().set_on_drag_listener(l)
}

///|
/// Sets this view's preference for reveal behavior when it gains focus.
/// Docs: <https://developer.android.com/reference/android/view/View#setRevealOnFocusHint(boolean)>
pub fn NestedScrollView::set_reveal_on_focus_hint(
  self : NestedScrollView,
  reveal_on_focus : Bool,
) -> Unit {
  self.as_view().set_reveal_on_focus_hint(reveal_on_focus)
}

///|
/// Returns this view's preference for reveal behavior when it gains focus.
/// Docs: <https://developer.android.com/reference/android/view/View#getRevealOnFocusHint()>
pub fn NestedScrollView::reveal_on_focus_hint(self : NestedScrollView) -> Bool {
  self.as_view().reveal_on_focus_hint()
}

///|
/// Request that a rectangle of this view be visible on the screen, scrolling if necessary just enough.
/// Docs: <https://developer.android.com/reference/android/view/View#requestRectangleOnScreen(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] NestedScrollView::request_rectangle_on_screen(
  self : NestedScrollView,
  rectangle : T,
) -> Bool {
  self.as_view().request_rectangle_on_screen(rectangle)
}

///|
/// Request that a rectangle of this view be visible on the screen, scrolling if necessary just enough.
/// Docs: <https://developer.android.com/reference/android/view/View#requestRectangleOnScreen(android.graphics.Rect,%20boolean)>
pub fn[T : @AndroidGraphics.IsRect] NestedScrollView::request_rectangle_on_screen_bool(
  self : NestedScrollView,
  rectangle : T,
  immediate : Bool,
) -> Bool {
  self.as_view().request_rectangle_on_screen_bool(rectangle, immediate)
}

///|
/// Returns true if this view is focusable or if it contains a reachable View for which `#hasFocusable()` returns `true`.
/// Docs: <https://developer.android.com/reference/android/view/View#hasFocusable()>
pub fn NestedScrollView::has_focusable(self : NestedScrollView) -> Bool {
  self.as_view().has_focusable()
}

///|
/// Returns true if this view is focusable or if it contains a reachable View for which `#hasExplicitFocusable()` returns `true`.
/// Docs: <https://developer.android.com/reference/android/view/View#hasExplicitFocusable()>
pub fn NestedScrollView::has_explicit_focusable(
  self : NestedScrollView,
) -> Bool {
  self.as_view().has_explicit_focusable()
}

///|
/// Called by the view system when the focus state of this view changes.
/// Docs: <https://developer.android.com/reference/android/view/View#onFocusChanged(boolean,%20int,%20android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] NestedScrollView::on_focus_changed(
  self : NestedScrollView,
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
pub fn[T : @JavaLang.ToCharSequence] NestedScrollView::set_accessibility_pane_title(
  self : NestedScrollView,
  accessibility_pane_title : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_accessibility_pane_title(accessibility_pane_title)
}

///|
/// Get the title of the pane for purposes of accessibility.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAccessibilityPaneTitle()>
pub fn NestedScrollView::accessibility_pane_title(
  self : NestedScrollView,
) -> @JavaLang.CharSequence? raise @JniRuntime.JniError {
  self.as_view().accessibility_pane_title()
}

///|
/// Sends an accessibility event of the given type.
/// Docs: <https://developer.android.com/reference/android/view/View#sendAccessibilityEvent(int)>
pub fn NestedScrollView::send_accessibility_event(
  self : NestedScrollView,
  event_type : Int32,
) -> Unit {
  self.as_view().send_accessibility_event(event_type)
}

///|
/// Convenience method for sending a `AccessibilityEvent#TYPE_ANNOUNCEMENT` `AccessibilityEvent` to suggest that an accessibility service announce the specified text to its users.
/// Docs: <https://developer.android.com/reference/android/view/View#announceForAccessibility(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] NestedScrollView::announce_for_accessibility(
  self : NestedScrollView,
  text : T,
) -> Unit {
  self.as_view().announce_for_accessibility(text)
}

///|
/// Called when assist structure is being retrieved from a view as part of `android.app.Activity#onProvideAssistData Activity.onProvideAssistData`.
/// Docs: <https://developer.android.com/reference/android/view/View#onProvideStructure(android.view.ViewStructure)>
pub fn[T : @AndroidView.IsViewStructure] NestedScrollView::on_provide_structure(
  self : NestedScrollView,
  structure : T,
) -> Unit {
  self.as_view().on_provide_structure(structure)
}

///|
/// Populates a `ViewStructure` to fullfil an autofill request.
/// Docs: <https://developer.android.com/reference/android/view/View#onProvideAutofillStructure(android.view.ViewStructure,%20int)>
pub fn[T : @AndroidView.IsViewStructure] NestedScrollView::on_provide_autofill_structure(
  self : NestedScrollView,
  structure : T,
  flags : Int32,
) -> Unit {
  self.as_view().on_provide_autofill_structure(structure, flags)
}

///|
/// Populates a `ViewStructure` for content capture.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#onProvideContentCaptureStructure(android.view.ViewStructure,%20int)>
pub fn[T : @AndroidView.IsViewStructure] NestedScrollView::on_provide_content_capture_structure(
  self : NestedScrollView,
  structure : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().on_provide_content_capture_structure(structure, flags)
}

///|
/// Called when assist structure is being retrieved from a view as part of `android.app.Activity#onProvideAssistData Activity.onProvideAssistData` to generate additional virtual structure
/// Docs: <https://developer.android.com/reference/android/view/View#onProvideVirtualStructure(android.view.ViewStructure)>
pub fn[T : @AndroidView.IsViewStructure] NestedScrollView::on_provide_virtual_structure(
  self : NestedScrollView,
  structure : T,
) -> Unit {
  self.as_view().on_provide_virtual_structure(structure)
}

///|
/// Populates a `ViewStructure` containing virtual children to fullfil an autofill request.
/// Docs: <https://developer.android.com/reference/android/view/View#onProvideAutofillVirtualStructure(android.view.ViewStructure,%20int)>
pub fn[T : @AndroidView.IsViewStructure] NestedScrollView::on_provide_autofill_virtual_structure(
  self : NestedScrollView,
  structure : T,
  flags : Int32,
) -> Unit {
  self.as_view().on_provide_autofill_virtual_structure(structure, flags)
}

///|
/// Sets the listener to be `#performReceiveContent used` to handle insertion of content into this view.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setOnReceiveContentListener(java.lang.String[],%20android.view.OnReceiveContentListener)>
pub fn[T : @AndroidView.IsOnReceiveContentListener] NestedScrollView::set_on_receive_content_listener(
  self : NestedScrollView,
  mime_types : @JniRuntime.JObjectArray[@JavaLang.JString]?,
  listener : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_on_receive_content_listener(mime_types, listener)
}

///|
/// Receives the given content.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#performReceiveContent(android.view.ContentInfo)>
pub fn[T : @AndroidView.IsContentInfo] NestedScrollView::perform_receive_content(
  self : NestedScrollView,
  payload : T,
) -> @AndroidView.ContentInfo? raise @JniRuntime.JniError {
  self.as_view().perform_receive_content(payload)
}

///|
/// Implements the default behavior for receiving content for this type of view.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#onReceiveContent(android.view.ContentInfo)>
pub fn[T : @AndroidView.IsContentInfo] NestedScrollView::on_receive_content(
  self : NestedScrollView,
  payload : T,
) -> @AndroidView.ContentInfo? raise @JniRuntime.JniError {
  self.as_view().on_receive_content(payload)
}

///|
/// Returns the MIME types accepted by `#performReceiveContent` for this view, as configured via `#setOnReceiveContentListener`.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getReceiveContentMimeTypes()>
pub fn NestedScrollView::receive_content_mime_types(
  self : NestedScrollView,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? raise @JniRuntime.JniError {
  self.as_view().receive_content_mime_types()
}

///|
/// Automatically fills the content of this view with the `value`.
/// Docs: <https://developer.android.com/reference/android/view/View#autofill(android.view.autofill.AutofillValue)>
pub fn[T : @AndroidViewAutofill.IsAutofillValue] NestedScrollView::autofill_autofill_value(
  self : NestedScrollView,
  value : T,
) -> Unit {
  self.as_view().autofill_autofill_value(value)
}

///|
/// Automatically fills the content of the virtual children within this view.
/// signature: (Landroid/util/SparseArray<Landroid/view/autofill/AutofillValue;>;)V
/// Docs: <https://developer.android.com/reference/android/view/View#autofill(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] NestedScrollView::autofill(
  self : NestedScrollView,
  values : T,
) -> Unit {
  self.as_view().autofill(values)
}

///|
/// Gets the unique, logical identifier of this view in the activity, for autofill purposes.
/// Docs: <https://developer.android.com/reference/android/view/View#getAutofillId()>
pub fn NestedScrollView::autofill_id(
  self : NestedScrollView,
) -> @AndroidViewAutofill.AutofillId? {
  self.as_view().autofill_id()
}

///|
/// Returns the `GetCredentialRequest` associated with the view.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getPendingCredentialRequest()>
pub fn NestedScrollView::pending_credential_request(
  self : NestedScrollView,
) -> @AndroidCredentials.GetCredentialRequest? raise @JniRuntime.JniError {
  self.as_view().pending_credential_request()
}

///|
/// Returns the callback that has previously been set up on this view through the `#setPendingCredentialRequest` API.
/// signature: ()Landroid/os/OutcomeReceiver<Landroid/credentials/GetCredentialResponse;Landroid/credentials/GetCredentialException;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getPendingCredentialCallback()>
pub fn NestedScrollView::pending_credential_callback(
  self : NestedScrollView,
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
pub fn[T : @AndroidViewAutofill.IsAutofillId] NestedScrollView::set_autofill_id(
  self : NestedScrollView,
  id : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_autofill_id(id)
}

///|
/// Describes the autofill type of this view, so an `android.service.autofill.AutofillService` can create the proper `AutofillValue` when autofilling the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getAutofillType()>
pub fn NestedScrollView::autofill_type(self : NestedScrollView) -> Int32 {
  self.as_view().autofill_type()
}

///|
/// Gets the hints that help an `android.service.autofill.AutofillService` determine how to autofill the view with the user's data.
/// Docs: <https://developer.android.com/reference/android/view/View#getAutofillHints()>
pub fn NestedScrollView::autofill_hints(
  self : NestedScrollView,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  self.as_view().autofill_hints()
}

///|
/// Gets the `View`'s current autofill value.
/// Docs: <https://developer.android.com/reference/android/view/View#getAutofillValue()>
pub fn NestedScrollView::autofill_value(
  self : NestedScrollView,
) -> @AndroidViewAutofill.AutofillValue? {
  self.as_view().autofill_value()
}

///|
/// Gets the mode for determining whether this view is important for autofill.
/// Docs: <https://developer.android.com/reference/android/view/View#getImportantForAutofill()>
pub fn NestedScrollView::important_for_autofill(
  self : NestedScrollView,
) -> Int32 {
  self.as_view().important_for_autofill()
}

///|
/// Sets the mode for determining whether this view is considered important for autofill.
/// Docs: <https://developer.android.com/reference/android/view/View#setImportantForAutofill(int)>
pub fn NestedScrollView::set_important_for_autofill(
  self : NestedScrollView,
  mode : Int32,
) -> Unit {
  self.as_view().set_important_for_autofill(mode)
}

///|
/// Hints the Android System whether the `android.app.assist.AssistStructure.ViewNode` associated with this view is considered important for autofill purposes.
/// Docs: <https://developer.android.com/reference/android/view/View#isImportantForAutofill()>
pub fn NestedScrollView::is_important_for_autofill(
  self : NestedScrollView,
) -> Bool {
  self.as_view().is_important_for_autofill()
}

///|
/// Sets content sensitivity mode to determine whether this view displays sensitive content (e.g.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setContentSensitivity(int)>
pub fn NestedScrollView::set_content_sensitivity(
  self : NestedScrollView,
  mode : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_content_sensitivity(mode)
}

///|
/// Gets content sensitivity mode to determine whether this view displays sensitive content.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getContentSensitivity()>
pub fn NestedScrollView::content_sensitivity(
  self : NestedScrollView,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().content_sensitivity()
}

///|
/// Returns whether this view displays sensitive content, based on the value explicitly set by `#setContentSensitivity(int)`.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isContentSensitive()>
pub fn NestedScrollView::is_content_sensitive(
  self : NestedScrollView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_content_sensitive()
}

///|
/// Gets the mode for determining whether this view is important for content capture.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getImportantForContentCapture()>
pub fn NestedScrollView::important_for_content_capture(
  self : NestedScrollView,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().important_for_content_capture()
}

///|
/// Sets the mode for determining whether this view is considered important for content capture.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setImportantForContentCapture(int)>
pub fn NestedScrollView::set_important_for_content_capture(
  self : NestedScrollView,
  mode : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_important_for_content_capture(mode)
}

///|
/// Hints the Android System whether this view is considered important for content capture, based on the value explicitly set by `#setImportantForContentCapture(int)` and heuristics when
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isImportantForContentCapture()>
pub fn NestedScrollView::is_important_for_content_capture(
  self : NestedScrollView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_important_for_content_capture()
}

///|
/// Sets the (optional) `ContentCaptureSession` associated with this view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setContentCaptureSession(android.view.contentcapture.ContentCaptureSession)>
pub fn[T : @AndroidViewContentcapture.IsContentCaptureSession] NestedScrollView::set_content_capture_session(
  self : NestedScrollView,
  content_capture_session : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_content_capture_session(content_capture_session)
}

///|
/// Gets the session used to notify content capture events.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getContentCaptureSession()>
pub fn NestedScrollView::content_capture_session(
  self : NestedScrollView,
) -> @AndroidViewContentcapture.ContentCaptureSession? raise @JniRuntime.JniError {
  self.as_view().content_capture_session()
}

///|
/// Computes whether this virtual autofill view is visible to the user.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isVisibleToUserForAutofill(int)>
pub fn NestedScrollView::is_visible_to_user_for_autofill(
  self : NestedScrollView,
  virtual_id : Int32,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_visible_to_user_for_autofill(virtual_id)
}

///|
/// Returns the delegate for implementing accessibility support via composition.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAccessibilityDelegate()>
pub fn NestedScrollView::accessibility_delegate(
  self : NestedScrollView,
) -> @AndroidView.View_AccessibilityDelegate? raise @JniRuntime.JniError {
  self.as_view().accessibility_delegate()
}

///|
/// Sets a delegate for implementing accessibility support via composition (as opposed to inheritance).
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityDelegate(android.view.View.AccessibilityDelegate)>
pub fn[T : @AndroidView.IsView_AccessibilityDelegate] NestedScrollView::set_accessibility_delegate(
  self : NestedScrollView,
  delegate : T?,
) -> Unit {
  self.as_view().set_accessibility_delegate(delegate)
}

///|
/// Returns the `View`'s state description.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getStateDescription()>
pub fn NestedScrollView::state_description(
  self : NestedScrollView,
) -> @JavaLang.CharSequence? raise @JniRuntime.JniError {
  self.as_view().state_description()
}

///|
/// Returns the `View`'s content description.
/// Docs: <https://developer.android.com/reference/android/view/View#getContentDescription()>
pub fn NestedScrollView::content_description(
  self : NestedScrollView,
) -> @JavaLang.CharSequence? {
  self.as_view().content_description()
}

///|
/// Sets the `View`'s state description.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setStateDescription(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] NestedScrollView::set_state_description(
  self : NestedScrollView,
  state_description : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_state_description(state_description)
}

///|
/// Sets the `View`'s content description.
/// Docs: <https://developer.android.com/reference/android/view/View#setContentDescription(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] NestedScrollView::set_content_description(
  self : NestedScrollView,
  content_description : T,
) -> Unit {
  self.as_view().set_content_description(content_description)
}

///|
/// Sets the id of a view that screen readers are requested to visit after this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityTraversalBefore(int)>
pub fn NestedScrollView::set_accessibility_traversal_before(
  self : NestedScrollView,
  before_id : Int32,
) -> Unit {
  self.as_view().set_accessibility_traversal_before(before_id)
}

///|
/// Gets the id of a view before which this one is visited in accessibility traversal.
/// Docs: <https://developer.android.com/reference/android/view/View#getAccessibilityTraversalBefore()>
pub fn NestedScrollView::accessibility_traversal_before(
  self : NestedScrollView,
) -> Int32 {
  self.as_view().accessibility_traversal_before()
}

///|
/// Sets the id of a view that screen readers are requested to visit before this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityTraversalAfter(int)>
pub fn NestedScrollView::set_accessibility_traversal_after(
  self : NestedScrollView,
  after_id : Int32,
) -> Unit {
  self.as_view().set_accessibility_traversal_after(after_id)
}

///|
/// Gets the id of a view after which this one is visited in accessibility traversal.
/// Docs: <https://developer.android.com/reference/android/view/View#getAccessibilityTraversalAfter()>
pub fn NestedScrollView::accessibility_traversal_after(
  self : NestedScrollView,
) -> Int32 {
  self.as_view().accessibility_traversal_after()
}

///|
/// Gets the id of a view for which this view serves as a label for accessibility purposes.
/// Docs: <https://developer.android.com/reference/android/view/View#getLabelFor()>
pub fn NestedScrollView::label_for(self : NestedScrollView) -> Int32 {
  self.as_view().label_for()
}

///|
/// Sets the id of a view for which this view serves as a label for accessibility purposes.
/// Docs: <https://developer.android.com/reference/android/view/View#setLabelFor(int)>
pub fn NestedScrollView::set_label_for(
  self : NestedScrollView,
  id : Int32,
) -> Unit {
  self.as_view().set_label_for(id)
}

///|
/// Returns true if this view has focus
/// Docs: <https://developer.android.com/reference/android/view/View#isFocused()>
pub fn NestedScrollView::is_focused(self : NestedScrollView) -> Bool {
  self.as_view().is_focused()
}

///|
/// Indicates whether this view is one of the set of scrollable containers in its window.
/// Docs: <https://developer.android.com/reference/android/view/View#isScrollContainer()>
pub fn NestedScrollView::is_scroll_container(self : NestedScrollView) -> Bool {
  self.as_view().is_scroll_container()
}

///|
/// Change whether this view is one of the set of scrollable containers in its window.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollContainer(boolean)>
pub fn NestedScrollView::set_scroll_container(
  self : NestedScrollView,
  is_scroll_container : Bool,
) -> Unit {
  self.as_view().set_scroll_container(is_scroll_container)
}

///|
/// Returns the quality of the drawing cache.
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingCacheQuality()>
pub fn NestedScrollView::drawing_cache_quality(
  self : NestedScrollView,
) -> Int32 {
  self.as_view().drawing_cache_quality()
}

///|
/// Set the drawing cache quality of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setDrawingCacheQuality(int)>
pub fn NestedScrollView::set_drawing_cache_quality(
  self : NestedScrollView,
  quality : Int32,
) -> Unit {
  self.as_view().set_drawing_cache_quality(quality)
}

///|
/// Returns whether the screen should remain on, corresponding to the current value of `#KEEP_SCREEN_ON`.
/// Docs: <https://developer.android.com/reference/android/view/View#getKeepScreenOn()>
pub fn NestedScrollView::keep_screen_on(self : NestedScrollView) -> Bool {
  self.as_view().keep_screen_on()
}

///|
/// Controls whether the screen should remain on, modifying the value of `#KEEP_SCREEN_ON`.
/// Docs: <https://developer.android.com/reference/android/view/View#setKeepScreenOn(boolean)>
pub fn NestedScrollView::set_keep_screen_on(
  self : NestedScrollView,
  keep_screen_on : Bool,
) -> Unit {
  self.as_view().set_keep_screen_on(keep_screen_on)
}

///|
/// Gets the id of the view to use when the next focus is `#FOCUS_LEFT`.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextFocusLeftId()>
pub fn NestedScrollView::next_focus_left_id(self : NestedScrollView) -> Int32 {
  self.as_view().next_focus_left_id()
}

///|
/// Sets the id of the view to use when the next focus is `#FOCUS_LEFT`.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextFocusLeftId(int)>
pub fn NestedScrollView::set_next_focus_left_id(
  self : NestedScrollView,
  next_focus_left_id : Int32,
) -> Unit {
  self.as_view().set_next_focus_left_id(next_focus_left_id)
}

///|
/// Gets the id of the view to use when the next focus is `#FOCUS_RIGHT`.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextFocusRightId()>
pub fn NestedScrollView::next_focus_right_id(self : NestedScrollView) -> Int32 {
  self.as_view().next_focus_right_id()
}

///|
/// Sets the id of the view to use when the next focus is `#FOCUS_RIGHT`.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextFocusRightId(int)>
pub fn NestedScrollView::set_next_focus_right_id(
  self : NestedScrollView,
  next_focus_right_id : Int32,
) -> Unit {
  self.as_view().set_next_focus_right_id(next_focus_right_id)
}

///|
/// Gets the id of the view to use when the next focus is `#FOCUS_UP`.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextFocusUpId()>
pub fn NestedScrollView::next_focus_up_id(self : NestedScrollView) -> Int32 {
  self.as_view().next_focus_up_id()
}

///|
/// Sets the id of the view to use when the next focus is `#FOCUS_UP`.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextFocusUpId(int)>
pub fn NestedScrollView::set_next_focus_up_id(
  self : NestedScrollView,
  next_focus_up_id : Int32,
) -> Unit {
  self.as_view().set_next_focus_up_id(next_focus_up_id)
}

///|
/// Gets the id of the view to use when the next focus is `#FOCUS_DOWN`.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextFocusDownId()>
pub fn NestedScrollView::next_focus_down_id(self : NestedScrollView) -> Int32 {
  self.as_view().next_focus_down_id()
}

///|
/// Sets the id of the view to use when the next focus is `#FOCUS_DOWN`.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextFocusDownId(int)>
pub fn NestedScrollView::set_next_focus_down_id(
  self : NestedScrollView,
  next_focus_down_id : Int32,
) -> Unit {
  self.as_view().set_next_focus_down_id(next_focus_down_id)
}

///|
/// Gets the id of the view to use when the next focus is `#FOCUS_FORWARD`.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextFocusForwardId()>
pub fn NestedScrollView::next_focus_forward_id(
  self : NestedScrollView,
) -> Int32 {
  self.as_view().next_focus_forward_id()
}

///|
/// Sets the id of the view to use when the next focus is `#FOCUS_FORWARD`.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextFocusForwardId(int)>
pub fn NestedScrollView::set_next_focus_forward_id(
  self : NestedScrollView,
  next_focus_forward_id : Int32,
) -> Unit {
  self.as_view().set_next_focus_forward_id(next_focus_forward_id)
}

///|
/// Gets the id of the root of the next keyboard navigation cluster.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextClusterForwardId()>
pub fn NestedScrollView::next_cluster_forward_id(
  self : NestedScrollView,
) -> Int32 {
  self.as_view().next_cluster_forward_id()
}

///|
/// Sets the id of the view to use as the root of the next keyboard navigation cluster.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextClusterForwardId(int)>
pub fn NestedScrollView::set_next_cluster_forward_id(
  self : NestedScrollView,
  next_cluster_forward_id : Int32,
) -> Unit {
  self.as_view().set_next_cluster_forward_id(next_cluster_forward_id)
}

///|
/// Returns the visibility of this view and all of its ancestors
/// Docs: <https://developer.android.com/reference/android/view/View#isShown()>
pub fn NestedScrollView::is_shown(self : NestedScrollView) -> Bool {
  self.as_view().is_shown()
}

///|
/// Called by the view hierarchy when the content insets for a window have changed, to allow it to adjust its content to fit within those windows.
/// Docs: <https://developer.android.com/reference/android/view/View#fitSystemWindows(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] NestedScrollView::fit_system_windows(
  self : NestedScrollView,
  insets : T,
) -> Bool {
  self.as_view().fit_system_windows(insets)
}

///|
/// Called when the view should apply `WindowInsets` according to its internal policy.
/// Docs: <https://developer.android.com/reference/android/view/View#onApplyWindowInsets(android.view.WindowInsets)>
pub fn[T : @AndroidView.IsWindowInsets] NestedScrollView::on_apply_window_insets(
  self : NestedScrollView,
  insets : T,
) -> @AndroidView.WindowInsets? {
  self.as_view().on_apply_window_insets(insets)
}

///|
/// Set an `OnApplyWindowInsetsListener` to take over the policy for applying window insets to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnApplyWindowInsetsListener(android.view.View.OnApplyWindowInsetsListener)>
pub fn[T : @AndroidView.IsView_OnApplyWindowInsetsListener] NestedScrollView::set_on_apply_window_insets_listener(
  self : NestedScrollView,
  listener : T,
) -> Unit {
  self.as_view().set_on_apply_window_insets_listener(listener)
}

///|
/// Sets a list of areas within this view's post-layout coordinate space where the system should not intercept touch or other pointing device gestures.
/// signature: (Ljava/util/List<Landroid/graphics/Rect;>;)V
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setSystemGestureExclusionRects(java.util.List)>
pub fn[T : @JavaUtil.IsList] NestedScrollView::set_system_gesture_exclusion_rects(
  self : NestedScrollView,
  rects : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_system_gesture_exclusion_rects(rects)
}

///|
/// Retrieve the list of areas within this view's post-layout coordinate space where the system should not intercept touch or other pointing device gestures.
/// signature: ()Ljava/util/List<Landroid/graphics/Rect;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getSystemGestureExclusionRects()>
pub fn NestedScrollView::system_gesture_exclusion_rects(
  self : NestedScrollView,
) -> @JavaUtil.List[@AndroidGraphics.Rect] raise @JniRuntime.JniError {
  self.as_view().system_gesture_exclusion_rects()
}

///|
/// Set a preference to keep the bounds of this view clear from floating windows above this view's window.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setPreferKeepClear(boolean)>
pub fn NestedScrollView::set_prefer_keep_clear(
  self : NestedScrollView,
  prefer_keep_clear : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_prefer_keep_clear(prefer_keep_clear)
}

///|
/// Retrieve the preference for this view to be kept clear.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isPreferKeepClear()>
pub fn NestedScrollView::is_prefer_keep_clear(
  self : NestedScrollView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_prefer_keep_clear()
}

///|
/// Set a preference to keep the provided rects clear from floating windows above this view's window.
/// signature: (Ljava/util/List<Landroid/graphics/Rect;>;)V
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setPreferKeepClearRects(java.util.List)>
pub fn[T : @JavaUtil.IsList] NestedScrollView::set_prefer_keep_clear_rects(
  self : NestedScrollView,
  rects : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_prefer_keep_clear_rects(rects)
}

///|
/// signature: ()Ljava/util/List<Landroid/graphics/Rect;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getPreferKeepClearRects()>
pub fn NestedScrollView::prefer_keep_clear_rects(
  self : NestedScrollView,
) -> @JavaUtil.List[@AndroidGraphics.Rect] raise @JniRuntime.JniError {
  self.as_view().prefer_keep_clear_rects()
}

///|
/// Set the amount of offset applied to this view's stylus handwriting bounds.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setHandwritingBoundsOffsets(float,%20float,%20float,%20float)>
pub fn NestedScrollView::set_handwriting_bounds_offsets(
  self : NestedScrollView,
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
pub fn NestedScrollView::handwriting_bounds_offset_left(
  self : NestedScrollView,
) -> Float raise @JniRuntime.JniError {
  self.as_view().handwriting_bounds_offset_left()
}

///|
/// Return the amount of offset applied to the top edge of this view's handwriting bounds, in the unit of pixel.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHandwritingBoundsOffsetTop()>
pub fn NestedScrollView::handwriting_bounds_offset_top(
  self : NestedScrollView,
) -> Float raise @JniRuntime.JniError {
  self.as_view().handwriting_bounds_offset_top()
}

///|
/// Return the amount of offset applied to the right edge of this view's handwriting bounds, in the unit of pixel.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHandwritingBoundsOffsetRight()>
pub fn NestedScrollView::handwriting_bounds_offset_right(
  self : NestedScrollView,
) -> Float raise @JniRuntime.JniError {
  self.as_view().handwriting_bounds_offset_right()
}

///|
/// Return the amount of offset applied to the bottom edge of this view's handwriting bounds, in the unit of pixel.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHandwritingBoundsOffsetBottom()>
pub fn NestedScrollView::handwriting_bounds_offset_bottom(
  self : NestedScrollView,
) -> Float raise @JniRuntime.JniError {
  self.as_view().handwriting_bounds_offset_bottom()
}

///|
/// Sets a callback which should be called when a stylus `MotionEvent` occurs within this view's bounds.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setHandwritingDelegatorCallback(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] NestedScrollView::set_handwriting_delegator_callback(
  self : NestedScrollView,
  callback : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_handwriting_delegator_callback(callback)
}

///|
/// Returns the callback set by `#setHandwritingDelegatorCallback` which should be called when a stylus `MotionEvent` occurs within this view's bounds.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHandwritingDelegatorCallback()>
pub fn NestedScrollView::handwriting_delegator_callback(
  self : NestedScrollView,
) -> @JavaLang.Runnable? raise @JniRuntime.JniError {
  self.as_view().handwriting_delegator_callback()
}

///|
/// Specifies that this view may act as a handwriting initiation delegator for a delegate editor view from the specified package.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAllowedHandwritingDelegatePackage(java.lang.String)>
pub fn NestedScrollView::set_allowed_handwriting_delegate_package(
  self : NestedScrollView,
  allowed_package_name : String?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_allowed_handwriting_delegate_package(allowed_package_name)
}

///|
/// Returns the allowed package for delegate editor views for which this view may act as a handwriting delegator, as set by `#setAllowedHandwritingDelegatePackage`.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAllowedHandwritingDelegatePackageName()>
pub fn NestedScrollView::allowed_handwriting_delegate_package_name(
  self : NestedScrollView,
) -> String? raise @JniRuntime.JniError {
  self.as_view().allowed_handwriting_delegate_package_name()
}

///|
/// Sets this view to be a handwriting delegate.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setIsHandwritingDelegate(boolean)>
pub fn NestedScrollView::set_is_handwriting_delegate(
  self : NestedScrollView,
  is_handwriting_delegate : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_is_handwriting_delegate(is_handwriting_delegate)
}

///|
/// Returns whether this view has been set as a handwriting delegate by #setIsHandwritingDelegate}.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isHandwritingDelegate()>
pub fn NestedScrollView::is_handwriting_delegate(
  self : NestedScrollView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_handwriting_delegate()
}

///|
/// Specifies that a view from the specified package may act as a handwriting delegator for this delegate editor view.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAllowedHandwritingDelegatorPackage(java.lang.String)>
pub fn NestedScrollView::set_allowed_handwriting_delegator_package(
  self : NestedScrollView,
  allowed_package_name : String?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_allowed_handwriting_delegator_package(allowed_package_name)
}

///|
/// Returns the allowed package for views which may act as a handwriting delegator for this delegate editor view, as set by `#setAllowedHandwritingDelegatorPackage`.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAllowedHandwritingDelegatorPackageName()>
pub fn NestedScrollView::allowed_handwriting_delegator_package_name(
  self : NestedScrollView,
) -> String? raise @JniRuntime.JniError {
  self.as_view().allowed_handwriting_delegator_package_name()
}

///|
/// Sets flags configuring the handwriting delegation behavior for this delegate editor view.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setHandwritingDelegateFlags(int)>
pub fn NestedScrollView::set_handwriting_delegate_flags(
  self : NestedScrollView,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_handwriting_delegate_flags(flags)
}

///|
/// Returns flags configuring the handwriting delegation behavior for this delegate editor view, as set by `#setHandwritingDelegateFlags`.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHandwritingDelegateFlags()>
pub fn NestedScrollView::handwriting_delegate_flags(
  self : NestedScrollView,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().handwriting_delegate_flags()
}

///|
/// Gets the coordinates of this view in the coordinate space of the `Surface` that contains the view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getLocationInSurface(int[])>
pub fn NestedScrollView::get_location_in_surface(
  self : NestedScrollView,
  location : @JniRuntime.JIntArray,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().get_location_in_surface(location)
}

///|
/// Provide original WindowInsets that are dispatched to the view hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#getRootWindowInsets()>
pub fn NestedScrollView::root_window_insets(
  self : NestedScrollView,
) -> @AndroidView.WindowInsets? {
  self.as_view().root_window_insets()
}

///|
/// Retrieves the single `WindowInsetsController` of the window this view is attached to.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowInsetsController()>
pub fn NestedScrollView::window_insets_controller(
  self : NestedScrollView,
) -> @AndroidView.WindowInsetsController? raise @JniRuntime.JniError {
  self.as_view().window_insets_controller()
}

///|
/// Walk up the View hierarchy to find the nearest `OnBackInvokedDispatcher`.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#findOnBackInvokedDispatcher()>
pub fn NestedScrollView::find_on_back_invoked_dispatcher(
  self : NestedScrollView,
) -> @AndroidWindow.OnBackInvokedDispatcher? raise @JniRuntime.JniError {
  self.as_view().find_on_back_invoked_dispatcher()
}

///|
/// Compute insets that should be consumed by this view and the ones that should propagate to those under it.
/// Docs: <https://developer.android.com/reference/android/view/View#computeSystemWindowInsets(android.view.WindowInsets,%20android.graphics.Rect)>
pub fn[T0 : @AndroidView.IsWindowInsets, T1 : @AndroidGraphics.IsRect] NestedScrollView::compute_system_window_insets(
  self : NestedScrollView,
  in_ : T0,
  out_local_insets : T1,
) -> @AndroidView.WindowInsets? {
  self.as_view().compute_system_window_insets(in_, out_local_insets)
}

///|
/// Sets whether or not this view should account for system screen decorations such as the status bar and inset its content; that is, controlling whether the default implementation of `#fitSystemWindows(Rect)`
/// Docs: <https://developer.android.com/reference/android/view/View#setFitsSystemWindows(boolean)>
pub fn NestedScrollView::set_fits_system_windows(
  self : NestedScrollView,
  fit_system_windows : Bool,
) -> Unit {
  self.as_view().set_fits_system_windows(fit_system_windows)
}

///|
/// Check for state of `#setFitsSystemWindows(boolean)`.
/// Docs: <https://developer.android.com/reference/android/view/View#getFitsSystemWindows()>
pub fn NestedScrollView::fits_system_windows(self : NestedScrollView) -> Bool {
  self.as_view().fits_system_windows()
}

///|
/// Ask that a new dispatch of `#onApplyWindowInsets(WindowInsets)` be performed.
/// Docs: <https://developer.android.com/reference/android/view/View#requestApplyInsets()>
pub fn NestedScrollView::request_apply_insets(self : NestedScrollView) -> Unit {
  self.as_view().request_apply_insets()
}

///|
/// Returns the visibility status for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getVisibility()>
pub fn NestedScrollView::visibility(self : NestedScrollView) -> Int32 {
  self.as_view().visibility()
}

///|
/// Set the visibility state of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setVisibility(int)>
pub fn NestedScrollView::set_visibility(
  self : NestedScrollView,
  visibility : Int32,
) -> Unit {
  self.as_view().set_visibility(visibility)
}

///|
/// Returns the enabled status for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isEnabled()>
pub fn NestedScrollView::is_enabled(self : NestedScrollView) -> Bool {
  self.as_view().is_enabled()
}

///|
/// Set the enabled state of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setEnabled(boolean)>
pub fn NestedScrollView::set_enabled(
  self : NestedScrollView,
  enabled : Bool,
) -> Unit {
  self.as_view().set_enabled(enabled)
}

///|
/// Set whether this view can receive the focus.
/// Docs: <https://developer.android.com/reference/android/view/View#setFocusable(boolean)>
pub fn NestedScrollView::set_focusable(
  self : NestedScrollView,
  focusable : Bool,
) -> Unit {
  self.as_view().set_focusable(focusable)
}

///|
/// Sets whether this view can receive focus.
/// Docs: <https://developer.android.com/reference/android/view/View#setFocusable(int)>
pub fn NestedScrollView::set_focusable_int(
  self : NestedScrollView,
  focusable : Int32,
) -> Unit {
  self.as_view().set_focusable_int(focusable)
}

///|
/// Set whether this view can receive focus while in touch mode.
/// Docs: <https://developer.android.com/reference/android/view/View#setFocusableInTouchMode(boolean)>
pub fn NestedScrollView::set_focusable_in_touch_mode(
  self : NestedScrollView,
  focusable_in_touch_mode : Bool,
) -> Unit {
  self.as_view().set_focusable_in_touch_mode(focusable_in_touch_mode)
}

///|
/// Sets the hints that help an `android.service.autofill.AutofillService` determine how to autofill the view with the user's data.
/// Docs: <https://developer.android.com/reference/android/view/View#setAutofillHints(java.lang.String[])>
pub fn NestedScrollView::set_autofill_hints(
  self : NestedScrollView,
  autofill_hints : @JniRuntime.JObjectArray[@JavaLang.JString]?,
) -> Unit {
  self.as_view().set_autofill_hints(autofill_hints)
}

///|
/// Set whether this view should have sound effects enabled for events such as clicking and touching.
/// Docs: <https://developer.android.com/reference/android/view/View#setSoundEffectsEnabled(boolean)>
pub fn NestedScrollView::set_sound_effects_enabled(
  self : NestedScrollView,
  sound_effects_enabled : Bool,
) -> Unit {
  self.as_view().set_sound_effects_enabled(sound_effects_enabled)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#isSoundEffectsEnabled()>
pub fn NestedScrollView::is_sound_effects_enabled(
  self : NestedScrollView,
) -> Bool {
  self.as_view().is_sound_effects_enabled()
}

///|
/// Set whether this view should have haptic feedback for events such as long presses.
/// Docs: <https://developer.android.com/reference/android/view/View#setHapticFeedbackEnabled(boolean)>
pub fn NestedScrollView::set_haptic_feedback_enabled(
  self : NestedScrollView,
  haptic_feedback_enabled : Bool,
) -> Unit {
  self.as_view().set_haptic_feedback_enabled(haptic_feedback_enabled)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#isHapticFeedbackEnabled()>
pub fn NestedScrollView::is_haptic_feedback_enabled(
  self : NestedScrollView,
) -> Bool {
  self.as_view().is_haptic_feedback_enabled()
}

///|
/// Set the layout direction for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setLayoutDirection(int)>
pub fn NestedScrollView::set_layout_direction(
  self : NestedScrollView,
  layout_direction : Int32,
) -> Unit {
  self.as_view().set_layout_direction(layout_direction)
}

///|
/// Set whether this view is currently tracking transient state that the framework should attempt to preserve when possible.
/// Docs: <https://developer.android.com/reference/android/view/View#setHasTransientState(boolean)>
pub fn NestedScrollView::set_has_transient_state(
  self : NestedScrollView,
  has_transient_state : Bool,
) -> Unit {
  self.as_view().set_has_transient_state(has_transient_state)
}

///|
/// Returns true if this view is currently attached to a window.
/// Docs: <https://developer.android.com/reference/android/view/View#isAttachedToWindow()>
pub fn NestedScrollView::is_attached_to_window(self : NestedScrollView) -> Bool {
  self.as_view().is_attached_to_window()
}

///|
/// Returns true if this view has been through at least one layout since it was last attached to or detached from a window.
/// Docs: <https://developer.android.com/reference/android/view/View#isLaidOut()>
pub fn NestedScrollView::is_laid_out(self : NestedScrollView) -> Bool {
  self.as_view().is_laid_out()
}

///|
/// If this view doesn't do any drawing on its own, set this flag to allow further optimizations.
/// Docs: <https://developer.android.com/reference/android/view/View#setWillNotDraw(boolean)>
pub fn NestedScrollView::set_will_not_draw(
  self : NestedScrollView,
  will_not_draw : Bool,
) -> Unit {
  self.as_view().set_will_not_draw(will_not_draw)
}

///|
/// Returns whether or not this View draws on its own.
/// Docs: <https://developer.android.com/reference/android/view/View#willNotDraw()>
pub fn NestedScrollView::will_not_draw(self : NestedScrollView) -> Bool {
  self.as_view().will_not_draw()
}

///|
/// When a View's drawing cache is enabled, drawing is redirected to an offscreen bitmap.
/// Docs: <https://developer.android.com/reference/android/view/View#setWillNotCacheDrawing(boolean)>
pub fn NestedScrollView::set_will_not_cache_drawing(
  self : NestedScrollView,
  will_not_cache_drawing : Bool,
) -> Unit {
  self.as_view().set_will_not_cache_drawing(will_not_cache_drawing)
}

///|
/// Returns whether or not this View can cache its drawing or not.
/// Docs: <https://developer.android.com/reference/android/view/View#willNotCacheDrawing()>
pub fn NestedScrollView::will_not_cache_drawing(
  self : NestedScrollView,
) -> Bool {
  self.as_view().will_not_cache_drawing()
}

///|
/// Indicates whether this view reacts to click events or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isClickable()>
pub fn NestedScrollView::is_clickable(self : NestedScrollView) -> Bool {
  self.as_view().is_clickable()
}

///|
/// Enables or disables click events for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setClickable(boolean)>
pub fn NestedScrollView::set_clickable(
  self : NestedScrollView,
  clickable : Bool,
) -> Unit {
  self.as_view().set_clickable(clickable)
}

///|
/// Enables or disables click events for this view when disabled.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAllowClickWhenDisabled(boolean)>
pub fn NestedScrollView::set_allow_click_when_disabled(
  self : NestedScrollView,
  clickable_when_disabled : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_allow_click_when_disabled(clickable_when_disabled)
}

///|
/// Indicates whether this view reacts to long click events or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isLongClickable()>
pub fn NestedScrollView::is_long_clickable(self : NestedScrollView) -> Bool {
  self.as_view().is_long_clickable()
}

///|
/// Enables or disables long click events for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setLongClickable(boolean)>
pub fn NestedScrollView::set_long_clickable(
  self : NestedScrollView,
  long_clickable : Bool,
) -> Unit {
  self.as_view().set_long_clickable(long_clickable)
}

///|
/// Indicates whether this view reacts to context clicks or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isContextClickable()>
pub fn NestedScrollView::is_context_clickable(self : NestedScrollView) -> Bool {
  self.as_view().is_context_clickable()
}

///|
/// Enables or disables context clicking for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setContextClickable(boolean)>
pub fn NestedScrollView::set_context_clickable(
  self : NestedScrollView,
  context_clickable : Bool,
) -> Unit {
  self.as_view().set_context_clickable(context_clickable)
}

///|
/// Sets the pressed state for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setPressed(boolean)>
pub fn NestedScrollView::set_pressed(
  self : NestedScrollView,
  pressed : Bool,
) -> Unit {
  self.as_view().set_pressed(pressed)
}

///|
/// Indicates whether the view is currently in pressed state.
/// Docs: <https://developer.android.com/reference/android/view/View#isPressed()>
pub fn NestedScrollView::is_pressed(self : NestedScrollView) -> Bool {
  self.as_view().is_pressed()
}

///|
/// Indicates whether this view will save its state (that is, whether its `#onSaveInstanceState` method will be called).
/// Docs: <https://developer.android.com/reference/android/view/View#isSaveEnabled()>
pub fn NestedScrollView::is_save_enabled(self : NestedScrollView) -> Bool {
  self.as_view().is_save_enabled()
}

///|
/// Controls whether the saving of this view's state is enabled (that is, whether its `#onSaveInstanceState` method will be called).
/// Docs: <https://developer.android.com/reference/android/view/View#setSaveEnabled(boolean)>
pub fn NestedScrollView::set_save_enabled(
  self : NestedScrollView,
  enabled : Bool,
) -> Unit {
  self.as_view().set_save_enabled(enabled)
}

///|
/// Gets whether the framework should discard touches when the view's window is obscured by another visible window at the touched location.
/// Docs: <https://developer.android.com/reference/android/view/View#getFilterTouchesWhenObscured()>
pub fn NestedScrollView::filter_touches_when_obscured(
  self : NestedScrollView,
) -> Bool {
  self.as_view().filter_touches_when_obscured()
}

///|
/// Sets whether the framework should discard touches when the view's window is obscured by another visible window at the touched location.
/// Docs: <https://developer.android.com/reference/android/view/View#setFilterTouchesWhenObscured(boolean)>
pub fn NestedScrollView::set_filter_touches_when_obscured(
  self : NestedScrollView,
  enabled : Bool,
) -> Unit {
  self.as_view().set_filter_touches_when_obscured(enabled)
}

///|
/// Indicates whether the entire hierarchy under this view will save its state when a state saving traversal occurs from its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#isSaveFromParentEnabled()>
pub fn NestedScrollView::is_save_from_parent_enabled(
  self : NestedScrollView,
) -> Bool {
  self.as_view().is_save_from_parent_enabled()
}

///|
/// Controls whether the entire hierarchy under this view will save its state when a state saving traversal occurs from its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#setSaveFromParentEnabled(boolean)>
pub fn NestedScrollView::set_save_from_parent_enabled(
  self : NestedScrollView,
  enabled : Bool,
) -> Unit {
  self.as_view().set_save_from_parent_enabled(enabled)
}

///|
/// Returns whether this View is currently able to take focus.
/// Docs: <https://developer.android.com/reference/android/view/View#isFocusable()>
pub fn NestedScrollView::is_focusable(self : NestedScrollView) -> Bool {
  self.as_view().is_focusable()
}

///|
/// Returns the focusable setting for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getFocusable()>
pub fn NestedScrollView::focusable(self : NestedScrollView) -> Int32 {
  self.as_view().focusable()
}

///|
/// When a view is focusable, it may not want to take focus when in touch mode.
/// Docs: <https://developer.android.com/reference/android/view/View#isFocusableInTouchMode()>
pub fn NestedScrollView::is_focusable_in_touch_mode(
  self : NestedScrollView,
) -> Bool {
  self.as_view().is_focusable_in_touch_mode()
}

///|
/// Returns whether the view should be treated as a focusable unit by screen reader accessibility tools.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isScreenReaderFocusable()>
pub fn NestedScrollView::is_screen_reader_focusable(
  self : NestedScrollView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_screen_reader_focusable()
}

///|
/// Sets whether this View should be a focusable element for screen readers and include non-focusable Views from its subtree when providing feedback.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setScreenReaderFocusable(boolean)>
pub fn NestedScrollView::set_screen_reader_focusable(
  self : NestedScrollView,
  screen_reader_focusable : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_screen_reader_focusable(screen_reader_focusable)
}

///|
/// Gets whether this view is a heading for accessibility purposes.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isAccessibilityHeading()>
pub fn NestedScrollView::is_accessibility_heading(
  self : NestedScrollView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_accessibility_heading()
}

///|
/// Set if view is a heading for a section of content for accessibility purposes.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityHeading(boolean)>
pub fn NestedScrollView::set_accessibility_heading(
  self : NestedScrollView,
  is_heading : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_accessibility_heading(is_heading)
}

///|
/// Find the nearest view in the specified direction that can take focus.
/// Docs: <https://developer.android.com/reference/android/view/View#focusSearch(int)>
pub fn NestedScrollView::focus_search(
  self : NestedScrollView,
  direction : Int32,
) -> @AndroidView.View? {
  self.as_view().focus_search(direction)
}

///|
/// Returns whether this View is a root of a keyboard navigation cluster.
/// Docs: <https://developer.android.com/reference/android/view/View#isKeyboardNavigationCluster()>
pub fn NestedScrollView::is_keyboard_navigation_cluster(
  self : NestedScrollView,
) -> Bool {
  self.as_view().is_keyboard_navigation_cluster()
}

///|
/// Set whether this view is a root of a keyboard navigation cluster.
/// Docs: <https://developer.android.com/reference/android/view/View#setKeyboardNavigationCluster(boolean)>
pub fn NestedScrollView::set_keyboard_navigation_cluster(
  self : NestedScrollView,
  is_cluster : Bool,
) -> Unit {
  self.as_view().set_keyboard_navigation_cluster(is_cluster)
}

///|
/// Returns whether this View should receive focus when the focus is restored for the view hierarchy containing this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isFocusedByDefault()>
pub fn NestedScrollView::is_focused_by_default(self : NestedScrollView) -> Bool {
  self.as_view().is_focused_by_default()
}

///|
/// Sets whether this View should receive focus when the focus is restored for the view hierarchy containing this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setFocusedByDefault(boolean)>
pub fn NestedScrollView::set_focused_by_default(
  self : NestedScrollView,
  is_focused_by_default : Bool,
) -> Unit {
  self.as_view().set_focused_by_default(is_focused_by_default)
}

///|
/// Sets whether this View should use a default focus highlight when it gets focused but doesn't have `android.R.attr#state_focused` defined in its background.
/// Docs: <https://developer.android.com/reference/android/view/View#setDefaultFocusHighlightEnabled(boolean)>
pub fn NestedScrollView::set_default_focus_highlight_enabled(
  self : NestedScrollView,
  default_focus_highlight_enabled : Bool,
) -> Unit {
  self
  .as_view()
  .set_default_focus_highlight_enabled(default_focus_highlight_enabled)
}

///|
/// Returns whether this View should use a default focus highlight when it gets focused but doesn't have `android.R.attr#state_focused` defined in its background.
/// Docs: <https://developer.android.com/reference/android/view/View#getDefaultFocusHighlightEnabled()>
pub fn NestedScrollView::default_focus_highlight_enabled(
  self : NestedScrollView,
) -> Bool {
  self.as_view().default_focus_highlight_enabled()
}

///|
/// Find and return all focusable views that are descendants of this view, possibly including this view if it is focusable itself.
/// signature: (I)Ljava/util/ArrayList<Landroid/view/View;>;
/// Docs: <https://developer.android.com/reference/android/view/View#getFocusables(int)>
pub fn NestedScrollView::get_focusables(
  self : NestedScrollView,
  direction : Int32,
) -> @JavaUtil.ArrayList[@AndroidView.View]? {
  self.as_view().get_focusables(direction)
}

///|
/// Add any focusable views that are descendants of this view (possibly including this view if it is focusable itself) to views.
/// signature: (Ljava/util/ArrayList<Landroid/view/View;>;I)V
/// Docs: <https://developer.android.com/reference/android/view/View#addFocusables(java.util.ArrayList,%20int)>
pub fn[T : @JavaUtil.IsArrayList] NestedScrollView::add_focusables(
  self : NestedScrollView,
  views : T,
  direction : Int32,
) -> Unit {
  self.as_view().add_focusables(views, direction)
}

///|
/// Find and return all touchable views that are descendants of this view, possibly including this view if it is touchable itself.
/// signature: ()Ljava/util/ArrayList<Landroid/view/View;>;
/// Docs: <https://developer.android.com/reference/android/view/View#getTouchables()>
pub fn NestedScrollView::touchables(
  self : NestedScrollView,
) -> @JavaUtil.ArrayList[@AndroidView.View]? {
  self.as_view().touchables()
}

///|
/// Returns whether this View is accessibility focused.
/// Docs: <https://developer.android.com/reference/android/view/View#isAccessibilityFocused()>
pub fn NestedScrollView::is_accessibility_focused(
  self : NestedScrollView,
) -> Bool {
  self.as_view().is_accessibility_focused()
}

///|
/// Call this to try to give focus to a specific view or to one of its descendants.
/// Docs: <https://developer.android.com/reference/android/view/View#requestFocus()>
pub fn NestedScrollView::request_focus(self : NestedScrollView) -> Bool {
  self.as_view().request_focus()
}

///|
/// Call this to try to give focus to a specific view or to one of its descendants and give it a hint about what direction focus is heading.
/// Docs: <https://developer.android.com/reference/android/view/View#requestFocus(int)>
pub fn NestedScrollView::request_focus_int(
  self : NestedScrollView,
  direction : Int32,
) -> Bool {
  self.as_view().request_focus_int(direction)
}

///|
/// Call this to try to give focus to a specific view or to one of its descendants.
/// Docs: <https://developer.android.com/reference/android/view/View#requestFocusFromTouch()>
pub fn NestedScrollView::request_focus_from_touch(
  self : NestedScrollView,
) -> Bool {
  self.as_view().request_focus_from_touch()
}

///|
/// Gets the mode for determining whether this View is important for accessibility.
/// Docs: <https://developer.android.com/reference/android/view/View#getImportantForAccessibility()>
pub fn NestedScrollView::important_for_accessibility(
  self : NestedScrollView,
) -> Int32 {
  self.as_view().important_for_accessibility()
}

///|
/// Sets the live region mode for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityLiveRegion(int)>
pub fn NestedScrollView::set_accessibility_live_region(
  self : NestedScrollView,
  mode : Int32,
) -> Unit {
  self.as_view().set_accessibility_live_region(mode)
}

///|
/// Gets the live region mode for this View.
/// Docs: <https://developer.android.com/reference/android/view/View#getAccessibilityLiveRegion()>
pub fn NestedScrollView::accessibility_live_region(
  self : NestedScrollView,
) -> Int32 {
  self.as_view().accessibility_live_region()
}

///|
/// Sets how to determine whether this view is important for accessibility which is if it fires accessibility events and if it is reported to accessibility services that query the screen.
/// Docs: <https://developer.android.com/reference/android/view/View#setImportantForAccessibility(int)>
pub fn NestedScrollView::set_important_for_accessibility(
  self : NestedScrollView,
  mode : Int32,
) -> Unit {
  self.as_view().set_important_for_accessibility(mode)
}

///|
/// Computes whether this view should be exposed for accessibility.
/// Docs: <https://developer.android.com/reference/android/view/View#isImportantForAccessibility()>
pub fn NestedScrollView::is_important_for_accessibility(
  self : NestedScrollView,
) -> Bool {
  self.as_view().is_important_for_accessibility()
}

///|
/// Whether this view should restrict accessibility service access only to services that have the `android.accessibilityservice.AccessibilityServiceInfo#isAccessibilityTool` property set
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isAccessibilityDataSensitive()>
pub fn NestedScrollView::is_accessibility_data_sensitive(
  self : NestedScrollView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_accessibility_data_sensitive()
}

///|
/// Specifies whether this view should only allow interactions from `android.accessibilityservice.AccessibilityService`s with the `android.accessibilityservice.AccessibilityServiceInfo#isAccessibilityTool`
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityDataSensitive(int)>
pub fn NestedScrollView::set_accessibility_data_sensitive(
  self : NestedScrollView,
  accessibility_data_sensitive : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_accessibility_data_sensitive(accessibility_data_sensitive)
}

///|
/// Changes the visibility of this View without triggering any other changes.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setTransitionVisibility(int)>
pub fn NestedScrollView::set_transition_visibility(
  self : NestedScrollView,
  visibility : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_transition_visibility(visibility)
}

///|
/// Report an accessibility action to this view's parents for delegated processing.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchNestedPrePerformAccessibilityAction(int,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] NestedScrollView::dispatch_nested_pre_perform_accessibility_action(
  self : NestedScrollView,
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
pub fn[T : @AndroidOs.IsBundle] NestedScrollView::perform_accessibility_action(
  self : NestedScrollView,
  action : Int32,
  arguments : T?,
) -> Bool {
  self.as_view().perform_accessibility_action(action, arguments)
}

///|
/// Tells whether the `View` is in the state between `#onStartTemporaryDetach()` and `#onFinishTemporaryDetach()`.
/// Docs: <https://developer.android.com/reference/android/view/View#isTemporarilyDetached()>
pub fn NestedScrollView::is_temporarily_detached(
  self : NestedScrollView,
) -> Bool {
  self.as_view().is_temporarily_detached()
}

///|
/// This is called when a container is going to temporarily detach a child, with `ViewGroup#detachViewFromParent(View) ViewGroup.detachViewFromParent`.
/// Docs: <https://developer.android.com/reference/android/view/View#onStartTemporaryDetach()>
pub fn NestedScrollView::on_start_temporary_detach(
  self : NestedScrollView,
) -> Unit {
  self.as_view().on_start_temporary_detach()
}

///|
/// Called after `#onStartTemporaryDetach` when the container is done changing the view.
/// Docs: <https://developer.android.com/reference/android/view/View#onFinishTemporaryDetach()>
pub fn NestedScrollView::on_finish_temporary_detach(
  self : NestedScrollView,
) -> Unit {
  self.as_view().on_finish_temporary_detach()
}

///|
/// Return the global `KeyEvent.DispatcherState KeyEvent.DispatcherState` for this view's window.
/// Docs: <https://developer.android.com/reference/android/view/View#getKeyDispatcherState()>
pub fn NestedScrollView::key_dispatcher_state(
  self : NestedScrollView,
) -> @AndroidView.KeyEvent_DispatcherState? {
  self.as_view().key_dispatcher_state()
}

///|
/// Filter the touch event to apply security policies.
/// Docs: <https://developer.android.com/reference/android/view/View#onFilterTouchEventForSecurity(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] NestedScrollView::on_filter_touch_event_for_security(
  self : NestedScrollView,
  event : T,
) -> Bool {
  self.as_view().on_filter_touch_event_for_security(event)
}

///|
/// Dispatch a generic motion event.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchGenericMotionEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] NestedScrollView::dispatch_generic_motion_event(
  self : NestedScrollView,
  event : T,
) -> Bool {
  self.as_view().dispatch_generic_motion_event(event)
}

///|
/// Called when the window containing this view gains or loses focus.
/// Docs: <https://developer.android.com/reference/android/view/View#onWindowFocusChanged(boolean)>
pub fn NestedScrollView::on_window_focus_changed(
  self : NestedScrollView,
  has_window_focus : Bool,
) -> Unit {
  self.as_view().on_window_focus_changed(has_window_focus)
}

///|
/// Returns true if this view is in a window that currently has window focus.
/// Docs: <https://developer.android.com/reference/android/view/View#hasWindowFocus()>
pub fn NestedScrollView::has_window_focus(self : NestedScrollView) -> Bool {
  self.as_view().has_window_focus()
}

///|
/// Called when the visibility of the view or an ancestor of the view has changed.
/// Docs: <https://developer.android.com/reference/android/view/View#onVisibilityChanged(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] NestedScrollView::on_visibility_changed(
  self : NestedScrollView,
  changed_view : T,
  visibility : Int32,
) -> Unit {
  self.as_view().on_visibility_changed(changed_view, visibility)
}

///|
/// Gives this view a hint about whether is displayed or not.
/// Docs: <https://developer.android.com/reference/android/view/View#onDisplayHint(int)>
pub fn NestedScrollView::on_display_hint(
  self : NestedScrollView,
  hint : Int32,
) -> Unit {
  self.as_view().on_display_hint(hint)
}

///|
/// Called when the window containing has change its visibility (between `#GONE`, `#INVISIBLE`, and `#VISIBLE`).
/// Docs: <https://developer.android.com/reference/android/view/View#onWindowVisibilityChanged(int)>
pub fn NestedScrollView::on_window_visibility_changed(
  self : NestedScrollView,
  visibility : Int32,
) -> Unit {
  self.as_view().on_window_visibility_changed(visibility)
}

///|
/// Called when the user-visibility of this View is potentially affected by a change to this view itself, an ancestor view or the window this view is attached to.
/// Docs: <https://developer.android.com/reference/android/view/View#onVisibilityAggregated(boolean)>
pub fn NestedScrollView::on_visibility_aggregated(
  self : NestedScrollView,
  is_visible : Bool,
) -> Unit {
  self.as_view().on_visibility_aggregated(is_visible)
}

///|
/// Returns the current visibility of the window this view is attached to (either `#GONE`, `#INVISIBLE`, or `#VISIBLE`).
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowVisibility()>
pub fn NestedScrollView::window_visibility(self : NestedScrollView) -> Int32 {
  self.as_view().window_visibility()
}

///|
/// Retrieve the overall visible display size in which the window this view is attached to has been positioned in.
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowVisibleDisplayFrame(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] NestedScrollView::get_window_visible_display_frame(
  self : NestedScrollView,
  out_rect : T,
) -> Unit {
  self.as_view().get_window_visible_display_frame(out_rect)
}

///|
/// Called when the current configuration of the resources being used by the application have changed.
/// Docs: <https://developer.android.com/reference/android/view/View#onConfigurationChanged(android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] NestedScrollView::on_configuration_changed(
  self : NestedScrollView,
  new_config : T,
) -> Unit {
  self.as_view().on_configuration_changed(new_config)
}

///|
/// Returns the touch mode state associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isInTouchMode()>
pub fn NestedScrollView::is_in_touch_mode(self : NestedScrollView) -> Bool {
  self.as_view().is_in_touch_mode()
}

///|
/// Returns the context the view is running in, through which it can access the current theme, resources, etc.
/// Docs: <https://developer.android.com/reference/android/view/View#getContext()>
pub fn NestedScrollView::context(
  self : NestedScrollView,
) -> @AndroidContent.Context {
  self.as_view().context()
}

///|
/// Handle a key event before it is processed by any input method associated with the view hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#onKeyPreIme(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] NestedScrollView::on_key_pre_ime(
  self : NestedScrollView,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_view().on_key_pre_ime(key_code, event)
}

///|
/// Default implementation of `KeyEvent.Callback#onKeyDown(int, KeyEvent)` KeyEvent.Callback.onKeyDown()}: perform press of the view when `KeyEvent#KEYCODE_DPAD_CENTER` or `KeyEvent#KEYCODE_ENTER` is
/// Docs: <https://developer.android.com/reference/android/view/View#onKeyDown(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] NestedScrollView::on_key_down(
  self : NestedScrollView,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_view().on_key_down(key_code, event)
}

///|
/// Default implementation of `KeyEvent.Callback#onKeyLongPress(int, KeyEvent)` KeyEvent.Callback.onKeyLongPress()}: always returns false (doesn't handle the event).
/// Docs: <https://developer.android.com/reference/android/view/View#onKeyLongPress(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] NestedScrollView::on_key_long_press(
  self : NestedScrollView,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_view().on_key_long_press(key_code, event)
}

///|
/// Default implementation of `KeyEvent.Callback#onKeyUp(int, KeyEvent)` KeyEvent.Callback.onKeyUp()}: perform clicking of the view when `KeyEvent#KEYCODE_DPAD_CENTER`, `KeyEvent#KEYCODE_ENTER` or
/// Docs: <https://developer.android.com/reference/android/view/View#onKeyUp(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] NestedScrollView::on_key_up(
  self : NestedScrollView,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_view().on_key_up(key_code, event)
}

///|
/// Default implementation of `KeyEvent.Callback#onKeyMultiple(int, int, KeyEvent)` KeyEvent.Callback.onKeyMultiple()}: always returns false (doesn't handle the event).
/// Docs: <https://developer.android.com/reference/android/view/View#onKeyMultiple(int,%20int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] NestedScrollView::on_key_multiple(
  self : NestedScrollView,
  key_code : Int32,
  repeat_count : Int32,
  event : T,
) -> Bool {
  self.as_view().on_key_multiple(key_code, repeat_count, event)
}

///|
/// Called on the focused view when a key shortcut event is not handled.
/// Docs: <https://developer.android.com/reference/android/view/View#onKeyShortcut(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] NestedScrollView::on_key_shortcut(
  self : NestedScrollView,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_view().on_key_shortcut(key_code, event)
}

///|
/// Check whether the called view is a text editor, in which case it would make sense to automatically display a soft input window for it.
/// Docs: <https://developer.android.com/reference/android/view/View#onCheckIsTextEditor()>
pub fn NestedScrollView::on_check_is_text_editor(
  self : NestedScrollView,
) -> Bool {
  self.as_view().on_check_is_text_editor()
}

///|
/// Called by the `android.view.inputmethod.InputMethodManager` when a view who is not the current input connection target is trying to make a call on the manager.
/// Docs: <https://developer.android.com/reference/android/view/View#checkInputConnectionProxy(android.view.View)>
pub fn[T : @AndroidView.IsView] NestedScrollView::check_input_connection_proxy(
  self : NestedScrollView,
  view : T,
) -> Bool {
  self.as_view().check_input_connection_proxy(view)
}

///|
/// Views should implement this if they have extra information to associate with the context menu.
/// Docs: <https://developer.android.com/reference/android/view/View#getContextMenuInfo()>
pub fn NestedScrollView::context_menu_info(
  self : NestedScrollView,
) -> @AndroidView.ContextMenu_ContextMenuInfo? {
  self.as_view().context_menu_info()
}

///|
/// Views should implement this if the view itself is going to add items to the context menu.
/// Docs: <https://developer.android.com/reference/android/view/View#onCreateContextMenu(android.view.ContextMenu)>
pub fn[T : @AndroidView.IsContextMenu] NestedScrollView::on_create_context_menu(
  self : NestedScrollView,
  menu : T,
) -> Unit {
  self.as_view().on_create_context_menu(menu)
}

///|
/// Implement this method to handle trackball motion events.
/// Docs: <https://developer.android.com/reference/android/view/View#onTrackballEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] NestedScrollView::on_trackball_event(
  self : NestedScrollView,
  event : T,
) -> Bool {
  self.as_view().on_trackball_event(event)
}

///|
/// Implement this method to handle hover events.
/// Docs: <https://developer.android.com/reference/android/view/View#onHoverEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] NestedScrollView::on_hover_event(
  self : NestedScrollView,
  event : T,
) -> Bool {
  self.as_view().on_hover_event(event)
}

///|
/// Returns true if the view is currently hovered.
/// Docs: <https://developer.android.com/reference/android/view/View#isHovered()>
pub fn NestedScrollView::is_hovered(self : NestedScrollView) -> Bool {
  self.as_view().is_hovered()
}

///|
/// Sets whether the view is currently hovered.
/// Docs: <https://developer.android.com/reference/android/view/View#setHovered(boolean)>
pub fn NestedScrollView::set_hovered(
  self : NestedScrollView,
  hovered : Bool,
) -> Unit {
  self.as_view().set_hovered(hovered)
}

///|
/// Implement this method to handle hover state changes.
/// Docs: <https://developer.android.com/reference/android/view/View#onHoverChanged(boolean)>
pub fn NestedScrollView::on_hover_changed(
  self : NestedScrollView,
  hovered : Bool,
) -> Unit {
  self.as_view().on_hover_changed(hovered)
}

///|
/// Cancels a pending long press.
/// Docs: <https://developer.android.com/reference/android/view/View#cancelLongPress()>
pub fn NestedScrollView::cancel_long_press(self : NestedScrollView) -> Unit {
  self.as_view().cancel_long_press()
}

///|
/// Sets the TouchDelegate for this View.
/// Docs: <https://developer.android.com/reference/android/view/View#setTouchDelegate(android.view.TouchDelegate)>
pub fn[T : @AndroidView.IsTouchDelegate] NestedScrollView::set_touch_delegate(
  self : NestedScrollView,
  delegate : T,
) -> Unit {
  self.as_view().set_touch_delegate(delegate)
}

///|
/// Gets the TouchDelegate for this View.
/// Docs: <https://developer.android.com/reference/android/view/View#getTouchDelegate()>
pub fn NestedScrollView::touch_delegate(
  self : NestedScrollView,
) -> @AndroidView.TouchDelegate? {
  self.as_view().touch_delegate()
}

///|
/// Request unbuffered dispatch of the given stream of MotionEvents to this View.
/// Docs: <https://developer.android.com/reference/android/view/View#requestUnbufferedDispatch(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] NestedScrollView::request_unbuffered_dispatch(
  self : NestedScrollView,
  event : T,
) -> Unit {
  self.as_view().request_unbuffered_dispatch(event)
}

///|
/// Request unbuffered dispatch of the given event source class to this view.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#requestUnbufferedDispatch(int)>
pub fn NestedScrollView::request_unbuffered_dispatch_int(
  self : NestedScrollView,
  source : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().request_unbuffered_dispatch_int(source)
}

///|
/// Change the view's z order in the tree, so it's on top of other sibling views.
/// Docs: <https://developer.android.com/reference/android/view/View#bringToFront()>
pub fn NestedScrollView::bring_to_front(self : NestedScrollView) -> Unit {
  self.as_view().bring_to_front()
}

///|
/// Set the horizontal scrolled position of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollX(int)>
pub fn NestedScrollView::set_scroll_x(
  self : NestedScrollView,
  value : Int32,
) -> Unit {
  self.as_view().set_scroll_x(value)
}

///|
/// Set the vertical scrolled position of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollY(int)>
pub fn NestedScrollView::set_scroll_y(
  self : NestedScrollView,
  value : Int32,
) -> Unit {
  self.as_view().set_scroll_y(value)
}

///|
/// Return the scrolled left position of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollX()>
pub fn NestedScrollView::scroll_x(self : NestedScrollView) -> Int32 {
  self.as_view().scroll_x()
}

///|
/// Return the scrolled top position of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollY()>
pub fn NestedScrollView::scroll_y(self : NestedScrollView) -> Int32 {
  self.as_view().scroll_y()
}

///|
/// Return the width of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#getWidth()>
pub fn NestedScrollView::width(self : NestedScrollView) -> Int32 {
  self.as_view().width()
}

///|
/// Return the height of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#getHeight()>
pub fn NestedScrollView::height(self : NestedScrollView) -> Int32 {
  self.as_view().height()
}

///|
/// Return the visible drawing bounds of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingRect(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] NestedScrollView::get_drawing_rect(
  self : NestedScrollView,
  out_rect : T,
) -> Unit {
  self.as_view().get_drawing_rect(out_rect)
}

///|
/// Like `#getMeasuredWidthAndState()`, but only returns the raw width component (that is the result is masked by `#MEASURED_SIZE_MASK`).
/// Docs: <https://developer.android.com/reference/android/view/View#getMeasuredWidth()>
pub fn NestedScrollView::measured_width(self : NestedScrollView) -> Int32 {
  self.as_view().measured_width()
}

///|
/// Return the full width measurement information for this view as computed by the most recent call to `#measure(int, int)`.
/// Docs: <https://developer.android.com/reference/android/view/View#getMeasuredWidthAndState()>
pub fn NestedScrollView::measured_width_and_state(
  self : NestedScrollView,
) -> Int32 {
  self.as_view().measured_width_and_state()
}

///|
/// Like `#getMeasuredHeightAndState()`, but only returns the raw height component (that is the result is masked by `#MEASURED_SIZE_MASK`).
/// Docs: <https://developer.android.com/reference/android/view/View#getMeasuredHeight()>
pub fn NestedScrollView::measured_height(self : NestedScrollView) -> Int32 {
  self.as_view().measured_height()
}

///|
/// Return the full height measurement information for this view as computed by the most recent call to `#measure(int, int)`.
/// Docs: <https://developer.android.com/reference/android/view/View#getMeasuredHeightAndState()>
pub fn NestedScrollView::measured_height_and_state(
  self : NestedScrollView,
) -> Int32 {
  self.as_view().measured_height_and_state()
}

///|
/// Return only the state bits of `#getMeasuredWidthAndState()` and `#getMeasuredHeightAndState()`, combined into one integer.
/// Docs: <https://developer.android.com/reference/android/view/View#getMeasuredState()>
pub fn NestedScrollView::measured_state(self : NestedScrollView) -> Int32 {
  self.as_view().measured_state()
}

///|
/// The transform matrix of this view, which is calculated based on the current rotation, scale, and pivot properties.
/// Docs: <https://developer.android.com/reference/android/view/View#getMatrix()>
pub fn NestedScrollView::matrix(
  self : NestedScrollView,
) -> @AndroidGraphics.Matrix? {
  self.as_view().matrix()
}

///|
/// Gets the distance along the Z axis from the camera to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getCameraDistance()>
pub fn NestedScrollView::camera_distance(self : NestedScrollView) -> Float {
  self.as_view().camera_distance()
}

///|
/// Sets the distance along the Z axis (orthogonal to the X/Y plane on which views are drawn) from the camera to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setCameraDistance(float)>
pub fn NestedScrollView::set_camera_distance(
  self : NestedScrollView,
  distance : Float,
) -> Unit {
  self.as_view().set_camera_distance(distance)
}

///|
/// The degrees that the view is rotated around the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#getRotation()>
pub fn NestedScrollView::rotation(self : NestedScrollView) -> Float {
  self.as_view().rotation()
}

///|
/// Sets the degrees that the view is rotated around the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#setRotation(float)>
pub fn NestedScrollView::set_rotation(
  self : NestedScrollView,
  rotation : Float,
) -> Unit {
  self.as_view().set_rotation(rotation)
}

///|
/// The degrees that the view is rotated around the vertical axis through the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#getRotationY()>
pub fn NestedScrollView::rotation_y(self : NestedScrollView) -> Float {
  self.as_view().rotation_y()
}

///|
/// Sets the degrees that the view is rotated around the vertical axis through the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#setRotationY(float)>
pub fn NestedScrollView::set_rotation_y(
  self : NestedScrollView,
  rotation_y : Float,
) -> Unit {
  self.as_view().set_rotation_y(rotation_y)
}

///|
/// The degrees that the view is rotated around the horizontal axis through the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#getRotationX()>
pub fn NestedScrollView::rotation_x(self : NestedScrollView) -> Float {
  self.as_view().rotation_x()
}

///|
/// Sets the degrees that the view is rotated around the horizontal axis through the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#setRotationX(float)>
pub fn NestedScrollView::set_rotation_x(
  self : NestedScrollView,
  rotation_x : Float,
) -> Unit {
  self.as_view().set_rotation_x(rotation_x)
}

///|
/// The amount that the view is scaled in x around the pivot point, as a proportion of the view's unscaled width.
/// Docs: <https://developer.android.com/reference/android/view/View#getScaleX()>
pub fn NestedScrollView::scale_x(self : NestedScrollView) -> Float {
  self.as_view().scale_x()
}

///|
/// Sets the amount that the view is scaled in x around the pivot point, as a proportion of the view's unscaled width.
/// Docs: <https://developer.android.com/reference/android/view/View#setScaleX(float)>
pub fn NestedScrollView::set_scale_x(
  self : NestedScrollView,
  scale_x : Float,
) -> Unit {
  self.as_view().set_scale_x(scale_x)
}

///|
/// The amount that the view is scaled in y around the pivot point, as a proportion of the view's unscaled height.
/// Docs: <https://developer.android.com/reference/android/view/View#getScaleY()>
pub fn NestedScrollView::scale_y(self : NestedScrollView) -> Float {
  self.as_view().scale_y()
}

///|
/// Sets the amount that the view is scaled in Y around the pivot point, as a proportion of the view's unscaled width.
/// Docs: <https://developer.android.com/reference/android/view/View#setScaleY(float)>
pub fn NestedScrollView::set_scale_y(
  self : NestedScrollView,
  scale_y : Float,
) -> Unit {
  self.as_view().set_scale_y(scale_y)
}

///|
/// The x location of the point around which the view is `#setRotation(float) rotated` and `#setScaleX(float) scaled`.
/// Docs: <https://developer.android.com/reference/android/view/View#getPivotX()>
pub fn NestedScrollView::pivot_x(self : NestedScrollView) -> Float {
  self.as_view().pivot_x()
}

///|
/// Sets the x location of the point around which the view is `#setRotation(float) rotated` and `#setScaleX(float) scaled`.
/// Docs: <https://developer.android.com/reference/android/view/View#setPivotX(float)>
pub fn NestedScrollView::set_pivot_x(
  self : NestedScrollView,
  pivot_x : Float,
) -> Unit {
  self.as_view().set_pivot_x(pivot_x)
}

///|
/// The y location of the point around which the view is `#setRotation(float) rotated` and `#setScaleY(float) scaled`.
/// Docs: <https://developer.android.com/reference/android/view/View#getPivotY()>
pub fn NestedScrollView::pivot_y(self : NestedScrollView) -> Float {
  self.as_view().pivot_y()
}

///|
/// Sets the y location of the point around which the view is `#setRotation(float) rotated` and `#setScaleY(float) scaled`.
/// Docs: <https://developer.android.com/reference/android/view/View#setPivotY(float)>
pub fn NestedScrollView::set_pivot_y(
  self : NestedScrollView,
  pivot_y : Float,
) -> Unit {
  self.as_view().set_pivot_y(pivot_y)
}

///|
/// Returns whether or not a pivot has been set by a call to `#setPivotX(float)` or `#setPivotY(float)`.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isPivotSet()>
pub fn NestedScrollView::is_pivot_set(
  self : NestedScrollView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_pivot_set()
}

///|
/// Clears any pivot previously set by a call to `#setPivotX(float)` or `#setPivotY(float)`.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#resetPivot()>
pub fn NestedScrollView::reset_pivot(
  self : NestedScrollView,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().reset_pivot()
}

///|
/// The opacity of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getAlpha()>
pub fn NestedScrollView::alpha(self : NestedScrollView) -> Float {
  self.as_view().alpha()
}

///|
/// Sets the behavior for overlapping rendering for this view (see #hasOverlappingRendering()} for more details on this behavior).
/// Docs: <https://developer.android.com/reference/android/view/View#forceHasOverlappingRendering(boolean)>
pub fn NestedScrollView::force_has_overlapping_rendering(
  self : NestedScrollView,
  has_overlapping_rendering : Bool,
) -> Unit {
  self.as_view().force_has_overlapping_rendering(has_overlapping_rendering)
}

///|
/// Returns the value for overlapping rendering that is used internally.
/// Docs: <https://developer.android.com/reference/android/view/View#getHasOverlappingRendering()>
pub fn NestedScrollView::get_has_overlapping_rendering(
  self : NestedScrollView,
) -> Bool {
  self.as_view().get_has_overlapping_rendering()
}

///|
/// Returns whether this View has content which overlaps.
/// Docs: <https://developer.android.com/reference/android/view/View#hasOverlappingRendering()>
pub fn NestedScrollView::has_overlapping_rendering(
  self : NestedScrollView,
) -> Bool {
  self.as_view().has_overlapping_rendering()
}

///|
/// Sets the opacity of the view to a value from 0 to 1, where 0 means the view is completely transparent and 1 means the view is completely opaque.
/// Docs: <https://developer.android.com/reference/android/view/View#setAlpha(float)>
pub fn NestedScrollView::set_alpha(
  self : NestedScrollView,
  alpha : Float,
) -> Unit {
  self.as_view().set_alpha(alpha)
}

///|
/// This property is intended only for use by the Fade transition, which animates it to produce a visual translucency that does not side-effect (or get affected by) the real alpha property.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setTransitionAlpha(float)>
pub fn NestedScrollView::set_transition_alpha(
  self : NestedScrollView,
  alpha : Float,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_transition_alpha(alpha)
}

///|
/// This property is intended only for use by the Fade transition, which animates it to produce a visual translucency that does not side-effect (or get affected by) the real alpha property.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getTransitionAlpha()>
pub fn NestedScrollView::transition_alpha(
  self : NestedScrollView,
) -> Float raise @JniRuntime.JniError {
  self.as_view().transition_alpha()
}

///|
/// Sets whether or not to allow force dark to apply to this view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setForceDarkAllowed(boolean)>
pub fn NestedScrollView::set_force_dark_allowed(
  self : NestedScrollView,
  allow : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_force_dark_allowed(allow)
}

///|
/// See `#setForceDarkAllowed(boolean)`
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isForceDarkAllowed()>
pub fn NestedScrollView::is_force_dark_allowed(
  self : NestedScrollView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_force_dark_allowed()
}

///|
/// Top position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#getTop()>
pub fn NestedScrollView::top(self : NestedScrollView) -> Int32 {
  self.as_view().top()
}

///|
/// Sets the top position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#setTop(int)>
pub fn NestedScrollView::set_top(self : NestedScrollView, top : Int32) -> Unit {
  self.as_view().set_top(top)
}

///|
/// Bottom position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#getBottom()>
pub fn NestedScrollView::bottom(self : NestedScrollView) -> Int32 {
  self.as_view().bottom()
}

///|
/// True if this view has changed since the last time being drawn.
/// Docs: <https://developer.android.com/reference/android/view/View#isDirty()>
pub fn NestedScrollView::is_dirty(self : NestedScrollView) -> Bool {
  self.as_view().is_dirty()
}

///|
/// Sets the bottom position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#setBottom(int)>
pub fn NestedScrollView::set_bottom(
  self : NestedScrollView,
  bottom : Int32,
) -> Unit {
  self.as_view().set_bottom(bottom)
}

///|
/// Left position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#getLeft()>
pub fn NestedScrollView::left(self : NestedScrollView) -> Int32 {
  self.as_view().left()
}

///|
/// Sets the left position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#setLeft(int)>
pub fn NestedScrollView::set_left(
  self : NestedScrollView,
  left : Int32,
) -> Unit {
  self.as_view().set_left(left)
}

///|
/// Right position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#getRight()>
pub fn NestedScrollView::right(self : NestedScrollView) -> Int32 {
  self.as_view().right()
}

///|
/// Sets the right position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#setRight(int)>
pub fn NestedScrollView::set_right(
  self : NestedScrollView,
  right : Int32,
) -> Unit {
  self.as_view().set_right(right)
}

///|
/// The visual x position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#getX()>
pub fn NestedScrollView::x(self : NestedScrollView) -> Float {
  self.as_view().x()
}

///|
/// Sets the visual x position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#setX(float)>
pub fn NestedScrollView::set_x(self : NestedScrollView, x : Float) -> Unit {
  self.as_view().set_x(x)
}

///|
/// The visual y position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#getY()>
pub fn NestedScrollView::y(self : NestedScrollView) -> Float {
  self.as_view().y()
}

///|
/// Sets the visual y position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#setY(float)>
pub fn NestedScrollView::set_y(self : NestedScrollView, y : Float) -> Unit {
  self.as_view().set_y(y)
}

///|
/// The visual z position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#getZ()>
pub fn NestedScrollView::z(self : NestedScrollView) -> Float {
  self.as_view().z()
}

///|
/// Sets the visual z position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#setZ(float)>
pub fn NestedScrollView::set_z(self : NestedScrollView, z : Float) -> Unit {
  self.as_view().set_z(z)
}

///|
/// The base elevation of this view relative to its parent, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#getElevation()>
pub fn NestedScrollView::elevation(self : NestedScrollView) -> Float {
  self.as_view().elevation()
}

///|
/// Sets the base elevation of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#setElevation(float)>
pub fn NestedScrollView::set_elevation(
  self : NestedScrollView,
  elevation : Float,
) -> Unit {
  self.as_view().set_elevation(elevation)
}

///|
/// The horizontal location of this view relative to its `#getLeft() left` position.
/// Docs: <https://developer.android.com/reference/android/view/View#getTranslationX()>
pub fn NestedScrollView::translation_x(self : NestedScrollView) -> Float {
  self.as_view().translation_x()
}

///|
/// Sets the horizontal location of this view relative to its `#getLeft() left` position.
/// Docs: <https://developer.android.com/reference/android/view/View#setTranslationX(float)>
pub fn NestedScrollView::set_translation_x(
  self : NestedScrollView,
  translation_x : Float,
) -> Unit {
  self.as_view().set_translation_x(translation_x)
}

///|
/// The vertical location of this view relative to its `#getTop() top` position.
/// Docs: <https://developer.android.com/reference/android/view/View#getTranslationY()>
pub fn NestedScrollView::translation_y(self : NestedScrollView) -> Float {
  self.as_view().translation_y()
}

///|
/// Sets the vertical location of this view relative to its `#getTop() top` position.
/// Docs: <https://developer.android.com/reference/android/view/View#setTranslationY(float)>
pub fn NestedScrollView::set_translation_y(
  self : NestedScrollView,
  translation_y : Float,
) -> Unit {
  self.as_view().set_translation_y(translation_y)
}

///|
/// The depth location of this view relative to its `#getElevation() elevation`.
/// Docs: <https://developer.android.com/reference/android/view/View#getTranslationZ()>
pub fn NestedScrollView::translation_z(self : NestedScrollView) -> Float {
  self.as_view().translation_z()
}

///|
/// Sets the depth location of this view relative to its `#getElevation() elevation`.
/// Docs: <https://developer.android.com/reference/android/view/View#setTranslationZ(float)>
pub fn NestedScrollView::set_translation_z(
  self : NestedScrollView,
  translation_z : Float,
) -> Unit {
  self.as_view().set_translation_z(translation_z)
}

///|
/// Changes the transformation matrix on the view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAnimationMatrix(android.graphics.Matrix)>
pub fn[T : @AndroidGraphics.IsMatrix] NestedScrollView::set_animation_matrix(
  self : NestedScrollView,
  matrix : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_animation_matrix(matrix)
}

///|
/// Return the current transformation matrix of the view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAnimationMatrix()>
pub fn NestedScrollView::animation_matrix(
  self : NestedScrollView,
) -> @AndroidGraphics.Matrix? raise @JniRuntime.JniError {
  self.as_view().animation_matrix()
}

///|
/// Returns whether the Outline should be used to clip the contents of the View.
/// Docs: <https://developer.android.com/reference/android/view/View#getClipToOutline()>
pub fn NestedScrollView::clip_to_outline(self : NestedScrollView) -> Bool {
  self.as_view().clip_to_outline()
}

///|
/// Sets whether the View's Outline should be used to clip the contents of the View.
/// Docs: <https://developer.android.com/reference/android/view/View#setClipToOutline(boolean)>
pub fn NestedScrollView::set_clip_to_outline(
  self : NestedScrollView,
  clip_to_outline : Bool,
) -> Unit {
  self.as_view().set_clip_to_outline(clip_to_outline)
}

///|
/// Sets the `ViewOutlineProvider` of the view, which generates the Outline that defines the shape of the shadow it casts, and enables outline clipping.
/// Docs: <https://developer.android.com/reference/android/view/View#setOutlineProvider(android.view.ViewOutlineProvider)>
pub fn[T : @AndroidView.IsViewOutlineProvider] NestedScrollView::set_outline_provider(
  self : NestedScrollView,
  provider : T,
) -> Unit {
  self.as_view().set_outline_provider(provider)
}

///|
/// Returns the current `ViewOutlineProvider` of the view, which generates the Outline that defines the shape of the shadow it casts, and enables outline clipping.
/// Docs: <https://developer.android.com/reference/android/view/View#getOutlineProvider()>
pub fn NestedScrollView::outline_provider(
  self : NestedScrollView,
) -> @AndroidView.ViewOutlineProvider? {
  self.as_view().outline_provider()
}

///|
/// Called to rebuild this View's Outline from its `ViewOutlineProvider outline provider`
/// Docs: <https://developer.android.com/reference/android/view/View#invalidateOutline()>
pub fn NestedScrollView::invalidate_outline(self : NestedScrollView) -> Unit {
  self.as_view().invalidate_outline()
}

///|
/// Sets the color of the spot shadow that is drawn when the view has a positive Z or elevation value.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setOutlineSpotShadowColor(int)>
pub fn NestedScrollView::set_outline_spot_shadow_color(
  self : NestedScrollView,
  color : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_outline_spot_shadow_color(color)
}

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getOutlineSpotShadowColor()>
pub fn NestedScrollView::outline_spot_shadow_color(
  self : NestedScrollView,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().outline_spot_shadow_color()
}

///|
/// Sets the color of the ambient shadow that is drawn when the view has a positive Z or elevation value.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setOutlineAmbientShadowColor(int)>
pub fn NestedScrollView::set_outline_ambient_shadow_color(
  self : NestedScrollView,
  color : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_outline_ambient_shadow_color(color)
}

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getOutlineAmbientShadowColor()>
pub fn NestedScrollView::outline_ambient_shadow_color(
  self : NestedScrollView,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().outline_ambient_shadow_color()
}

///|
/// Hit rectangle in parent's coordinates
/// Docs: <https://developer.android.com/reference/android/view/View#getHitRect(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] NestedScrollView::get_hit_rect(
  self : NestedScrollView,
  out_rect : T,
) -> Unit {
  self.as_view().get_hit_rect(out_rect)
}

///|
/// When a view has focus and the user navigates away from it, the next view is searched for starting from the rectangle filled in by this method.
/// Docs: <https://developer.android.com/reference/android/view/View#getFocusedRect(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] NestedScrollView::get_focused_rect(
  self : NestedScrollView,
  r : T,
) -> Unit {
  self.as_view().get_focused_rect(r)
}

///|
/// Sets `r` to the coordinates of the non-clipped area of this view in the coordinate space of the view's root view.
/// Docs: <https://developer.android.com/reference/android/view/View#getGlobalVisibleRect(android.graphics.Rect,%20android.graphics.Point)>
pub fn[T0 : @AndroidGraphics.IsRect, T1 : @AndroidGraphics.IsPoint] NestedScrollView::get_global_visible_rect_point(
  self : NestedScrollView,
  r : T0,
  global_offset : T1,
) -> Bool {
  self.as_view().get_global_visible_rect_point(r, global_offset)
}

///|
/// Sets `r` to the coordinates of the non-clipped area of this view in the coordinate space of the view's root view.
/// Docs: <https://developer.android.com/reference/android/view/View#getGlobalVisibleRect(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] NestedScrollView::get_global_visible_rect(
  self : NestedScrollView,
  r : T,
) -> Bool {
  self.as_view().get_global_visible_rect(r)
}

///|
/// Sets `r` to the coordinates of the non-clipped area of this view relative to the top left corner of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getLocalVisibleRect(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] NestedScrollView::get_local_visible_rect(
  self : NestedScrollView,
  r : T,
) -> Bool {
  self.as_view().get_local_visible_rect(r)
}

///|
/// Offset this view's vertical location by the specified number of pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#offsetTopAndBottom(int)>
pub fn NestedScrollView::offset_top_and_bottom(
  self : NestedScrollView,
  offset : Int32,
) -> Unit {
  self.as_view().offset_top_and_bottom(offset)
}

///|
/// Offset this view's horizontal location by the specified amount of pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#offsetLeftAndRight(int)>
pub fn NestedScrollView::offset_left_and_right(
  self : NestedScrollView,
  offset : Int32,
) -> Unit {
  self.as_view().offset_left_and_right(offset)
}

///|
/// Get the LayoutParams associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getLayoutParams()>
pub fn NestedScrollView::layout_params(
  self : NestedScrollView,
) -> @AndroidView.ViewGroup_LayoutParams? {
  self.as_view().layout_params()
}

///|
/// Set the layout parameters associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setLayoutParams(android.view.ViewGroup.LayoutParams)>
pub fn[T : @AndroidView.IsViewGroup_LayoutParams] NestedScrollView::set_layout_params(
  self : NestedScrollView,
  params : T,
) -> Unit {
  self.as_view().set_layout_params(params)
}

///|
/// Move the scrolled position of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#scrollBy(int,%20int)>
pub fn NestedScrollView::scroll_by(
  self : NestedScrollView,
  x : Int32,
  y : Int32,
) -> Unit {
  self.as_view().scroll_by(x, y)
}

///|
/// Trigger the scrollbars to draw.
/// Docs: <https://developer.android.com/reference/android/view/View#awakenScrollBars()>
pub fn NestedScrollView::awaken_scroll_bars(self : NestedScrollView) -> Bool {
  self.as_view().awaken_scroll_bars()
}

///|
/// Trigger the scrollbars to draw.
/// Docs: <https://developer.android.com/reference/android/view/View#awakenScrollBars(int)>
pub fn NestedScrollView::awaken_scroll_bars_int(
  self : NestedScrollView,
  start_delay : Int32,
) -> Bool {
  self.as_view().awaken_scroll_bars_int(start_delay)
}

///|
/// Trigger the scrollbars to draw.
/// Docs: <https://developer.android.com/reference/android/view/View#awakenScrollBars(int,%20boolean)>
pub fn NestedScrollView::awaken_scroll_bars_int_bool(
  self : NestedScrollView,
  start_delay : Int32,
  invalidate : Bool,
) -> Bool {
  self.as_view().awaken_scroll_bars_int_bool(start_delay, invalidate)
}

///|
/// Mark the area defined by dirty as needing to be drawn.
/// Docs: <https://developer.android.com/reference/android/view/View#invalidate(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] NestedScrollView::invalidate_rect(
  self : NestedScrollView,
  dirty : T,
) -> Unit {
  self.as_view().invalidate_rect(dirty)
}

///|
/// Mark the area defined by the rect (l,t,r,b) as needing to be drawn.
/// Docs: <https://developer.android.com/reference/android/view/View#invalidate(int,%20int,%20int,%20int)>
pub fn NestedScrollView::invalidate_int_int_int_int(
  self : NestedScrollView,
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
pub fn NestedScrollView::invalidate(self : NestedScrollView) -> Unit {
  self.as_view().invalidate()
}

///|
/// Indicates whether this View is opaque.
/// Docs: <https://developer.android.com/reference/android/view/View#isOpaque()>
pub fn NestedScrollView::is_opaque(self : NestedScrollView) -> Bool {
  self.as_view().is_opaque()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#getHandler()>
pub fn NestedScrollView::handler(
  self : NestedScrollView,
) -> @AndroidOs.Handler? {
  self.as_view().handler()
}

///|
/// Causes the Runnable to be added to the message queue.
/// Docs: <https://developer.android.com/reference/android/view/View#post(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] NestedScrollView::post(
  self : NestedScrollView,
  action : T,
) -> Bool {
  self.as_view().post(action)
}

///|
/// Causes the Runnable to be added to the message queue, to be run after the specified amount of time elapses.
/// Docs: <https://developer.android.com/reference/android/view/View#postDelayed(java.lang.Runnable,%20long)>
pub fn[T : @JavaLang.IsRunnable] NestedScrollView::post_delayed(
  self : NestedScrollView,
  action : T,
  delay_millis : Int64,
) -> Bool {
  self.as_view().post_delayed(action, delay_millis)
}

///|
/// Causes the Runnable to execute on the next animation time step.
/// Docs: <https://developer.android.com/reference/android/view/View#postOnAnimation(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] NestedScrollView::post_on_animation(
  self : NestedScrollView,
  action : T,
) -> Unit {
  self.as_view().post_on_animation(action)
}

///|
/// Causes the Runnable to execute on the next animation time step, after the specified amount of time elapses.
/// Docs: <https://developer.android.com/reference/android/view/View#postOnAnimationDelayed(java.lang.Runnable,%20long)>
pub fn[T : @JavaLang.IsRunnable] NestedScrollView::post_on_animation_delayed(
  self : NestedScrollView,
  action : T,
  delay_millis : Int64,
) -> Unit {
  self.as_view().post_on_animation_delayed(action, delay_millis)
}

///|
/// Removes the specified Runnable from the message queue.
/// Docs: <https://developer.android.com/reference/android/view/View#removeCallbacks(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] NestedScrollView::remove_callbacks(
  self : NestedScrollView,
  action : T,
) -> Bool {
  self.as_view().remove_callbacks(action)
}

///|
/// Cause an invalidate to happen on a subsequent cycle through the event loop.
/// Docs: <https://developer.android.com/reference/android/view/View#postInvalidate()>
pub fn NestedScrollView::post_invalidate(self : NestedScrollView) -> Unit {
  self.as_view().post_invalidate()
}

///|
/// Cause an invalidate of the specified area to happen on a subsequent cycle through the event loop.
/// Docs: <https://developer.android.com/reference/android/view/View#postInvalidate(int,%20int,%20int,%20int)>
pub fn NestedScrollView::post_invalidate_int_int_int_int(
  self : NestedScrollView,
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
pub fn NestedScrollView::post_invalidate_delayed(
  self : NestedScrollView,
  delay_milliseconds : Int64,
) -> Unit {
  self.as_view().post_invalidate_delayed(delay_milliseconds)
}

///|
/// Cause an invalidate of the specified area to happen on a subsequent cycle through the event loop.
/// Docs: <https://developer.android.com/reference/android/view/View#postInvalidateDelayed(long,%20int,%20int,%20int,%20int)>
pub fn NestedScrollView::post_invalidate_delayed_int_int_int_int(
  self : NestedScrollView,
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
pub fn NestedScrollView::post_invalidate_on_animation(
  self : NestedScrollView,
) -> Unit {
  self.as_view().post_invalidate_on_animation()
}

///|
/// Cause an invalidate of the specified area to happen on the next animation time step, typically the next display frame.
/// Docs: <https://developer.android.com/reference/android/view/View#postInvalidateOnAnimation(int,%20int,%20int,%20int)>
pub fn NestedScrollView::post_invalidate_on_animation_int_int_int_int(
  self : NestedScrollView,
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
/// Indicate whether the horizontal edges are faded when the view is scrolled horizontally.
/// Docs: <https://developer.android.com/reference/android/view/View#isHorizontalFadingEdgeEnabled()>
pub fn NestedScrollView::is_horizontal_fading_edge_enabled(
  self : NestedScrollView,
) -> Bool {
  self.as_view().is_horizontal_fading_edge_enabled()
}

///|
/// Define whether the horizontal edges should be faded when this view is scrolled horizontally.
/// Docs: <https://developer.android.com/reference/android/view/View#setHorizontalFadingEdgeEnabled(boolean)>
pub fn NestedScrollView::set_horizontal_fading_edge_enabled(
  self : NestedScrollView,
  horizontal_fading_edge_enabled : Bool,
) -> Unit {
  self
  .as_view()
  .set_horizontal_fading_edge_enabled(horizontal_fading_edge_enabled)
}

///|
/// Indicate whether the vertical edges are faded when the view is scrolled horizontally.
/// Docs: <https://developer.android.com/reference/android/view/View#isVerticalFadingEdgeEnabled()>
pub fn NestedScrollView::is_vertical_fading_edge_enabled(
  self : NestedScrollView,
) -> Bool {
  self.as_view().is_vertical_fading_edge_enabled()
}

///|
/// Define whether the vertical edges should be faded when this view is scrolled vertically.
/// Docs: <https://developer.android.com/reference/android/view/View#setVerticalFadingEdgeEnabled(boolean)>
pub fn NestedScrollView::set_vertical_fading_edge_enabled(
  self : NestedScrollView,
  vertical_fading_edge_enabled : Bool,
) -> Unit {
  self.as_view().set_vertical_fading_edge_enabled(vertical_fading_edge_enabled)
}

///|
/// Returns the strength, or intensity, of the left faded edge.
/// Docs: <https://developer.android.com/reference/android/view/View#getLeftFadingEdgeStrength()>
pub fn NestedScrollView::left_fading_edge_strength(
  self : NestedScrollView,
) -> Float {
  self.as_view().left_fading_edge_strength()
}

///|
/// Returns the strength, or intensity, of the right faded edge.
/// Docs: <https://developer.android.com/reference/android/view/View#getRightFadingEdgeStrength()>
pub fn NestedScrollView::right_fading_edge_strength(
  self : NestedScrollView,
) -> Float {
  self.as_view().right_fading_edge_strength()
}

///|
/// Indicate whether the horizontal scrollbar should be drawn or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isHorizontalScrollBarEnabled()>
pub fn NestedScrollView::is_horizontal_scroll_bar_enabled(
  self : NestedScrollView,
) -> Bool {
  self.as_view().is_horizontal_scroll_bar_enabled()
}

///|
/// Define whether the horizontal scrollbar should be drawn or not.
/// Docs: <https://developer.android.com/reference/android/view/View#setHorizontalScrollBarEnabled(boolean)>
pub fn NestedScrollView::set_horizontal_scroll_bar_enabled(
  self : NestedScrollView,
  horizontal_scroll_bar_enabled : Bool,
) -> Unit {
  self
  .as_view()
  .set_horizontal_scroll_bar_enabled(horizontal_scroll_bar_enabled)
}

///|
/// Indicate whether the vertical scrollbar should be drawn or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isVerticalScrollBarEnabled()>
pub fn NestedScrollView::is_vertical_scroll_bar_enabled(
  self : NestedScrollView,
) -> Bool {
  self.as_view().is_vertical_scroll_bar_enabled()
}

///|
/// Define whether the vertical scrollbar should be drawn or not.
/// Docs: <https://developer.android.com/reference/android/view/View#setVerticalScrollBarEnabled(boolean)>
pub fn NestedScrollView::set_vertical_scroll_bar_enabled(
  self : NestedScrollView,
  vertical_scroll_bar_enabled : Bool,
) -> Unit {
  self.as_view().set_vertical_scroll_bar_enabled(vertical_scroll_bar_enabled)
}

///|
/// Define whether scrollbars will fade when the view is not scrolling.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollbarFadingEnabled(boolean)>
pub fn NestedScrollView::set_scrollbar_fading_enabled(
  self : NestedScrollView,
  fade_scrollbars : Bool,
) -> Unit {
  self.as_view().set_scrollbar_fading_enabled(fade_scrollbars)
}

///|
/// Returns true if scrollbars will fade when this view is not scrolling
/// Docs: <https://developer.android.com/reference/android/view/View#isScrollbarFadingEnabled()>
pub fn NestedScrollView::is_scrollbar_fading_enabled(
  self : NestedScrollView,
) -> Bool {
  self.as_view().is_scrollbar_fading_enabled()
}

///|
/// Returns the delay before scrollbars fade.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollBarDefaultDelayBeforeFade()>
pub fn NestedScrollView::scroll_bar_default_delay_before_fade(
  self : NestedScrollView,
) -> Int32 {
  self.as_view().scroll_bar_default_delay_before_fade()
}

///|
/// Define the delay before scrollbars fade.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollBarDefaultDelayBeforeFade(int)>
pub fn NestedScrollView::set_scroll_bar_default_delay_before_fade(
  self : NestedScrollView,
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
pub fn NestedScrollView::scroll_bar_fade_duration(
  self : NestedScrollView,
) -> Int32 {
  self.as_view().scroll_bar_fade_duration()
}

///|
/// Define the scrollbar fade duration.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollBarFadeDuration(int)>
pub fn NestedScrollView::set_scroll_bar_fade_duration(
  self : NestedScrollView,
  scroll_bar_fade_duration : Int32,
) -> Unit {
  self.as_view().set_scroll_bar_fade_duration(scroll_bar_fade_duration)
}

///|
/// Returns the scrollbar size.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollBarSize()>
pub fn NestedScrollView::scroll_bar_size(self : NestedScrollView) -> Int32 {
  self.as_view().scroll_bar_size()
}

///|
/// Define the scrollbar size.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollBarSize(int)>
pub fn NestedScrollView::set_scroll_bar_size(
  self : NestedScrollView,
  scroll_bar_size : Int32,
) -> Unit {
  self.as_view().set_scroll_bar_size(scroll_bar_size)
}

///|
/// Specify the style of the scrollbars.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollBarStyle(int)>
pub fn NestedScrollView::set_scroll_bar_style(
  self : NestedScrollView,
  style : Int32,
) -> Unit {
  self.as_view().set_scroll_bar_style(style)
}

///|
/// Returns the current scrollbar style.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollBarStyle()>
pub fn NestedScrollView::scroll_bar_style(self : NestedScrollView) -> Int32 {
  self.as_view().scroll_bar_style()
}

///|
/// Check if this view can be scrolled horizontally in a certain direction.
/// Docs: <https://developer.android.com/reference/android/view/View#canScrollHorizontally(int)>
pub fn NestedScrollView::can_scroll_horizontally(
  self : NestedScrollView,
  direction : Int32,
) -> Bool {
  self.as_view().can_scroll_horizontally(direction)
}

///|
/// Check if this view can be scrolled vertically in a certain direction.
/// Docs: <https://developer.android.com/reference/android/view/View#canScrollVertically(int)>
pub fn NestedScrollView::can_scroll_vertically(
  self : NestedScrollView,
  direction : Int32,
) -> Bool {
  self.as_view().can_scroll_vertically(direction)
}

///|
/// Request the drawing of the horizontal and the vertical scrollbar.
/// Docs: <https://developer.android.com/reference/android/view/View#onDrawScrollBars(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] NestedScrollView::on_draw_scroll_bars(
  self : NestedScrollView,
  canvas : T,
) -> Unit {
  self.as_view().on_draw_scroll_bars(canvas)
}

///|
/// Implement this to do your drawing.
/// Docs: <https://developer.android.com/reference/android/view/View#onDraw(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] NestedScrollView::on_draw(
  self : NestedScrollView,
  canvas : T,
) -> Unit {
  self.as_view().on_draw(canvas)
}

///|
/// This method is called whenever the state of the screen this view is attached to changes.
/// Docs: <https://developer.android.com/reference/android/view/View#onScreenStateChanged(int)>
pub fn NestedScrollView::on_screen_state_changed(
  self : NestedScrollView,
  screen_state : Int32,
) -> Unit {
  self.as_view().on_screen_state_changed(screen_state)
}

///|
/// Called when any RTL property (layout direction or text direction or text alignment) has been changed.
/// Docs: <https://developer.android.com/reference/android/view/View#onRtlPropertiesChanged(int)>
pub fn NestedScrollView::on_rtl_properties_changed(
  self : NestedScrollView,
  layout_direction : Int32,
) -> Unit {
  self.as_view().on_rtl_properties_changed(layout_direction)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowAttachCount()>
pub fn NestedScrollView::window_attach_count(self : NestedScrollView) -> Int32 {
  self.as_view().window_attach_count()
}

///|
/// Retrieve a unique token identifying the window this view is attached to.
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowToken()>
pub fn NestedScrollView::window_token(
  self : NestedScrollView,
) -> @AndroidOs.IBinder? {
  self.as_view().window_token()
}

///|
/// Retrieve the `WindowId` for the window this view is currently attached to.
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowId()>
pub fn NestedScrollView::window_id(
  self : NestedScrollView,
) -> @AndroidView.WindowId? {
  self.as_view().window_id()
}

///|
/// Retrieve a unique token identifying the top-level "real" window of the window that this view is attached to.
/// Docs: <https://developer.android.com/reference/android/view/View#getApplicationWindowToken()>
pub fn NestedScrollView::application_window_token(
  self : NestedScrollView,
) -> @AndroidOs.IBinder? {
  self.as_view().application_window_token()
}

///|
/// Gets the logical display to which the view's window has been attached.
/// Docs: <https://developer.android.com/reference/android/view/View#getDisplay()>
pub fn NestedScrollView::display(
  self : NestedScrollView,
) -> @AndroidView.Display? {
  self.as_view().display()
}

///|
/// Cancel any deferred high-level input events that were previously posted to the event queue.
/// Docs: <https://developer.android.com/reference/android/view/View#cancelPendingInputEvents()>
pub fn NestedScrollView::cancel_pending_input_events(
  self : NestedScrollView,
) -> Unit {
  self.as_view().cancel_pending_input_events()
}

///|
/// Called as the result of a call to `#cancelPendingInputEvents()` on this view or a parent view.
/// Docs: <https://developer.android.com/reference/android/view/View#onCancelPendingInputEvents()>
pub fn NestedScrollView::on_cancel_pending_input_events(
  self : NestedScrollView,
) -> Unit {
  self.as_view().on_cancel_pending_input_events()
}

///|
/// Store this view hierarchy's frozen state into the given container.
/// signature: (Landroid/util/SparseArray<Landroid/os/Parcelable;>;)V
/// Docs: <https://developer.android.com/reference/android/view/View#saveHierarchyState(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] NestedScrollView::save_hierarchy_state(
  self : NestedScrollView,
  container : T,
) -> Unit {
  self.as_view().save_hierarchy_state(container)
}

///|
/// Restore this view hierarchy's frozen state from the given container.
/// signature: (Landroid/util/SparseArray<Landroid/os/Parcelable;>;)V
/// Docs: <https://developer.android.com/reference/android/view/View#restoreHierarchyState(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] NestedScrollView::restore_hierarchy_state(
  self : NestedScrollView,
  container : T,
) -> Unit {
  self.as_view().restore_hierarchy_state(container)
}

///|
/// Return the time at which the drawing of the view hierarchy started.
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingTime()>
pub fn NestedScrollView::drawing_time(self : NestedScrollView) -> Int64 {
  self.as_view().drawing_time()
}

///|
/// Enables or disables the duplication of the parent's state into this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setDuplicateParentStateEnabled(boolean)>
pub fn NestedScrollView::set_duplicate_parent_state_enabled(
  self : NestedScrollView,
  enabled : Bool,
) -> Unit {
  self.as_view().set_duplicate_parent_state_enabled(enabled)
}

///|
/// Indicates whether this duplicates its drawable state from its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#isDuplicateParentStateEnabled()>
pub fn NestedScrollView::is_duplicate_parent_state_enabled(
  self : NestedScrollView,
) -> Bool {
  self.as_view().is_duplicate_parent_state_enabled()
}

///|
/// Specifies the type of layer backing this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setLayerType(int,%20android.graphics.Paint)>
pub fn[T : @AndroidGraphics.IsPaint] NestedScrollView::set_layer_type(
  self : NestedScrollView,
  layer_type : Int32,
  paint : T?,
) -> Unit {
  self.as_view().set_layer_type(layer_type, paint)
}

///|
/// Configure the `android.graphics.RenderEffect` to apply to this View.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setRenderEffect(android.graphics.RenderEffect)>
pub fn[T : @AndroidGraphics.IsRenderEffect] NestedScrollView::set_render_effect(
  self : NestedScrollView,
  render_effect : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_render_effect(render_effect)
}

///|
/// Updates the `Paint` object used with the current layer (used only if the current layer type is not set to `#LAYER_TYPE_NONE`).
/// Docs: <https://developer.android.com/reference/android/view/View#setLayerPaint(android.graphics.Paint)>
pub fn[T : @AndroidGraphics.IsPaint] NestedScrollView::set_layer_paint(
  self : NestedScrollView,
  paint : T?,
) -> Unit {
  self.as_view().set_layer_paint(paint)
}

///|
/// Indicates what type of layer is currently associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getLayerType()>
pub fn NestedScrollView::layer_type(self : NestedScrollView) -> Int32 {
  self.as_view().layer_type()
}

///|
/// Forces this view's layer to be created and this view to be rendered into its layer.
/// Docs: <https://developer.android.com/reference/android/view/View#buildLayer()>
pub fn NestedScrollView::build_layer(self : NestedScrollView) -> Unit {
  self.as_view().build_layer()
}

///|
/// Enables or disables the drawing cache.
/// Docs: <https://developer.android.com/reference/android/view/View#setDrawingCacheEnabled(boolean)>
pub fn NestedScrollView::set_drawing_cache_enabled(
  self : NestedScrollView,
  enabled : Bool,
) -> Unit {
  self.as_view().set_drawing_cache_enabled(enabled)
}

///|
/// Indicates whether the drawing cache is enabled for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isDrawingCacheEnabled()>
pub fn NestedScrollView::is_drawing_cache_enabled(
  self : NestedScrollView,
) -> Bool {
  self.as_view().is_drawing_cache_enabled()
}

///|
/// Calling this method is equivalent to calling getDrawingCache(false).
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingCache()>
pub fn NestedScrollView::drawing_cache(
  self : NestedScrollView,
) -> @AndroidGraphics.Bitmap? {
  self.as_view().drawing_cache()
}

///|
/// Returns the bitmap in which this view drawing is cached.
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingCache(boolean)>
pub fn NestedScrollView::get_drawing_cache(
  self : NestedScrollView,
  auto_scale : Bool,
) -> @AndroidGraphics.Bitmap? {
  self.as_view().get_drawing_cache(auto_scale)
}

///|
/// Frees the resources used by the drawing cache.
/// Docs: <https://developer.android.com/reference/android/view/View#destroyDrawingCache()>
pub fn NestedScrollView::destroy_drawing_cache(self : NestedScrollView) -> Unit {
  self.as_view().destroy_drawing_cache()
}

///|
/// Setting a solid background color for the drawing cache's bitmaps will improve performance and memory usage.
/// Docs: <https://developer.android.com/reference/android/view/View#setDrawingCacheBackgroundColor(int)>
pub fn NestedScrollView::set_drawing_cache_background_color(
  self : NestedScrollView,
  color : Int32,
) -> Unit {
  self.as_view().set_drawing_cache_background_color(color)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingCacheBackgroundColor()>
pub fn NestedScrollView::drawing_cache_background_color(
  self : NestedScrollView,
) -> Int32 {
  self.as_view().drawing_cache_background_color()
}

///|
/// Calling this method is equivalent to calling buildDrawingCache(false).
/// Docs: <https://developer.android.com/reference/android/view/View#buildDrawingCache()>
pub fn NestedScrollView::build_drawing_cache(self : NestedScrollView) -> Unit {
  self.as_view().build_drawing_cache()
}

///|
/// Forces the drawing cache to be built if the drawing cache is invalid.
/// Docs: <https://developer.android.com/reference/android/view/View#buildDrawingCache(boolean)>
pub fn NestedScrollView::build_drawing_cache_bool(
  self : NestedScrollView,
  auto_scale : Bool,
) -> Unit {
  self.as_view().build_drawing_cache_bool(auto_scale)
}

///|
/// Indicates whether this View is currently in edit mode.
/// Docs: <https://developer.android.com/reference/android/view/View#isInEditMode()>
pub fn NestedScrollView::is_in_edit_mode(self : NestedScrollView) -> Bool {
  self.as_view().is_in_edit_mode()
}

///|
/// If the View draws content inside its padding and enables fading edges, it needs to support padding offsets.
/// Docs: <https://developer.android.com/reference/android/view/View#isPaddingOffsetRequired()>
pub fn NestedScrollView::is_padding_offset_required(
  self : NestedScrollView,
) -> Bool {
  self.as_view().is_padding_offset_required()
}

///|
/// Amount by which to extend the left fading region.
/// Docs: <https://developer.android.com/reference/android/view/View#getLeftPaddingOffset()>
pub fn NestedScrollView::left_padding_offset(self : NestedScrollView) -> Int32 {
  self.as_view().left_padding_offset()
}

///|
/// Amount by which to extend the right fading region.
/// Docs: <https://developer.android.com/reference/android/view/View#getRightPaddingOffset()>
pub fn NestedScrollView::right_padding_offset(self : NestedScrollView) -> Int32 {
  self.as_view().right_padding_offset()
}

///|
/// Amount by which to extend the top fading region.
/// Docs: <https://developer.android.com/reference/android/view/View#getTopPaddingOffset()>
pub fn NestedScrollView::top_padding_offset(self : NestedScrollView) -> Int32 {
  self.as_view().top_padding_offset()
}

///|
/// Amount by which to extend the bottom fading region.
/// Docs: <https://developer.android.com/reference/android/view/View#getBottomPaddingOffset()>
pub fn NestedScrollView::bottom_padding_offset(
  self : NestedScrollView,
) -> Int32 {
  self.as_view().bottom_padding_offset()
}

///|
/// Indicates whether this view is attached to a hardware accelerated window or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isHardwareAccelerated()>
pub fn NestedScrollView::is_hardware_accelerated(
  self : NestedScrollView,
) -> Bool {
  self.as_view().is_hardware_accelerated()
}

///|
/// Sets a rectangular area on this view to which the view will be clipped when it is drawn.
/// Docs: <https://developer.android.com/reference/android/view/View#setClipBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] NestedScrollView::set_clip_bounds(
  self : NestedScrollView,
  clip_bounds : T,
) -> Unit {
  self.as_view().set_clip_bounds(clip_bounds)
}

///|
/// Returns a copy of the current `#setClipBounds(Rect) clipBounds`.
/// Docs: <https://developer.android.com/reference/android/view/View#getClipBounds()>
pub fn NestedScrollView::clip_bounds(
  self : NestedScrollView,
) -> @AndroidGraphics.Rect? {
  self.as_view().clip_bounds()
}

///|
/// Populates an output rectangle with the clip bounds of the view, returning `true` if successful or `false` if the view's clip bounds are `null`.
/// Docs: <https://developer.android.com/reference/android/view/View#getClipBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] NestedScrollView::get_clip_bounds(
  self : NestedScrollView,
  out_rect : T,
) -> Bool {
  self.as_view().get_clip_bounds(out_rect)
}

///|
/// Override this if your view is known to always be drawn on top of a solid color background, and needs to draw fading edges.
/// Docs: <https://developer.android.com/reference/android/view/View#getSolidColor()>
pub fn NestedScrollView::solid_color(self : NestedScrollView) -> Int32 {
  self.as_view().solid_color()
}

///|
/// Assign a size and position to this view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setLeftTopRightBottom(int,%20int,%20int,%20int)>
pub fn NestedScrollView::set_left_top_right_bottom(
  self : NestedScrollView,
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
pub fn NestedScrollView::on_finish_inflate(self : NestedScrollView) -> Unit {
  self.as_view().on_finish_inflate()
}

///|
/// Returns the resources associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getResources()>
pub fn NestedScrollView::resources(
  self : NestedScrollView,
) -> @AndroidContentRes.Resources {
  self.as_view().resources()
}

///|
/// Invalidates the specified Drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#invalidateDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] NestedScrollView::invalidate_drawable(
  self : NestedScrollView,
  drawable : T,
) -> Unit {
  self.as_view().invalidate_drawable(drawable)
}

///|
/// Schedules an action on a drawable to occur at a specified time.
/// Docs: <https://developer.android.com/reference/android/view/View#scheduleDrawable(android.graphics.drawable.Drawable,%20java.lang.Runnable,%20long)>
pub fn[T0 : @AndroidGraphicsDrawable.IsDrawable, T1 : @JavaLang.IsRunnable] NestedScrollView::schedule_drawable(
  self : NestedScrollView,
  who : T0,
  what : T1,
  when : Int64,
) -> Unit {
  self.as_view().schedule_drawable(who, what, when)
}

///|
/// Cancels a scheduled action on a drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#unscheduleDrawable(android.graphics.drawable.Drawable,%20java.lang.Runnable)>
pub fn[T0 : @AndroidGraphicsDrawable.IsDrawable, T1 : @JavaLang.IsRunnable] NestedScrollView::unschedule_drawable_runnable(
  self : NestedScrollView,
  who : T0,
  what : T1,
) -> Unit {
  self.as_view().unschedule_drawable_runnable(who, what)
}

///|
/// Unschedule any events associated with the given Drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#unscheduleDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] NestedScrollView::unschedule_drawable(
  self : NestedScrollView,
  who : T,
) -> Unit {
  self.as_view().unschedule_drawable(who)
}

///|
/// If your view subclass is displaying its own Drawable objects, it should override this function and return true for any Drawable it is displaying.
/// Docs: <https://developer.android.com/reference/android/view/View#verifyDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] NestedScrollView::verify_drawable(
  self : NestedScrollView,
  who : T,
) -> Bool {
  self.as_view().verify_drawable(who)
}

///|
/// This function is called whenever the view hotspot changes and needs to be propagated to drawables or child views managed by the view.
/// Docs: <https://developer.android.com/reference/android/view/View#drawableHotspotChanged(float,%20float)>
pub fn NestedScrollView::drawable_hotspot_changed(
  self : NestedScrollView,
  x : Float,
  y : Float,
) -> Unit {
  self.as_view().drawable_hotspot_changed(x, y)
}

///|
/// Call this to force a view to update its drawable state.
/// Docs: <https://developer.android.com/reference/android/view/View#refreshDrawableState()>
pub fn NestedScrollView::refresh_drawable_state(
  self : NestedScrollView,
) -> Unit {
  self.as_view().refresh_drawable_state()
}

///|
/// Return an array of resource IDs of the drawable states representing the current state of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawableState()>
pub fn NestedScrollView::drawable_state(
  self : NestedScrollView,
) -> @JniRuntime.JIntArray? {
  self.as_view().drawable_state()
}

///|
/// Sets the background color for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setBackgroundColor(int)>
pub fn NestedScrollView::set_background_color(
  self : NestedScrollView,
  color : Int32,
) -> Unit {
  self.as_view().set_background_color(color)
}

///|
/// Set the background to a given resource.
/// Docs: <https://developer.android.com/reference/android/view/View#setBackgroundResource(int)>
pub fn NestedScrollView::set_background_resource(
  self : NestedScrollView,
  resid : Int32,
) -> Unit {
  self.as_view().set_background_resource(resid)
}

///|
/// Set the background to a given Drawable, or remove the background.
/// Docs: <https://developer.android.com/reference/android/view/View#setBackground(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] NestedScrollView::set_background(
  self : NestedScrollView,
  background : T,
) -> Unit {
  self.as_view().set_background(background)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#setBackgroundDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] NestedScrollView::set_background_drawable(
  self : NestedScrollView,
  background : T,
) -> Unit {
  self.as_view().set_background_drawable(background)
}

///|
/// Gets the background drawable
/// Docs: <https://developer.android.com/reference/android/view/View#getBackground()>
pub fn NestedScrollView::background(
  self : NestedScrollView,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_view().background()
}

///|
/// Applies a tint to the background drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#setBackgroundTintList(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] NestedScrollView::set_background_tint_list(
  self : NestedScrollView,
  tint : T?,
) -> Unit {
  self.as_view().set_background_tint_list(tint)
}

///|
/// Return the tint applied to the background drawable, if specified.
/// Docs: <https://developer.android.com/reference/android/view/View#getBackgroundTintList()>
pub fn NestedScrollView::background_tint_list(
  self : NestedScrollView,
) -> @AndroidContentRes.ColorStateList? {
  self.as_view().background_tint_list()
}

///|
/// Specifies the blending mode used to apply the tint specified by `#setBackgroundTintList(ColorStateList)`} to the background drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#setBackgroundTintMode(android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] NestedScrollView::set_background_tint_mode(
  self : NestedScrollView,
  tint_mode : T?,
) -> Unit {
  self.as_view().set_background_tint_mode(tint_mode)
}

///|
/// Specifies the blending mode used to apply the tint specified by `#setBackgroundTintList(ColorStateList)`} to the background drawable.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setBackgroundTintBlendMode(android.graphics.BlendMode)>
pub fn[T : @AndroidGraphics.IsBlendMode] NestedScrollView::set_background_tint_blend_mode(
  self : NestedScrollView,
  blend_mode : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_background_tint_blend_mode(blend_mode)
}

///|
/// Return the blending mode used to apply the tint to the background drawable, if specified.
/// Docs: <https://developer.android.com/reference/android/view/View#getBackgroundTintMode()>
pub fn NestedScrollView::background_tint_mode(
  self : NestedScrollView,
) -> @AndroidGraphics.PorterDuff_Mode? {
  self.as_view().background_tint_mode()
}

///|
/// Return the blending mode used to apply the tint to the background drawable, if specified.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getBackgroundTintBlendMode()>
pub fn NestedScrollView::background_tint_blend_mode(
  self : NestedScrollView,
) -> @AndroidGraphics.BlendMode? raise @JniRuntime.JniError {
  self.as_view().background_tint_blend_mode()
}

///|
/// Returns the drawable used as the foreground of this View.
/// Docs: <https://developer.android.com/reference/android/view/View#getForeground()>
pub fn NestedScrollView::foreground(
  self : NestedScrollView,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_view().foreground()
}

///|
/// Supply a Drawable that is to be rendered on top of all of the content in the view.
/// Docs: <https://developer.android.com/reference/android/view/View#setForeground(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] NestedScrollView::set_foreground(
  self : NestedScrollView,
  foreground : T,
) -> Unit {
  self.as_view().set_foreground(foreground)
}

///|
/// Describes how the foreground is positioned.
/// Docs: <https://developer.android.com/reference/android/view/View#getForegroundGravity()>
pub fn NestedScrollView::foreground_gravity(self : NestedScrollView) -> Int32 {
  self.as_view().foreground_gravity()
}

///|
/// Applies a tint to the foreground drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#setForegroundTintList(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] NestedScrollView::set_foreground_tint_list(
  self : NestedScrollView,
  tint : T?,
) -> Unit {
  self.as_view().set_foreground_tint_list(tint)
}

///|
/// Return the tint applied to the foreground drawable, if specified.
/// Docs: <https://developer.android.com/reference/android/view/View#getForegroundTintList()>
pub fn NestedScrollView::foreground_tint_list(
  self : NestedScrollView,
) -> @AndroidContentRes.ColorStateList? {
  self.as_view().foreground_tint_list()
}

///|
/// Specifies the blending mode used to apply the tint specified by `#setForegroundTintList(ColorStateList)`} to the background drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#setForegroundTintMode(android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] NestedScrollView::set_foreground_tint_mode(
  self : NestedScrollView,
  tint_mode : T?,
) -> Unit {
  self.as_view().set_foreground_tint_mode(tint_mode)
}

///|
/// Specifies the blending mode used to apply the tint specified by `#setForegroundTintList(ColorStateList)`} to the background drawable.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setForegroundTintBlendMode(android.graphics.BlendMode)>
pub fn[T : @AndroidGraphics.IsBlendMode] NestedScrollView::set_foreground_tint_blend_mode(
  self : NestedScrollView,
  blend_mode : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_foreground_tint_blend_mode(blend_mode)
}

///|
/// Return the blending mode used to apply the tint to the foreground drawable, if specified.
/// Docs: <https://developer.android.com/reference/android/view/View#getForegroundTintMode()>
pub fn NestedScrollView::foreground_tint_mode(
  self : NestedScrollView,
) -> @AndroidGraphics.PorterDuff_Mode? {
  self.as_view().foreground_tint_mode()
}

///|
/// Return the blending mode used to apply the tint to the foreground drawable, if specified.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getForegroundTintBlendMode()>
pub fn NestedScrollView::foreground_tint_blend_mode(
  self : NestedScrollView,
) -> @AndroidGraphics.BlendMode? raise @JniRuntime.JniError {
  self.as_view().foreground_tint_blend_mode()
}

///|
/// Draw any foreground content for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#onDrawForeground(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] NestedScrollView::on_draw_foreground(
  self : NestedScrollView,
  canvas : T,
) -> Unit {
  self.as_view().on_draw_foreground(canvas)
}

///|
/// Sets the padding. The view may add on the space required to display the scrollbars, depending on the style and visibility of the scrollbars.
/// Docs: <https://developer.android.com/reference/android/view/View#setPadding(int,%20int,%20int,%20int)>
pub fn NestedScrollView::set_padding(
  self : NestedScrollView,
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
pub fn NestedScrollView::set_padding_relative(
  self : NestedScrollView,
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
pub fn NestedScrollView::source_layout_res_id(
  self : NestedScrollView,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().source_layout_res_id()
}

///|
/// Returns the top padding of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingTop()>
pub fn NestedScrollView::padding_top(self : NestedScrollView) -> Int32 {
  self.as_view().padding_top()
}

///|
/// Returns the bottom padding of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingBottom()>
pub fn NestedScrollView::padding_bottom(self : NestedScrollView) -> Int32 {
  self.as_view().padding_bottom()
}

///|
/// Returns the left padding of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingLeft()>
pub fn NestedScrollView::padding_left(self : NestedScrollView) -> Int32 {
  self.as_view().padding_left()
}

///|
/// Returns the start padding of this view depending on its resolved layout direction.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingStart()>
pub fn NestedScrollView::padding_start(self : NestedScrollView) -> Int32 {
  self.as_view().padding_start()
}

///|
/// Returns the right padding of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingRight()>
pub fn NestedScrollView::padding_right(self : NestedScrollView) -> Int32 {
  self.as_view().padding_right()
}

///|
/// Returns the end padding of this view depending on its resolved layout direction.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingEnd()>
pub fn NestedScrollView::padding_end(self : NestedScrollView) -> Int32 {
  self.as_view().padding_end()
}

///|
/// Return if the padding has been set through relative values `#setPaddingRelative(int, int, int, int)` or through
/// Docs: <https://developer.android.com/reference/android/view/View#isPaddingRelative()>
pub fn NestedScrollView::is_padding_relative(self : NestedScrollView) -> Bool {
  self.as_view().is_padding_relative()
}

///|
/// Changes the selection state of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setSelected(boolean)>
pub fn NestedScrollView::set_selected(
  self : NestedScrollView,
  selected : Bool,
) -> Unit {
  self.as_view().set_selected(selected)
}

///|
/// Indicates the selection state of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isSelected()>
pub fn NestedScrollView::is_selected(self : NestedScrollView) -> Bool {
  self.as_view().is_selected()
}

///|
/// Changes the activated state of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setActivated(boolean)>
pub fn NestedScrollView::set_activated(
  self : NestedScrollView,
  activated : Bool,
) -> Unit {
  self.as_view().set_activated(activated)
}

///|
/// Indicates the activation state of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isActivated()>
pub fn NestedScrollView::is_activated(self : NestedScrollView) -> Bool {
  self.as_view().is_activated()
}

///|
/// Returns the ViewTreeObserver for this view's hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#getViewTreeObserver()>
pub fn NestedScrollView::view_tree_observer(
  self : NestedScrollView,
) -> @AndroidView.ViewTreeObserver? {
  self.as_view().view_tree_observer()
}

///|
/// Finds the topmost view in the current view hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#getRootView()>
pub fn NestedScrollView::root_view(
  self : NestedScrollView,
) -> @AndroidView.View? {
  self.as_view().root_view()
}

///|
/// Modifies the input matrix such that it maps view-local coordinates to on-screen coordinates.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#transformMatrixToGlobal(android.graphics.Matrix)>
pub fn[T : @AndroidGraphics.IsMatrix] NestedScrollView::transform_matrix_to_global(
  self : NestedScrollView,
  matrix : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().transform_matrix_to_global(matrix)
}

///|
/// Modifies the input matrix such that it maps on-screen coordinates to view-local coordinates.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#transformMatrixToLocal(android.graphics.Matrix)>
pub fn[T : @AndroidGraphics.IsMatrix] NestedScrollView::transform_matrix_to_local(
  self : NestedScrollView,
  matrix : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().transform_matrix_to_local(matrix)
}

///|
/// Gets the coordinates of this view in the coordinate space of the device screen, irrespective of system decorations and whether the system is in multi-window mode.
/// Docs: <https://developer.android.com/reference/android/view/View#getLocationOnScreen(int[])>
pub fn NestedScrollView::get_location_on_screen(
  self : NestedScrollView,
  out_location : @JniRuntime.JIntArray,
) -> Unit {
  self.as_view().get_location_on_screen(out_location)
}

///|
/// Gets the coordinates of this view in the coordinate space of the window that contains the view, irrespective of system decorations.
/// Docs: <https://developer.android.com/reference/android/view/View#getLocationInWindow(int[])>
pub fn NestedScrollView::get_location_in_window(
  self : NestedScrollView,
  out_location : @JniRuntime.JIntArray,
) -> Unit {
  self.as_view().get_location_in_window(out_location)
}

///|
/// Finds the first descendant view with the given ID, the view itself if the ID matches `#getId()`, or `null` if the ID is invalid (< 0) or there is no matching view in the hierarchy.
/// signature: <T:Landroid/view/View;>(I)TT;
/// Docs: <https://developer.android.com/reference/android/view/View#findViewById(int)>
pub fn NestedScrollView::find_view_by_id(
  self : NestedScrollView,
  id : Int32,
) -> @AndroidView.View? {
  self.as_view().find_view_by_id(id)
}

///|
/// Finds the first descendant view with the given ID, the view itself if the ID matches `#getId()`, or throws an IllegalArgumentException if the ID is invalid or there is no matching view
/// signature: <T:Landroid/view/View;>(I)TT;
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#requireViewById(int)>
pub fn NestedScrollView::require_view_by_id(
  self : NestedScrollView,
  id : Int32,
) -> @AndroidView.View raise @JniRuntime.JniError {
  self.as_view().require_view_by_id(id)
}

///|
/// Look for a child view with the given tag.
/// signature: <T:Landroid/view/View;>(Ljava/lang/Object;)TT;
/// Docs: <https://developer.android.com/reference/android/view/View#findViewWithTag(java.lang.Object)>
pub fn[W : @JavaLang.IsObject] NestedScrollView::find_view_with_tag(
  self : NestedScrollView,
  tag : W,
) -> @AndroidView.View? {
  self.as_view().find_view_with_tag(tag)
}

///|
/// Sets the identifier for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setId(int)>
pub fn NestedScrollView::set_id(self : NestedScrollView, id : Int32) -> Unit {
  self.as_view().set_id(id)
}

///|
/// Returns this view's identifier.
/// Docs: <https://developer.android.com/reference/android/view/View#getId()>
pub fn NestedScrollView::id(self : NestedScrollView) -> Int32 {
  self.as_view().id()
}

///|
/// Get the identifier used for this view by the drawing system.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getUniqueDrawingId()>
pub fn NestedScrollView::unique_drawing_id(
  self : NestedScrollView,
) -> Int64 raise @JniRuntime.JniError {
  self.as_view().unique_drawing_id()
}

///|
/// Returns this view's tag.
/// Docs: <https://developer.android.com/reference/android/view/View#getTag()>
pub fn NestedScrollView::tag(self : NestedScrollView) -> @JavaLang.Object? {
  self.as_view().tag()
}

///|
/// Sets the tag associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setTag(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] NestedScrollView::set_tag(
  self : NestedScrollView,
  tag : T,
) -> Unit {
  self.as_view().set_tag(tag)
}

///|
/// Returns the tag associated with this view and the specified key.
/// Docs: <https://developer.android.com/reference/android/view/View#getTag(int)>
pub fn NestedScrollView::get_tag(
  self : NestedScrollView,
  key : Int32,
) -> @JavaLang.Object? {
  self.as_view().get_tag(key)
}

///|
/// Sets a tag associated with this view and a key.
/// Docs: <https://developer.android.com/reference/android/view/View#setTag(int,%20java.lang.Object)>
pub fn[T : @JavaLang.IsObject] NestedScrollView::set_tag_int_object(
  self : NestedScrollView,
  key : Int32,
  tag : T,
) -> Unit {
  self.as_view().set_tag_int_object(key, tag)
}

///|
/// Return the offset of the widget's text baseline from the widget's top boundary.
/// Docs: <https://developer.android.com/reference/android/view/View#getBaseline()>
pub fn NestedScrollView::baseline(self : NestedScrollView) -> Int32 {
  self.as_view().baseline()
}

///|
/// Returns whether the view hierarchy is currently undergoing a layout pass.
/// Docs: <https://developer.android.com/reference/android/view/View#isInLayout()>
pub fn NestedScrollView::is_in_layout(self : NestedScrollView) -> Bool {
  self.as_view().is_in_layout()
}

///|
/// Forces this view to be laid out during the next layout pass.
/// Docs: <https://developer.android.com/reference/android/view/View#forceLayout()>
pub fn NestedScrollView::force_layout(self : NestedScrollView) -> Unit {
  self.as_view().force_layout()
}

///|
/// This is called to find out how big a view should be.
/// Docs: <https://developer.android.com/reference/android/view/View#measure(int,%20int)>
pub fn NestedScrollView::measure(
  self : NestedScrollView,
  width_measure_spec : Int32,
  height_measure_spec : Int32,
) -> Unit {
  self.as_view().measure(width_measure_spec, height_measure_spec)
}

///|
/// This method must be called by `#onMeasure(int, int)` to store the measured width and measured height.
/// Docs: <https://developer.android.com/reference/android/view/View#setMeasuredDimension(int,%20int)>
pub fn NestedScrollView::set_measured_dimension(
  self : NestedScrollView,
  measured_width : Int32,
  measured_height : Int32,
) -> Unit {
  self.as_view().set_measured_dimension(measured_width, measured_height)
}

///|
/// Returns the suggested minimum height that the view should use.
/// Docs: <https://developer.android.com/reference/android/view/View#getSuggestedMinimumHeight()>
pub fn NestedScrollView::suggested_minimum_height(
  self : NestedScrollView,
) -> Int32 {
  self.as_view().suggested_minimum_height()
}

///|
/// Returns the suggested minimum width that the view should use.
/// Docs: <https://developer.android.com/reference/android/view/View#getSuggestedMinimumWidth()>
pub fn NestedScrollView::suggested_minimum_width(
  self : NestedScrollView,
) -> Int32 {
  self.as_view().suggested_minimum_width()
}

///|
/// Returns the minimum height of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getMinimumHeight()>
pub fn NestedScrollView::minimum_height(self : NestedScrollView) -> Int32 {
  self.as_view().minimum_height()
}

///|
/// Sets the minimum height of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#setMinimumHeight(int)>
pub fn NestedScrollView::set_minimum_height(
  self : NestedScrollView,
  min_height : Int32,
) -> Unit {
  self.as_view().set_minimum_height(min_height)
}

///|
/// Returns the minimum width of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getMinimumWidth()>
pub fn NestedScrollView::minimum_width(self : NestedScrollView) -> Int32 {
  self.as_view().minimum_width()
}

///|
/// Sets the minimum width of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#setMinimumWidth(int)>
pub fn NestedScrollView::set_minimum_width(
  self : NestedScrollView,
  min_width : Int32,
) -> Unit {
  self.as_view().set_minimum_width(min_width)
}

///|
/// Cancels any animations for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#clearAnimation()>
pub fn NestedScrollView::clear_animation(self : NestedScrollView) -> Unit {
  self.as_view().clear_animation()
}

///|
/// Invoked by a parent ViewGroup to notify the start of the animation currently associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#onAnimationStart()>
pub fn NestedScrollView::on_animation_start(self : NestedScrollView) -> Unit {
  self.as_view().on_animation_start()
}

///|
/// Invoked by a parent ViewGroup to notify the end of the animation currently associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#onAnimationEnd()>
pub fn NestedScrollView::on_animation_end(self : NestedScrollView) -> Unit {
  self.as_view().on_animation_end()
}

///|
/// Invoked if there is a Transform that involves alpha.
/// Docs: <https://developer.android.com/reference/android/view/View#onSetAlpha(int)>
pub fn NestedScrollView::on_set_alpha(
  self : NestedScrollView,
  alpha : Int32,
) -> Bool {
  self.as_view().on_set_alpha(alpha)
}

///|
/// Play a sound effect for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#playSoundEffect(int)>
pub fn NestedScrollView::play_sound_effect(
  self : NestedScrollView,
  sound_constant : Int32,
) -> Unit {
  self.as_view().play_sound_effect(sound_constant)
}

///|
/// BZZZTT!!1!
/// Docs: <https://developer.android.com/reference/android/view/View#performHapticFeedback(int)>
pub fn NestedScrollView::perform_haptic_feedback(
  self : NestedScrollView,
  feedback_constant : Int32,
) -> Bool {
  self.as_view().perform_haptic_feedback(feedback_constant)
}

///|
/// BZZZTT!!1!
/// Docs: <https://developer.android.com/reference/android/view/View#performHapticFeedback(int,%20int)>
pub fn NestedScrollView::perform_haptic_feedback_int(
  self : NestedScrollView,
  feedback_constant : Int32,
  flags : Int32,
) -> Bool {
  self.as_view().perform_haptic_feedback_int(feedback_constant, flags)
}

///|
/// Request that the visibility of the status bar or other screen/window decorations be changed.
/// Docs: <https://developer.android.com/reference/android/view/View#setSystemUiVisibility(int)>
pub fn NestedScrollView::set_system_ui_visibility(
  self : NestedScrollView,
  visibility : Int32,
) -> Unit {
  self.as_view().set_system_ui_visibility(visibility)
}

///|
/// Returns the last `#setSystemUiVisibility(int)` that this view has requested.
/// Docs: <https://developer.android.com/reference/android/view/View#getSystemUiVisibility()>
pub fn NestedScrollView::system_ui_visibility(self : NestedScrollView) -> Int32 {
  self.as_view().system_ui_visibility()
}

///|
/// Returns the current system UI visibility that is currently set for the entire window.
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowSystemUiVisibility()>
pub fn NestedScrollView::window_system_ui_visibility(
  self : NestedScrollView,
) -> Int32 {
  self.as_view().window_system_ui_visibility()
}

///|
/// Override to find out when the window's requested system UI visibility has changed, that is the value returned by `#getWindowSystemUiVisibility()`.
/// Docs: <https://developer.android.com/reference/android/view/View#onWindowSystemUiVisibilityChanged(int)>
pub fn NestedScrollView::on_window_system_ui_visibility_changed(
  self : NestedScrollView,
  visible : Int32,
) -> Unit {
  self.as_view().on_window_system_ui_visibility_changed(visible)
}

///|
/// Set a listener to receive callbacks when the visibility of the system bar changes.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnSystemUiVisibilityChangeListener(android.view.View.OnSystemUiVisibilityChangeListener)>
pub fn[T : @AndroidView.IsView_OnSystemUiVisibilityChangeListener] NestedScrollView::set_on_system_ui_visibility_change_listener(
  self : NestedScrollView,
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
] NestedScrollView::start_drag(
  self : NestedScrollView,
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
] NestedScrollView::start_drag_and_drop(
  self : NestedScrollView,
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
pub fn NestedScrollView::cancel_drag_and_drop(self : NestedScrollView) -> Unit {
  self.as_view().cancel_drag_and_drop()
}

///|
/// Updates the drag shadow for the ongoing drag and drop operation.
/// Docs: <https://developer.android.com/reference/android/view/View#updateDragShadow(android.view.View.DragShadowBuilder)>
pub fn[T : @AndroidView.IsView_DragShadowBuilder] NestedScrollView::update_drag_shadow(
  self : NestedScrollView,
  shadow_builder : T,
) -> Unit {
  self.as_view().update_drag_shadow(shadow_builder)
}

///|
/// Handles drag events sent by the system following a call to `android.view.View#startDragAndDrop(ClipData,DragShadowBuilder,Object,int)` startDragAndDrop()}.
/// Docs: <https://developer.android.com/reference/android/view/View#onDragEvent(android.view.DragEvent)>
pub fn[T : @AndroidView.IsDragEvent] NestedScrollView::on_drag_event(
  self : NestedScrollView,
  event : T,
) -> Bool {
  self.as_view().on_drag_event(event)
}

///|
/// Scroll the view with standard behavior for scrolling beyond the normal content boundaries.
/// Docs: <https://developer.android.com/reference/android/view/View#overScrollBy(int,%20int,%20int,%20int,%20int,%20int,%20int,%20int,%20boolean)>
pub fn NestedScrollView::over_scroll_by(
  self : NestedScrollView,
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
/// Returns the over-scroll mode for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getOverScrollMode()>
pub fn NestedScrollView::over_scroll_mode(self : NestedScrollView) -> Int32 {
  self.as_view().over_scroll_mode()
}

///|
/// Set the over-scroll mode for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOverScrollMode(int)>
pub fn NestedScrollView::set_over_scroll_mode(
  self : NestedScrollView,
  over_scroll_mode : Int32,
) -> Unit {
  self.as_view().set_over_scroll_mode(over_scroll_mode)
}

///|
/// Set the text direction.
/// Docs: <https://developer.android.com/reference/android/view/View#setTextDirection(int)>
pub fn NestedScrollView::set_text_direction(
  self : NestedScrollView,
  text_direction : Int32,
) -> Unit {
  self.as_view().set_text_direction(text_direction)
}

///|
/// Set the text alignment.
/// Docs: <https://developer.android.com/reference/android/view/View#setTextAlignment(int)>
pub fn NestedScrollView::set_text_alignment(
  self : NestedScrollView,
  text_alignment : Int32,
) -> Unit {
  self.as_view().set_text_alignment(text_alignment)
}

///|
/// Set the pointer icon to be used for a mouse pointer in the current view.
/// Docs: <https://developer.android.com/reference/android/view/View#setPointerIcon(android.view.PointerIcon)>
pub fn[T : @AndroidView.IsPointerIcon] NestedScrollView::set_pointer_icon(
  self : NestedScrollView,
  pointer_icon : T,
) -> Unit {
  self.as_view().set_pointer_icon(pointer_icon)
}

///|
/// Gets the mouse pointer icon for the current view.
/// Docs: <https://developer.android.com/reference/android/view/View#getPointerIcon()>
pub fn NestedScrollView::pointer_icon(
  self : NestedScrollView,
) -> @AndroidView.PointerIcon? {
  self.as_view().pointer_icon()
}

///|
/// Checks pointer capture status.
/// Docs: <https://developer.android.com/reference/android/view/View#hasPointerCapture()>
pub fn NestedScrollView::has_pointer_capture(self : NestedScrollView) -> Bool {
  self.as_view().has_pointer_capture()
}

///|
/// Requests pointer capture mode.
/// Docs: <https://developer.android.com/reference/android/view/View#requestPointerCapture()>
pub fn NestedScrollView::request_pointer_capture(
  self : NestedScrollView,
) -> Unit {
  self.as_view().request_pointer_capture()
}

///|
/// Releases the pointer capture.
/// Docs: <https://developer.android.com/reference/android/view/View#releasePointerCapture()>
pub fn NestedScrollView::release_pointer_capture(
  self : NestedScrollView,
) -> Unit {
  self.as_view().release_pointer_capture()
}

///|
/// Called when the window has just acquired or lost pointer capture.
/// Docs: <https://developer.android.com/reference/android/view/View#onPointerCaptureChange(boolean)>
pub fn NestedScrollView::on_pointer_capture_change(
  self : NestedScrollView,
  has_capture : Bool,
) -> Unit {
  self.as_view().on_pointer_capture_change(has_capture)
}

///|
/// Implement this method to handle captured pointer events
/// Docs: <https://developer.android.com/reference/android/view/View#onCapturedPointerEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] NestedScrollView::on_captured_pointer_event(
  self : NestedScrollView,
  event : T,
) -> Bool {
  self.as_view().on_captured_pointer_event(event)
}

///|
/// Set a listener to receive callbacks when the pointer capture state of a view changes.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnCapturedPointerListener(android.view.View.OnCapturedPointerListener)>
pub fn[T : @AndroidView.IsView_OnCapturedPointerListener] NestedScrollView::set_on_captured_pointer_listener(
  self : NestedScrollView,
  l : T,
) -> Unit {
  self.as_view().set_on_captured_pointer_listener(l)
}

///|
/// This method returns a ViewPropertyAnimator object, which can be used to animate specific properties on this View.
/// Docs: <https://developer.android.com/reference/android/view/View#animate()>
pub fn NestedScrollView::animate(
  self : NestedScrollView,
) -> @AndroidView.ViewPropertyAnimator? {
  self.as_view().animate()
}

///|
/// Sets the name of the View to be used to identify Views in Transitions.
/// Docs: <https://developer.android.com/reference/android/view/View#setTransitionName(java.lang.String)>
pub fn NestedScrollView::set_transition_name(
  self : NestedScrollView,
  transition_name : String,
) -> Unit {
  self.as_view().set_transition_name(transition_name)
}

///|
/// Returns the name of the View to be used to identify Views in Transitions.
/// Docs: <https://developer.android.com/reference/android/view/View#getTransitionName()>
pub fn NestedScrollView::transition_name(self : NestedScrollView) -> String? {
  self.as_view().transition_name()
}

///|
/// Returns the current scroll capture hint for this view.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollCaptureHint()>
pub fn NestedScrollView::scroll_capture_hint(
  self : NestedScrollView,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().scroll_capture_hint()
}

///|
/// Sets the scroll capture hint for this View.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollCaptureHint(int)>
pub fn NestedScrollView::set_scroll_capture_hint(
  self : NestedScrollView,
  hint : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_scroll_capture_hint(hint)
}

///|
/// Sets the callback to receive scroll capture requests.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollCaptureCallback(android.view.ScrollCaptureCallback)>
pub fn[T : @AndroidView.IsScrollCaptureCallback] NestedScrollView::set_scroll_capture_callback(
  self : NestedScrollView,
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
] NestedScrollView::on_scroll_capture_search(
  self : NestedScrollView,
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
pub fn[T : @JavaLang.ToCharSequence] NestedScrollView::set_tooltip_text(
  self : NestedScrollView,
  tooltip_text : T,
) -> Unit {
  self.as_view().set_tooltip_text(tooltip_text)
}

///|
/// Returns the view's tooltip text.
/// Docs: <https://developer.android.com/reference/android/view/View#getTooltipText()>
pub fn NestedScrollView::tooltip_text(
  self : NestedScrollView,
) -> @JavaLang.CharSequence? {
  self.as_view().tooltip_text()
}

///|
/// Adds a listener which will receive unhandled `KeyEvent`s.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#addOnUnhandledKeyEventListener(android.view.View.OnUnhandledKeyEventListener)>
pub fn[T : @AndroidView.IsView_OnUnhandledKeyEventListener] NestedScrollView::add_on_unhandled_key_event_listener(
  self : NestedScrollView,
  listener : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().add_on_unhandled_key_event_listener(listener)
}

///|
/// Removes a listener which will receive unhandled `KeyEvent`s.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#removeOnUnhandledKeyEventListener(android.view.View.OnUnhandledKeyEventListener)>
pub fn[T : @AndroidView.IsView_OnUnhandledKeyEventListener] NestedScrollView::remove_on_unhandled_key_event_listener(
  self : NestedScrollView,
  listener : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().remove_on_unhandled_key_event_listener(listener)
}

///|
/// Sets whether this view is a credential for Credential Manager purposes.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setIsCredential(boolean)>
pub fn NestedScrollView::set_is_credential(
  self : NestedScrollView,
  is_credential : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_is_credential(is_credential)
}

///|
/// Gets the mode for determining whether this view is a credential.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isCredential()>
pub fn NestedScrollView::is_credential(
  self : NestedScrollView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_credential()
}

///|
/// Set whether this view enables automatic handwriting initiation.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAutoHandwritingEnabled(boolean)>
pub fn NestedScrollView::set_auto_handwriting_enabled(
  self : NestedScrollView,
  enabled : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_auto_handwriting_enabled(enabled)
}

///|
/// Return whether the View allows automatic handwriting initiation.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isAutoHandwritingEnabled()>
pub fn NestedScrollView::is_auto_handwriting_enabled(
  self : NestedScrollView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_auto_handwriting_enabled()
}

///|
/// Collects a `ViewTranslationRequest` which represents the content to be translated in the view.
/// signature: ([ILjava/util/function/Consumer<Landroid/view/translation/ViewTranslationRequest;>;)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#onCreateViewTranslationRequest(int[],%20java.util.function.Consumer)>
pub fn[T : @JavaUtilFunction.IsConsumer] NestedScrollView::on_create_view_translation_request(
  self : NestedScrollView,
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
pub fn[T : @JavaUtilFunction.IsConsumer] NestedScrollView::on_create_virtual_view_translation_requests(
  self : NestedScrollView,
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
pub fn[T : @AndroidViewTranslation.IsViewTranslationCallback] NestedScrollView::set_view_translation_callback(
  self : NestedScrollView,
  callback : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_view_translation_callback(callback)
}

///|
/// Clear the `ViewTranslationCallback` from this view.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#clearViewTranslationCallback()>
pub fn NestedScrollView::clear_view_translation_callback(
  self : NestedScrollView,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().clear_view_translation_callback()
}

///|
/// Returns the `ViewTranslationResponse` associated with this view.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getViewTranslationResponse()>
pub fn NestedScrollView::view_translation_response(
  self : NestedScrollView,
) -> @AndroidViewTranslation.ViewTranslationResponse? raise @JniRuntime.JniError {
  self.as_view().view_translation_response()
}

///|
/// Called when the content from `View#onCreateViewTranslationRequest` had been translated by the TranslationService.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#onViewTranslationResponse(android.view.translation.ViewTranslationResponse)>
pub fn[T : @AndroidViewTranslation.IsViewTranslationResponse] NestedScrollView::on_view_translation_response(
  self : NestedScrollView,
  response : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().on_view_translation_response(response)
}

///|
/// Called when the content from `View#onCreateVirtualViewTranslationRequests` had been translated by the TranslationService.
/// signature: (Landroid/util/LongSparseArray<Landroid/view/translation/ViewTranslationResponse;>;)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#onVirtualViewTranslationResponses(android.util.LongSparseArray)>
pub fn[T : @AndroidUtil.IsLongSparseArray] NestedScrollView::on_virtual_view_translation_responses(
  self : NestedScrollView,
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
] NestedScrollView::generate_display_hash(
  self : NestedScrollView,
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
pub fn NestedScrollView::root_surface_control(
  self : NestedScrollView,
) -> @AndroidView.AttachedSurfaceControl? raise @JniRuntime.JniError {
  self.as_view().root_surface_control()
}

///|
/// Set the current velocity of the View, we only track positive value.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setFrameContentVelocity(float)>
pub fn NestedScrollView::set_frame_content_velocity(
  self : NestedScrollView,
  pixels_per_second : Float,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_frame_content_velocity(pixels_per_second)
}

///|
/// Get the current velocity of the View.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getFrameContentVelocity()>
pub fn NestedScrollView::frame_content_velocity(
  self : NestedScrollView,
) -> Float raise @JniRuntime.JniError {
  self.as_view().frame_content_velocity()
}

///|
/// You can set the preferred frame rate for a View using a positive number or by specifying the preferred frame rate category using constants, including REQUESTED_FRAME_RATE_CATEGORY_NO_PREFERENCE,
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setRequestedFrameRate(float)>
pub fn NestedScrollView::set_requested_frame_rate(
  self : NestedScrollView,
  frame_rate : Float,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_requested_frame_rate(frame_rate)
}

///|
/// Get the current preferred frame rate of the View.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getRequestedFrameRate()>
pub fn NestedScrollView::requested_frame_rate(
  self : NestedScrollView,
) -> Float raise @JniRuntime.JniError {
  self.as_view().requested_frame_rate()
}
