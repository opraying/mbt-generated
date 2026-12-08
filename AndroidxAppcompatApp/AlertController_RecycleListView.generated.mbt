///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertController.RecycleListView>
/// java: androidx.appcompat.app.AlertController$RecycleListView
pub struct AlertController_RecycleListView(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AlertController_RecycleListView with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AlertController_RecycleListView with fn from_jobject(
  obj,
) {
  AlertController_RecycleListView(obj)
}

///|
pub impl @JniRuntime.JavaObject for AlertController_RecycleListView with fn static_class_name() {
  Some(b"androidx/appcompat/app/AlertController$RecycleListView")
}

///|
pub impl Eq for AlertController_RecycleListView with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AlertController_RecycleListView with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AlertController_RecycleListView with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AlertController_RecycleListView with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AlertController_RecycleListView with Eq::{equal, not_equal}

///|
pub extend AlertController_RecycleListView with Hash::{hash_combine, hash}

///|
pub extend AlertController_RecycleListView with Show::{output, to_string}

///|
pub impl @debug.Debug for AlertController_RecycleListView with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AlertController_RecycleListView",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AlertController_RecycleListView with @debug.Debug::{to_repr}

///|
pub(open) trait IsAlertController_RecycleListView {
  fn as_alert_controller_recycle_list_view(Self) -> AlertController_RecycleListView
}

///|
pub impl IsAlertController_RecycleListView for AlertController_RecycleListView with fn as_alert_controller_recycle_list_view(
  self,
) {
  self
}

///|
pub extend AlertController_RecycleListView with IsAlertController_RecycleListView::{
  as_alert_controller_recycle_list_view,
}

///|
pub impl @AndroidGraphicsDrawable.IsDrawable_Callback for AlertController_RecycleListView with fn as_drawable_callback(
  self,
) {
  @AndroidGraphicsDrawable.Drawable_Callback::from_jobject(self.0)
}

///|
pub extend AlertController_RecycleListView with @AndroidGraphicsDrawable.IsDrawable_Callback::{
  as_drawable_callback,
}

///|
pub impl @AndroidText.IsNoCopySpan for AlertController_RecycleListView with fn as_no_copy_span(
  self,
) {
  @AndroidText.NoCopySpan::from_jobject(self.0)
}

///|
pub extend AlertController_RecycleListView with @AndroidText.IsNoCopySpan::{
  as_no_copy_span,
}

///|
pub impl @AndroidText.IsTextWatcher for AlertController_RecycleListView with fn as_text_watcher(
  self,
) {
  @AndroidText.TextWatcher::from_jobject(self.0)
}

///|
pub extend AlertController_RecycleListView with @AndroidText.IsTextWatcher::{
  as_text_watcher,
}

///|
pub impl @AndroidView.IsKeyEvent_Callback for AlertController_RecycleListView with fn as_key_event_callback(
  self,
) {
  @AndroidView.KeyEvent_Callback::from_jobject(self.0)
}

///|
pub extend AlertController_RecycleListView with @AndroidView.IsKeyEvent_Callback::{
  as_key_event_callback,
}

///|
pub impl @AndroidView.IsView for AlertController_RecycleListView with fn as_view(
  self,
) {
  @AndroidView.View::from_jobject(self.0)
}

///|
pub extend AlertController_RecycleListView with @AndroidView.IsView::{as_view}

///|
pub impl @AndroidView.IsViewGroup for AlertController_RecycleListView with fn as_view_group(
  self,
) {
  @AndroidView.ViewGroup::from_jobject(self.0)
}

///|
pub extend AlertController_RecycleListView with @AndroidView.IsViewGroup::{
  as_view_group,
}

///|
pub impl @AndroidView.IsViewManager for AlertController_RecycleListView with fn as_view_manager(
  self,
) {
  @AndroidView.ViewManager::from_jobject(self.0)
}

///|
pub extend AlertController_RecycleListView with @AndroidView.IsViewManager::{
  as_view_manager,
}

///|
pub impl @AndroidView.IsViewParent for AlertController_RecycleListView with fn as_view_parent(
  self,
) {
  @AndroidView.ViewParent::from_jobject(self.0)
}

///|
pub extend AlertController_RecycleListView with @AndroidView.IsViewParent::{
  as_view_parent,
}

///|
pub impl @AndroidView.IsViewTreeObserver_OnGlobalLayoutListener for AlertController_RecycleListView with fn as_view_tree_observer_on_global_layout_listener(
  self,
) {
  @AndroidView.ViewTreeObserver_OnGlobalLayoutListener::from_jobject(self.0)
}

///|
pub extend AlertController_RecycleListView with @AndroidView.IsViewTreeObserver_OnGlobalLayoutListener::{
  as_view_tree_observer_on_global_layout_listener,
}

///|
pub impl @AndroidView.IsViewTreeObserver_OnTouchModeChangeListener for AlertController_RecycleListView with fn as_view_tree_observer_on_touch_mode_change_listener(
  self,
) {
  @AndroidView.ViewTreeObserver_OnTouchModeChangeListener::from_jobject(self.0)
}

///|
pub extend AlertController_RecycleListView with @AndroidView.IsViewTreeObserver_OnTouchModeChangeListener::{
  as_view_tree_observer_on_touch_mode_change_listener,
}

///|
pub impl @AndroidViewAccessibility.IsAccessibilityEventSource for AlertController_RecycleListView with fn as_accessibility_event_source(
  self,
) {
  @AndroidViewAccessibility.AccessibilityEventSource::from_jobject(self.0)
}

///|
pub extend AlertController_RecycleListView with @AndroidViewAccessibility.IsAccessibilityEventSource::{
  as_accessibility_event_source,
}

///|
pub impl @AndroidWidget.IsAbsListView for AlertController_RecycleListView with fn as_abs_list_view(
  self,
) {
  @AndroidWidget.AbsListView::from_jobject(self.0)
}

///|
pub extend AlertController_RecycleListView with @AndroidWidget.IsAbsListView::{
  as_abs_list_view,
}

///|
pub impl @AndroidWidget.IsAdapterView for AlertController_RecycleListView with fn as_adapter_view(
  self,
) {
  @AndroidWidget.AdapterView::from_jobject(self.0)
}

///|
pub extend AlertController_RecycleListView with @AndroidWidget.IsAdapterView::{
  as_adapter_view,
}

///|
pub impl @AndroidWidget.IsFilter_FilterListener for AlertController_RecycleListView with fn as_filter_filter_listener(
  self,
) {
  @AndroidWidget.Filter_FilterListener::from_jobject(self.0)
}

///|
pub extend AlertController_RecycleListView with @AndroidWidget.IsFilter_FilterListener::{
  as_filter_filter_listener,
}

///|
pub impl @AndroidWidget.IsListView for AlertController_RecycleListView with fn as_list_view(
  self,
) {
  @AndroidWidget.ListView::from_jobject(self.0)
}

///|
pub extend AlertController_RecycleListView with @AndroidWidget.IsListView::{
  as_list_view,
}

///|
pub impl @JavaLang.IsObject for AlertController_RecycleListView with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AlertController_RecycleListView with @JavaLang.IsObject::{as_object}

///|
let m_alert_controller_recycle_list_view__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AlertController$RecycleListView", b"<init>", b"(Landroid/content/Context;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertController.RecycleListView#RecycleListView(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] AlertController_RecycleListView::new(
  context : T,
) -> AlertController_RecycleListView {
  let made = m_alert_controller_recycle_list_view__new.invoke_new_obj(
    context.as_context().as_jobject(),
  )
  match made {
    Some(obj) => AlertController_RecycleListView::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AlertController_RecycleListView::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_alert_controller_recycle_list_view__new_attribute_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AlertController$RecycleListView", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertController.RecycleListView#RecycleListView(android.content.Context,%20android.util.AttributeSet)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] AlertController_RecycleListView::new_attribute_set(
  context : T0,
  attrs : T1,
) -> AlertController_RecycleListView {
  let args = m_alert_controller_recycle_list_view__new_attribute_set.borrow_args(
    2,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = attrs.as_attribute_set().as_jobject()
  args.set_obj(1, held1)
  let made = m_alert_controller_recycle_list_view__new_attribute_set.invoke_new(
    args,
  )
  m_alert_controller_recycle_list_view__new_attribute_set.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => AlertController_RecycleListView::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AlertController_RecycleListView::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_alert_controller_recycle_list_view__set_has_decor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AlertController$RecycleListView", b"setHasDecor", b"(ZZ)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertController.RecycleListView#setHasDecor(boolean,%20boolean)>
pub fn AlertController_RecycleListView::set_has_decor(
  self : AlertController_RecycleListView,
  has_title : Bool,
  has_buttons : Bool,
) -> Unit {
  let args = m_alert_controller_recycle_list_view__set_has_decor.borrow_args(2)
  args.set_bool(0, has_title)
  args.set_bool(1, has_buttons)
  m_alert_controller_recycle_list_view__set_has_decor.invoke_void(self.0, args)
  m_alert_controller_recycle_list_view__set_has_decor.release_args()
}

///|
pub fn[T : @JniRuntime.JavaObject] AlertController_RecycleListView::cast(
  obj : T,
) -> AlertController_RecycleListView? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/ListView#getMaxScrollAmount()>
pub fn AlertController_RecycleListView::max_scroll_amount(
  self : AlertController_RecycleListView,
) -> Int32 {
  self.as_list_view().max_scroll_amount()
}

///|
/// Add a fixed view to appear at the top of the list.
/// Docs: <https://developer.android.com/reference/android/widget/ListView#addHeaderView(android.view.View,%20java.lang.Object,%20boolean)>
pub fn[T0 : @AndroidView.IsView, T1 : @JavaLang.IsObject] AlertController_RecycleListView::add_header_view_object_bool(
  self : AlertController_RecycleListView,
  v : T0,
  data : T1,
  is_selectable : Bool,
) -> Unit {
  self.as_list_view().add_header_view_object_bool(v, data, is_selectable)
}

///|
/// Add a fixed view to appear at the top of the list.
/// Docs: <https://developer.android.com/reference/android/widget/ListView#addHeaderView(android.view.View)>
pub fn[T : @AndroidView.IsView] AlertController_RecycleListView::add_header_view(
  self : AlertController_RecycleListView,
  v : T,
) -> Unit {
  self.as_list_view().add_header_view(v)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/ListView#getHeaderViewsCount()>
pub fn AlertController_RecycleListView::header_views_count(
  self : AlertController_RecycleListView,
) -> Int32 {
  self.as_list_view().header_views_count()
}

///|
/// Removes a previously-added header view.
/// Docs: <https://developer.android.com/reference/android/widget/ListView#removeHeaderView(android.view.View)>
pub fn[T : @AndroidView.IsView] AlertController_RecycleListView::remove_header_view(
  self : AlertController_RecycleListView,
  v : T,
) -> Bool {
  self.as_list_view().remove_header_view(v)
}

///|
/// Add a fixed view to appear at the bottom of the list.
/// Docs: <https://developer.android.com/reference/android/widget/ListView#addFooterView(android.view.View,%20java.lang.Object,%20boolean)>
pub fn[T0 : @AndroidView.IsView, T1 : @JavaLang.IsObject] AlertController_RecycleListView::add_footer_view_object_bool(
  self : AlertController_RecycleListView,
  v : T0,
  data : T1,
  is_selectable : Bool,
) -> Unit {
  self.as_list_view().add_footer_view_object_bool(v, data, is_selectable)
}

///|
/// Add a fixed view to appear at the bottom of the list.
/// Docs: <https://developer.android.com/reference/android/widget/ListView#addFooterView(android.view.View)>
pub fn[T : @AndroidView.IsView] AlertController_RecycleListView::add_footer_view(
  self : AlertController_RecycleListView,
  v : T,
) -> Unit {
  self.as_list_view().add_footer_view(v)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/ListView#getFooterViewsCount()>
pub fn AlertController_RecycleListView::footer_views_count(
  self : AlertController_RecycleListView,
) -> Int32 {
  self.as_list_view().footer_views_count()
}

///|
/// Removes a previously-added footer view.
/// Docs: <https://developer.android.com/reference/android/widget/ListView#removeFooterView(android.view.View)>
pub fn[T : @AndroidView.IsView] AlertController_RecycleListView::remove_footer_view(
  self : AlertController_RecycleListView,
  v : T,
) -> Bool {
  self.as_list_view().remove_footer_view(v)
}

///|
/// Returns the adapter currently in use in this ListView.
/// Docs: <https://developer.android.com/reference/android/widget/ListView#getAdapter()>
pub fn AlertController_RecycleListView::adapter(
  self : AlertController_RecycleListView,
) -> @AndroidWidget.ListAdapter? {
  self.as_list_view().adapter()
}

///|
/// Sets up this AbsListView to use a remote views adapter which connects to a RemoteViewsService through the specified intent.
/// Docs: <https://developer.android.com/reference/android/widget/ListView#setRemoteViewsAdapter(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] AlertController_RecycleListView::set_remote_views_adapter(
  self : AlertController_RecycleListView,
  intent : T,
) -> Unit {
  self.as_list_view().set_remote_views_adapter(intent)
}

///|
/// Sets the data behind this ListView.
/// Docs: <https://developer.android.com/reference/android/widget/ListView#setAdapter(android.widget.ListAdapter)>
pub fn[T : @AndroidWidget.IsListAdapter] AlertController_RecycleListView::set_adapter(
  self : AlertController_RecycleListView,
  adapter : T,
) -> Unit {
  self.as_list_view().set_adapter(adapter)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/ListView#requestChildRectangleOnScreen(android.view.View,%20android.graphics.Rect,%20boolean)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidGraphics.IsRect] AlertController_RecycleListView::request_child_rectangle_on_screen(
  self : AlertController_RecycleListView,
  child : T0,
  rect : T1,
  immediate : Bool,
) -> Bool {
  self.as_list_view().request_child_rectangle_on_screen(child, rect, immediate)
}

///|
/// Smoothly scroll to the specified adapter position.
/// Docs: <https://developer.android.com/reference/android/widget/ListView#smoothScrollToPosition(int)>
pub fn AlertController_RecycleListView::smooth_scroll_to_position(
  self : AlertController_RecycleListView,
  position : Int32,
) -> Unit {
  self.as_list_view().smooth_scroll_to_position(position)
}

///|
/// Smoothly scroll to the specified adapter position offset.
/// Docs: <https://developer.android.com/reference/android/widget/ListView#smoothScrollByOffset(int)>
pub fn AlertController_RecycleListView::smooth_scroll_by_offset(
  self : AlertController_RecycleListView,
  offset : Int32,
) -> Unit {
  self.as_list_view().smooth_scroll_by_offset(offset)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/ListView#onDetachedFromWindow()>
pub fn AlertController_RecycleListView::on_detached_from_window(
  self : AlertController_RecycleListView,
) -> Unit {
  self.as_list_view().on_detached_from_window()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/ListView#onSizeChanged(int,%20int,%20int,%20int)>
pub fn AlertController_RecycleListView::on_size_changed(
  self : AlertController_RecycleListView,
  w : Int32,
  h : Int32,
  oldw : Int32,
  oldh : Int32,
) -> Unit {
  self.as_list_view().on_size_changed(w, h, oldw, oldh)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/ListView#onMeasure(int,%20int)>
pub fn AlertController_RecycleListView::on_measure(
  self : AlertController_RecycleListView,
  width_measure_spec : Int32,
  height_measure_spec : Int32,
) -> Unit {
  self.as_list_view().on_measure(width_measure_spec, height_measure_spec)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/ListView#layoutChildren()>
pub fn AlertController_RecycleListView::layout_children(
  self : AlertController_RecycleListView,
) -> Unit {
  self.as_list_view().layout_children()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/ListView#canAnimate()>
pub fn AlertController_RecycleListView::can_animate(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_list_view().can_animate()
}

///|
/// Sets the currently selected item.
/// Docs: <https://developer.android.com/reference/android/widget/ListView#setSelection(int)>
pub fn AlertController_RecycleListView::set_selection(
  self : AlertController_RecycleListView,
  position : Int32,
) -> Unit {
  self.as_list_view().set_selection(position)
}

///|
/// setSelectionAfterHeaderView set the selection to be the first list item after the header views.
/// Docs: <https://developer.android.com/reference/android/widget/ListView#setSelectionAfterHeaderView()>
pub fn AlertController_RecycleListView::set_selection_after_header_view(
  self : AlertController_RecycleListView,
) -> Unit {
  self.as_list_view().set_selection_after_header_view()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/ListView#dispatchKeyEvent(android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] AlertController_RecycleListView::dispatch_key_event(
  self : AlertController_RecycleListView,
  event : T,
) -> Bool {
  self.as_list_view().dispatch_key_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/ListView#onKeyDown(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] AlertController_RecycleListView::on_key_down(
  self : AlertController_RecycleListView,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_list_view().on_key_down(key_code, event)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/ListView#onKeyMultiple(int,%20int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] AlertController_RecycleListView::on_key_multiple(
  self : AlertController_RecycleListView,
  key_code : Int32,
  repeat_count : Int32,
  event : T,
) -> Bool {
  self.as_list_view().on_key_multiple(key_code, repeat_count, event)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/ListView#onKeyUp(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] AlertController_RecycleListView::on_key_up(
  self : AlertController_RecycleListView,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_list_view().on_key_up(key_code, event)
}

///|
/// Indicates that the views created by the ListAdapter can contain focusable items.
/// Docs: <https://developer.android.com/reference/android/widget/ListView#setItemsCanFocus(boolean)>
pub fn AlertController_RecycleListView::set_items_can_focus(
  self : AlertController_RecycleListView,
  items_can_focus : Bool,
) -> Unit {
  self.as_list_view().set_items_can_focus(items_can_focus)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/ListView#getItemsCanFocus()>
pub fn AlertController_RecycleListView::items_can_focus(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_list_view().items_can_focus()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/ListView#isOpaque()>
pub fn AlertController_RecycleListView::is_opaque(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_list_view().is_opaque()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/ListView#setCacheColorHint(int)>
pub fn AlertController_RecycleListView::set_cache_color_hint(
  self : AlertController_RecycleListView,
  color : Int32,
) -> Unit {
  self.as_list_view().set_cache_color_hint(color)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/ListView#dispatchDraw(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] AlertController_RecycleListView::dispatch_draw(
  self : AlertController_RecycleListView,
  canvas : T,
) -> Unit {
  self.as_list_view().dispatch_draw(canvas)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/ListView#drawChild(android.graphics.Canvas,%20android.view.View,%20long)>
pub fn[T0 : @AndroidGraphics.IsCanvas, T1 : @AndroidView.IsView] AlertController_RecycleListView::draw_child(
  self : AlertController_RecycleListView,
  canvas : T0,
  child : T1,
  drawing_time : Int64,
) -> Bool {
  self.as_list_view().draw_child(canvas, child, drawing_time)
}

///|
/// Returns the drawable that will be drawn between each item in the list.
/// Docs: <https://developer.android.com/reference/android/widget/ListView#getDivider()>
pub fn AlertController_RecycleListView::divider(
  self : AlertController_RecycleListView,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_list_view().divider()
}

///|
/// Sets the drawable that will be drawn between each item in the list.
/// Docs: <https://developer.android.com/reference/android/widget/ListView#setDivider(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] AlertController_RecycleListView::set_divider(
  self : AlertController_RecycleListView,
  divider : T?,
) -> Unit {
  self.as_list_view().set_divider(divider)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/ListView#getDividerHeight()>
pub fn AlertController_RecycleListView::divider_height(
  self : AlertController_RecycleListView,
) -> Int32 {
  self.as_list_view().divider_height()
}

///|
/// Sets the height of the divider that will be drawn between each item in the list.
/// Docs: <https://developer.android.com/reference/android/widget/ListView#setDividerHeight(int)>
pub fn AlertController_RecycleListView::set_divider_height(
  self : AlertController_RecycleListView,
  height : Int32,
) -> Unit {
  self.as_list_view().set_divider_height(height)
}

///|
/// Enables or disables the drawing of the divider for header views.
/// Docs: <https://developer.android.com/reference/android/widget/ListView#setHeaderDividersEnabled(boolean)>
pub fn AlertController_RecycleListView::set_header_dividers_enabled(
  self : AlertController_RecycleListView,
  header_dividers_enabled : Bool,
) -> Unit {
  self.as_list_view().set_header_dividers_enabled(header_dividers_enabled)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/ListView#areHeaderDividersEnabled()>
pub fn AlertController_RecycleListView::are_header_dividers_enabled(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_list_view().are_header_dividers_enabled()
}

///|
/// Enables or disables the drawing of the divider for footer views.
/// Docs: <https://developer.android.com/reference/android/widget/ListView#setFooterDividersEnabled(boolean)>
pub fn AlertController_RecycleListView::set_footer_dividers_enabled(
  self : AlertController_RecycleListView,
  footer_dividers_enabled : Bool,
) -> Unit {
  self.as_list_view().set_footer_dividers_enabled(footer_dividers_enabled)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/ListView#areFooterDividersEnabled()>
pub fn AlertController_RecycleListView::are_footer_dividers_enabled(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_list_view().are_footer_dividers_enabled()
}

///|
/// Sets the drawable that will be drawn above all other list content.
/// Docs: <https://developer.android.com/reference/android/widget/ListView#setOverscrollHeader(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] AlertController_RecycleListView::set_overscroll_header(
  self : AlertController_RecycleListView,
  header : T,
) -> Unit {
  self.as_list_view().set_overscroll_header(header)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/ListView#getOverscrollHeader()>
pub fn AlertController_RecycleListView::overscroll_header(
  self : AlertController_RecycleListView,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_list_view().overscroll_header()
}

///|
/// Sets the drawable that will be drawn below all other list content.
/// Docs: <https://developer.android.com/reference/android/widget/ListView#setOverscrollFooter(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] AlertController_RecycleListView::set_overscroll_footer(
  self : AlertController_RecycleListView,
  footer : T,
) -> Unit {
  self.as_list_view().set_overscroll_footer(footer)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/ListView#getOverscrollFooter()>
pub fn AlertController_RecycleListView::overscroll_footer(
  self : AlertController_RecycleListView,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_list_view().overscroll_footer()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/ListView#onFocusChanged(boolean,%20int,%20android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] AlertController_RecycleListView::on_focus_changed(
  self : AlertController_RecycleListView,
  gain_focus : Bool,
  direction : Int32,
  previously_focused_rect : T,
) -> Unit {
  self
  .as_list_view()
  .on_focus_changed(gain_focus, direction, previously_focused_rect)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/ListView#onFinishInflate()>
pub fn AlertController_RecycleListView::on_finish_inflate(
  self : AlertController_RecycleListView,
) -> Unit {
  self.as_list_view().on_finish_inflate()
}

///|
/// Returns the set of checked items ids.
/// Docs: <https://developer.android.com/reference/android/widget/ListView#getCheckItemIds()>
pub fn AlertController_RecycleListView::check_item_ids(
  self : AlertController_RecycleListView,
) -> @JniRuntime.JLongArray? {
  self.as_list_view().check_item_ids()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/ListView#getAccessibilityClassName()>
pub fn AlertController_RecycleListView::accessibility_class_name(
  self : AlertController_RecycleListView,
) -> @JavaLang.CharSequence? {
  self.as_list_view().accessibility_class_name()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/ListView#onInitializeAccessibilityNodeInfoForItem(android.view.View,%20int,%20android.view.accessibility.AccessibilityNodeInfo)>
pub fn[
  T0 : @AndroidView.IsView,
  T2 : @AndroidViewAccessibility.IsAccessibilityNodeInfo,
] AlertController_RecycleListView::on_initialize_accessibility_node_info_for_item(
  self : AlertController_RecycleListView,
  view : T0,
  position : Int32,
  info : T2,
) -> Unit {
  self
  .as_list_view()
  .on_initialize_accessibility_node_info_for_item(view, position, info)
}

///|
/// Returns the number of items currently selected.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#getCheckedItemCount()>
pub fn AlertController_RecycleListView::checked_item_count(
  self : AlertController_RecycleListView,
) -> Int32 {
  self.as_abs_list_view().checked_item_count()
}

///|
/// Returns the checked state of the specified position.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#isItemChecked(int)>
pub fn AlertController_RecycleListView::is_item_checked(
  self : AlertController_RecycleListView,
  position : Int32,
) -> Bool {
  self.as_abs_list_view().is_item_checked(position)
}

///|
/// Returns the currently checked item.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#getCheckedItemPosition()>
pub fn AlertController_RecycleListView::checked_item_position(
  self : AlertController_RecycleListView,
) -> Int32 {
  self.as_abs_list_view().checked_item_position()
}

///|
/// Returns the set of checked items in the list.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#getCheckedItemPositions()>
pub fn AlertController_RecycleListView::checked_item_positions(
  self : AlertController_RecycleListView,
) -> @AndroidUtil.SparseBooleanArray? {
  self.as_abs_list_view().checked_item_positions()
}

///|
/// Returns the set of checked items ids.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#getCheckedItemIds()>
pub fn AlertController_RecycleListView::checked_item_ids(
  self : AlertController_RecycleListView,
) -> @JniRuntime.JLongArray? {
  self.as_abs_list_view().checked_item_ids()
}

///|
/// Clear any choices previously set
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#clearChoices()>
pub fn AlertController_RecycleListView::clear_choices(
  self : AlertController_RecycleListView,
) -> Unit {
  self.as_abs_list_view().clear_choices()
}

///|
/// Sets the checked state of the specified position.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#setItemChecked(int,%20boolean)>
pub fn AlertController_RecycleListView::set_item_checked(
  self : AlertController_RecycleListView,
  position : Int32,
  value : Bool,
) -> Unit {
  self.as_abs_list_view().set_item_checked(position, value)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#performItemClick(android.view.View,%20int,%20long)>
pub fn[T : @AndroidView.IsView] AlertController_RecycleListView::perform_item_click(
  self : AlertController_RecycleListView,
  view : T,
  position : Int32,
  id : Int64,
) -> Bool {
  self.as_abs_list_view().perform_item_click(view, position, id)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#getChoiceMode()>
pub fn AlertController_RecycleListView::choice_mode(
  self : AlertController_RecycleListView,
) -> Int32 {
  self.as_abs_list_view().choice_mode()
}

///|
/// Defines the choice behavior for the List.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#setChoiceMode(int)>
pub fn AlertController_RecycleListView::set_choice_mode(
  self : AlertController_RecycleListView,
  choice_mode : Int32,
) -> Unit {
  self.as_abs_list_view().set_choice_mode(choice_mode)
}

///|
/// Set a `MultiChoiceModeListener` that will manage the lifecycle of the selection `ActionMode`.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#setMultiChoiceModeListener(android.widget.AbsListView.MultiChoiceModeListener)>
pub fn[T : @AndroidWidget.IsAbsListView_MultiChoiceModeListener] AlertController_RecycleListView::set_multi_choice_mode_listener(
  self : AlertController_RecycleListView,
  listener : T,
) -> Unit {
  self.as_abs_list_view().set_multi_choice_mode_listener(listener)
}

///|
/// Specifies whether fast scrolling is enabled or disabled.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#setFastScrollEnabled(boolean)>
pub fn AlertController_RecycleListView::set_fast_scroll_enabled(
  self : AlertController_RecycleListView,
  enabled : Bool,
) -> Unit {
  self.as_abs_list_view().set_fast_scroll_enabled(enabled)
}

///|
/// Specifies the style of the fast scroller decorations.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#setFastScrollStyle(int)>
pub fn AlertController_RecycleListView::set_fast_scroll_style(
  self : AlertController_RecycleListView,
  style_res_id : Int32,
) -> Unit {
  self.as_abs_list_view().set_fast_scroll_style(style_res_id)
}

///|
/// Set whether or not the fast scroller should always be shown in place of the standard scroll bars.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#setFastScrollAlwaysVisible(boolean)>
pub fn AlertController_RecycleListView::set_fast_scroll_always_visible(
  self : AlertController_RecycleListView,
  always_show : Bool,
) -> Unit {
  self.as_abs_list_view().set_fast_scroll_always_visible(always_show)
}

///|
/// Returns true if the fast scroller is set to always show on this view.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#isFastScrollAlwaysVisible()>
pub fn AlertController_RecycleListView::is_fast_scroll_always_visible(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_abs_list_view().is_fast_scroll_always_visible()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#getVerticalScrollbarWidth()>
pub fn AlertController_RecycleListView::vertical_scrollbar_width(
  self : AlertController_RecycleListView,
) -> Int32 {
  self.as_abs_list_view().vertical_scrollbar_width()
}

///|
/// Returns true if the fast scroller is enabled.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#isFastScrollEnabled()>
pub fn AlertController_RecycleListView::is_fast_scroll_enabled(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_abs_list_view().is_fast_scroll_enabled()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#setVerticalScrollbarPosition(int)>
pub fn AlertController_RecycleListView::set_vertical_scrollbar_position(
  self : AlertController_RecycleListView,
  position : Int32,
) -> Unit {
  self.as_abs_list_view().set_vertical_scrollbar_position(position)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#setScrollBarStyle(int)>
pub fn AlertController_RecycleListView::set_scroll_bar_style(
  self : AlertController_RecycleListView,
  style : Int32,
) -> Unit {
  self.as_abs_list_view().set_scroll_bar_style(style)
}

///|
/// When smooth scrollbar is enabled, the position and size of the scrollbar thumb is computed based on the number of visible pixels in the visible items.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#setSmoothScrollbarEnabled(boolean)>
pub fn AlertController_RecycleListView::set_smooth_scrollbar_enabled(
  self : AlertController_RecycleListView,
  enabled : Bool,
) -> Unit {
  self.as_abs_list_view().set_smooth_scrollbar_enabled(enabled)
}

///|
/// Returns the current state of the fast scroll feature.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#isSmoothScrollbarEnabled()>
pub fn AlertController_RecycleListView::is_smooth_scrollbar_enabled(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_abs_list_view().is_smooth_scrollbar_enabled()
}

///|
/// Set the listener that will receive notifications every time the list scrolls.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#setOnScrollListener(android.widget.AbsListView.OnScrollListener)>
pub fn[T : @AndroidWidget.IsAbsListView_OnScrollListener] AlertController_RecycleListView::set_on_scroll_listener(
  self : AlertController_RecycleListView,
  l : T,
) -> Unit {
  self.as_abs_list_view().set_on_scroll_listener(l)
}

///|
/// Indicates whether the children's drawing cache is used during a scroll.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#isScrollingCacheEnabled()>
pub fn AlertController_RecycleListView::is_scrolling_cache_enabled(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_abs_list_view().is_scrolling_cache_enabled()
}

///|
/// Enables or disables the children's drawing cache during a scroll.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#setScrollingCacheEnabled(boolean)>
pub fn AlertController_RecycleListView::set_scrolling_cache_enabled(
  self : AlertController_RecycleListView,
  enabled : Bool,
) -> Unit {
  self.as_abs_list_view().set_scrolling_cache_enabled(enabled)
}

///|
/// Enables or disables the type filter window.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#setTextFilterEnabled(boolean)>
pub fn AlertController_RecycleListView::set_text_filter_enabled(
  self : AlertController_RecycleListView,
  text_filter_enabled : Bool,
) -> Unit {
  self.as_abs_list_view().set_text_filter_enabled(text_filter_enabled)
}

///|
/// Indicates whether type filtering is enabled for this view
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#isTextFilterEnabled()>
pub fn AlertController_RecycleListView::is_text_filter_enabled(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_abs_list_view().is_text_filter_enabled()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#getFocusedRect(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] AlertController_RecycleListView::get_focused_rect(
  self : AlertController_RecycleListView,
  r : T,
) -> Unit {
  self.as_abs_list_view().get_focused_rect(r)
}

///|
/// Indicates whether the content of this view is pinned to, or stacked from, the bottom edge.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#isStackFromBottom()>
pub fn AlertController_RecycleListView::is_stack_from_bottom(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_abs_list_view().is_stack_from_bottom()
}

///|
/// When stack from bottom is set to true, the list fills its content starting from the bottom of the view.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#setStackFromBottom(boolean)>
pub fn AlertController_RecycleListView::set_stack_from_bottom(
  self : AlertController_RecycleListView,
  stack_from_bottom : Bool,
) -> Unit {
  self.as_abs_list_view().set_stack_from_bottom(stack_from_bottom)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#onSaveInstanceState()>
pub fn AlertController_RecycleListView::on_save_instance_state(
  self : AlertController_RecycleListView,
) -> @AndroidOs.Parcelable? {
  self.as_abs_list_view().on_save_instance_state()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#onRestoreInstanceState(android.os.Parcelable)>
pub fn[T : @AndroidOs.IsParcelable] AlertController_RecycleListView::on_restore_instance_state(
  self : AlertController_RecycleListView,
  state : T,
) -> Unit {
  self.as_abs_list_view().on_restore_instance_state(state)
}

///|
/// Sets the initial value for the text filter.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#setFilterText(java.lang.String)>
pub fn AlertController_RecycleListView::set_filter_text(
  self : AlertController_RecycleListView,
  filter_text : String,
) -> Unit {
  self.as_abs_list_view().set_filter_text(filter_text)
}

///|
/// Returns the list's text filter, if available.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#getTextFilter()>
pub fn AlertController_RecycleListView::text_filter(
  self : AlertController_RecycleListView,
) -> @JavaLang.CharSequence? {
  self.as_abs_list_view().text_filter()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#requestLayout()>
pub fn AlertController_RecycleListView::request_layout(
  self : AlertController_RecycleListView,
) -> Unit {
  self.as_abs_list_view().request_layout()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#computeVerticalScrollExtent()>
pub fn AlertController_RecycleListView::compute_vertical_scroll_extent(
  self : AlertController_RecycleListView,
) -> Int32 {
  self.as_abs_list_view().compute_vertical_scroll_extent()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#computeVerticalScrollOffset()>
pub fn AlertController_RecycleListView::compute_vertical_scroll_offset(
  self : AlertController_RecycleListView,
) -> Int32 {
  self.as_abs_list_view().compute_vertical_scroll_offset()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#computeVerticalScrollRange()>
pub fn AlertController_RecycleListView::compute_vertical_scroll_range(
  self : AlertController_RecycleListView,
) -> Int32 {
  self.as_abs_list_view().compute_vertical_scroll_range()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#getTopFadingEdgeStrength()>
pub fn AlertController_RecycleListView::top_fading_edge_strength(
  self : AlertController_RecycleListView,
) -> Float {
  self.as_abs_list_view().top_fading_edge_strength()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#getBottomFadingEdgeStrength()>
pub fn AlertController_RecycleListView::bottom_fading_edge_strength(
  self : AlertController_RecycleListView,
) -> Float {
  self.as_abs_list_view().bottom_fading_edge_strength()
}

///|
/// Subclasses should NOT override this method but `#layoutChildren()` instead.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#onLayout(boolean,%20int,%20int,%20int,%20int)>
pub fn AlertController_RecycleListView::on_layout(
  self : AlertController_RecycleListView,
  changed : Bool,
  l : Int32,
  t : Int32,
  r : Int32,
  b : Int32,
) -> Unit {
  self.as_abs_list_view().on_layout(changed, l, t, r, b)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#getSelectedView()>
pub fn AlertController_RecycleListView::selected_view(
  self : AlertController_RecycleListView,
) -> @AndroidView.View? {
  self.as_abs_list_view().selected_view()
}

///|
/// List padding is the maximum of the normal view's padding and the padding of the selector.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#getListPaddingTop()>
pub fn AlertController_RecycleListView::list_padding_top(
  self : AlertController_RecycleListView,
) -> Int32 {
  self.as_abs_list_view().list_padding_top()
}

///|
/// List padding is the maximum of the normal view's padding and the padding of the selector.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#getListPaddingBottom()>
pub fn AlertController_RecycleListView::list_padding_bottom(
  self : AlertController_RecycleListView,
) -> Int32 {
  self.as_abs_list_view().list_padding_bottom()
}

///|
/// List padding is the maximum of the normal view's padding and the padding of the selector.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#getListPaddingLeft()>
pub fn AlertController_RecycleListView::list_padding_left(
  self : AlertController_RecycleListView,
) -> Int32 {
  self.as_abs_list_view().list_padding_left()
}

///|
/// List padding is the maximum of the normal view's padding and the padding of the selector.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#getListPaddingRight()>
pub fn AlertController_RecycleListView::list_padding_right(
  self : AlertController_RecycleListView,
) -> Int32 {
  self.as_abs_list_view().list_padding_right()
}

///|
/// Returns whether the selected child view (from the adapter's getView) is enabled.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#isSelectedChildViewEnabled()>
pub fn AlertController_RecycleListView::is_selected_child_view_enabled(
  self : AlertController_RecycleListView,
) -> Bool raise @JniRuntime.JniError {
  self.as_abs_list_view().is_selected_child_view_enabled()
}

///|
/// Set whether the selected child view (from the adapter's getView) is enabled.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#setSelectedChildViewEnabled(boolean)>
pub fn AlertController_RecycleListView::set_selected_child_view_enabled(
  self : AlertController_RecycleListView,
  selected_child_view_enabled : Bool,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_abs_list_view()
  .set_selected_child_view_enabled(selected_child_view_enabled)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#isPaddingOffsetRequired()>
pub fn AlertController_RecycleListView::is_padding_offset_required(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_abs_list_view().is_padding_offset_required()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#getLeftPaddingOffset()>
pub fn AlertController_RecycleListView::left_padding_offset(
  self : AlertController_RecycleListView,
) -> Int32 {
  self.as_abs_list_view().left_padding_offset()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#getTopPaddingOffset()>
pub fn AlertController_RecycleListView::top_padding_offset(
  self : AlertController_RecycleListView,
) -> Int32 {
  self.as_abs_list_view().top_padding_offset()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#getRightPaddingOffset()>
pub fn AlertController_RecycleListView::right_padding_offset(
  self : AlertController_RecycleListView,
) -> Int32 {
  self.as_abs_list_view().right_padding_offset()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#getBottomPaddingOffset()>
pub fn AlertController_RecycleListView::bottom_padding_offset(
  self : AlertController_RecycleListView,
) -> Int32 {
  self.as_abs_list_view().bottom_padding_offset()
}

///|
/// Controls whether the selection highlight drawable should be drawn on top of the item or behind it.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#setDrawSelectorOnTop(boolean)>
pub fn AlertController_RecycleListView::set_draw_selector_on_top(
  self : AlertController_RecycleListView,
  on_top : Bool,
) -> Unit {
  self.as_abs_list_view().set_draw_selector_on_top(on_top)
}

///|
/// Returns whether the selection highlight drawable should be drawn on top of the item or behind it.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#isDrawSelectorOnTop()>
pub fn AlertController_RecycleListView::is_draw_selector_on_top(
  self : AlertController_RecycleListView,
) -> Bool raise @JniRuntime.JniError {
  self.as_abs_list_view().is_draw_selector_on_top()
}

///|
/// Set a Drawable that should be used to highlight the currently selected item.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#setSelector(int)>
pub fn AlertController_RecycleListView::set_selector_int(
  self : AlertController_RecycleListView,
  res_id : Int32,
) -> Unit {
  self.as_abs_list_view().set_selector_int(res_id)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#setSelector(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] AlertController_RecycleListView::set_selector(
  self : AlertController_RecycleListView,
  sel : T,
) -> Unit {
  self.as_abs_list_view().set_selector(sel)
}

///|
/// Returns the selector `android.graphics.drawable.Drawable` that is used to draw the selection in the list.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#getSelector()>
pub fn AlertController_RecycleListView::selector(
  self : AlertController_RecycleListView,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_abs_list_view().selector()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#setScrollIndicators(android.view.View,%20android.view.View)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsView] AlertController_RecycleListView::set_scroll_indicators(
  self : AlertController_RecycleListView,
  up : T0,
  down : T1,
) -> Unit {
  self.as_abs_list_view().set_scroll_indicators(up, down)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#drawableStateChanged()>
pub fn AlertController_RecycleListView::drawable_state_changed(
  self : AlertController_RecycleListView,
) -> Unit {
  self.as_abs_list_view().drawable_state_changed()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#verifyDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] AlertController_RecycleListView::verify_drawable(
  self : AlertController_RecycleListView,
  dr : T,
) -> Bool {
  self.as_abs_list_view().verify_drawable(dr)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#jumpDrawablesToCurrentState()>
pub fn AlertController_RecycleListView::jump_drawables_to_current_state(
  self : AlertController_RecycleListView,
) -> Unit {
  self.as_abs_list_view().jump_drawables_to_current_state()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#onAttachedToWindow()>
pub fn AlertController_RecycleListView::on_attached_to_window(
  self : AlertController_RecycleListView,
) -> Unit {
  self.as_abs_list_view().on_attached_to_window()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#onWindowFocusChanged(boolean)>
pub fn AlertController_RecycleListView::on_window_focus_changed(
  self : AlertController_RecycleListView,
  has_window_focus : Bool,
) -> Unit {
  self.as_abs_list_view().on_window_focus_changed(has_window_focus)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#onRtlPropertiesChanged(int)>
pub fn AlertController_RecycleListView::on_rtl_properties_changed(
  self : AlertController_RecycleListView,
  layout_direction : Int32,
) -> Unit {
  self.as_abs_list_view().on_rtl_properties_changed(layout_direction)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#onCancelPendingInputEvents()>
pub fn AlertController_RecycleListView::on_cancel_pending_input_events(
  self : AlertController_RecycleListView,
) -> Unit {
  self.as_abs_list_view().on_cancel_pending_input_events()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#getContextMenuInfo()>
pub fn AlertController_RecycleListView::context_menu_info(
  self : AlertController_RecycleListView,
) -> @AndroidView.ContextMenu_ContextMenuInfo? {
  self.as_abs_list_view().context_menu_info()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#showContextMenu()>
pub fn AlertController_RecycleListView::show_context_menu(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_abs_list_view().show_context_menu()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#showContextMenu(float,%20float)>
pub fn AlertController_RecycleListView::show_context_menu_float_float(
  self : AlertController_RecycleListView,
  x : Float,
  y : Float,
) -> Bool {
  self.as_abs_list_view().show_context_menu_float_float(x, y)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#showContextMenuForChild(android.view.View)>
pub fn[T : @AndroidView.IsView] AlertController_RecycleListView::show_context_menu_for_child(
  self : AlertController_RecycleListView,
  original_view : T,
) -> Bool {
  self.as_abs_list_view().show_context_menu_for_child(original_view)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#showContextMenuForChild(android.view.View,%20float,%20float)>
pub fn[T : @AndroidView.IsView] AlertController_RecycleListView::show_context_menu_for_child_float_float(
  self : AlertController_RecycleListView,
  original_view : T,
  x : Float,
  y : Float,
) -> Bool {
  self
  .as_abs_list_view()
  .show_context_menu_for_child_float_float(original_view, x, y)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#dispatchSetPressed(boolean)>
pub fn AlertController_RecycleListView::dispatch_set_pressed(
  self : AlertController_RecycleListView,
  pressed : Bool,
) -> Unit {
  self.as_abs_list_view().dispatch_set_pressed(pressed)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#dispatchDrawableHotspotChanged(float,%20float)>
pub fn AlertController_RecycleListView::dispatch_drawable_hotspot_changed(
  self : AlertController_RecycleListView,
  x : Float,
  y : Float,
) -> Unit {
  self.as_abs_list_view().dispatch_drawable_hotspot_changed(x, y)
}

///|
/// Maps a point to a position in the list.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#pointToPosition(int,%20int)>
pub fn AlertController_RecycleListView::point_to_position(
  self : AlertController_RecycleListView,
  x : Int32,
  y : Int32,
) -> Int32 {
  self.as_abs_list_view().point_to_position(x, y)
}

///|
/// Maps a point to a the rowId of the item which intersects that point.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#pointToRowId(int,%20int)>
pub fn AlertController_RecycleListView::point_to_row_id(
  self : AlertController_RecycleListView,
  x : Int32,
  y : Int32,
) -> Int64 {
  self.as_abs_list_view().point_to_row_id(x, y)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#onTouchModeChanged(boolean)>
pub fn AlertController_RecycleListView::on_touch_mode_changed(
  self : AlertController_RecycleListView,
  is_in_touch_mode : Bool,
) -> Unit {
  self.as_abs_list_view().on_touch_mode_changed(is_in_touch_mode)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#onTouchEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] AlertController_RecycleListView::on_touch_event(
  self : AlertController_RecycleListView,
  ev : T,
) -> Bool {
  self.as_abs_list_view().on_touch_event(ev)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#onOverScrolled(int,%20int,%20boolean,%20boolean)>
pub fn AlertController_RecycleListView::on_over_scrolled(
  self : AlertController_RecycleListView,
  scroll_x : Int32,
  scroll_y : Int32,
  clamped_x : Bool,
  clamped_y : Bool,
) -> Unit {
  self
  .as_abs_list_view()
  .on_over_scrolled(scroll_x, scroll_y, clamped_x, clamped_y)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#onGenericMotionEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] AlertController_RecycleListView::on_generic_motion_event(
  self : AlertController_RecycleListView,
  event : T,
) -> Bool {
  self.as_abs_list_view().on_generic_motion_event(event)
}

///|
/// Initiate a fling with the given velocity.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#fling(int)>
pub fn AlertController_RecycleListView::fling(
  self : AlertController_RecycleListView,
  velocity_y : Int32,
) -> Unit {
  self.as_abs_list_view().fling(velocity_y)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#onStartNestedScroll(android.view.View,%20android.view.View,%20int)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsView] AlertController_RecycleListView::on_start_nested_scroll(
  self : AlertController_RecycleListView,
  child : T0,
  target : T1,
  nested_scroll_axes : Int32,
) -> Bool {
  self
  .as_abs_list_view()
  .on_start_nested_scroll(child, target, nested_scroll_axes)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#onNestedScrollAccepted(android.view.View,%20android.view.View,%20int)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsView] AlertController_RecycleListView::on_nested_scroll_accepted(
  self : AlertController_RecycleListView,
  child : T0,
  target : T1,
  axes : Int32,
) -> Unit {
  self.as_abs_list_view().on_nested_scroll_accepted(child, target, axes)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#onNestedScroll(android.view.View,%20int,%20int,%20int,%20int)>
pub fn[T : @AndroidView.IsView] AlertController_RecycleListView::on_nested_scroll(
  self : AlertController_RecycleListView,
  target : T,
  dx_consumed : Int32,
  dy_consumed : Int32,
  dx_unconsumed : Int32,
  dy_unconsumed : Int32,
) -> Unit {
  self
  .as_abs_list_view()
  .on_nested_scroll(
    target, dx_consumed, dy_consumed, dx_unconsumed, dy_unconsumed,
  )
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#onNestedFling(android.view.View,%20float,%20float,%20boolean)>
pub fn[T : @AndroidView.IsView] AlertController_RecycleListView::on_nested_fling(
  self : AlertController_RecycleListView,
  target : T,
  velocity_x : Float,
  velocity_y : Float,
  consumed : Bool,
) -> Bool {
  self
  .as_abs_list_view()
  .on_nested_fling(target, velocity_x, velocity_y, consumed)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#draw(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] AlertController_RecycleListView::draw(
  self : AlertController_RecycleListView,
  canvas : T,
) -> Unit {
  self.as_abs_list_view().draw(canvas)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#requestDisallowInterceptTouchEvent(boolean)>
pub fn AlertController_RecycleListView::request_disallow_intercept_touch_event(
  self : AlertController_RecycleListView,
  disallow_intercept : Bool,
) -> Unit {
  self
  .as_abs_list_view()
  .request_disallow_intercept_touch_event(disallow_intercept)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#onInterceptHoverEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] AlertController_RecycleListView::on_intercept_hover_event(
  self : AlertController_RecycleListView,
  event : T,
) -> Bool {
  self.as_abs_list_view().on_intercept_hover_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#onResolvePointerIcon(android.view.MotionEvent,%20int)>
pub fn[T : @AndroidView.IsMotionEvent] AlertController_RecycleListView::on_resolve_pointer_icon(
  self : AlertController_RecycleListView,
  event : T,
  pointer_index : Int32,
) -> @AndroidView.PointerIcon? {
  self.as_abs_list_view().on_resolve_pointer_icon(event, pointer_index)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#onInterceptTouchEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] AlertController_RecycleListView::on_intercept_touch_event(
  self : AlertController_RecycleListView,
  ev : T,
) -> Bool {
  self.as_abs_list_view().on_intercept_touch_event(ev)
}

///|
/// signature: (Ljava/util/ArrayList<Landroid/view/View;>;)V
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#addTouchables(java.util.ArrayList)>
pub fn[T : @JavaUtil.IsArrayList] AlertController_RecycleListView::add_touchables(
  self : AlertController_RecycleListView,
  views : T,
) -> Unit {
  self.as_abs_list_view().add_touchables(views)
}

///|
/// The amount of friction applied to flings.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#setFriction(float)>
pub fn AlertController_RecycleListView::set_friction(
  self : AlertController_RecycleListView,
  friction : Float,
) -> Unit {
  self.as_abs_list_view().set_friction(friction)
}

///|
/// Sets a scale factor for the fling velocity.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#setVelocityScale(float)>
pub fn AlertController_RecycleListView::set_velocity_scale(
  self : AlertController_RecycleListView,
  scale : Float,
) -> Unit {
  self.as_abs_list_view().set_velocity_scale(scale)
}

///|
/// Smoothly scroll to the specified adapter position.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#smoothScrollToPositionFromTop(int,%20int,%20int)>
pub fn AlertController_RecycleListView::smooth_scroll_to_position_from_top_int(
  self : AlertController_RecycleListView,
  position : Int32,
  offset : Int32,
  duration : Int32,
) -> Unit {
  self
  .as_abs_list_view()
  .smooth_scroll_to_position_from_top_int(position, offset, duration)
}

///|
/// Smoothly scroll to the specified adapter position.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#smoothScrollToPositionFromTop(int,%20int)>
pub fn AlertController_RecycleListView::smooth_scroll_to_position_from_top(
  self : AlertController_RecycleListView,
  position : Int32,
  offset : Int32,
) -> Unit {
  self.as_abs_list_view().smooth_scroll_to_position_from_top(position, offset)
}

///|
/// Smoothly scroll to the specified adapter position.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#smoothScrollToPosition(int,%20int)>
pub fn AlertController_RecycleListView::smooth_scroll_to_position_int(
  self : AlertController_RecycleListView,
  position : Int32,
  bound_position : Int32,
) -> Unit {
  self
  .as_abs_list_view()
  .smooth_scroll_to_position_int(position, bound_position)
}

///|
/// Smoothly scroll by distance pixels over duration milliseconds.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#smoothScrollBy(int,%20int)>
pub fn AlertController_RecycleListView::smooth_scroll_by(
  self : AlertController_RecycleListView,
  distance : Int32,
  duration : Int32,
) -> Unit {
  self.as_abs_list_view().smooth_scroll_by(distance, duration)
}

///|
/// Scrolls the list items within the view by a specified number of pixels.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#scrollListBy(int)>
pub fn AlertController_RecycleListView::scroll_list_by(
  self : AlertController_RecycleListView,
  y : Int32,
) -> Unit {
  self.as_abs_list_view().scroll_list_by(y)
}

///|
/// Check if the items in the list can be scrolled in a certain direction.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#canScrollList(int)>
pub fn AlertController_RecycleListView::can_scroll_list(
  self : AlertController_RecycleListView,
  direction : Int32,
) -> Bool {
  self.as_abs_list_view().can_scroll_list(direction)
}

///|
/// Causes all the views to be rebuilt and redrawn.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#invalidateViews()>
pub fn AlertController_RecycleListView::invalidate_views(
  self : AlertController_RecycleListView,
) -> Unit {
  self.as_abs_list_view().invalidate_views()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#handleDataChanged()>
pub fn AlertController_RecycleListView::handle_data_changed(
  self : AlertController_RecycleListView,
) -> Unit {
  self.as_abs_list_view().handle_data_changed()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#onDisplayHint(int)>
pub fn AlertController_RecycleListView::on_display_hint(
  self : AlertController_RecycleListView,
  hint : Int32,
) -> Unit {
  self.as_abs_list_view().on_display_hint(hint)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#isInFilterMode()>
pub fn AlertController_RecycleListView::is_in_filter_mode(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_abs_list_view().is_in_filter_mode()
}

///|
/// Return an InputConnection for editing of the filter text.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#onCreateInputConnection(android.view.inputmethod.EditorInfo)>
pub fn[T : @AndroidViewInputmethod.IsEditorInfo] AlertController_RecycleListView::on_create_input_connection(
  self : AlertController_RecycleListView,
  out_attrs : T,
) -> @AndroidViewInputmethod.InputConnection? {
  self.as_abs_list_view().on_create_input_connection(out_attrs)
}

///|
/// For filtering we proxy an input connection to an internal text editor, and this allows the proxying to happen.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#checkInputConnectionProxy(android.view.View)>
pub fn[T : @AndroidView.IsView] AlertController_RecycleListView::check_input_connection_proxy(
  self : AlertController_RecycleListView,
  view : T,
) -> Bool {
  self.as_abs_list_view().check_input_connection_proxy(view)
}

///|
/// Clear the text filter.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#clearTextFilter()>
pub fn AlertController_RecycleListView::clear_text_filter(
  self : AlertController_RecycleListView,
) -> Unit {
  self.as_abs_list_view().clear_text_filter()
}

///|
/// Returns if the ListView currently has a text filter.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#hasTextFilter()>
pub fn AlertController_RecycleListView::has_text_filter(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_abs_list_view().has_text_filter()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#onGlobalLayout()>
pub fn AlertController_RecycleListView::on_global_layout(
  self : AlertController_RecycleListView,
) -> Unit {
  self.as_abs_list_view().on_global_layout()
}

///|
/// For our text watcher that is associated with the text filter.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#beforeTextChanged(java.lang.CharSequence,%20int,%20int,%20int)>
pub fn[T : @JavaLang.ToCharSequence] AlertController_RecycleListView::before_text_changed(
  self : AlertController_RecycleListView,
  s : T,
  start : Int32,
  count : Int32,
  after : Int32,
) -> Unit {
  self.as_abs_list_view().before_text_changed(s, start, count, after)
}

///|
/// For our text watcher that is associated with the text filter.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#onTextChanged(java.lang.CharSequence,%20int,%20int,%20int)>
pub fn[T : @JavaLang.ToCharSequence] AlertController_RecycleListView::on_text_changed(
  self : AlertController_RecycleListView,
  s : T,
  start : Int32,
  before : Int32,
  count : Int32,
) -> Unit {
  self.as_abs_list_view().on_text_changed(s, start, before, count)
}

///|
/// For our text watcher that is associated with the text filter.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#afterTextChanged(android.text.Editable)>
pub fn[T : @AndroidText.IsEditable] AlertController_RecycleListView::after_text_changed(
  self : AlertController_RecycleListView,
  s : T,
) -> Unit {
  self.as_abs_list_view().after_text_changed(s)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#onFilterComplete(int)>
pub fn AlertController_RecycleListView::on_filter_complete(
  self : AlertController_RecycleListView,
  count : Int32,
) -> Unit {
  self.as_abs_list_view().on_filter_complete(count)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#generateDefaultLayoutParams()>
pub fn AlertController_RecycleListView::generate_default_layout_params(
  self : AlertController_RecycleListView,
) -> @AndroidView.ViewGroup_LayoutParams? {
  self.as_abs_list_view().generate_default_layout_params()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#generateLayoutParams(android.view.ViewGroup.LayoutParams)>
pub fn[T : @AndroidView.IsViewGroup_LayoutParams] AlertController_RecycleListView::generate_layout_params_layout_params(
  self : AlertController_RecycleListView,
  p : T,
) -> @AndroidView.ViewGroup_LayoutParams? {
  self.as_abs_list_view().generate_layout_params_layout_params(p)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#generateLayoutParams(android.util.AttributeSet)>
pub fn[T : @AndroidUtil.IsAttributeSet] AlertController_RecycleListView::generate_layout_params(
  self : AlertController_RecycleListView,
  attrs : T,
) -> @AndroidWidget.AbsListView_LayoutParams? {
  self.as_abs_list_view().generate_layout_params(attrs)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#checkLayoutParams(android.view.ViewGroup.LayoutParams)>
pub fn[T : @AndroidView.IsViewGroup_LayoutParams] AlertController_RecycleListView::check_layout_params(
  self : AlertController_RecycleListView,
  p : T,
) -> Bool {
  self.as_abs_list_view().check_layout_params(p)
}

///|
/// Puts the list or grid into transcript mode.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#setTranscriptMode(int)>
pub fn AlertController_RecycleListView::set_transcript_mode(
  self : AlertController_RecycleListView,
  mode : Int32,
) -> Unit {
  self.as_abs_list_view().set_transcript_mode(mode)
}

///|
/// Returns the current transcript mode.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#getTranscriptMode()>
pub fn AlertController_RecycleListView::transcript_mode(
  self : AlertController_RecycleListView,
) -> Int32 {
  self.as_abs_list_view().transcript_mode()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#getSolidColor()>
pub fn AlertController_RecycleListView::solid_color(
  self : AlertController_RecycleListView,
) -> Int32 {
  self.as_abs_list_view().solid_color()
}

///|
/// When set to a non-zero value, the cache color hint indicates that this list is always drawn on top of a solid, single-color, opaque background
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#getCacheColorHint()>
pub fn AlertController_RecycleListView::cache_color_hint(
  self : AlertController_RecycleListView,
) -> Int32 {
  self.as_abs_list_view().cache_color_hint()
}

///|
/// Move all views (excluding headers and footers) held by this AbsListView into the supplied List.
/// signature: (Ljava/util/List<Landroid/view/View;>;)V
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#reclaimViews(java.util.List)>
pub fn[T : @JavaUtil.IsList] AlertController_RecycleListView::reclaim_views(
  self : AlertController_RecycleListView,
  views : T,
) -> Unit {
  self.as_abs_list_view().reclaim_views(views)
}

///|
/// This defers a notifyDataSetChanged on the pending RemoteViewsAdapter if it has not connected yet.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#deferNotifyDataSetChanged()>
pub fn AlertController_RecycleListView::defer_notify_data_set_changed(
  self : AlertController_RecycleListView,
) -> Unit {
  self.as_abs_list_view().defer_notify_data_set_changed()
}

///|
/// Called back when the adapter connects to the RemoteViewsService.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#onRemoteAdapterConnected()>
pub fn AlertController_RecycleListView::on_remote_adapter_connected(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_abs_list_view().on_remote_adapter_connected()
}

///|
/// Called back when the adapter disconnects from the RemoteViewsService.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#onRemoteAdapterDisconnected()>
pub fn AlertController_RecycleListView::on_remote_adapter_disconnected(
  self : AlertController_RecycleListView,
) -> Unit {
  self.as_abs_list_view().on_remote_adapter_disconnected()
}

///|
/// Sets the edge effect color for both top and bottom edge effects.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#setEdgeEffectColor(int)>
pub fn AlertController_RecycleListView::set_edge_effect_color(
  self : AlertController_RecycleListView,
  color : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_abs_list_view().set_edge_effect_color(color)
}

///|
/// Sets the bottom edge effect color.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#setBottomEdgeEffectColor(int)>
pub fn AlertController_RecycleListView::set_bottom_edge_effect_color(
  self : AlertController_RecycleListView,
  color : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_abs_list_view().set_bottom_edge_effect_color(color)
}

///|
/// Sets the top edge effect color.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#setTopEdgeEffectColor(int)>
pub fn AlertController_RecycleListView::set_top_edge_effect_color(
  self : AlertController_RecycleListView,
  color : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_abs_list_view().set_top_edge_effect_color(color)
}

///|
/// Returns the top edge effect color.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#getTopEdgeEffectColor()>
pub fn AlertController_RecycleListView::top_edge_effect_color(
  self : AlertController_RecycleListView,
) -> Int32 raise @JniRuntime.JniError {
  self.as_abs_list_view().top_edge_effect_color()
}

///|
/// Returns the bottom edge effect color.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#getBottomEdgeEffectColor()>
pub fn AlertController_RecycleListView::bottom_edge_effect_color(
  self : AlertController_RecycleListView,
) -> Int32 raise @JniRuntime.JniError {
  self.as_abs_list_view().bottom_edge_effect_color()
}

///|
/// Sets the recycler listener to be notified whenever a View is set aside in the recycler for later reuse.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#setRecyclerListener(android.widget.AbsListView.RecyclerListener)>
pub fn[T : @AndroidWidget.IsAbsListView_RecyclerListener] AlertController_RecycleListView::set_recycler_listener(
  self : AlertController_RecycleListView,
  listener : T,
) -> Unit {
  self.as_abs_list_view().set_recycler_listener(listener)
}

///|
/// This method will initialize the fields of the `ViewStructure` using the base implementation in `View`.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#onProvideContentCaptureStructure(android.view.ViewStructure,%20int)>
pub fn[T : @AndroidView.IsViewStructure] AlertController_RecycleListView::on_provide_content_capture_structure(
  self : AlertController_RecycleListView,
  structure : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_abs_list_view().on_provide_content_capture_structure(structure, flags)
}

///|
/// Sets the selected item and positions the selection y pixels from the top edge of the ListView.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#setSelectionFromTop(int,%20int)>
pub fn AlertController_RecycleListView::set_selection_from_top(
  self : AlertController_RecycleListView,
  position : Int32,
  y : Int32,
) -> Unit {
  self.as_abs_list_view().set_selection_from_top(position, y)
}

///|
/// Register a callback to be invoked when an item in this AdapterView has been clicked.
/// Docs: <https://developer.android.com/reference/android/widget/AdapterView#setOnItemClickListener(android.widget.AdapterView.OnItemClickListener)>
pub fn[T : @AndroidWidget.IsAdapterView_OnItemClickListener] AlertController_RecycleListView::set_on_item_click_listener(
  self : AlertController_RecycleListView,
  listener : T?,
) -> Unit {
  let super_ : @AndroidWidget.AdapterView[@JniRuntime.JObject] = @AndroidWidget.AdapterView::from_jobject(
    self.0,
  )
  super_.set_on_item_click_listener(listener)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AdapterView#getOnItemClickListener()>
pub fn AlertController_RecycleListView::on_item_click_listener(
  self : AlertController_RecycleListView,
) -> @AndroidWidget.AdapterView_OnItemClickListener? {
  let super_ : @AndroidWidget.AdapterView[@JniRuntime.JObject] = @AndroidWidget.AdapterView::from_jobject(
    self.0,
  )
  super_.on_item_click_listener()
}

///|
/// Register a callback to be invoked when an item in this AdapterView has been clicked and held
/// Docs: <https://developer.android.com/reference/android/widget/AdapterView#setOnItemLongClickListener(android.widget.AdapterView.OnItemLongClickListener)>
pub fn[T : @AndroidWidget.IsAdapterView_OnItemLongClickListener] AlertController_RecycleListView::set_on_item_long_click_listener(
  self : AlertController_RecycleListView,
  listener : T,
) -> Unit {
  let super_ : @AndroidWidget.AdapterView[@JniRuntime.JObject] = @AndroidWidget.AdapterView::from_jobject(
    self.0,
  )
  super_.set_on_item_long_click_listener(listener)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AdapterView#getOnItemLongClickListener()>
pub fn AlertController_RecycleListView::on_item_long_click_listener(
  self : AlertController_RecycleListView,
) -> @AndroidWidget.AdapterView_OnItemLongClickListener? {
  let super_ : @AndroidWidget.AdapterView[@JniRuntime.JObject] = @AndroidWidget.AdapterView::from_jobject(
    self.0,
  )
  super_.on_item_long_click_listener()
}

///|
/// Register a callback to be invoked when an item in this AdapterView has been selected.
/// Docs: <https://developer.android.com/reference/android/widget/AdapterView#setOnItemSelectedListener(android.widget.AdapterView.OnItemSelectedListener)>
pub fn[T : @AndroidWidget.IsAdapterView_OnItemSelectedListener] AlertController_RecycleListView::set_on_item_selected_listener(
  self : AlertController_RecycleListView,
  listener : T?,
) -> Unit {
  let super_ : @AndroidWidget.AdapterView[@JniRuntime.JObject] = @AndroidWidget.AdapterView::from_jobject(
    self.0,
  )
  super_.set_on_item_selected_listener(listener)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AdapterView#getOnItemSelectedListener()>
pub fn AlertController_RecycleListView::on_item_selected_listener(
  self : AlertController_RecycleListView,
) -> @AndroidWidget.AdapterView_OnItemSelectedListener? {
  let super_ : @AndroidWidget.AdapterView[@JniRuntime.JObject] = @AndroidWidget.AdapterView::from_jobject(
    self.0,
  )
  super_.on_item_selected_listener()
}

///|
/// This method is not supported and throws an UnsupportedOperationException when called.
/// Docs: <https://developer.android.com/reference/android/widget/AdapterView#addView(android.view.View)>
pub fn[T : @AndroidView.IsView] AlertController_RecycleListView::add_view(
  self : AlertController_RecycleListView,
  child : T,
) -> Unit {
  let super_ : @AndroidWidget.AdapterView[@JniRuntime.JObject] = @AndroidWidget.AdapterView::from_jobject(
    self.0,
  )
  super_.add_view(child)
}

///|
/// This method is not supported and throws an UnsupportedOperationException when called.
/// Docs: <https://developer.android.com/reference/android/widget/AdapterView#addView(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] AlertController_RecycleListView::add_view_int(
  self : AlertController_RecycleListView,
  child : T,
  index : Int32,
) -> Unit {
  let super_ : @AndroidWidget.AdapterView[@JniRuntime.JObject] = @AndroidWidget.AdapterView::from_jobject(
    self.0,
  )
  super_.add_view_int(child, index)
}

///|
/// This method is not supported and throws an UnsupportedOperationException when called.
/// Docs: <https://developer.android.com/reference/android/widget/AdapterView#addView(android.view.View,%20android.view.ViewGroup.LayoutParams)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsViewGroup_LayoutParams] AlertController_RecycleListView::add_view_layout_params(
  self : AlertController_RecycleListView,
  child : T0,
  params : T1,
) -> Unit {
  let super_ : @AndroidWidget.AdapterView[@JniRuntime.JObject] = @AndroidWidget.AdapterView::from_jobject(
    self.0,
  )
  super_.add_view_layout_params(child, params)
}

///|
/// This method is not supported and throws an UnsupportedOperationException when called.
/// Docs: <https://developer.android.com/reference/android/widget/AdapterView#addView(android.view.View,%20int,%20android.view.ViewGroup.LayoutParams)>
pub fn[T0 : @AndroidView.IsView, T2 : @AndroidView.IsViewGroup_LayoutParams] AlertController_RecycleListView::add_view_int_layout_params(
  self : AlertController_RecycleListView,
  child : T0,
  index : Int32,
  params : T2,
) -> Unit {
  let super_ : @AndroidWidget.AdapterView[@JniRuntime.JObject] = @AndroidWidget.AdapterView::from_jobject(
    self.0,
  )
  super_.add_view_int_layout_params(child, index, params)
}

///|
/// This method is not supported and throws an UnsupportedOperationException when called.
/// Docs: <https://developer.android.com/reference/android/widget/AdapterView#removeView(android.view.View)>
pub fn[T : @AndroidView.IsView] AlertController_RecycleListView::remove_view(
  self : AlertController_RecycleListView,
  child : T,
) -> Unit {
  let super_ : @AndroidWidget.AdapterView[@JniRuntime.JObject] = @AndroidWidget.AdapterView::from_jobject(
    self.0,
  )
  super_.remove_view(child)
}

///|
/// This method is not supported and throws an UnsupportedOperationException when called.
/// Docs: <https://developer.android.com/reference/android/widget/AdapterView#removeViewAt(int)>
pub fn AlertController_RecycleListView::remove_view_at(
  self : AlertController_RecycleListView,
  index : Int32,
) -> Unit {
  let super_ : @AndroidWidget.AdapterView[@JniRuntime.JObject] = @AndroidWidget.AdapterView::from_jobject(
    self.0,
  )
  super_.remove_view_at(index)
}

///|
/// This method is not supported and throws an UnsupportedOperationException when called.
/// Docs: <https://developer.android.com/reference/android/widget/AdapterView#removeAllViews()>
pub fn AlertController_RecycleListView::remove_all_views(
  self : AlertController_RecycleListView,
) -> Unit {
  let super_ : @AndroidWidget.AdapterView[@JniRuntime.JObject] = @AndroidWidget.AdapterView::from_jobject(
    self.0,
  )
  super_.remove_all_views()
}

///|
/// Return the position of the currently selected item within the adapter's data set
/// Docs: <https://developer.android.com/reference/android/widget/AdapterView#getSelectedItemPosition()>
pub fn AlertController_RecycleListView::selected_item_position(
  self : AlertController_RecycleListView,
) -> Int32 {
  let super_ : @AndroidWidget.AdapterView[@JniRuntime.JObject] = @AndroidWidget.AdapterView::from_jobject(
    self.0,
  )
  super_.selected_item_position()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AdapterView#getSelectedItemId()>
pub fn AlertController_RecycleListView::selected_item_id(
  self : AlertController_RecycleListView,
) -> Int64 {
  let super_ : @AndroidWidget.AdapterView[@JniRuntime.JObject] = @AndroidWidget.AdapterView::from_jobject(
    self.0,
  )
  super_.selected_item_id()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AdapterView#getSelectedItem()>
pub fn AlertController_RecycleListView::selected_item(
  self : AlertController_RecycleListView,
) -> @JavaLang.Object? {
  let super_ : @AndroidWidget.AdapterView[@JniRuntime.JObject] = @AndroidWidget.AdapterView::from_jobject(
    self.0,
  )
  super_.selected_item()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AdapterView#getCount()>
pub fn AlertController_RecycleListView::count(
  self : AlertController_RecycleListView,
) -> Int32 {
  let super_ : @AndroidWidget.AdapterView[@JniRuntime.JObject] = @AndroidWidget.AdapterView::from_jobject(
    self.0,
  )
  super_.count()
}

///|
/// Returns the position within the adapter's data set for the view, where view is a an adapter item or a descendant of an adapter item.
/// Docs: <https://developer.android.com/reference/android/widget/AdapterView#getPositionForView(android.view.View)>
pub fn[T : @AndroidView.IsView] AlertController_RecycleListView::get_position_for_view(
  self : AlertController_RecycleListView,
  view : T,
) -> Int32 {
  let super_ : @AndroidWidget.AdapterView[@JniRuntime.JObject] = @AndroidWidget.AdapterView::from_jobject(
    self.0,
  )
  super_.get_position_for_view(view)
}

///|
/// Returns the position within the adapter's data set for the first item displayed on screen.
/// Docs: <https://developer.android.com/reference/android/widget/AdapterView#getFirstVisiblePosition()>
pub fn AlertController_RecycleListView::first_visible_position(
  self : AlertController_RecycleListView,
) -> Int32 {
  let super_ : @AndroidWidget.AdapterView[@JniRuntime.JObject] = @AndroidWidget.AdapterView::from_jobject(
    self.0,
  )
  super_.first_visible_position()
}

///|
/// Returns the position within the adapter's data set for the last item displayed on screen.
/// Docs: <https://developer.android.com/reference/android/widget/AdapterView#getLastVisiblePosition()>
pub fn AlertController_RecycleListView::last_visible_position(
  self : AlertController_RecycleListView,
) -> Int32 {
  let super_ : @AndroidWidget.AdapterView[@JniRuntime.JObject] = @AndroidWidget.AdapterView::from_jobject(
    self.0,
  )
  super_.last_visible_position()
}

///|
/// Sets the view to show if the adapter is empty
/// Docs: <https://developer.android.com/reference/android/widget/AdapterView#setEmptyView(android.view.View)>
pub fn[T : @AndroidView.IsView] AlertController_RecycleListView::set_empty_view(
  self : AlertController_RecycleListView,
  empty_view : T,
) -> Unit {
  let super_ : @AndroidWidget.AdapterView[@JniRuntime.JObject] = @AndroidWidget.AdapterView::from_jobject(
    self.0,
  )
  super_.set_empty_view(empty_view)
}

///|
/// When the current adapter is empty, the AdapterView can display a special view called the empty view.
/// Docs: <https://developer.android.com/reference/android/widget/AdapterView#getEmptyView()>
pub fn AlertController_RecycleListView::empty_view(
  self : AlertController_RecycleListView,
) -> @AndroidView.View? {
  let super_ : @AndroidWidget.AdapterView[@JniRuntime.JObject] = @AndroidWidget.AdapterView::from_jobject(
    self.0,
  )
  super_.empty_view()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AdapterView#setFocusable(int)>
pub fn AlertController_RecycleListView::set_focusable_int(
  self : AlertController_RecycleListView,
  focusable : Int32,
) -> Unit {
  let super_ : @AndroidWidget.AdapterView[@JniRuntime.JObject] = @AndroidWidget.AdapterView::from_jobject(
    self.0,
  )
  super_.set_focusable_int(focusable)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AdapterView#setFocusableInTouchMode(boolean)>
pub fn AlertController_RecycleListView::set_focusable_in_touch_mode(
  self : AlertController_RecycleListView,
  focusable : Bool,
) -> Unit {
  let super_ : @AndroidWidget.AdapterView[@JniRuntime.JObject] = @AndroidWidget.AdapterView::from_jobject(
    self.0,
  )
  super_.set_focusable_in_touch_mode(focusable)
}

///|
/// Gets the data associated with the specified position in the list.
/// Docs: <https://developer.android.com/reference/android/widget/AdapterView#getItemAtPosition(int)>
pub fn AlertController_RecycleListView::get_item_at_position(
  self : AlertController_RecycleListView,
  position : Int32,
) -> @JavaLang.Object? {
  let super_ : @AndroidWidget.AdapterView[@JniRuntime.JObject] = @AndroidWidget.AdapterView::from_jobject(
    self.0,
  )
  super_.get_item_at_position(position)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AdapterView#getItemIdAtPosition(int)>
pub fn AlertController_RecycleListView::get_item_id_at_position(
  self : AlertController_RecycleListView,
  position : Int32,
) -> Int64 {
  let super_ : @AndroidWidget.AdapterView[@JniRuntime.JObject] = @AndroidWidget.AdapterView::from_jobject(
    self.0,
  )
  super_.get_item_id_at_position(position)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AdapterView#setOnClickListener(android.view.View.OnClickListener)>
pub fn[T : @AndroidView.IsView_OnClickListener] AlertController_RecycleListView::set_on_click_listener(
  self : AlertController_RecycleListView,
  l : T,
) -> Unit {
  let super_ : @AndroidWidget.AdapterView[@JniRuntime.JObject] = @AndroidWidget.AdapterView::from_jobject(
    self.0,
  )
  super_.set_on_click_listener(l)
}

///|
/// Override to prevent freezing of any views created by the adapter.
/// signature: (Landroid/util/SparseArray<Landroid/os/Parcelable;>;)V
/// Docs: <https://developer.android.com/reference/android/widget/AdapterView#dispatchSaveInstanceState(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] AlertController_RecycleListView::dispatch_save_instance_state(
  self : AlertController_RecycleListView,
  container : T,
) -> Unit {
  let super_ : @AndroidWidget.AdapterView[@JniRuntime.JObject] = @AndroidWidget.AdapterView::from_jobject(
    self.0,
  )
  super_.dispatch_save_instance_state(container)
}

///|
/// Override to prevent thawing of any views created by the adapter.
/// signature: (Landroid/util/SparseArray<Landroid/os/Parcelable;>;)V
/// Docs: <https://developer.android.com/reference/android/widget/AdapterView#dispatchRestoreInstanceState(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] AlertController_RecycleListView::dispatch_restore_instance_state(
  self : AlertController_RecycleListView,
  container : T,
) -> Unit {
  let super_ : @AndroidWidget.AdapterView[@JniRuntime.JObject] = @AndroidWidget.AdapterView::from_jobject(
    self.0,
  )
  super_.dispatch_restore_instance_state(container)
}

///|
/// It also sets the autofill options in the structure; when overridden, it should set it as well, either explicitly by calling `ViewStructure#setAutofillOptions(CharSequence[])` or implicitly
/// Docs: <https://developer.android.com/reference/android/widget/AdapterView#onProvideAutofillStructure(android.view.ViewStructure,%20int)>
pub fn[T : @AndroidView.IsViewStructure] AlertController_RecycleListView::on_provide_autofill_structure(
  self : AlertController_RecycleListView,
  structure : T,
  flags : Int32,
) -> Unit {
  let super_ : @AndroidWidget.AdapterView[@JniRuntime.JObject] = @AndroidWidget.AdapterView::from_jobject(
    self.0,
  )
  super_.on_provide_autofill_structure(structure, flags)
}

///|
/// Gets the descendant focusability of this view group.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getDescendantFocusability()>
pub fn AlertController_RecycleListView::descendant_focusability(
  self : AlertController_RecycleListView,
) -> Int32 {
  self.as_view_group().descendant_focusability()
}

///|
/// Set the descendant focusability of this view group.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setDescendantFocusability(int)>
pub fn AlertController_RecycleListView::set_descendant_focusability(
  self : AlertController_RecycleListView,
  focusability : Int32,
) -> Unit {
  self.as_view_group().set_descendant_focusability(focusability)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#requestChildFocus(android.view.View,%20android.view.View)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsView] AlertController_RecycleListView::request_child_focus(
  self : AlertController_RecycleListView,
  child : T0,
  focused : T1,
) -> Unit {
  self.as_view_group().request_child_focus(child, focused)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#focusableViewAvailable(android.view.View)>
pub fn[T : @AndroidView.IsView] AlertController_RecycleListView::focusable_view_available(
  self : AlertController_RecycleListView,
  v : T,
) -> Unit {
  self.as_view_group().focusable_view_available(v)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#startActionModeForChild(android.view.View,%20android.view.ActionMode.Callback)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsActionMode_Callback] AlertController_RecycleListView::start_action_mode_for_child(
  self : AlertController_RecycleListView,
  original_view : T0,
  callback : T1,
) -> @AndroidView.ActionMode? {
  self.as_view_group().start_action_mode_for_child(original_view, callback)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#startActionModeForChild(android.view.View,%20android.view.ActionMode.Callback,%20int)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsActionMode_Callback] AlertController_RecycleListView::start_action_mode_for_child_int(
  self : AlertController_RecycleListView,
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
pub fn[T : @AndroidView.IsView] AlertController_RecycleListView::focus_search_view_int(
  self : AlertController_RecycleListView,
  focused : T,
  direction : Int32,
) -> @AndroidView.View? {
  self.as_view_group().focus_search_view_int(focused, direction)
}

///|
/// Called when a child view has changed whether or not it is tracking transient state.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#childHasTransientStateChanged(android.view.View,%20boolean)>
pub fn[T : @AndroidView.IsView] AlertController_RecycleListView::child_has_transient_state_changed(
  self : AlertController_RecycleListView,
  child : T,
  child_has_transient_state : Bool,
) -> Unit {
  self
  .as_view_group()
  .child_has_transient_state_changed(child, child_has_transient_state)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#hasTransientState()>
pub fn AlertController_RecycleListView::has_transient_state(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_view_group().has_transient_state()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchUnhandledMove(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] AlertController_RecycleListView::dispatch_unhandled_move(
  self : AlertController_RecycleListView,
  focused : T,
  direction : Int32,
) -> Bool {
  self.as_view_group().dispatch_unhandled_move(focused, direction)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#clearChildFocus(android.view.View)>
pub fn[T : @AndroidView.IsView] AlertController_RecycleListView::clear_child_focus(
  self : AlertController_RecycleListView,
  child : T,
) -> Unit {
  self.as_view_group().clear_child_focus(child)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#clearFocus()>
pub fn AlertController_RecycleListView::clear_focus(
  self : AlertController_RecycleListView,
) -> Unit {
  self.as_view_group().clear_focus()
}

///|
/// Returns the focused child of this view, if any.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getFocusedChild()>
pub fn AlertController_RecycleListView::focused_child(
  self : AlertController_RecycleListView,
) -> @AndroidView.View? {
  self.as_view_group().focused_child()
}

///|
/// Returns true if this view has or contains focus
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#hasFocus()>
pub fn AlertController_RecycleListView::has_focus(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_view_group().has_focus()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#findFocus()>
pub fn AlertController_RecycleListView::find_focus(
  self : AlertController_RecycleListView,
) -> @AndroidView.View? {
  self.as_view_group().find_focus()
}

///|
/// signature: (Ljava/util/ArrayList<Landroid/view/View;>;II)V
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addFocusables(java.util.ArrayList,%20int,%20int)>
pub fn[T : @JavaUtil.IsArrayList] AlertController_RecycleListView::add_focusables_int(
  self : AlertController_RecycleListView,
  views : T,
  direction : Int32,
  focusable_mode : Int32,
) -> Unit {
  self.as_view_group().add_focusables_int(views, direction, focusable_mode)
}

///|
/// signature: (Ljava/util/Collection<Landroid/view/View;>;I)V
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addKeyboardNavigationClusters(java.util.Collection,%20int)>
pub fn[T : @JavaUtil.IsCollection] AlertController_RecycleListView::add_keyboard_navigation_clusters(
  self : AlertController_RecycleListView,
  views : T,
  direction : Int32,
) -> Unit {
  self.as_view_group().add_keyboard_navigation_clusters(views, direction)
}

///|
/// Set whether this ViewGroup should ignore focus requests for itself and its children.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setTouchscreenBlocksFocus(boolean)>
pub fn AlertController_RecycleListView::set_touchscreen_blocks_focus(
  self : AlertController_RecycleListView,
  touchscreen_blocks_focus : Bool,
) -> Unit {
  self.as_view_group().set_touchscreen_blocks_focus(touchscreen_blocks_focus)
}

///|
/// Check whether this ViewGroup should ignore focus requests for itself and its children.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getTouchscreenBlocksFocus()>
pub fn AlertController_RecycleListView::touchscreen_blocks_focus(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_view_group().touchscreen_blocks_focus()
}

///|
/// signature: (Ljava/util/ArrayList<Landroid/view/View;>;Ljava/lang/CharSequence;I)V
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#findViewsWithText(java.util.ArrayList,%20java.lang.CharSequence,%20int)>
pub fn[T0 : @JavaUtil.IsArrayList, T1 : @JavaLang.ToCharSequence] AlertController_RecycleListView::find_views_with_text(
  self : AlertController_RecycleListView,
  out_views : T0,
  text : T1,
  flags : Int32,
) -> Unit {
  self.as_view_group().find_views_with_text(out_views, text, flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchWindowFocusChanged(boolean)>
pub fn AlertController_RecycleListView::dispatch_window_focus_changed(
  self : AlertController_RecycleListView,
  has_focus : Bool,
) -> Unit {
  self.as_view_group().dispatch_window_focus_changed(has_focus)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchDisplayHint(int)>
pub fn AlertController_RecycleListView::dispatch_display_hint(
  self : AlertController_RecycleListView,
  hint : Int32,
) -> Unit {
  self.as_view_group().dispatch_display_hint(hint)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchVisibilityChanged(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] AlertController_RecycleListView::dispatch_visibility_changed(
  self : AlertController_RecycleListView,
  changed_view : T,
  visibility : Int32,
) -> Unit {
  self.as_view_group().dispatch_visibility_changed(changed_view, visibility)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchWindowVisibilityChanged(int)>
pub fn AlertController_RecycleListView::dispatch_window_visibility_changed(
  self : AlertController_RecycleListView,
  visibility : Int32,
) -> Unit {
  self.as_view_group().dispatch_window_visibility_changed(visibility)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchConfigurationChanged(android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] AlertController_RecycleListView::dispatch_configuration_changed(
  self : AlertController_RecycleListView,
  new_config : T,
) -> Unit {
  self.as_view_group().dispatch_configuration_changed(new_config)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#recomputeViewAttributes(android.view.View)>
pub fn[T : @AndroidView.IsView] AlertController_RecycleListView::recompute_view_attributes(
  self : AlertController_RecycleListView,
  child : T,
) -> Unit {
  self.as_view_group().recompute_view_attributes(child)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#bringChildToFront(android.view.View)>
pub fn[T : @AndroidView.IsView] AlertController_RecycleListView::bring_child_to_front(
  self : AlertController_RecycleListView,
  child : T,
) -> Unit {
  self.as_view_group().bring_child_to_front(child)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchDragEvent(android.view.DragEvent)>
pub fn[T : @AndroidView.IsDragEvent] AlertController_RecycleListView::dispatch_drag_event(
  self : AlertController_RecycleListView,
  event : T,
) -> Bool {
  self.as_view_group().dispatch_drag_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchWindowSystemUiVisiblityChanged(int)>
pub fn AlertController_RecycleListView::dispatch_window_system_ui_visiblity_changed(
  self : AlertController_RecycleListView,
  visible : Int32,
) -> Unit {
  self.as_view_group().dispatch_window_system_ui_visiblity_changed(visible)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchSystemUiVisibilityChanged(int)>
pub fn AlertController_RecycleListView::dispatch_system_ui_visibility_changed(
  self : AlertController_RecycleListView,
  visible : Int32,
) -> Unit {
  self.as_view_group().dispatch_system_ui_visibility_changed(visible)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchKeyEventPreIme(android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] AlertController_RecycleListView::dispatch_key_event_pre_ime(
  self : AlertController_RecycleListView,
  event : T,
) -> Bool {
  self.as_view_group().dispatch_key_event_pre_ime(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchKeyShortcutEvent(android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] AlertController_RecycleListView::dispatch_key_shortcut_event(
  self : AlertController_RecycleListView,
  event : T,
) -> Bool {
  self.as_view_group().dispatch_key_shortcut_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchTrackballEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] AlertController_RecycleListView::dispatch_trackball_event(
  self : AlertController_RecycleListView,
  event : T,
) -> Bool {
  self.as_view_group().dispatch_trackball_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchCapturedPointerEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] AlertController_RecycleListView::dispatch_captured_pointer_event(
  self : AlertController_RecycleListView,
  event : T,
) -> Bool {
  self.as_view_group().dispatch_captured_pointer_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchPointerCaptureChanged(boolean)>
pub fn AlertController_RecycleListView::dispatch_pointer_capture_changed(
  self : AlertController_RecycleListView,
  has_capture : Bool,
) -> Unit {
  self.as_view_group().dispatch_pointer_capture_changed(has_capture)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchHoverEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] AlertController_RecycleListView::dispatch_hover_event(
  self : AlertController_RecycleListView,
  event : T,
) -> Bool {
  self.as_view_group().dispatch_hover_event(event)
}

///|
/// signature: (Ljava/util/ArrayList<Landroid/view/View;>;)V
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addChildrenForAccessibility(java.util.ArrayList)>
pub fn[T : @JavaUtil.IsArrayList] AlertController_RecycleListView::add_children_for_accessibility(
  self : AlertController_RecycleListView,
  out_children : T,
) -> Unit {
  self.as_view_group().add_children_for_accessibility(out_children)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchGenericPointerEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] AlertController_RecycleListView::dispatch_generic_pointer_event(
  self : AlertController_RecycleListView,
  event : T,
) -> Bool {
  self.as_view_group().dispatch_generic_pointer_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchGenericFocusedEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] AlertController_RecycleListView::dispatch_generic_focused_event(
  self : AlertController_RecycleListView,
  event : T,
) -> Bool {
  self.as_view_group().dispatch_generic_focused_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchTouchEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] AlertController_RecycleListView::dispatch_touch_event(
  self : AlertController_RecycleListView,
  ev : T,
) -> Bool {
  self.as_view_group().dispatch_touch_event(ev)
}

///|
/// Enable or disable the splitting of MotionEvents to multiple children during touch event dispatch.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setMotionEventSplittingEnabled(boolean)>
pub fn AlertController_RecycleListView::set_motion_event_splitting_enabled(
  self : AlertController_RecycleListView,
  split : Bool,
) -> Unit {
  self.as_view_group().set_motion_event_splitting_enabled(split)
}

///|
/// Returns true if MotionEvents dispatched to this ViewGroup can be split to multiple children.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#isMotionEventSplittingEnabled()>
pub fn AlertController_RecycleListView::is_motion_event_splitting_enabled(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_view_group().is_motion_event_splitting_enabled()
}

///|
/// Returns true if this ViewGroup should be considered as a single entity for removal when executing an Activity transition.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#isTransitionGroup()>
pub fn AlertController_RecycleListView::is_transition_group(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_view_group().is_transition_group()
}

///|
/// Changes whether or not this ViewGroup should be treated as a single entity during Activity Transitions.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setTransitionGroup(boolean)>
pub fn AlertController_RecycleListView::set_transition_group(
  self : AlertController_RecycleListView,
  is_transition_group : Bool,
) -> Unit {
  self.as_view_group().set_transition_group(is_transition_group)
}

///|
/// Looks for a view to give focus to respecting the setting specified by `#getDescendantFocusability()`.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#requestFocus(int,%20android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] AlertController_RecycleListView::request_focus_int_rect(
  self : AlertController_RecycleListView,
  direction : Int32,
  previously_focused_rect : T,
) -> Bool {
  self
  .as_view_group()
  .request_focus_int_rect(direction, previously_focused_rect)
}

///|
/// Look for a descendant to call `View#requestFocus` on.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onRequestFocusInDescendants(int,%20android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] AlertController_RecycleListView::on_request_focus_in_descendants(
  self : AlertController_RecycleListView,
  direction : Int32,
  previously_focused_rect : T,
) -> Bool {
  self
  .as_view_group()
  .on_request_focus_in_descendants(direction, previously_focused_rect)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#restoreDefaultFocus()>
pub fn AlertController_RecycleListView::restore_default_focus(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_view_group().restore_default_focus()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchStartTemporaryDetach()>
pub fn AlertController_RecycleListView::dispatch_start_temporary_detach(
  self : AlertController_RecycleListView,
) -> Unit {
  self.as_view_group().dispatch_start_temporary_detach()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchFinishTemporaryDetach()>
pub fn AlertController_RecycleListView::dispatch_finish_temporary_detach(
  self : AlertController_RecycleListView,
) -> Unit {
  self.as_view_group().dispatch_finish_temporary_detach()
}

///|
/// Dispatch creation of `ViewStructure` down the hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchProvideStructure(android.view.ViewStructure)>
pub fn[T : @AndroidView.IsViewStructure] AlertController_RecycleListView::dispatch_provide_structure(
  self : AlertController_RecycleListView,
  structure : T,
) -> Unit {
  self.as_view_group().dispatch_provide_structure(structure)
}

///|
/// This implementation adds in all child views of the view group, in addition to calling the default `View` implementation.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchProvideAutofillStructure(android.view.ViewStructure,%20int)>
pub fn[T : @AndroidView.IsViewStructure] AlertController_RecycleListView::dispatch_provide_autofill_structure(
  self : AlertController_RecycleListView,
  structure : T,
  flags : Int32,
) -> Unit {
  self.as_view_group().dispatch_provide_autofill_structure(structure, flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#notifySubtreeAccessibilityStateChanged(android.view.View,%20android.view.View,%20int)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsView] AlertController_RecycleListView::notify_subtree_accessibility_state_changed(
  self : AlertController_RecycleListView,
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
pub fn[T0 : @AndroidView.IsView, T2 : @AndroidOs.IsBundle] AlertController_RecycleListView::on_nested_pre_perform_accessibility_action(
  self : AlertController_RecycleListView,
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
pub fn[T : @AndroidUtil.IsSparseArray] AlertController_RecycleListView::dispatch_freeze_self_only(
  self : AlertController_RecycleListView,
  container : T,
) -> Unit {
  self.as_view_group().dispatch_freeze_self_only(container)
}

///|
/// Perform dispatching of a `#restoreHierarchyState(android.util.SparseArray)` to only this view, not to its children.
/// signature: (Landroid/util/SparseArray<Landroid/os/Parcelable;>;)V
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchThawSelfOnly(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] AlertController_RecycleListView::dispatch_thaw_self_only(
  self : AlertController_RecycleListView,
  container : T,
) -> Unit {
  self.as_view_group().dispatch_thaw_self_only(container)
}

///|
/// Enables or disables the drawing cache for each child of this view group.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setChildrenDrawingCacheEnabled(boolean)>
pub fn AlertController_RecycleListView::set_children_drawing_cache_enabled(
  self : AlertController_RecycleListView,
  enabled : Bool,
) -> Unit {
  self.as_view_group().set_children_drawing_cache_enabled(enabled)
}

///|
/// Returns the ViewGroupOverlay for this view group, creating it if it does not yet exist.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getOverlay()>
pub fn AlertController_RecycleListView::overlay(
  self : AlertController_RecycleListView,
) -> @AndroidView.ViewGroupOverlay? {
  self.as_view_group().overlay()
}

///|
/// Converts drawing order position to container position.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getChildDrawingOrder(int,%20int)>
pub fn AlertController_RecycleListView::get_child_drawing_order(
  self : AlertController_RecycleListView,
  child_count : Int32,
  drawing_position : Int32,
) -> Int32 {
  self.as_view_group().get_child_drawing_order(child_count, drawing_position)
}

///|
/// Converts drawing order position to container position.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getChildDrawingOrder(int)>
pub fn AlertController_RecycleListView::get_child_drawing_order_ret_int(
  self : AlertController_RecycleListView,
  drawing_position : Int32,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view_group().get_child_drawing_order_ret_int(drawing_position)
}

///|
/// Returns whether this group's children are clipped to their bounds before drawing.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getClipChildren()>
pub fn AlertController_RecycleListView::clip_children(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_view_group().clip_children()
}

///|
/// By default, children are clipped to their bounds before drawing.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setClipChildren(boolean)>
pub fn AlertController_RecycleListView::set_clip_children(
  self : AlertController_RecycleListView,
  clip_children : Bool,
) -> Unit {
  self.as_view_group().set_clip_children(clip_children)
}

///|
/// Sets whether this ViewGroup will clip its children to its padding and resize (but not clip) any EdgeEffect to the padded region, if padding is present.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setClipToPadding(boolean)>
pub fn AlertController_RecycleListView::set_clip_to_padding(
  self : AlertController_RecycleListView,
  clip_to_padding : Bool,
) -> Unit {
  self.as_view_group().set_clip_to_padding(clip_to_padding)
}

///|
/// Returns whether this ViewGroup will clip its children to its padding, and resize (but not clip) any EdgeEffect to the padded region, if padding is present.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getClipToPadding()>
pub fn AlertController_RecycleListView::clip_to_padding(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_view_group().clip_to_padding()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchSetSelected(boolean)>
pub fn AlertController_RecycleListView::dispatch_set_selected(
  self : AlertController_RecycleListView,
  selected : Bool,
) -> Unit {
  self.as_view_group().dispatch_set_selected(selected)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchSetActivated(boolean)>
pub fn AlertController_RecycleListView::dispatch_set_activated(
  self : AlertController_RecycleListView,
  activated : Bool,
) -> Unit {
  self.as_view_group().dispatch_set_activated(activated)
}

///|
/// When this property is set to true, this ViewGroup supports static transformations on children; this causes `#getChildStaticTransformation(View, android.view.animation.Transformation)`
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setStaticTransformationsEnabled(boolean)>
pub fn AlertController_RecycleListView::set_static_transformations_enabled(
  self : AlertController_RecycleListView,
  enabled : Bool,
) -> Unit {
  self.as_view_group().set_static_transformations_enabled(enabled)
}

///|
/// Adds a child view with this ViewGroup's default layout parameters and the specified width and height.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addView(android.view.View,%20int,%20int)>
pub fn[T : @AndroidView.IsView] AlertController_RecycleListView::add_view_int_int(
  self : AlertController_RecycleListView,
  child : T,
  width : Int32,
  height : Int32,
) -> Unit {
  self.as_view_group().add_view_int_int(child, width, height)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#updateViewLayout(android.view.View,%20android.view.ViewGroup.LayoutParams)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsViewGroup_LayoutParams] AlertController_RecycleListView::update_view_layout(
  self : AlertController_RecycleListView,
  view : T0,
  params : T1,
) -> Unit {
  self.as_view_group().update_view_layout(view, params)
}

///|
/// Register a callback to be invoked when a child is added to or removed from this view.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setOnHierarchyChangeListener(android.view.ViewGroup.OnHierarchyChangeListener)>
pub fn[T : @AndroidView.IsViewGroup_OnHierarchyChangeListener] AlertController_RecycleListView::set_on_hierarchy_change_listener(
  self : AlertController_RecycleListView,
  listener : T,
) -> Unit {
  self.as_view_group().set_on_hierarchy_change_listener(listener)
}

///|
/// Called when a new child is added to this ViewGroup.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onViewAdded(android.view.View)>
pub fn[T : @AndroidView.IsView] AlertController_RecycleListView::on_view_added(
  self : AlertController_RecycleListView,
  child : T,
) -> Unit {
  self.as_view_group().on_view_added(child)
}

///|
/// Called when a child view is removed from this ViewGroup.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onViewRemoved(android.view.View)>
pub fn[T : @AndroidView.IsView] AlertController_RecycleListView::on_view_removed(
  self : AlertController_RecycleListView,
  child : T,
) -> Unit {
  self.as_view_group().on_view_removed(child)
}

///|
/// Adds a view during layout.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addViewInLayout(android.view.View,%20int,%20android.view.ViewGroup.LayoutParams)>
pub fn[T0 : @AndroidView.IsView, T2 : @AndroidView.IsViewGroup_LayoutParams] AlertController_RecycleListView::add_view_in_layout(
  self : AlertController_RecycleListView,
  child : T0,
  index : Int32,
  params : T2,
) -> Bool {
  self.as_view_group().add_view_in_layout(child, index, params)
}

///|
/// Adds a view during layout.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addViewInLayout(android.view.View,%20int,%20android.view.ViewGroup.LayoutParams,%20boolean)>
pub fn[T0 : @AndroidView.IsView, T2 : @AndroidView.IsViewGroup_LayoutParams] AlertController_RecycleListView::add_view_in_layout_bool(
  self : AlertController_RecycleListView,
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
pub fn[T : @AndroidView.IsView] AlertController_RecycleListView::cleanup_layout_state(
  self : AlertController_RecycleListView,
  child : T,
) -> Unit {
  self.as_view_group().cleanup_layout_state(child)
}

///|
/// Subclasses should override this method to set layout animation parameters on the supplied child.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#attachLayoutAnimationParameters(android.view.View,%20android.view.ViewGroup.LayoutParams,%20int,%20int)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsViewGroup_LayoutParams] AlertController_RecycleListView::attach_layout_animation_parameters(
  self : AlertController_RecycleListView,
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
/// Removes a view during layout.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#removeViewInLayout(android.view.View)>
pub fn[T : @AndroidView.IsView] AlertController_RecycleListView::remove_view_in_layout(
  self : AlertController_RecycleListView,
  view : T,
) -> Unit {
  self.as_view_group().remove_view_in_layout(view)
}

///|
/// Removes a range of views during layout.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#removeViewsInLayout(int,%20int)>
pub fn AlertController_RecycleListView::remove_views_in_layout(
  self : AlertController_RecycleListView,
  start : Int32,
  count : Int32,
) -> Unit {
  self.as_view_group().remove_views_in_layout(start, count)
}

///|
/// Removes the specified range of views from the group.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#removeViews(int,%20int)>
pub fn AlertController_RecycleListView::remove_views(
  self : AlertController_RecycleListView,
  start : Int32,
  count : Int32,
) -> Unit {
  self.as_view_group().remove_views(start, count)
}

///|
/// Called by a ViewGroup subclass to remove child views from itself, when it must first know its size on screen before it can calculate how many child views it will render.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#removeAllViewsInLayout()>
pub fn AlertController_RecycleListView::remove_all_views_in_layout(
  self : AlertController_RecycleListView,
) -> Unit {
  self.as_view_group().remove_all_views_in_layout()
}

///|
/// Finishes the removal of a detached view.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#removeDetachedView(android.view.View,%20boolean)>
pub fn[T : @AndroidView.IsView] AlertController_RecycleListView::remove_detached_view(
  self : AlertController_RecycleListView,
  child : T,
  animate : Bool,
) -> Unit {
  self.as_view_group().remove_detached_view(child, animate)
}

///|
/// Attaches a view to this view group.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#attachViewToParent(android.view.View,%20int,%20android.view.ViewGroup.LayoutParams)>
pub fn[T0 : @AndroidView.IsView, T2 : @AndroidView.IsViewGroup_LayoutParams] AlertController_RecycleListView::attach_view_to_parent(
  self : AlertController_RecycleListView,
  child : T0,
  index : Int32,
  params : T2,
) -> Unit {
  self.as_view_group().attach_view_to_parent(child, index, params)
}

///|
/// Detaches a view from its parent.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#detachViewFromParent(android.view.View)>
pub fn[T : @AndroidView.IsView] AlertController_RecycleListView::detach_view_from_parent(
  self : AlertController_RecycleListView,
  child : T,
) -> Unit {
  self.as_view_group().detach_view_from_parent(child)
}

///|
/// Detaches a view from its parent.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#detachViewFromParent(int)>
pub fn AlertController_RecycleListView::detach_view_from_parent_int(
  self : AlertController_RecycleListView,
  index : Int32,
) -> Unit {
  self.as_view_group().detach_view_from_parent_int(index)
}

///|
/// Detaches a range of views from their parents.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#detachViewsFromParent(int,%20int)>
pub fn AlertController_RecycleListView::detach_views_from_parent(
  self : AlertController_RecycleListView,
  start : Int32,
  count : Int32,
) -> Unit {
  self.as_view_group().detach_views_from_parent(start, count)
}

///|
/// Detaches all views from the parent.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#detachAllViewsFromParent()>
pub fn AlertController_RecycleListView::detach_all_views_from_parent(
  self : AlertController_RecycleListView,
) -> Unit {
  self.as_view_group().detach_all_views_from_parent()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onDescendantInvalidated(android.view.View,%20android.view.View)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsView] AlertController_RecycleListView::on_descendant_invalidated(
  self : AlertController_RecycleListView,
  child : T0,
  target : T1,
) -> Unit {
  self.as_view_group().on_descendant_invalidated(child, target)
}

///|
/// Don't call or override this method.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#invalidateChild(android.view.View,%20android.graphics.Rect)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidGraphics.IsRect] AlertController_RecycleListView::invalidate_child(
  self : AlertController_RecycleListView,
  child : T0,
  dirty : T1,
) -> Unit {
  self.as_view_group().invalidate_child(child, dirty)
}

///|
/// Don't call or override this method.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#invalidateChildInParent(int[],%20android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] AlertController_RecycleListView::invalidate_child_in_parent(
  self : AlertController_RecycleListView,
  location : @JniRuntime.JIntArray,
  dirty : T,
) -> @AndroidView.ViewParent? {
  self.as_view_group().invalidate_child_in_parent(location, dirty)
}

///|
/// Offset a rectangle that is in a descendant's coordinate space into our coordinate space.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#offsetDescendantRectToMyCoords(android.view.View,%20android.graphics.Rect)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidGraphics.IsRect] AlertController_RecycleListView::offset_descendant_rect_to_my_coords(
  self : AlertController_RecycleListView,
  descendant : T0,
  rect : T1,
) -> Unit {
  self.as_view_group().offset_descendant_rect_to_my_coords(descendant, rect)
}

///|
/// Offset a rectangle that is in our coordinate space into an ancestor's coordinate space.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#offsetRectIntoDescendantCoords(android.view.View,%20android.graphics.Rect)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidGraphics.IsRect] AlertController_RecycleListView::offset_rect_into_descendant_coords(
  self : AlertController_RecycleListView,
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
] AlertController_RecycleListView::get_child_visible_rect(
  self : AlertController_RecycleListView,
  child : T0,
  r : T1,
  offset : T2,
) -> Bool {
  self.as_view_group().get_child_visible_rect(child, r, offset)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#layout(int,%20int,%20int,%20int)>
pub fn AlertController_RecycleListView::layout(
  self : AlertController_RecycleListView,
  l : Int32,
  t : Int32,
  r : Int32,
  b : Int32,
) -> Unit {
  self.as_view_group().layout(l, t, r, b)
}

///|
/// Runs the layout animation.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#startLayoutAnimation()>
pub fn AlertController_RecycleListView::start_layout_animation(
  self : AlertController_RecycleListView,
) -> Unit {
  self.as_view_group().start_layout_animation()
}

///|
/// Schedules the layout animation to be played after the next layout pass of this view group.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#scheduleLayoutAnimation()>
pub fn AlertController_RecycleListView::schedule_layout_animation(
  self : AlertController_RecycleListView,
) -> Unit {
  self.as_view_group().schedule_layout_animation()
}

///|
/// Indicates whether the children's drawing cache is used during a layout animation.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#isAnimationCacheEnabled()>
pub fn AlertController_RecycleListView::is_animation_cache_enabled(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_view_group().is_animation_cache_enabled()
}

///|
/// Enables or disables the children's drawing cache during a layout animation.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setAnimationCacheEnabled(boolean)>
pub fn AlertController_RecycleListView::set_animation_cache_enabled(
  self : AlertController_RecycleListView,
  enabled : Bool,
) -> Unit {
  self.as_view_group().set_animation_cache_enabled(enabled)
}

///|
/// Indicates whether this ViewGroup will always try to draw its children using their drawing cache.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#isAlwaysDrawnWithCacheEnabled()>
pub fn AlertController_RecycleListView::is_always_drawn_with_cache_enabled(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_view_group().is_always_drawn_with_cache_enabled()
}

///|
/// Indicates whether this ViewGroup will always try to draw its children using their drawing cache.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setAlwaysDrawnWithCacheEnabled(boolean)>
pub fn AlertController_RecycleListView::set_always_drawn_with_cache_enabled(
  self : AlertController_RecycleListView,
  always : Bool,
) -> Unit {
  self.as_view_group().set_always_drawn_with_cache_enabled(always)
}

///|
/// Indicates whether the ViewGroup is currently drawing its children using their drawing cache.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#isChildrenDrawnWithCacheEnabled()>
pub fn AlertController_RecycleListView::is_children_drawn_with_cache_enabled(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_view_group().is_children_drawn_with_cache_enabled()
}

///|
/// Tells the ViewGroup to draw its children using their drawing cache.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setChildrenDrawnWithCacheEnabled(boolean)>
pub fn AlertController_RecycleListView::set_children_drawn_with_cache_enabled(
  self : AlertController_RecycleListView,
  enabled : Bool,
) -> Unit {
  self.as_view_group().set_children_drawn_with_cache_enabled(enabled)
}

///|
/// Indicates whether the ViewGroup is drawing its children in the order defined by `#getChildDrawingOrder(int, int)`.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#isChildrenDrawingOrderEnabled()>
pub fn AlertController_RecycleListView::is_children_drawing_order_enabled(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_view_group().is_children_drawing_order_enabled()
}

///|
/// Tells the ViewGroup whether to draw its children in the order defined by the method `#getChildDrawingOrder(int, int)`.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setChildrenDrawingOrderEnabled(boolean)>
pub fn AlertController_RecycleListView::set_children_drawing_order_enabled(
  self : AlertController_RecycleListView,
  enabled : Bool,
) -> Unit {
  self.as_view_group().set_children_drawing_order_enabled(enabled)
}

///|
/// Returns an integer indicating what types of drawing caches are kept in memory.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getPersistentDrawingCache()>
pub fn AlertController_RecycleListView::persistent_drawing_cache(
  self : AlertController_RecycleListView,
) -> Int32 {
  self.as_view_group().persistent_drawing_cache()
}

///|
/// Indicates what types of drawing caches should be kept in memory after they have been created.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setPersistentDrawingCache(int)>
pub fn AlertController_RecycleListView::set_persistent_drawing_cache(
  self : AlertController_RecycleListView,
  drawing_cache_to_keep : Int32,
) -> Unit {
  self.as_view_group().set_persistent_drawing_cache(drawing_cache_to_keep)
}

///|
/// Returns the basis of alignment during layout operations on this ViewGroup: either `#LAYOUT_MODE_CLIP_BOUNDS` or `#LAYOUT_MODE_OPTICAL_BOUNDS`.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getLayoutMode()>
pub fn AlertController_RecycleListView::layout_mode(
  self : AlertController_RecycleListView,
) -> Int32 {
  self.as_view_group().layout_mode()
}

///|
/// Sets the basis of alignment during the layout of this ViewGroup.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setLayoutMode(int)>
pub fn AlertController_RecycleListView::set_layout_mode(
  self : AlertController_RecycleListView,
  layout_mode : Int32,
) -> Unit {
  self.as_view_group().set_layout_mode(layout_mode)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#debug(int)>
pub fn AlertController_RecycleListView::debug(
  self : AlertController_RecycleListView,
  depth : Int32,
) -> Unit {
  self.as_view_group().debug(depth)
}

///|
/// Returns the position in the group of the specified child view.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#indexOfChild(android.view.View)>
pub fn[T : @AndroidView.IsView] AlertController_RecycleListView::index_of_child(
  self : AlertController_RecycleListView,
  child : T,
) -> Int32 {
  self.as_view_group().index_of_child(child)
}

///|
/// Returns the number of children in the group.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getChildCount()>
pub fn AlertController_RecycleListView::child_count(
  self : AlertController_RecycleListView,
) -> Int32 {
  self.as_view_group().child_count()
}

///|
/// Returns the view at the specified position in the group.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getChildAt(int)>
pub fn AlertController_RecycleListView::get_child_at(
  self : AlertController_RecycleListView,
  index : Int32,
) -> @AndroidView.View? {
  self.as_view_group().get_child_at(index)
}

///|
/// Ask all of the children of this view to measure themselves, taking into account both the MeasureSpec requirements for this view and its padding.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#measureChildren(int,%20int)>
pub fn AlertController_RecycleListView::measure_children(
  self : AlertController_RecycleListView,
  width_measure_spec : Int32,
  height_measure_spec : Int32,
) -> Unit {
  self.as_view_group().measure_children(width_measure_spec, height_measure_spec)
}

///|
/// Ask one of the children of this view to measure itself, taking into account both the MeasureSpec requirements for this view and its padding.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#measureChild(android.view.View,%20int,%20int)>
pub fn[T : @AndroidView.IsView] AlertController_RecycleListView::measure_child(
  self : AlertController_RecycleListView,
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
pub fn[T : @AndroidView.IsView] AlertController_RecycleListView::measure_child_with_margins(
  self : AlertController_RecycleListView,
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
pub fn AlertController_RecycleListView::clear_disappearing_children(
  self : AlertController_RecycleListView,
) -> Unit {
  self.as_view_group().clear_disappearing_children()
}

///|
/// This method tells the ViewGroup that the given View object, which should have this ViewGroup as its parent, should be kept around (re-displayed when the ViewGroup draws its children)
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#startViewTransition(android.view.View)>
pub fn[T : @AndroidView.IsView] AlertController_RecycleListView::start_view_transition(
  self : AlertController_RecycleListView,
  view : T,
) -> Unit {
  self.as_view_group().start_view_transition(view)
}

///|
/// This method should always be called following an earlier call to `#startViewTransition(View)`.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#endViewTransition(android.view.View)>
pub fn[T : @AndroidView.IsView] AlertController_RecycleListView::end_view_transition(
  self : AlertController_RecycleListView,
  view : T,
) -> Unit {
  self.as_view_group().end_view_transition(view)
}

///|
/// Tells this ViewGroup to suppress all layout() calls until layout suppression is disabled with a later call to suppressLayout(false).
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#suppressLayout(boolean)>
pub fn AlertController_RecycleListView::suppress_layout(
  self : AlertController_RecycleListView,
  suppress : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view_group().suppress_layout(suppress)
}

///|
/// Returns whether layout calls on this container are currently being suppressed, due to an earlier call to `#suppressLayout(boolean)`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#isLayoutSuppressed()>
pub fn AlertController_RecycleListView::is_layout_suppressed(
  self : AlertController_RecycleListView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view_group().is_layout_suppressed()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#gatherTransparentRegion(android.graphics.Region)>
pub fn[T : @AndroidGraphics.IsRegion] AlertController_RecycleListView::gather_transparent_region(
  self : AlertController_RecycleListView,
  region : T,
) -> Bool {
  self.as_view_group().gather_transparent_region(region)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#requestTransparentRegion(android.view.View)>
pub fn[T : @AndroidView.IsView] AlertController_RecycleListView::request_transparent_region(
  self : AlertController_RecycleListView,
  child : T,
) -> Unit {
  self.as_view_group().request_transparent_region(child)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchApplyWindowInsets(android.view.WindowInsets)>
pub fn[T : @AndroidView.IsWindowInsets] AlertController_RecycleListView::dispatch_apply_window_insets(
  self : AlertController_RecycleListView,
  insets : T,
) -> @AndroidView.WindowInsets? {
  self.as_view_group().dispatch_apply_window_insets(insets)
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setWindowInsetsAnimationCallback(android.view.WindowInsetsAnimation.Callback)>
pub fn[T : @AndroidView.IsWindowInsetsAnimation_Callback] AlertController_RecycleListView::set_window_insets_animation_callback(
  self : AlertController_RecycleListView,
  callback : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view_group().set_window_insets_animation_callback(callback)
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchWindowInsetsAnimationPrepare(android.view.WindowInsetsAnimation)>
pub fn[T : @AndroidView.IsWindowInsetsAnimation] AlertController_RecycleListView::dispatch_window_insets_animation_prepare(
  self : AlertController_RecycleListView,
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
] AlertController_RecycleListView::dispatch_window_insets_animation_start(
  self : AlertController_RecycleListView,
  animation : T0,
  bounds : T1,
) -> @AndroidView.WindowInsetsAnimation_Bounds raise @JniRuntime.JniError {
  self.as_view_group().dispatch_window_insets_animation_start(animation, bounds)
}

///|
/// signature: (Landroid/view/WindowInsets;Ljava/util/List<Landroid/view/WindowInsetsAnimation;>;)Landroid/view/WindowInsets;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchWindowInsetsAnimationProgress(android.view.WindowInsets,%20java.util.List)>
pub fn[T0 : @AndroidView.IsWindowInsets, T1 : @JavaUtil.IsList] AlertController_RecycleListView::dispatch_window_insets_animation_progress(
  self : AlertController_RecycleListView,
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
pub fn[T : @AndroidView.IsWindowInsetsAnimation] AlertController_RecycleListView::dispatch_window_insets_animation_end(
  self : AlertController_RecycleListView,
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
] AlertController_RecycleListView::dispatch_scroll_capture_search(
  self : AlertController_RecycleListView,
  local_visible_rect : T0,
  window_offset : T1,
  targets : T2,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_view_group()
  .dispatch_scroll_capture_search(local_visible_rect, window_offset, targets)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onCreateDrawableState(int)>
pub fn AlertController_RecycleListView::on_create_drawable_state(
  self : AlertController_RecycleListView,
  extra_space : Int32,
) -> @JniRuntime.JIntArray? {
  self.as_view_group().on_create_drawable_state(extra_space)
}

///|
/// Sets whether this ViewGroup's drawable states also include its children's drawable states.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setAddStatesFromChildren(boolean)>
pub fn AlertController_RecycleListView::set_add_states_from_children(
  self : AlertController_RecycleListView,
  adds_states : Bool,
) -> Unit {
  self.as_view_group().set_add_states_from_children(adds_states)
}

///|
/// Returns whether this ViewGroup's drawable states also include its children's drawable states.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addStatesFromChildren()>
pub fn AlertController_RecycleListView::add_states_from_children(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_view_group().add_states_from_children()
}

///|
/// If `#addStatesFromChildren` is true, refreshes this group's drawable state (to include the states from its children).
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#childDrawableStateChanged(android.view.View)>
pub fn[T : @AndroidView.IsView] AlertController_RecycleListView::child_drawable_state_changed(
  self : AlertController_RecycleListView,
  child : T,
) -> Unit {
  self.as_view_group().child_drawable_state_changed(child)
}

///|
/// Return true if the pressed state should be delayed for children or descendants of this ViewGroup.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#shouldDelayChildPressedState()>
pub fn AlertController_RecycleListView::should_delay_child_pressed_state(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_view_group().should_delay_child_pressed_state()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onStopNestedScroll(android.view.View)>
pub fn[T : @AndroidView.IsView] AlertController_RecycleListView::on_stop_nested_scroll(
  self : AlertController_RecycleListView,
  child : T,
) -> Unit {
  self.as_view_group().on_stop_nested_scroll(child)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onNestedPreScroll(android.view.View,%20int,%20int,%20int[])>
pub fn[T : @AndroidView.IsView] AlertController_RecycleListView::on_nested_pre_scroll(
  self : AlertController_RecycleListView,
  target : T,
  dx : Int32,
  dy : Int32,
  consumed : @JniRuntime.JIntArray,
) -> Unit {
  self.as_view_group().on_nested_pre_scroll(target, dx, dy, consumed)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onNestedPreFling(android.view.View,%20float,%20float)>
pub fn[T : @AndroidView.IsView] AlertController_RecycleListView::on_nested_pre_fling(
  self : AlertController_RecycleListView,
  target : T,
  velocity_x : Float,
  velocity_y : Float,
) -> Bool {
  self.as_view_group().on_nested_pre_fling(target, velocity_x, velocity_y)
}

///|
/// Return the current axes of nested scrolling for this ViewGroup.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getNestedScrollAxes()>
pub fn AlertController_RecycleListView::nested_scroll_axes(
  self : AlertController_RecycleListView,
) -> Int32 {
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
] AlertController_RecycleListView::dispatch_create_view_translation_request(
  self : AlertController_RecycleListView,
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
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsView] AlertController_RecycleListView::find_on_back_invoked_dispatcher_for_child(
  self : AlertController_RecycleListView,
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
pub fn AlertController_RecycleListView::is_layout_requested(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_view_parent().is_layout_requested()
}

///|
/// Returns the parent if it exists, or null.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#getParent()>
pub fn AlertController_RecycleListView::parent(
  self : AlertController_RecycleListView,
) -> @AndroidView.ViewParent? {
  self.as_view_parent().parent()
}

///|
/// Find the nearest keyboard navigation cluster in the specified direction.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#keyboardNavigationClusterSearch(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] AlertController_RecycleListView::keyboard_navigation_cluster_search(
  self : AlertController_RecycleListView,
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
pub fn[T : @AndroidView.IsContextMenu] AlertController_RecycleListView::create_context_menu(
  self : AlertController_RecycleListView,
  menu : T,
) -> Unit {
  self.as_view_parent().create_context_menu(menu)
}

///|
/// Ask that a new dispatch of `View#fitSystemWindows(Rect)` View.fitSystemWindows(Rect)} be performed.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#requestFitSystemWindows()>
pub fn AlertController_RecycleListView::request_fit_system_windows(
  self : AlertController_RecycleListView,
) -> Unit {
  self.as_view_parent().request_fit_system_windows()
}

///|
/// Gets the parent of a given View for accessibility.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#getParentForAccessibility()>
pub fn AlertController_RecycleListView::parent_for_accessibility(
  self : AlertController_RecycleListView,
) -> @AndroidView.ViewParent? {
  self.as_view_parent().parent_for_accessibility()
}

///|
/// Tells if this view parent can resolve the layout direction.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#canResolveLayoutDirection()>
pub fn AlertController_RecycleListView::can_resolve_layout_direction(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_view_parent().can_resolve_layout_direction()
}

///|
/// Tells if this view parent layout direction is resolved.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#isLayoutDirectionResolved()>
pub fn AlertController_RecycleListView::is_layout_direction_resolved(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_view_parent().is_layout_direction_resolved()
}

///|
/// Return this view parent layout direction.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#getLayoutDirection()>
pub fn AlertController_RecycleListView::layout_direction(
  self : AlertController_RecycleListView,
) -> Int32 {
  self.as_view_parent().layout_direction()
}

///|
/// Tells if this view parent can resolve the text direction.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#canResolveTextDirection()>
pub fn AlertController_RecycleListView::can_resolve_text_direction(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_view_parent().can_resolve_text_direction()
}

///|
/// Tells if this view parent text direction is resolved.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#isTextDirectionResolved()>
pub fn AlertController_RecycleListView::is_text_direction_resolved(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_view_parent().is_text_direction_resolved()
}

///|
/// Return this view parent text direction.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#getTextDirection()>
pub fn AlertController_RecycleListView::text_direction(
  self : AlertController_RecycleListView,
) -> Int32 {
  self.as_view_parent().text_direction()
}

///|
/// Tells if this view parent can resolve the text alignment.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#canResolveTextAlignment()>
pub fn AlertController_RecycleListView::can_resolve_text_alignment(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_view_parent().can_resolve_text_alignment()
}

///|
/// Tells if this view parent text alignment is resolved.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#isTextAlignmentResolved()>
pub fn AlertController_RecycleListView::is_text_alignment_resolved(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_view_parent().is_text_alignment_resolved()
}

///|
/// Return this view parent text alignment.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#getTextAlignment()>
pub fn AlertController_RecycleListView::text_alignment(
  self : AlertController_RecycleListView,
) -> Int32 {
  self.as_view_parent().text_alignment()
}

///|
/// Returns the ordered list of resource ID that are considered when resolving attribute values for this `View`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAttributeResolutionStack(int)>
pub fn AlertController_RecycleListView::get_attribute_resolution_stack(
  self : AlertController_RecycleListView,
  attribute : Int32,
) -> @JniRuntime.JIntArray raise @JniRuntime.JniError {
  self.as_view().get_attribute_resolution_stack(attribute)
}

///|
/// Returns the mapping of attribute resource ID to source resource ID where the attribute value was set.
/// signature: ()Ljava/util/Map<Ljava/lang/Integer;Ljava/lang/Integer;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAttributeSourceResourceMap()>
pub fn AlertController_RecycleListView::attribute_source_resource_map(
  self : AlertController_RecycleListView,
) -> @JavaUtil.Map[@JavaLang.Integer, @JavaLang.Integer] raise @JniRuntime.JniError {
  self.as_view().attribute_source_resource_map()
}

///|
/// Returns the resource ID for the style specified using `style="..."` in the `AttributeSet`'s backing XML element or `Resources#ID_NULL` otherwise if not specified or otherwise not applicable.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getExplicitStyle()>
pub fn AlertController_RecycleListView::explicit_style(
  self : AlertController_RecycleListView,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().explicit_style()
}

///|
/// Returns `true` when the View is attached and the system developer setting to show the layout bounds is enabled or `false` otherwise.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isShowingLayoutBounds()>
pub fn AlertController_RecycleListView::is_showing_layout_bounds(
  self : AlertController_RecycleListView,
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
] AlertController_RecycleListView::save_attribute_data_for_styleable(
  self : AlertController_RecycleListView,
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
pub fn AlertController_RecycleListView::to_string_(
  self : AlertController_RecycleListView,
) -> String? {
  self.as_view().to_string_()
}

///|
/// Returns the size of the vertical faded edges used to indicate that more content in this view is visible.
/// Docs: <https://developer.android.com/reference/android/view/View#getVerticalFadingEdgeLength()>
pub fn AlertController_RecycleListView::vertical_fading_edge_length(
  self : AlertController_RecycleListView,
) -> Int32 {
  self.as_view().vertical_fading_edge_length()
}

///|
/// Set the size of the faded edge used to indicate that more content in this view is available.
/// Docs: <https://developer.android.com/reference/android/view/View#setFadingEdgeLength(int)>
pub fn AlertController_RecycleListView::set_fading_edge_length(
  self : AlertController_RecycleListView,
  length : Int32,
) -> Unit {
  self.as_view().set_fading_edge_length(length)
}

///|
/// Clears the request and callback previously set through `View#setPendingCredentialRequest`.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#clearPendingCredentialRequest()>
pub fn AlertController_RecycleListView::clear_pending_credential_request(
  self : AlertController_RecycleListView,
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
] AlertController_RecycleListView::set_pending_credential_request(
  self : AlertController_RecycleListView,
  request : T0,
  callback : T1,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_pending_credential_request(request, callback)
}

///|
/// Returns the size of the horizontal faded edges used to indicate that more content in this view is visible.
/// Docs: <https://developer.android.com/reference/android/view/View#getHorizontalFadingEdgeLength()>
pub fn AlertController_RecycleListView::horizontal_fading_edge_length(
  self : AlertController_RecycleListView,
) -> Int32 {
  self.as_view().horizontal_fading_edge_length()
}

///|
/// Returns the height of the horizontal scrollbar.
/// Docs: <https://developer.android.com/reference/android/view/View#getHorizontalScrollbarHeight()>
pub fn AlertController_RecycleListView::horizontal_scrollbar_height(
  self : AlertController_RecycleListView,
) -> Int32 {
  self.as_view().horizontal_scrollbar_height()
}

///|
/// Defines the vertical scrollbar thumb drawable
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setVerticalScrollbarThumbDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] AlertController_RecycleListView::set_vertical_scrollbar_thumb_drawable(
  self : AlertController_RecycleListView,
  drawable : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_vertical_scrollbar_thumb_drawable(drawable)
}

///|
/// Defines the vertical scrollbar track drawable
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setVerticalScrollbarTrackDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] AlertController_RecycleListView::set_vertical_scrollbar_track_drawable(
  self : AlertController_RecycleListView,
  drawable : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_vertical_scrollbar_track_drawable(drawable)
}

///|
/// Defines the horizontal thumb drawable
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setHorizontalScrollbarThumbDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] AlertController_RecycleListView::set_horizontal_scrollbar_thumb_drawable(
  self : AlertController_RecycleListView,
  drawable : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_horizontal_scrollbar_thumb_drawable(drawable)
}

///|
/// Defines the horizontal track drawable
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setHorizontalScrollbarTrackDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] AlertController_RecycleListView::set_horizontal_scrollbar_track_drawable(
  self : AlertController_RecycleListView,
  drawable : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_horizontal_scrollbar_track_drawable(drawable)
}

///|
/// Returns the currently configured Drawable for the thumb of the vertical scroll bar if it exists, null otherwise.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getVerticalScrollbarThumbDrawable()>
pub fn AlertController_RecycleListView::vertical_scrollbar_thumb_drawable(
  self : AlertController_RecycleListView,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  self.as_view().vertical_scrollbar_thumb_drawable()
}

///|
/// Returns the currently configured Drawable for the track of the vertical scroll bar if it exists, null otherwise.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getVerticalScrollbarTrackDrawable()>
pub fn AlertController_RecycleListView::vertical_scrollbar_track_drawable(
  self : AlertController_RecycleListView,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  self.as_view().vertical_scrollbar_track_drawable()
}

///|
/// Returns the currently configured Drawable for the thumb of the horizontal scroll bar if it exists, null otherwise.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHorizontalScrollbarThumbDrawable()>
pub fn AlertController_RecycleListView::horizontal_scrollbar_thumb_drawable(
  self : AlertController_RecycleListView,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  self.as_view().horizontal_scrollbar_thumb_drawable()
}

///|
/// Returns the currently configured Drawable for the track of the horizontal scroll bar if it exists, null otherwise.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHorizontalScrollbarTrackDrawable()>
pub fn AlertController_RecycleListView::horizontal_scrollbar_track_drawable(
  self : AlertController_RecycleListView,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  self.as_view().horizontal_scrollbar_track_drawable()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#getVerticalScrollbarPosition()>
pub fn AlertController_RecycleListView::vertical_scrollbar_position(
  self : AlertController_RecycleListView,
) -> Int32 {
  self.as_view().vertical_scrollbar_position()
}

///|
/// Sets the state of the scroll indicators specified by the mask.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollIndicators(int,%20int)>
pub fn AlertController_RecycleListView::set_scroll_indicators_int(
  self : AlertController_RecycleListView,
  indicators : Int32,
  mask : Int32,
) -> Unit {
  self.as_view().set_scroll_indicators_int(indicators, mask)
}

///|
/// Returns a bitmask representing the enabled scroll indicators.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollIndicators()>
pub fn AlertController_RecycleListView::scroll_indicators(
  self : AlertController_RecycleListView,
) -> Int32 {
  self.as_view().scroll_indicators()
}

///|
/// Register a callback to be invoked when the scroll X or Y positions of this view change.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnScrollChangeListener(android.view.View.OnScrollChangeListener)>
pub fn[T : @AndroidView.IsView_OnScrollChangeListener] AlertController_RecycleListView::set_on_scroll_change_listener(
  self : AlertController_RecycleListView,
  l : T,
) -> Unit {
  self.as_view().set_on_scroll_change_listener(l)
}

///|
/// Register a callback to be invoked when focus of this view changed.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnFocusChangeListener(android.view.View.OnFocusChangeListener)>
pub fn[T : @AndroidView.IsView_OnFocusChangeListener] AlertController_RecycleListView::set_on_focus_change_listener(
  self : AlertController_RecycleListView,
  l : T,
) -> Unit {
  self.as_view().set_on_focus_change_listener(l)
}

///|
/// Add a listener that will be called when the bounds of the view change due to layout processing.
/// Docs: <https://developer.android.com/reference/android/view/View#addOnLayoutChangeListener(android.view.View.OnLayoutChangeListener)>
pub fn[T : @AndroidView.IsView_OnLayoutChangeListener] AlertController_RecycleListView::add_on_layout_change_listener(
  self : AlertController_RecycleListView,
  listener : T,
) -> Unit {
  self.as_view().add_on_layout_change_listener(listener)
}

///|
/// Remove a listener for layout changes.
/// Docs: <https://developer.android.com/reference/android/view/View#removeOnLayoutChangeListener(android.view.View.OnLayoutChangeListener)>
pub fn[T : @AndroidView.IsView_OnLayoutChangeListener] AlertController_RecycleListView::remove_on_layout_change_listener(
  self : AlertController_RecycleListView,
  listener : T,
) -> Unit {
  self.as_view().remove_on_layout_change_listener(listener)
}

///|
/// Add a listener for attach state changes.
/// Docs: <https://developer.android.com/reference/android/view/View#addOnAttachStateChangeListener(android.view.View.OnAttachStateChangeListener)>
pub fn[T : @AndroidView.IsView_OnAttachStateChangeListener] AlertController_RecycleListView::add_on_attach_state_change_listener(
  self : AlertController_RecycleListView,
  listener : T,
) -> Unit {
  self.as_view().add_on_attach_state_change_listener(listener)
}

///|
/// Remove a listener for attach state changes.
/// Docs: <https://developer.android.com/reference/android/view/View#removeOnAttachStateChangeListener(android.view.View.OnAttachStateChangeListener)>
pub fn[T : @AndroidView.IsView_OnAttachStateChangeListener] AlertController_RecycleListView::remove_on_attach_state_change_listener(
  self : AlertController_RecycleListView,
  listener : T,
) -> Unit {
  self.as_view().remove_on_attach_state_change_listener(listener)
}

///|
/// Returns the focus-change callback registered for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getOnFocusChangeListener()>
pub fn AlertController_RecycleListView::on_focus_change_listener(
  self : AlertController_RecycleListView,
) -> @AndroidView.View_OnFocusChangeListener? {
  self.as_view().on_focus_change_listener()
}

///|
/// Return whether this view has an attached OnClickListener.
/// Docs: <https://developer.android.com/reference/android/view/View#hasOnClickListeners()>
pub fn AlertController_RecycleListView::has_on_click_listeners(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_view().has_on_click_listeners()
}

///|
/// Register a callback to be invoked when this view is clicked and held.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnLongClickListener(android.view.View.OnLongClickListener)>
pub fn[T : @AndroidView.IsView_OnLongClickListener] AlertController_RecycleListView::set_on_long_click_listener(
  self : AlertController_RecycleListView,
  l : T?,
) -> Unit {
  self.as_view().set_on_long_click_listener(l)
}

///|
/// Return whether this view has an attached OnLongClickListener.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#hasOnLongClickListeners()>
pub fn AlertController_RecycleListView::has_on_long_click_listeners(
  self : AlertController_RecycleListView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().has_on_long_click_listeners()
}

///|
/// Register a callback to be invoked when this view is context clicked.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnContextClickListener(android.view.View.OnContextClickListener)>
pub fn[T : @AndroidView.IsView_OnContextClickListener] AlertController_RecycleListView::set_on_context_click_listener(
  self : AlertController_RecycleListView,
  l : T?,
) -> Unit {
  self.as_view().set_on_context_click_listener(l)
}

///|
/// Register a callback to be invoked when the context menu for this view is being built.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnCreateContextMenuListener(android.view.View.OnCreateContextMenuListener)>
pub fn[T : @AndroidView.IsView_OnCreateContextMenuListener] AlertController_RecycleListView::set_on_create_context_menu_listener(
  self : AlertController_RecycleListView,
  l : T,
) -> Unit {
  self.as_view().set_on_create_context_menu_listener(l)
}

///|
/// Call this view's OnClickListener, if it is defined.
/// Docs: <https://developer.android.com/reference/android/view/View#performClick()>
pub fn AlertController_RecycleListView::perform_click(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_view().perform_click()
}

///|
/// Directly call any attached OnClickListener.
/// Docs: <https://developer.android.com/reference/android/view/View#callOnClick()>
pub fn AlertController_RecycleListView::call_on_click(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_view().call_on_click()
}

///|
/// Calls this view's OnLongClickListener, if it is defined.
/// Docs: <https://developer.android.com/reference/android/view/View#performLongClick()>
pub fn AlertController_RecycleListView::perform_long_click(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_view().perform_long_click()
}

///|
/// Calls this view's OnLongClickListener, if it is defined.
/// Docs: <https://developer.android.com/reference/android/view/View#performLongClick(float,%20float)>
pub fn AlertController_RecycleListView::perform_long_click_float_float(
  self : AlertController_RecycleListView,
  x : Float,
  y : Float,
) -> Bool {
  self.as_view().perform_long_click_float_float(x, y)
}

///|
/// Call this view's OnContextClickListener, if it is defined.
/// Docs: <https://developer.android.com/reference/android/view/View#performContextClick(float,%20float)>
pub fn AlertController_RecycleListView::perform_context_click_float_float(
  self : AlertController_RecycleListView,
  x : Float,
  y : Float,
) -> Bool {
  self.as_view().perform_context_click_float_float(x, y)
}

///|
/// Call this view's OnContextClickListener, if it is defined.
/// Docs: <https://developer.android.com/reference/android/view/View#performContextClick()>
pub fn AlertController_RecycleListView::perform_context_click(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_view().perform_context_click()
}

///|
/// Start an action mode with the default type `ActionMode#TYPE_PRIMARY`.
/// Docs: <https://developer.android.com/reference/android/view/View#startActionMode(android.view.ActionMode.Callback)>
pub fn[T : @AndroidView.IsActionMode_Callback] AlertController_RecycleListView::start_action_mode(
  self : AlertController_RecycleListView,
  callback : T,
) -> @AndroidView.ActionMode? {
  self.as_view().start_action_mode(callback)
}

///|
/// Start an action mode with the given type.
/// Docs: <https://developer.android.com/reference/android/view/View#startActionMode(android.view.ActionMode.Callback,%20int)>
pub fn[T : @AndroidView.IsActionMode_Callback] AlertController_RecycleListView::start_action_mode_int(
  self : AlertController_RecycleListView,
  callback : T,
  type_ : Int32,
) -> @AndroidView.ActionMode? {
  self.as_view().start_action_mode_int(callback, type_)
}

///|
/// Register a callback to be invoked when a hardware key is pressed in this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnKeyListener(android.view.View.OnKeyListener)>
pub fn[T : @AndroidView.IsView_OnKeyListener] AlertController_RecycleListView::set_on_key_listener(
  self : AlertController_RecycleListView,
  l : T,
) -> Unit {
  self.as_view().set_on_key_listener(l)
}

///|
/// Register a callback to be invoked when a touch event is sent to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnTouchListener(android.view.View.OnTouchListener)>
pub fn[T : @AndroidView.IsView_OnTouchListener] AlertController_RecycleListView::set_on_touch_listener(
  self : AlertController_RecycleListView,
  l : T,
) -> Unit {
  self.as_view().set_on_touch_listener(l)
}

///|
/// Register a callback to be invoked when a generic motion event is sent to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnGenericMotionListener(android.view.View.OnGenericMotionListener)>
pub fn[T : @AndroidView.IsView_OnGenericMotionListener] AlertController_RecycleListView::set_on_generic_motion_listener(
  self : AlertController_RecycleListView,
  l : T,
) -> Unit {
  self.as_view().set_on_generic_motion_listener(l)
}

///|
/// Register a callback to be invoked when a hover event is sent to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnHoverListener(android.view.View.OnHoverListener)>
pub fn[T : @AndroidView.IsView_OnHoverListener] AlertController_RecycleListView::set_on_hover_listener(
  self : AlertController_RecycleListView,
  l : T,
) -> Unit {
  self.as_view().set_on_hover_listener(l)
}

///|
/// Register a drag event listener callback object for this View.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnDragListener(android.view.View.OnDragListener)>
pub fn[T : @AndroidView.IsView_OnDragListener] AlertController_RecycleListView::set_on_drag_listener(
  self : AlertController_RecycleListView,
  l : T,
) -> Unit {
  self.as_view().set_on_drag_listener(l)
}

///|
/// Sets this view's preference for reveal behavior when it gains focus.
/// Docs: <https://developer.android.com/reference/android/view/View#setRevealOnFocusHint(boolean)>
pub fn AlertController_RecycleListView::set_reveal_on_focus_hint(
  self : AlertController_RecycleListView,
  reveal_on_focus : Bool,
) -> Unit {
  self.as_view().set_reveal_on_focus_hint(reveal_on_focus)
}

///|
/// Returns this view's preference for reveal behavior when it gains focus.
/// Docs: <https://developer.android.com/reference/android/view/View#getRevealOnFocusHint()>
pub fn AlertController_RecycleListView::reveal_on_focus_hint(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_view().reveal_on_focus_hint()
}

///|
/// Request that a rectangle of this view be visible on the screen, scrolling if necessary just enough.
/// Docs: <https://developer.android.com/reference/android/view/View#requestRectangleOnScreen(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] AlertController_RecycleListView::request_rectangle_on_screen(
  self : AlertController_RecycleListView,
  rectangle : T,
) -> Bool {
  self.as_view().request_rectangle_on_screen(rectangle)
}

///|
/// Request that a rectangle of this view be visible on the screen, scrolling if necessary just enough.
/// Docs: <https://developer.android.com/reference/android/view/View#requestRectangleOnScreen(android.graphics.Rect,%20boolean)>
pub fn[T : @AndroidGraphics.IsRect] AlertController_RecycleListView::request_rectangle_on_screen_bool(
  self : AlertController_RecycleListView,
  rectangle : T,
  immediate : Bool,
) -> Bool {
  self.as_view().request_rectangle_on_screen_bool(rectangle, immediate)
}

///|
/// Returns true if this view is focusable or if it contains a reachable View for which `#hasFocusable()` returns `true`.
/// Docs: <https://developer.android.com/reference/android/view/View#hasFocusable()>
pub fn AlertController_RecycleListView::has_focusable(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_view().has_focusable()
}

///|
/// Returns true if this view is focusable or if it contains a reachable View for which `#hasExplicitFocusable()` returns `true`.
/// Docs: <https://developer.android.com/reference/android/view/View#hasExplicitFocusable()>
pub fn AlertController_RecycleListView::has_explicit_focusable(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_view().has_explicit_focusable()
}

///|
/// Visually distinct portion of a window with window-like semantics are considered panes for accessibility purposes.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityPaneTitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] AlertController_RecycleListView::set_accessibility_pane_title(
  self : AlertController_RecycleListView,
  accessibility_pane_title : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_accessibility_pane_title(accessibility_pane_title)
}

///|
/// Get the title of the pane for purposes of accessibility.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAccessibilityPaneTitle()>
pub fn AlertController_RecycleListView::accessibility_pane_title(
  self : AlertController_RecycleListView,
) -> @JavaLang.CharSequence? raise @JniRuntime.JniError {
  self.as_view().accessibility_pane_title()
}

///|
/// Sends an accessibility event of the given type.
/// Docs: <https://developer.android.com/reference/android/view/View#sendAccessibilityEvent(int)>
pub fn AlertController_RecycleListView::send_accessibility_event(
  self : AlertController_RecycleListView,
  event_type : Int32,
) -> Unit {
  self.as_view().send_accessibility_event(event_type)
}

///|
/// Convenience method for sending a `AccessibilityEvent#TYPE_ANNOUNCEMENT` `AccessibilityEvent` to suggest that an accessibility service announce the specified text to its users.
/// Docs: <https://developer.android.com/reference/android/view/View#announceForAccessibility(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] AlertController_RecycleListView::announce_for_accessibility(
  self : AlertController_RecycleListView,
  text : T,
) -> Unit {
  self.as_view().announce_for_accessibility(text)
}

///|
/// Called when assist structure is being retrieved from a view as part of `android.app.Activity#onProvideAssistData Activity.onProvideAssistData`.
/// Docs: <https://developer.android.com/reference/android/view/View#onProvideStructure(android.view.ViewStructure)>
pub fn[T : @AndroidView.IsViewStructure] AlertController_RecycleListView::on_provide_structure(
  self : AlertController_RecycleListView,
  structure : T,
) -> Unit {
  self.as_view().on_provide_structure(structure)
}

///|
/// Called when assist structure is being retrieved from a view as part of `android.app.Activity#onProvideAssistData Activity.onProvideAssistData` to generate additional virtual structure
/// Docs: <https://developer.android.com/reference/android/view/View#onProvideVirtualStructure(android.view.ViewStructure)>
pub fn[T : @AndroidView.IsViewStructure] AlertController_RecycleListView::on_provide_virtual_structure(
  self : AlertController_RecycleListView,
  structure : T,
) -> Unit {
  self.as_view().on_provide_virtual_structure(structure)
}

///|
/// Populates a `ViewStructure` containing virtual children to fullfil an autofill request.
/// Docs: <https://developer.android.com/reference/android/view/View#onProvideAutofillVirtualStructure(android.view.ViewStructure,%20int)>
pub fn[T : @AndroidView.IsViewStructure] AlertController_RecycleListView::on_provide_autofill_virtual_structure(
  self : AlertController_RecycleListView,
  structure : T,
  flags : Int32,
) -> Unit {
  self.as_view().on_provide_autofill_virtual_structure(structure, flags)
}

///|
/// Sets the listener to be `#performReceiveContent used` to handle insertion of content into this view.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setOnReceiveContentListener(java.lang.String[],%20android.view.OnReceiveContentListener)>
pub fn[T : @AndroidView.IsOnReceiveContentListener] AlertController_RecycleListView::set_on_receive_content_listener(
  self : AlertController_RecycleListView,
  mime_types : @JniRuntime.JObjectArray[@JavaLang.JString]?,
  listener : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_on_receive_content_listener(mime_types, listener)
}

///|
/// Receives the given content.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#performReceiveContent(android.view.ContentInfo)>
pub fn[T : @AndroidView.IsContentInfo] AlertController_RecycleListView::perform_receive_content(
  self : AlertController_RecycleListView,
  payload : T,
) -> @AndroidView.ContentInfo? raise @JniRuntime.JniError {
  self.as_view().perform_receive_content(payload)
}

///|
/// Implements the default behavior for receiving content for this type of view.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#onReceiveContent(android.view.ContentInfo)>
pub fn[T : @AndroidView.IsContentInfo] AlertController_RecycleListView::on_receive_content(
  self : AlertController_RecycleListView,
  payload : T,
) -> @AndroidView.ContentInfo? raise @JniRuntime.JniError {
  self.as_view().on_receive_content(payload)
}

///|
/// Returns the MIME types accepted by `#performReceiveContent` for this view, as configured via `#setOnReceiveContentListener`.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getReceiveContentMimeTypes()>
pub fn AlertController_RecycleListView::receive_content_mime_types(
  self : AlertController_RecycleListView,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? raise @JniRuntime.JniError {
  self.as_view().receive_content_mime_types()
}

///|
/// Automatically fills the content of this view with the `value`.
/// Docs: <https://developer.android.com/reference/android/view/View#autofill(android.view.autofill.AutofillValue)>
pub fn[T : @AndroidViewAutofill.IsAutofillValue] AlertController_RecycleListView::autofill_autofill_value(
  self : AlertController_RecycleListView,
  value : T,
) -> Unit {
  self.as_view().autofill_autofill_value(value)
}

///|
/// Automatically fills the content of the virtual children within this view.
/// signature: (Landroid/util/SparseArray<Landroid/view/autofill/AutofillValue;>;)V
/// Docs: <https://developer.android.com/reference/android/view/View#autofill(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] AlertController_RecycleListView::autofill(
  self : AlertController_RecycleListView,
  values : T,
) -> Unit {
  self.as_view().autofill(values)
}

///|
/// Gets the unique, logical identifier of this view in the activity, for autofill purposes.
/// Docs: <https://developer.android.com/reference/android/view/View#getAutofillId()>
pub fn AlertController_RecycleListView::autofill_id(
  self : AlertController_RecycleListView,
) -> @AndroidViewAutofill.AutofillId? {
  self.as_view().autofill_id()
}

///|
/// Returns the `GetCredentialRequest` associated with the view.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getPendingCredentialRequest()>
pub fn AlertController_RecycleListView::pending_credential_request(
  self : AlertController_RecycleListView,
) -> @AndroidCredentials.GetCredentialRequest? raise @JniRuntime.JniError {
  self.as_view().pending_credential_request()
}

///|
/// Returns the callback that has previously been set up on this view through the `#setPendingCredentialRequest` API.
/// signature: ()Landroid/os/OutcomeReceiver<Landroid/credentials/GetCredentialResponse;Landroid/credentials/GetCredentialException;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getPendingCredentialCallback()>
pub fn AlertController_RecycleListView::pending_credential_callback(
  self : AlertController_RecycleListView,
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
pub fn[T : @AndroidViewAutofill.IsAutofillId] AlertController_RecycleListView::set_autofill_id(
  self : AlertController_RecycleListView,
  id : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_autofill_id(id)
}

///|
/// Describes the autofill type of this view, so an `android.service.autofill.AutofillService` can create the proper `AutofillValue` when autofilling the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getAutofillType()>
pub fn AlertController_RecycleListView::autofill_type(
  self : AlertController_RecycleListView,
) -> Int32 {
  self.as_view().autofill_type()
}

///|
/// Gets the hints that help an `android.service.autofill.AutofillService` determine how to autofill the view with the user's data.
/// Docs: <https://developer.android.com/reference/android/view/View#getAutofillHints()>
pub fn AlertController_RecycleListView::autofill_hints(
  self : AlertController_RecycleListView,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  self.as_view().autofill_hints()
}

///|
/// Gets the `View`'s current autofill value.
/// Docs: <https://developer.android.com/reference/android/view/View#getAutofillValue()>
pub fn AlertController_RecycleListView::autofill_value(
  self : AlertController_RecycleListView,
) -> @AndroidViewAutofill.AutofillValue? {
  self.as_view().autofill_value()
}

///|
/// Gets the mode for determining whether this view is important for autofill.
/// Docs: <https://developer.android.com/reference/android/view/View#getImportantForAutofill()>
pub fn AlertController_RecycleListView::important_for_autofill(
  self : AlertController_RecycleListView,
) -> Int32 {
  self.as_view().important_for_autofill()
}

///|
/// Sets the mode for determining whether this view is considered important for autofill.
/// Docs: <https://developer.android.com/reference/android/view/View#setImportantForAutofill(int)>
pub fn AlertController_RecycleListView::set_important_for_autofill(
  self : AlertController_RecycleListView,
  mode : Int32,
) -> Unit {
  self.as_view().set_important_for_autofill(mode)
}

///|
/// Hints the Android System whether the `android.app.assist.AssistStructure.ViewNode` associated with this view is considered important for autofill purposes.
/// Docs: <https://developer.android.com/reference/android/view/View#isImportantForAutofill()>
pub fn AlertController_RecycleListView::is_important_for_autofill(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_view().is_important_for_autofill()
}

///|
/// Sets content sensitivity mode to determine whether this view displays sensitive content (e.g.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setContentSensitivity(int)>
pub fn AlertController_RecycleListView::set_content_sensitivity(
  self : AlertController_RecycleListView,
  mode : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_content_sensitivity(mode)
}

///|
/// Gets content sensitivity mode to determine whether this view displays sensitive content.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getContentSensitivity()>
pub fn AlertController_RecycleListView::content_sensitivity(
  self : AlertController_RecycleListView,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().content_sensitivity()
}

///|
/// Returns whether this view displays sensitive content, based on the value explicitly set by `#setContentSensitivity(int)`.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isContentSensitive()>
pub fn AlertController_RecycleListView::is_content_sensitive(
  self : AlertController_RecycleListView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_content_sensitive()
}

///|
/// Gets the mode for determining whether this view is important for content capture.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getImportantForContentCapture()>
pub fn AlertController_RecycleListView::important_for_content_capture(
  self : AlertController_RecycleListView,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().important_for_content_capture()
}

///|
/// Sets the mode for determining whether this view is considered important for content capture.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setImportantForContentCapture(int)>
pub fn AlertController_RecycleListView::set_important_for_content_capture(
  self : AlertController_RecycleListView,
  mode : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_important_for_content_capture(mode)
}

///|
/// Hints the Android System whether this view is considered important for content capture, based on the value explicitly set by `#setImportantForContentCapture(int)` and heuristics when
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isImportantForContentCapture()>
pub fn AlertController_RecycleListView::is_important_for_content_capture(
  self : AlertController_RecycleListView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_important_for_content_capture()
}

///|
/// Sets the (optional) `ContentCaptureSession` associated with this view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setContentCaptureSession(android.view.contentcapture.ContentCaptureSession)>
pub fn[T : @AndroidViewContentcapture.IsContentCaptureSession] AlertController_RecycleListView::set_content_capture_session(
  self : AlertController_RecycleListView,
  content_capture_session : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_content_capture_session(content_capture_session)
}

///|
/// Gets the session used to notify content capture events.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getContentCaptureSession()>
pub fn AlertController_RecycleListView::content_capture_session(
  self : AlertController_RecycleListView,
) -> @AndroidViewContentcapture.ContentCaptureSession? raise @JniRuntime.JniError {
  self.as_view().content_capture_session()
}

///|
/// Computes whether this virtual autofill view is visible to the user.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isVisibleToUserForAutofill(int)>
pub fn AlertController_RecycleListView::is_visible_to_user_for_autofill(
  self : AlertController_RecycleListView,
  virtual_id : Int32,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_visible_to_user_for_autofill(virtual_id)
}

///|
/// Returns the delegate for implementing accessibility support via composition.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAccessibilityDelegate()>
pub fn AlertController_RecycleListView::accessibility_delegate(
  self : AlertController_RecycleListView,
) -> @AndroidView.View_AccessibilityDelegate? raise @JniRuntime.JniError {
  self.as_view().accessibility_delegate()
}

///|
/// Sets a delegate for implementing accessibility support via composition (as opposed to inheritance).
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityDelegate(android.view.View.AccessibilityDelegate)>
pub fn[T : @AndroidView.IsView_AccessibilityDelegate] AlertController_RecycleListView::set_accessibility_delegate(
  self : AlertController_RecycleListView,
  delegate : T?,
) -> Unit {
  self.as_view().set_accessibility_delegate(delegate)
}

///|
/// Returns the `View`'s state description.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getStateDescription()>
pub fn AlertController_RecycleListView::state_description(
  self : AlertController_RecycleListView,
) -> @JavaLang.CharSequence? raise @JniRuntime.JniError {
  self.as_view().state_description()
}

///|
/// Returns the `View`'s content description.
/// Docs: <https://developer.android.com/reference/android/view/View#getContentDescription()>
pub fn AlertController_RecycleListView::content_description(
  self : AlertController_RecycleListView,
) -> @JavaLang.CharSequence? {
  self.as_view().content_description()
}

///|
/// Sets the `View`'s state description.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setStateDescription(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] AlertController_RecycleListView::set_state_description(
  self : AlertController_RecycleListView,
  state_description : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_state_description(state_description)
}

///|
/// Sets the `View`'s content description.
/// Docs: <https://developer.android.com/reference/android/view/View#setContentDescription(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] AlertController_RecycleListView::set_content_description(
  self : AlertController_RecycleListView,
  content_description : T,
) -> Unit {
  self.as_view().set_content_description(content_description)
}

///|
/// Sets the id of a view that screen readers are requested to visit after this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityTraversalBefore(int)>
pub fn AlertController_RecycleListView::set_accessibility_traversal_before(
  self : AlertController_RecycleListView,
  before_id : Int32,
) -> Unit {
  self.as_view().set_accessibility_traversal_before(before_id)
}

///|
/// Gets the id of a view before which this one is visited in accessibility traversal.
/// Docs: <https://developer.android.com/reference/android/view/View#getAccessibilityTraversalBefore()>
pub fn AlertController_RecycleListView::accessibility_traversal_before(
  self : AlertController_RecycleListView,
) -> Int32 {
  self.as_view().accessibility_traversal_before()
}

///|
/// Sets the id of a view that screen readers are requested to visit before this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityTraversalAfter(int)>
pub fn AlertController_RecycleListView::set_accessibility_traversal_after(
  self : AlertController_RecycleListView,
  after_id : Int32,
) -> Unit {
  self.as_view().set_accessibility_traversal_after(after_id)
}

///|
/// Gets the id of a view after which this one is visited in accessibility traversal.
/// Docs: <https://developer.android.com/reference/android/view/View#getAccessibilityTraversalAfter()>
pub fn AlertController_RecycleListView::accessibility_traversal_after(
  self : AlertController_RecycleListView,
) -> Int32 {
  self.as_view().accessibility_traversal_after()
}

///|
/// Gets the id of a view for which this view serves as a label for accessibility purposes.
/// Docs: <https://developer.android.com/reference/android/view/View#getLabelFor()>
pub fn AlertController_RecycleListView::label_for(
  self : AlertController_RecycleListView,
) -> Int32 {
  self.as_view().label_for()
}

///|
/// Sets the id of a view for which this view serves as a label for accessibility purposes.
/// Docs: <https://developer.android.com/reference/android/view/View#setLabelFor(int)>
pub fn AlertController_RecycleListView::set_label_for(
  self : AlertController_RecycleListView,
  id : Int32,
) -> Unit {
  self.as_view().set_label_for(id)
}

///|
/// Returns true if this view has focus
/// Docs: <https://developer.android.com/reference/android/view/View#isFocused()>
pub fn AlertController_RecycleListView::is_focused(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_view().is_focused()
}

///|
/// Indicates whether this view is one of the set of scrollable containers in its window.
/// Docs: <https://developer.android.com/reference/android/view/View#isScrollContainer()>
pub fn AlertController_RecycleListView::is_scroll_container(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_view().is_scroll_container()
}

///|
/// Change whether this view is one of the set of scrollable containers in its window.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollContainer(boolean)>
pub fn AlertController_RecycleListView::set_scroll_container(
  self : AlertController_RecycleListView,
  is_scroll_container : Bool,
) -> Unit {
  self.as_view().set_scroll_container(is_scroll_container)
}

///|
/// Returns the quality of the drawing cache.
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingCacheQuality()>
pub fn AlertController_RecycleListView::drawing_cache_quality(
  self : AlertController_RecycleListView,
) -> Int32 {
  self.as_view().drawing_cache_quality()
}

///|
/// Set the drawing cache quality of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setDrawingCacheQuality(int)>
pub fn AlertController_RecycleListView::set_drawing_cache_quality(
  self : AlertController_RecycleListView,
  quality : Int32,
) -> Unit {
  self.as_view().set_drawing_cache_quality(quality)
}

///|
/// Returns whether the screen should remain on, corresponding to the current value of `#KEEP_SCREEN_ON`.
/// Docs: <https://developer.android.com/reference/android/view/View#getKeepScreenOn()>
pub fn AlertController_RecycleListView::keep_screen_on(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_view().keep_screen_on()
}

///|
/// Controls whether the screen should remain on, modifying the value of `#KEEP_SCREEN_ON`.
/// Docs: <https://developer.android.com/reference/android/view/View#setKeepScreenOn(boolean)>
pub fn AlertController_RecycleListView::set_keep_screen_on(
  self : AlertController_RecycleListView,
  keep_screen_on : Bool,
) -> Unit {
  self.as_view().set_keep_screen_on(keep_screen_on)
}

///|
/// Gets the id of the view to use when the next focus is `#FOCUS_LEFT`.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextFocusLeftId()>
pub fn AlertController_RecycleListView::next_focus_left_id(
  self : AlertController_RecycleListView,
) -> Int32 {
  self.as_view().next_focus_left_id()
}

///|
/// Sets the id of the view to use when the next focus is `#FOCUS_LEFT`.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextFocusLeftId(int)>
pub fn AlertController_RecycleListView::set_next_focus_left_id(
  self : AlertController_RecycleListView,
  next_focus_left_id : Int32,
) -> Unit {
  self.as_view().set_next_focus_left_id(next_focus_left_id)
}

///|
/// Gets the id of the view to use when the next focus is `#FOCUS_RIGHT`.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextFocusRightId()>
pub fn AlertController_RecycleListView::next_focus_right_id(
  self : AlertController_RecycleListView,
) -> Int32 {
  self.as_view().next_focus_right_id()
}

///|
/// Sets the id of the view to use when the next focus is `#FOCUS_RIGHT`.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextFocusRightId(int)>
pub fn AlertController_RecycleListView::set_next_focus_right_id(
  self : AlertController_RecycleListView,
  next_focus_right_id : Int32,
) -> Unit {
  self.as_view().set_next_focus_right_id(next_focus_right_id)
}

///|
/// Gets the id of the view to use when the next focus is `#FOCUS_UP`.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextFocusUpId()>
pub fn AlertController_RecycleListView::next_focus_up_id(
  self : AlertController_RecycleListView,
) -> Int32 {
  self.as_view().next_focus_up_id()
}

///|
/// Sets the id of the view to use when the next focus is `#FOCUS_UP`.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextFocusUpId(int)>
pub fn AlertController_RecycleListView::set_next_focus_up_id(
  self : AlertController_RecycleListView,
  next_focus_up_id : Int32,
) -> Unit {
  self.as_view().set_next_focus_up_id(next_focus_up_id)
}

///|
/// Gets the id of the view to use when the next focus is `#FOCUS_DOWN`.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextFocusDownId()>
pub fn AlertController_RecycleListView::next_focus_down_id(
  self : AlertController_RecycleListView,
) -> Int32 {
  self.as_view().next_focus_down_id()
}

///|
/// Sets the id of the view to use when the next focus is `#FOCUS_DOWN`.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextFocusDownId(int)>
pub fn AlertController_RecycleListView::set_next_focus_down_id(
  self : AlertController_RecycleListView,
  next_focus_down_id : Int32,
) -> Unit {
  self.as_view().set_next_focus_down_id(next_focus_down_id)
}

///|
/// Gets the id of the view to use when the next focus is `#FOCUS_FORWARD`.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextFocusForwardId()>
pub fn AlertController_RecycleListView::next_focus_forward_id(
  self : AlertController_RecycleListView,
) -> Int32 {
  self.as_view().next_focus_forward_id()
}

///|
/// Sets the id of the view to use when the next focus is `#FOCUS_FORWARD`.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextFocusForwardId(int)>
pub fn AlertController_RecycleListView::set_next_focus_forward_id(
  self : AlertController_RecycleListView,
  next_focus_forward_id : Int32,
) -> Unit {
  self.as_view().set_next_focus_forward_id(next_focus_forward_id)
}

///|
/// Gets the id of the root of the next keyboard navigation cluster.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextClusterForwardId()>
pub fn AlertController_RecycleListView::next_cluster_forward_id(
  self : AlertController_RecycleListView,
) -> Int32 {
  self.as_view().next_cluster_forward_id()
}

///|
/// Sets the id of the view to use as the root of the next keyboard navigation cluster.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextClusterForwardId(int)>
pub fn AlertController_RecycleListView::set_next_cluster_forward_id(
  self : AlertController_RecycleListView,
  next_cluster_forward_id : Int32,
) -> Unit {
  self.as_view().set_next_cluster_forward_id(next_cluster_forward_id)
}

///|
/// Returns the visibility of this view and all of its ancestors
/// Docs: <https://developer.android.com/reference/android/view/View#isShown()>
pub fn AlertController_RecycleListView::is_shown(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_view().is_shown()
}

///|
/// Called by the view hierarchy when the content insets for a window have changed, to allow it to adjust its content to fit within those windows.
/// Docs: <https://developer.android.com/reference/android/view/View#fitSystemWindows(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] AlertController_RecycleListView::fit_system_windows(
  self : AlertController_RecycleListView,
  insets : T,
) -> Bool {
  self.as_view().fit_system_windows(insets)
}

///|
/// Called when the view should apply `WindowInsets` according to its internal policy.
/// Docs: <https://developer.android.com/reference/android/view/View#onApplyWindowInsets(android.view.WindowInsets)>
pub fn[T : @AndroidView.IsWindowInsets] AlertController_RecycleListView::on_apply_window_insets(
  self : AlertController_RecycleListView,
  insets : T,
) -> @AndroidView.WindowInsets? {
  self.as_view().on_apply_window_insets(insets)
}

///|
/// Set an `OnApplyWindowInsetsListener` to take over the policy for applying window insets to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnApplyWindowInsetsListener(android.view.View.OnApplyWindowInsetsListener)>
pub fn[T : @AndroidView.IsView_OnApplyWindowInsetsListener] AlertController_RecycleListView::set_on_apply_window_insets_listener(
  self : AlertController_RecycleListView,
  listener : T,
) -> Unit {
  self.as_view().set_on_apply_window_insets_listener(listener)
}

///|
/// Sets a list of areas within this view's post-layout coordinate space where the system should not intercept touch or other pointing device gestures.
/// signature: (Ljava/util/List<Landroid/graphics/Rect;>;)V
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setSystemGestureExclusionRects(java.util.List)>
pub fn[T : @JavaUtil.IsList] AlertController_RecycleListView::set_system_gesture_exclusion_rects(
  self : AlertController_RecycleListView,
  rects : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_system_gesture_exclusion_rects(rects)
}

///|
/// Retrieve the list of areas within this view's post-layout coordinate space where the system should not intercept touch or other pointing device gestures.
/// signature: ()Ljava/util/List<Landroid/graphics/Rect;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getSystemGestureExclusionRects()>
pub fn AlertController_RecycleListView::system_gesture_exclusion_rects(
  self : AlertController_RecycleListView,
) -> @JavaUtil.List[@AndroidGraphics.Rect] raise @JniRuntime.JniError {
  self.as_view().system_gesture_exclusion_rects()
}

///|
/// Set a preference to keep the bounds of this view clear from floating windows above this view's window.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setPreferKeepClear(boolean)>
pub fn AlertController_RecycleListView::set_prefer_keep_clear(
  self : AlertController_RecycleListView,
  prefer_keep_clear : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_prefer_keep_clear(prefer_keep_clear)
}

///|
/// Retrieve the preference for this view to be kept clear.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isPreferKeepClear()>
pub fn AlertController_RecycleListView::is_prefer_keep_clear(
  self : AlertController_RecycleListView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_prefer_keep_clear()
}

///|
/// Set a preference to keep the provided rects clear from floating windows above this view's window.
/// signature: (Ljava/util/List<Landroid/graphics/Rect;>;)V
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setPreferKeepClearRects(java.util.List)>
pub fn[T : @JavaUtil.IsList] AlertController_RecycleListView::set_prefer_keep_clear_rects(
  self : AlertController_RecycleListView,
  rects : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_prefer_keep_clear_rects(rects)
}

///|
/// signature: ()Ljava/util/List<Landroid/graphics/Rect;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getPreferKeepClearRects()>
pub fn AlertController_RecycleListView::prefer_keep_clear_rects(
  self : AlertController_RecycleListView,
) -> @JavaUtil.List[@AndroidGraphics.Rect] raise @JniRuntime.JniError {
  self.as_view().prefer_keep_clear_rects()
}

///|
/// Set the amount of offset applied to this view's stylus handwriting bounds.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setHandwritingBoundsOffsets(float,%20float,%20float,%20float)>
pub fn AlertController_RecycleListView::set_handwriting_bounds_offsets(
  self : AlertController_RecycleListView,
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
pub fn AlertController_RecycleListView::handwriting_bounds_offset_left(
  self : AlertController_RecycleListView,
) -> Float raise @JniRuntime.JniError {
  self.as_view().handwriting_bounds_offset_left()
}

///|
/// Return the amount of offset applied to the top edge of this view's handwriting bounds, in the unit of pixel.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHandwritingBoundsOffsetTop()>
pub fn AlertController_RecycleListView::handwriting_bounds_offset_top(
  self : AlertController_RecycleListView,
) -> Float raise @JniRuntime.JniError {
  self.as_view().handwriting_bounds_offset_top()
}

///|
/// Return the amount of offset applied to the right edge of this view's handwriting bounds, in the unit of pixel.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHandwritingBoundsOffsetRight()>
pub fn AlertController_RecycleListView::handwriting_bounds_offset_right(
  self : AlertController_RecycleListView,
) -> Float raise @JniRuntime.JniError {
  self.as_view().handwriting_bounds_offset_right()
}

///|
/// Return the amount of offset applied to the bottom edge of this view's handwriting bounds, in the unit of pixel.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHandwritingBoundsOffsetBottom()>
pub fn AlertController_RecycleListView::handwriting_bounds_offset_bottom(
  self : AlertController_RecycleListView,
) -> Float raise @JniRuntime.JniError {
  self.as_view().handwriting_bounds_offset_bottom()
}

///|
/// Sets a callback which should be called when a stylus `MotionEvent` occurs within this view's bounds.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setHandwritingDelegatorCallback(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] AlertController_RecycleListView::set_handwriting_delegator_callback(
  self : AlertController_RecycleListView,
  callback : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_handwriting_delegator_callback(callback)
}

///|
/// Returns the callback set by `#setHandwritingDelegatorCallback` which should be called when a stylus `MotionEvent` occurs within this view's bounds.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHandwritingDelegatorCallback()>
pub fn AlertController_RecycleListView::handwriting_delegator_callback(
  self : AlertController_RecycleListView,
) -> @JavaLang.Runnable? raise @JniRuntime.JniError {
  self.as_view().handwriting_delegator_callback()
}

///|
/// Specifies that this view may act as a handwriting initiation delegator for a delegate editor view from the specified package.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAllowedHandwritingDelegatePackage(java.lang.String)>
pub fn AlertController_RecycleListView::set_allowed_handwriting_delegate_package(
  self : AlertController_RecycleListView,
  allowed_package_name : String?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_allowed_handwriting_delegate_package(allowed_package_name)
}

///|
/// Returns the allowed package for delegate editor views for which this view may act as a handwriting delegator, as set by `#setAllowedHandwritingDelegatePackage`.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAllowedHandwritingDelegatePackageName()>
pub fn AlertController_RecycleListView::allowed_handwriting_delegate_package_name(
  self : AlertController_RecycleListView,
) -> String? raise @JniRuntime.JniError {
  self.as_view().allowed_handwriting_delegate_package_name()
}

///|
/// Sets this view to be a handwriting delegate.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setIsHandwritingDelegate(boolean)>
pub fn AlertController_RecycleListView::set_is_handwriting_delegate(
  self : AlertController_RecycleListView,
  is_handwriting_delegate : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_is_handwriting_delegate(is_handwriting_delegate)
}

///|
/// Returns whether this view has been set as a handwriting delegate by #setIsHandwritingDelegate}.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isHandwritingDelegate()>
pub fn AlertController_RecycleListView::is_handwriting_delegate(
  self : AlertController_RecycleListView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_handwriting_delegate()
}

///|
/// Specifies that a view from the specified package may act as a handwriting delegator for this delegate editor view.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAllowedHandwritingDelegatorPackage(java.lang.String)>
pub fn AlertController_RecycleListView::set_allowed_handwriting_delegator_package(
  self : AlertController_RecycleListView,
  allowed_package_name : String?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_allowed_handwriting_delegator_package(allowed_package_name)
}

///|
/// Returns the allowed package for views which may act as a handwriting delegator for this delegate editor view, as set by `#setAllowedHandwritingDelegatorPackage`.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAllowedHandwritingDelegatorPackageName()>
pub fn AlertController_RecycleListView::allowed_handwriting_delegator_package_name(
  self : AlertController_RecycleListView,
) -> String? raise @JniRuntime.JniError {
  self.as_view().allowed_handwriting_delegator_package_name()
}

///|
/// Sets flags configuring the handwriting delegation behavior for this delegate editor view.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setHandwritingDelegateFlags(int)>
pub fn AlertController_RecycleListView::set_handwriting_delegate_flags(
  self : AlertController_RecycleListView,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_handwriting_delegate_flags(flags)
}

///|
/// Returns flags configuring the handwriting delegation behavior for this delegate editor view, as set by `#setHandwritingDelegateFlags`.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHandwritingDelegateFlags()>
pub fn AlertController_RecycleListView::handwriting_delegate_flags(
  self : AlertController_RecycleListView,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().handwriting_delegate_flags()
}

///|
/// Gets the coordinates of this view in the coordinate space of the `Surface` that contains the view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getLocationInSurface(int[])>
pub fn AlertController_RecycleListView::get_location_in_surface(
  self : AlertController_RecycleListView,
  location : @JniRuntime.JIntArray,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().get_location_in_surface(location)
}

///|
/// Provide original WindowInsets that are dispatched to the view hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#getRootWindowInsets()>
pub fn AlertController_RecycleListView::root_window_insets(
  self : AlertController_RecycleListView,
) -> @AndroidView.WindowInsets? {
  self.as_view().root_window_insets()
}

///|
/// Retrieves the single `WindowInsetsController` of the window this view is attached to.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowInsetsController()>
pub fn AlertController_RecycleListView::window_insets_controller(
  self : AlertController_RecycleListView,
) -> @AndroidView.WindowInsetsController? raise @JniRuntime.JniError {
  self.as_view().window_insets_controller()
}

///|
/// Walk up the View hierarchy to find the nearest `OnBackInvokedDispatcher`.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#findOnBackInvokedDispatcher()>
pub fn AlertController_RecycleListView::find_on_back_invoked_dispatcher(
  self : AlertController_RecycleListView,
) -> @AndroidWindow.OnBackInvokedDispatcher? raise @JniRuntime.JniError {
  self.as_view().find_on_back_invoked_dispatcher()
}

///|
/// Compute insets that should be consumed by this view and the ones that should propagate to those under it.
/// Docs: <https://developer.android.com/reference/android/view/View#computeSystemWindowInsets(android.view.WindowInsets,%20android.graphics.Rect)>
pub fn[T0 : @AndroidView.IsWindowInsets, T1 : @AndroidGraphics.IsRect] AlertController_RecycleListView::compute_system_window_insets(
  self : AlertController_RecycleListView,
  in_ : T0,
  out_local_insets : T1,
) -> @AndroidView.WindowInsets? {
  self.as_view().compute_system_window_insets(in_, out_local_insets)
}

///|
/// Sets whether or not this view should account for system screen decorations such as the status bar and inset its content; that is, controlling whether the default implementation of `#fitSystemWindows(Rect)`
/// Docs: <https://developer.android.com/reference/android/view/View#setFitsSystemWindows(boolean)>
pub fn AlertController_RecycleListView::set_fits_system_windows(
  self : AlertController_RecycleListView,
  fit_system_windows : Bool,
) -> Unit {
  self.as_view().set_fits_system_windows(fit_system_windows)
}

///|
/// Check for state of `#setFitsSystemWindows(boolean)`.
/// Docs: <https://developer.android.com/reference/android/view/View#getFitsSystemWindows()>
pub fn AlertController_RecycleListView::fits_system_windows(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_view().fits_system_windows()
}

///|
/// Ask that a new dispatch of `#onApplyWindowInsets(WindowInsets)` be performed.
/// Docs: <https://developer.android.com/reference/android/view/View#requestApplyInsets()>
pub fn AlertController_RecycleListView::request_apply_insets(
  self : AlertController_RecycleListView,
) -> Unit {
  self.as_view().request_apply_insets()
}

///|
/// Returns the visibility status for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getVisibility()>
pub fn AlertController_RecycleListView::visibility(
  self : AlertController_RecycleListView,
) -> Int32 {
  self.as_view().visibility()
}

///|
/// Set the visibility state of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setVisibility(int)>
pub fn AlertController_RecycleListView::set_visibility(
  self : AlertController_RecycleListView,
  visibility : Int32,
) -> Unit {
  self.as_view().set_visibility(visibility)
}

///|
/// Returns the enabled status for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isEnabled()>
pub fn AlertController_RecycleListView::is_enabled(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_view().is_enabled()
}

///|
/// Set the enabled state of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setEnabled(boolean)>
pub fn AlertController_RecycleListView::set_enabled(
  self : AlertController_RecycleListView,
  enabled : Bool,
) -> Unit {
  self.as_view().set_enabled(enabled)
}

///|
/// Set whether this view can receive the focus.
/// Docs: <https://developer.android.com/reference/android/view/View#setFocusable(boolean)>
pub fn AlertController_RecycleListView::set_focusable(
  self : AlertController_RecycleListView,
  focusable : Bool,
) -> Unit {
  self.as_view().set_focusable(focusable)
}

///|
/// Sets the hints that help an `android.service.autofill.AutofillService` determine how to autofill the view with the user's data.
/// Docs: <https://developer.android.com/reference/android/view/View#setAutofillHints(java.lang.String[])>
pub fn AlertController_RecycleListView::set_autofill_hints(
  self : AlertController_RecycleListView,
  autofill_hints : @JniRuntime.JObjectArray[@JavaLang.JString]?,
) -> Unit {
  self.as_view().set_autofill_hints(autofill_hints)
}

///|
/// Set whether this view should have sound effects enabled for events such as clicking and touching.
/// Docs: <https://developer.android.com/reference/android/view/View#setSoundEffectsEnabled(boolean)>
pub fn AlertController_RecycleListView::set_sound_effects_enabled(
  self : AlertController_RecycleListView,
  sound_effects_enabled : Bool,
) -> Unit {
  self.as_view().set_sound_effects_enabled(sound_effects_enabled)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#isSoundEffectsEnabled()>
pub fn AlertController_RecycleListView::is_sound_effects_enabled(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_view().is_sound_effects_enabled()
}

///|
/// Set whether this view should have haptic feedback for events such as long presses.
/// Docs: <https://developer.android.com/reference/android/view/View#setHapticFeedbackEnabled(boolean)>
pub fn AlertController_RecycleListView::set_haptic_feedback_enabled(
  self : AlertController_RecycleListView,
  haptic_feedback_enabled : Bool,
) -> Unit {
  self.as_view().set_haptic_feedback_enabled(haptic_feedback_enabled)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#isHapticFeedbackEnabled()>
pub fn AlertController_RecycleListView::is_haptic_feedback_enabled(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_view().is_haptic_feedback_enabled()
}

///|
/// Set the layout direction for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setLayoutDirection(int)>
pub fn AlertController_RecycleListView::set_layout_direction(
  self : AlertController_RecycleListView,
  layout_direction : Int32,
) -> Unit {
  self.as_view().set_layout_direction(layout_direction)
}

///|
/// Set whether this view is currently tracking transient state that the framework should attempt to preserve when possible.
/// Docs: <https://developer.android.com/reference/android/view/View#setHasTransientState(boolean)>
pub fn AlertController_RecycleListView::set_has_transient_state(
  self : AlertController_RecycleListView,
  has_transient_state : Bool,
) -> Unit {
  self.as_view().set_has_transient_state(has_transient_state)
}

///|
/// Returns true if this view is currently attached to a window.
/// Docs: <https://developer.android.com/reference/android/view/View#isAttachedToWindow()>
pub fn AlertController_RecycleListView::is_attached_to_window(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_view().is_attached_to_window()
}

///|
/// Returns true if this view has been through at least one layout since it was last attached to or detached from a window.
/// Docs: <https://developer.android.com/reference/android/view/View#isLaidOut()>
pub fn AlertController_RecycleListView::is_laid_out(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_view().is_laid_out()
}

///|
/// If this view doesn't do any drawing on its own, set this flag to allow further optimizations.
/// Docs: <https://developer.android.com/reference/android/view/View#setWillNotDraw(boolean)>
pub fn AlertController_RecycleListView::set_will_not_draw(
  self : AlertController_RecycleListView,
  will_not_draw : Bool,
) -> Unit {
  self.as_view().set_will_not_draw(will_not_draw)
}

///|
/// Returns whether or not this View draws on its own.
/// Docs: <https://developer.android.com/reference/android/view/View#willNotDraw()>
pub fn AlertController_RecycleListView::will_not_draw(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_view().will_not_draw()
}

///|
/// When a View's drawing cache is enabled, drawing is redirected to an offscreen bitmap.
/// Docs: <https://developer.android.com/reference/android/view/View#setWillNotCacheDrawing(boolean)>
pub fn AlertController_RecycleListView::set_will_not_cache_drawing(
  self : AlertController_RecycleListView,
  will_not_cache_drawing : Bool,
) -> Unit {
  self.as_view().set_will_not_cache_drawing(will_not_cache_drawing)
}

///|
/// Returns whether or not this View can cache its drawing or not.
/// Docs: <https://developer.android.com/reference/android/view/View#willNotCacheDrawing()>
pub fn AlertController_RecycleListView::will_not_cache_drawing(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_view().will_not_cache_drawing()
}

///|
/// Indicates whether this view reacts to click events or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isClickable()>
pub fn AlertController_RecycleListView::is_clickable(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_view().is_clickable()
}

///|
/// Enables or disables click events for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setClickable(boolean)>
pub fn AlertController_RecycleListView::set_clickable(
  self : AlertController_RecycleListView,
  clickable : Bool,
) -> Unit {
  self.as_view().set_clickable(clickable)
}

///|
/// Enables or disables click events for this view when disabled.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAllowClickWhenDisabled(boolean)>
pub fn AlertController_RecycleListView::set_allow_click_when_disabled(
  self : AlertController_RecycleListView,
  clickable_when_disabled : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_allow_click_when_disabled(clickable_when_disabled)
}

///|
/// Indicates whether this view reacts to long click events or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isLongClickable()>
pub fn AlertController_RecycleListView::is_long_clickable(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_view().is_long_clickable()
}

///|
/// Enables or disables long click events for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setLongClickable(boolean)>
pub fn AlertController_RecycleListView::set_long_clickable(
  self : AlertController_RecycleListView,
  long_clickable : Bool,
) -> Unit {
  self.as_view().set_long_clickable(long_clickable)
}

///|
/// Indicates whether this view reacts to context clicks or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isContextClickable()>
pub fn AlertController_RecycleListView::is_context_clickable(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_view().is_context_clickable()
}

///|
/// Enables or disables context clicking for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setContextClickable(boolean)>
pub fn AlertController_RecycleListView::set_context_clickable(
  self : AlertController_RecycleListView,
  context_clickable : Bool,
) -> Unit {
  self.as_view().set_context_clickable(context_clickable)
}

///|
/// Sets the pressed state for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setPressed(boolean)>
pub fn AlertController_RecycleListView::set_pressed(
  self : AlertController_RecycleListView,
  pressed : Bool,
) -> Unit {
  self.as_view().set_pressed(pressed)
}

///|
/// Indicates whether the view is currently in pressed state.
/// Docs: <https://developer.android.com/reference/android/view/View#isPressed()>
pub fn AlertController_RecycleListView::is_pressed(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_view().is_pressed()
}

///|
/// Indicates whether this view will save its state (that is, whether its `#onSaveInstanceState` method will be called).
/// Docs: <https://developer.android.com/reference/android/view/View#isSaveEnabled()>
pub fn AlertController_RecycleListView::is_save_enabled(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_view().is_save_enabled()
}

///|
/// Controls whether the saving of this view's state is enabled (that is, whether its `#onSaveInstanceState` method will be called).
/// Docs: <https://developer.android.com/reference/android/view/View#setSaveEnabled(boolean)>
pub fn AlertController_RecycleListView::set_save_enabled(
  self : AlertController_RecycleListView,
  enabled : Bool,
) -> Unit {
  self.as_view().set_save_enabled(enabled)
}

///|
/// Gets whether the framework should discard touches when the view's window is obscured by another visible window at the touched location.
/// Docs: <https://developer.android.com/reference/android/view/View#getFilterTouchesWhenObscured()>
pub fn AlertController_RecycleListView::filter_touches_when_obscured(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_view().filter_touches_when_obscured()
}

///|
/// Sets whether the framework should discard touches when the view's window is obscured by another visible window at the touched location.
/// Docs: <https://developer.android.com/reference/android/view/View#setFilterTouchesWhenObscured(boolean)>
pub fn AlertController_RecycleListView::set_filter_touches_when_obscured(
  self : AlertController_RecycleListView,
  enabled : Bool,
) -> Unit {
  self.as_view().set_filter_touches_when_obscured(enabled)
}

///|
/// Indicates whether the entire hierarchy under this view will save its state when a state saving traversal occurs from its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#isSaveFromParentEnabled()>
pub fn AlertController_RecycleListView::is_save_from_parent_enabled(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_view().is_save_from_parent_enabled()
}

///|
/// Controls whether the entire hierarchy under this view will save its state when a state saving traversal occurs from its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#setSaveFromParentEnabled(boolean)>
pub fn AlertController_RecycleListView::set_save_from_parent_enabled(
  self : AlertController_RecycleListView,
  enabled : Bool,
) -> Unit {
  self.as_view().set_save_from_parent_enabled(enabled)
}

///|
/// Returns whether this View is currently able to take focus.
/// Docs: <https://developer.android.com/reference/android/view/View#isFocusable()>
pub fn AlertController_RecycleListView::is_focusable(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_view().is_focusable()
}

///|
/// Returns the focusable setting for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getFocusable()>
pub fn AlertController_RecycleListView::focusable(
  self : AlertController_RecycleListView,
) -> Int32 {
  self.as_view().focusable()
}

///|
/// When a view is focusable, it may not want to take focus when in touch mode.
/// Docs: <https://developer.android.com/reference/android/view/View#isFocusableInTouchMode()>
pub fn AlertController_RecycleListView::is_focusable_in_touch_mode(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_view().is_focusable_in_touch_mode()
}

///|
/// Returns whether the view should be treated as a focusable unit by screen reader accessibility tools.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isScreenReaderFocusable()>
pub fn AlertController_RecycleListView::is_screen_reader_focusable(
  self : AlertController_RecycleListView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_screen_reader_focusable()
}

///|
/// Sets whether this View should be a focusable element for screen readers and include non-focusable Views from its subtree when providing feedback.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setScreenReaderFocusable(boolean)>
pub fn AlertController_RecycleListView::set_screen_reader_focusable(
  self : AlertController_RecycleListView,
  screen_reader_focusable : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_screen_reader_focusable(screen_reader_focusable)
}

///|
/// Gets whether this view is a heading for accessibility purposes.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isAccessibilityHeading()>
pub fn AlertController_RecycleListView::is_accessibility_heading(
  self : AlertController_RecycleListView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_accessibility_heading()
}

///|
/// Set if view is a heading for a section of content for accessibility purposes.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityHeading(boolean)>
pub fn AlertController_RecycleListView::set_accessibility_heading(
  self : AlertController_RecycleListView,
  is_heading : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_accessibility_heading(is_heading)
}

///|
/// Find the nearest view in the specified direction that can take focus.
/// Docs: <https://developer.android.com/reference/android/view/View#focusSearch(int)>
pub fn AlertController_RecycleListView::focus_search(
  self : AlertController_RecycleListView,
  direction : Int32,
) -> @AndroidView.View? {
  self.as_view().focus_search(direction)
}

///|
/// Returns whether this View is a root of a keyboard navigation cluster.
/// Docs: <https://developer.android.com/reference/android/view/View#isKeyboardNavigationCluster()>
pub fn AlertController_RecycleListView::is_keyboard_navigation_cluster(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_view().is_keyboard_navigation_cluster()
}

///|
/// Set whether this view is a root of a keyboard navigation cluster.
/// Docs: <https://developer.android.com/reference/android/view/View#setKeyboardNavigationCluster(boolean)>
pub fn AlertController_RecycleListView::set_keyboard_navigation_cluster(
  self : AlertController_RecycleListView,
  is_cluster : Bool,
) -> Unit {
  self.as_view().set_keyboard_navigation_cluster(is_cluster)
}

///|
/// Returns whether this View should receive focus when the focus is restored for the view hierarchy containing this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isFocusedByDefault()>
pub fn AlertController_RecycleListView::is_focused_by_default(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_view().is_focused_by_default()
}

///|
/// Sets whether this View should receive focus when the focus is restored for the view hierarchy containing this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setFocusedByDefault(boolean)>
pub fn AlertController_RecycleListView::set_focused_by_default(
  self : AlertController_RecycleListView,
  is_focused_by_default : Bool,
) -> Unit {
  self.as_view().set_focused_by_default(is_focused_by_default)
}

///|
/// Sets whether this View should use a default focus highlight when it gets focused but doesn't have `android.R.attr#state_focused` defined in its background.
/// Docs: <https://developer.android.com/reference/android/view/View#setDefaultFocusHighlightEnabled(boolean)>
pub fn AlertController_RecycleListView::set_default_focus_highlight_enabled(
  self : AlertController_RecycleListView,
  default_focus_highlight_enabled : Bool,
) -> Unit {
  self
  .as_view()
  .set_default_focus_highlight_enabled(default_focus_highlight_enabled)
}

///|
/// Returns whether this View should use a default focus highlight when it gets focused but doesn't have `android.R.attr#state_focused` defined in its background.
/// Docs: <https://developer.android.com/reference/android/view/View#getDefaultFocusHighlightEnabled()>
pub fn AlertController_RecycleListView::default_focus_highlight_enabled(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_view().default_focus_highlight_enabled()
}

///|
/// Find and return all focusable views that are descendants of this view, possibly including this view if it is focusable itself.
/// signature: (I)Ljava/util/ArrayList<Landroid/view/View;>;
/// Docs: <https://developer.android.com/reference/android/view/View#getFocusables(int)>
pub fn AlertController_RecycleListView::get_focusables(
  self : AlertController_RecycleListView,
  direction : Int32,
) -> @JavaUtil.ArrayList[@AndroidView.View]? {
  self.as_view().get_focusables(direction)
}

///|
/// Add any focusable views that are descendants of this view (possibly including this view if it is focusable itself) to views.
/// signature: (Ljava/util/ArrayList<Landroid/view/View;>;I)V
/// Docs: <https://developer.android.com/reference/android/view/View#addFocusables(java.util.ArrayList,%20int)>
pub fn[T : @JavaUtil.IsArrayList] AlertController_RecycleListView::add_focusables(
  self : AlertController_RecycleListView,
  views : T,
  direction : Int32,
) -> Unit {
  self.as_view().add_focusables(views, direction)
}

///|
/// Find and return all touchable views that are descendants of this view, possibly including this view if it is touchable itself.
/// signature: ()Ljava/util/ArrayList<Landroid/view/View;>;
/// Docs: <https://developer.android.com/reference/android/view/View#getTouchables()>
pub fn AlertController_RecycleListView::touchables(
  self : AlertController_RecycleListView,
) -> @JavaUtil.ArrayList[@AndroidView.View]? {
  self.as_view().touchables()
}

///|
/// Returns whether this View is accessibility focused.
/// Docs: <https://developer.android.com/reference/android/view/View#isAccessibilityFocused()>
pub fn AlertController_RecycleListView::is_accessibility_focused(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_view().is_accessibility_focused()
}

///|
/// Call this to try to give focus to a specific view or to one of its descendants.
/// Docs: <https://developer.android.com/reference/android/view/View#requestFocus()>
pub fn AlertController_RecycleListView::request_focus(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_view().request_focus()
}

///|
/// Call this to try to give focus to a specific view or to one of its descendants and give it a hint about what direction focus is heading.
/// Docs: <https://developer.android.com/reference/android/view/View#requestFocus(int)>
pub fn AlertController_RecycleListView::request_focus_int(
  self : AlertController_RecycleListView,
  direction : Int32,
) -> Bool {
  self.as_view().request_focus_int(direction)
}

///|
/// Call this to try to give focus to a specific view or to one of its descendants.
/// Docs: <https://developer.android.com/reference/android/view/View#requestFocusFromTouch()>
pub fn AlertController_RecycleListView::request_focus_from_touch(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_view().request_focus_from_touch()
}

///|
/// Gets the mode for determining whether this View is important for accessibility.
/// Docs: <https://developer.android.com/reference/android/view/View#getImportantForAccessibility()>
pub fn AlertController_RecycleListView::important_for_accessibility(
  self : AlertController_RecycleListView,
) -> Int32 {
  self.as_view().important_for_accessibility()
}

///|
/// Sets the live region mode for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityLiveRegion(int)>
pub fn AlertController_RecycleListView::set_accessibility_live_region(
  self : AlertController_RecycleListView,
  mode : Int32,
) -> Unit {
  self.as_view().set_accessibility_live_region(mode)
}

///|
/// Gets the live region mode for this View.
/// Docs: <https://developer.android.com/reference/android/view/View#getAccessibilityLiveRegion()>
pub fn AlertController_RecycleListView::accessibility_live_region(
  self : AlertController_RecycleListView,
) -> Int32 {
  self.as_view().accessibility_live_region()
}

///|
/// Sets how to determine whether this view is important for accessibility which is if it fires accessibility events and if it is reported to accessibility services that query the screen.
/// Docs: <https://developer.android.com/reference/android/view/View#setImportantForAccessibility(int)>
pub fn AlertController_RecycleListView::set_important_for_accessibility(
  self : AlertController_RecycleListView,
  mode : Int32,
) -> Unit {
  self.as_view().set_important_for_accessibility(mode)
}

///|
/// Computes whether this view should be exposed for accessibility.
/// Docs: <https://developer.android.com/reference/android/view/View#isImportantForAccessibility()>
pub fn AlertController_RecycleListView::is_important_for_accessibility(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_view().is_important_for_accessibility()
}

///|
/// Whether this view should restrict accessibility service access only to services that have the `android.accessibilityservice.AccessibilityServiceInfo#isAccessibilityTool` property set
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isAccessibilityDataSensitive()>
pub fn AlertController_RecycleListView::is_accessibility_data_sensitive(
  self : AlertController_RecycleListView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_accessibility_data_sensitive()
}

///|
/// Specifies whether this view should only allow interactions from `android.accessibilityservice.AccessibilityService`s with the `android.accessibilityservice.AccessibilityServiceInfo#isAccessibilityTool`
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityDataSensitive(int)>
pub fn AlertController_RecycleListView::set_accessibility_data_sensitive(
  self : AlertController_RecycleListView,
  accessibility_data_sensitive : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_accessibility_data_sensitive(accessibility_data_sensitive)
}

///|
/// Changes the visibility of this View without triggering any other changes.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setTransitionVisibility(int)>
pub fn AlertController_RecycleListView::set_transition_visibility(
  self : AlertController_RecycleListView,
  visibility : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_transition_visibility(visibility)
}

///|
/// Report an accessibility action to this view's parents for delegated processing.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchNestedPrePerformAccessibilityAction(int,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] AlertController_RecycleListView::dispatch_nested_pre_perform_accessibility_action(
  self : AlertController_RecycleListView,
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
pub fn[T : @AndroidOs.IsBundle] AlertController_RecycleListView::perform_accessibility_action(
  self : AlertController_RecycleListView,
  action : Int32,
  arguments : T?,
) -> Bool {
  self.as_view().perform_accessibility_action(action, arguments)
}

///|
/// Tells whether the `View` is in the state between `#onStartTemporaryDetach()` and `#onFinishTemporaryDetach()`.
/// Docs: <https://developer.android.com/reference/android/view/View#isTemporarilyDetached()>
pub fn AlertController_RecycleListView::is_temporarily_detached(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_view().is_temporarily_detached()
}

///|
/// This is called when a container is going to temporarily detach a child, with `ViewGroup#detachViewFromParent(View) ViewGroup.detachViewFromParent`.
/// Docs: <https://developer.android.com/reference/android/view/View#onStartTemporaryDetach()>
pub fn AlertController_RecycleListView::on_start_temporary_detach(
  self : AlertController_RecycleListView,
) -> Unit {
  self.as_view().on_start_temporary_detach()
}

///|
/// Called after `#onStartTemporaryDetach` when the container is done changing the view.
/// Docs: <https://developer.android.com/reference/android/view/View#onFinishTemporaryDetach()>
pub fn AlertController_RecycleListView::on_finish_temporary_detach(
  self : AlertController_RecycleListView,
) -> Unit {
  self.as_view().on_finish_temporary_detach()
}

///|
/// Return the global `KeyEvent.DispatcherState KeyEvent.DispatcherState` for this view's window.
/// Docs: <https://developer.android.com/reference/android/view/View#getKeyDispatcherState()>
pub fn AlertController_RecycleListView::key_dispatcher_state(
  self : AlertController_RecycleListView,
) -> @AndroidView.KeyEvent_DispatcherState? {
  self.as_view().key_dispatcher_state()
}

///|
/// Filter the touch event to apply security policies.
/// Docs: <https://developer.android.com/reference/android/view/View#onFilterTouchEventForSecurity(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] AlertController_RecycleListView::on_filter_touch_event_for_security(
  self : AlertController_RecycleListView,
  event : T,
) -> Bool {
  self.as_view().on_filter_touch_event_for_security(event)
}

///|
/// Dispatch a generic motion event.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchGenericMotionEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] AlertController_RecycleListView::dispatch_generic_motion_event(
  self : AlertController_RecycleListView,
  event : T,
) -> Bool {
  self.as_view().dispatch_generic_motion_event(event)
}

///|
/// Returns true if this view is in a window that currently has window focus.
/// Docs: <https://developer.android.com/reference/android/view/View#hasWindowFocus()>
pub fn AlertController_RecycleListView::has_window_focus(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_view().has_window_focus()
}

///|
/// Called when the visibility of the view or an ancestor of the view has changed.
/// Docs: <https://developer.android.com/reference/android/view/View#onVisibilityChanged(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] AlertController_RecycleListView::on_visibility_changed(
  self : AlertController_RecycleListView,
  changed_view : T,
  visibility : Int32,
) -> Unit {
  self.as_view().on_visibility_changed(changed_view, visibility)
}

///|
/// Called when the window containing has change its visibility (between `#GONE`, `#INVISIBLE`, and `#VISIBLE`).
/// Docs: <https://developer.android.com/reference/android/view/View#onWindowVisibilityChanged(int)>
pub fn AlertController_RecycleListView::on_window_visibility_changed(
  self : AlertController_RecycleListView,
  visibility : Int32,
) -> Unit {
  self.as_view().on_window_visibility_changed(visibility)
}

///|
/// Called when the user-visibility of this View is potentially affected by a change to this view itself, an ancestor view or the window this view is attached to.
/// Docs: <https://developer.android.com/reference/android/view/View#onVisibilityAggregated(boolean)>
pub fn AlertController_RecycleListView::on_visibility_aggregated(
  self : AlertController_RecycleListView,
  is_visible : Bool,
) -> Unit {
  self.as_view().on_visibility_aggregated(is_visible)
}

///|
/// Returns the current visibility of the window this view is attached to (either `#GONE`, `#INVISIBLE`, or `#VISIBLE`).
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowVisibility()>
pub fn AlertController_RecycleListView::window_visibility(
  self : AlertController_RecycleListView,
) -> Int32 {
  self.as_view().window_visibility()
}

///|
/// Retrieve the overall visible display size in which the window this view is attached to has been positioned in.
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowVisibleDisplayFrame(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] AlertController_RecycleListView::get_window_visible_display_frame(
  self : AlertController_RecycleListView,
  out_rect : T,
) -> Unit {
  self.as_view().get_window_visible_display_frame(out_rect)
}

///|
/// Called when the current configuration of the resources being used by the application have changed.
/// Docs: <https://developer.android.com/reference/android/view/View#onConfigurationChanged(android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] AlertController_RecycleListView::on_configuration_changed(
  self : AlertController_RecycleListView,
  new_config : T,
) -> Unit {
  self.as_view().on_configuration_changed(new_config)
}

///|
/// Returns the touch mode state associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isInTouchMode()>
pub fn AlertController_RecycleListView::is_in_touch_mode(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_view().is_in_touch_mode()
}

///|
/// Returns the context the view is running in, through which it can access the current theme, resources, etc.
/// Docs: <https://developer.android.com/reference/android/view/View#getContext()>
pub fn AlertController_RecycleListView::context(
  self : AlertController_RecycleListView,
) -> @AndroidContent.Context {
  self.as_view().context()
}

///|
/// Handle a key event before it is processed by any input method associated with the view hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#onKeyPreIme(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] AlertController_RecycleListView::on_key_pre_ime(
  self : AlertController_RecycleListView,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_view().on_key_pre_ime(key_code, event)
}

///|
/// Default implementation of `KeyEvent.Callback#onKeyLongPress(int, KeyEvent)` KeyEvent.Callback.onKeyLongPress()}: always returns false (doesn't handle the event).
/// Docs: <https://developer.android.com/reference/android/view/View#onKeyLongPress(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] AlertController_RecycleListView::on_key_long_press(
  self : AlertController_RecycleListView,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_view().on_key_long_press(key_code, event)
}

///|
/// Called on the focused view when a key shortcut event is not handled.
/// Docs: <https://developer.android.com/reference/android/view/View#onKeyShortcut(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] AlertController_RecycleListView::on_key_shortcut(
  self : AlertController_RecycleListView,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_view().on_key_shortcut(key_code, event)
}

///|
/// Check whether the called view is a text editor, in which case it would make sense to automatically display a soft input window for it.
/// Docs: <https://developer.android.com/reference/android/view/View#onCheckIsTextEditor()>
pub fn AlertController_RecycleListView::on_check_is_text_editor(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_view().on_check_is_text_editor()
}

///|
/// Views should implement this if the view itself is going to add items to the context menu.
/// Docs: <https://developer.android.com/reference/android/view/View#onCreateContextMenu(android.view.ContextMenu)>
pub fn[T : @AndroidView.IsContextMenu] AlertController_RecycleListView::on_create_context_menu(
  self : AlertController_RecycleListView,
  menu : T,
) -> Unit {
  self.as_view().on_create_context_menu(menu)
}

///|
/// Implement this method to handle trackball motion events.
/// Docs: <https://developer.android.com/reference/android/view/View#onTrackballEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] AlertController_RecycleListView::on_trackball_event(
  self : AlertController_RecycleListView,
  event : T,
) -> Bool {
  self.as_view().on_trackball_event(event)
}

///|
/// Implement this method to handle hover events.
/// Docs: <https://developer.android.com/reference/android/view/View#onHoverEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] AlertController_RecycleListView::on_hover_event(
  self : AlertController_RecycleListView,
  event : T,
) -> Bool {
  self.as_view().on_hover_event(event)
}

///|
/// Returns true if the view is currently hovered.
/// Docs: <https://developer.android.com/reference/android/view/View#isHovered()>
pub fn AlertController_RecycleListView::is_hovered(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_view().is_hovered()
}

///|
/// Sets whether the view is currently hovered.
/// Docs: <https://developer.android.com/reference/android/view/View#setHovered(boolean)>
pub fn AlertController_RecycleListView::set_hovered(
  self : AlertController_RecycleListView,
  hovered : Bool,
) -> Unit {
  self.as_view().set_hovered(hovered)
}

///|
/// Implement this method to handle hover state changes.
/// Docs: <https://developer.android.com/reference/android/view/View#onHoverChanged(boolean)>
pub fn AlertController_RecycleListView::on_hover_changed(
  self : AlertController_RecycleListView,
  hovered : Bool,
) -> Unit {
  self.as_view().on_hover_changed(hovered)
}

///|
/// Cancels a pending long press.
/// Docs: <https://developer.android.com/reference/android/view/View#cancelLongPress()>
pub fn AlertController_RecycleListView::cancel_long_press(
  self : AlertController_RecycleListView,
) -> Unit {
  self.as_view().cancel_long_press()
}

///|
/// Sets the TouchDelegate for this View.
/// Docs: <https://developer.android.com/reference/android/view/View#setTouchDelegate(android.view.TouchDelegate)>
pub fn[T : @AndroidView.IsTouchDelegate] AlertController_RecycleListView::set_touch_delegate(
  self : AlertController_RecycleListView,
  delegate : T,
) -> Unit {
  self.as_view().set_touch_delegate(delegate)
}

///|
/// Gets the TouchDelegate for this View.
/// Docs: <https://developer.android.com/reference/android/view/View#getTouchDelegate()>
pub fn AlertController_RecycleListView::touch_delegate(
  self : AlertController_RecycleListView,
) -> @AndroidView.TouchDelegate? {
  self.as_view().touch_delegate()
}

///|
/// Request unbuffered dispatch of the given stream of MotionEvents to this View.
/// Docs: <https://developer.android.com/reference/android/view/View#requestUnbufferedDispatch(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] AlertController_RecycleListView::request_unbuffered_dispatch(
  self : AlertController_RecycleListView,
  event : T,
) -> Unit {
  self.as_view().request_unbuffered_dispatch(event)
}

///|
/// Request unbuffered dispatch of the given event source class to this view.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#requestUnbufferedDispatch(int)>
pub fn AlertController_RecycleListView::request_unbuffered_dispatch_int(
  self : AlertController_RecycleListView,
  source : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().request_unbuffered_dispatch_int(source)
}

///|
/// Change the view's z order in the tree, so it's on top of other sibling views.
/// Docs: <https://developer.android.com/reference/android/view/View#bringToFront()>
pub fn AlertController_RecycleListView::bring_to_front(
  self : AlertController_RecycleListView,
) -> Unit {
  self.as_view().bring_to_front()
}

///|
/// This is called in response to an internal scroll in this view (i.e., the view scrolled its own contents).
/// Docs: <https://developer.android.com/reference/android/view/View#onScrollChanged(int,%20int,%20int,%20int)>
pub fn AlertController_RecycleListView::on_scroll_changed(
  self : AlertController_RecycleListView,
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
pub fn AlertController_RecycleListView::set_scroll_x(
  self : AlertController_RecycleListView,
  value : Int32,
) -> Unit {
  self.as_view().set_scroll_x(value)
}

///|
/// Set the vertical scrolled position of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollY(int)>
pub fn AlertController_RecycleListView::set_scroll_y(
  self : AlertController_RecycleListView,
  value : Int32,
) -> Unit {
  self.as_view().set_scroll_y(value)
}

///|
/// Return the scrolled left position of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollX()>
pub fn AlertController_RecycleListView::scroll_x(
  self : AlertController_RecycleListView,
) -> Int32 {
  self.as_view().scroll_x()
}

///|
/// Return the scrolled top position of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollY()>
pub fn AlertController_RecycleListView::scroll_y(
  self : AlertController_RecycleListView,
) -> Int32 {
  self.as_view().scroll_y()
}

///|
/// Return the width of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#getWidth()>
pub fn AlertController_RecycleListView::width(
  self : AlertController_RecycleListView,
) -> Int32 {
  self.as_view().width()
}

///|
/// Return the height of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#getHeight()>
pub fn AlertController_RecycleListView::height(
  self : AlertController_RecycleListView,
) -> Int32 {
  self.as_view().height()
}

///|
/// Return the visible drawing bounds of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingRect(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] AlertController_RecycleListView::get_drawing_rect(
  self : AlertController_RecycleListView,
  out_rect : T,
) -> Unit {
  self.as_view().get_drawing_rect(out_rect)
}

///|
/// Like `#getMeasuredWidthAndState()`, but only returns the raw width component (that is the result is masked by `#MEASURED_SIZE_MASK`).
/// Docs: <https://developer.android.com/reference/android/view/View#getMeasuredWidth()>
pub fn AlertController_RecycleListView::measured_width(
  self : AlertController_RecycleListView,
) -> Int32 {
  self.as_view().measured_width()
}

///|
/// Return the full width measurement information for this view as computed by the most recent call to `#measure(int, int)`.
/// Docs: <https://developer.android.com/reference/android/view/View#getMeasuredWidthAndState()>
pub fn AlertController_RecycleListView::measured_width_and_state(
  self : AlertController_RecycleListView,
) -> Int32 {
  self.as_view().measured_width_and_state()
}

///|
/// Like `#getMeasuredHeightAndState()`, but only returns the raw height component (that is the result is masked by `#MEASURED_SIZE_MASK`).
/// Docs: <https://developer.android.com/reference/android/view/View#getMeasuredHeight()>
pub fn AlertController_RecycleListView::measured_height(
  self : AlertController_RecycleListView,
) -> Int32 {
  self.as_view().measured_height()
}

///|
/// Return the full height measurement information for this view as computed by the most recent call to `#measure(int, int)`.
/// Docs: <https://developer.android.com/reference/android/view/View#getMeasuredHeightAndState()>
pub fn AlertController_RecycleListView::measured_height_and_state(
  self : AlertController_RecycleListView,
) -> Int32 {
  self.as_view().measured_height_and_state()
}

///|
/// Return only the state bits of `#getMeasuredWidthAndState()` and `#getMeasuredHeightAndState()`, combined into one integer.
/// Docs: <https://developer.android.com/reference/android/view/View#getMeasuredState()>
pub fn AlertController_RecycleListView::measured_state(
  self : AlertController_RecycleListView,
) -> Int32 {
  self.as_view().measured_state()
}

///|
/// The transform matrix of this view, which is calculated based on the current rotation, scale, and pivot properties.
/// Docs: <https://developer.android.com/reference/android/view/View#getMatrix()>
pub fn AlertController_RecycleListView::matrix(
  self : AlertController_RecycleListView,
) -> @AndroidGraphics.Matrix? {
  self.as_view().matrix()
}

///|
/// Gets the distance along the Z axis from the camera to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getCameraDistance()>
pub fn AlertController_RecycleListView::camera_distance(
  self : AlertController_RecycleListView,
) -> Float {
  self.as_view().camera_distance()
}

///|
/// Sets the distance along the Z axis (orthogonal to the X/Y plane on which views are drawn) from the camera to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setCameraDistance(float)>
pub fn AlertController_RecycleListView::set_camera_distance(
  self : AlertController_RecycleListView,
  distance : Float,
) -> Unit {
  self.as_view().set_camera_distance(distance)
}

///|
/// The degrees that the view is rotated around the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#getRotation()>
pub fn AlertController_RecycleListView::rotation(
  self : AlertController_RecycleListView,
) -> Float {
  self.as_view().rotation()
}

///|
/// Sets the degrees that the view is rotated around the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#setRotation(float)>
pub fn AlertController_RecycleListView::set_rotation(
  self : AlertController_RecycleListView,
  rotation : Float,
) -> Unit {
  self.as_view().set_rotation(rotation)
}

///|
/// The degrees that the view is rotated around the vertical axis through the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#getRotationY()>
pub fn AlertController_RecycleListView::rotation_y(
  self : AlertController_RecycleListView,
) -> Float {
  self.as_view().rotation_y()
}

///|
/// Sets the degrees that the view is rotated around the vertical axis through the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#setRotationY(float)>
pub fn AlertController_RecycleListView::set_rotation_y(
  self : AlertController_RecycleListView,
  rotation_y : Float,
) -> Unit {
  self.as_view().set_rotation_y(rotation_y)
}

///|
/// The degrees that the view is rotated around the horizontal axis through the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#getRotationX()>
pub fn AlertController_RecycleListView::rotation_x(
  self : AlertController_RecycleListView,
) -> Float {
  self.as_view().rotation_x()
}

///|
/// Sets the degrees that the view is rotated around the horizontal axis through the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#setRotationX(float)>
pub fn AlertController_RecycleListView::set_rotation_x(
  self : AlertController_RecycleListView,
  rotation_x : Float,
) -> Unit {
  self.as_view().set_rotation_x(rotation_x)
}

///|
/// The amount that the view is scaled in x around the pivot point, as a proportion of the view's unscaled width.
/// Docs: <https://developer.android.com/reference/android/view/View#getScaleX()>
pub fn AlertController_RecycleListView::scale_x(
  self : AlertController_RecycleListView,
) -> Float {
  self.as_view().scale_x()
}

///|
/// Sets the amount that the view is scaled in x around the pivot point, as a proportion of the view's unscaled width.
/// Docs: <https://developer.android.com/reference/android/view/View#setScaleX(float)>
pub fn AlertController_RecycleListView::set_scale_x(
  self : AlertController_RecycleListView,
  scale_x : Float,
) -> Unit {
  self.as_view().set_scale_x(scale_x)
}

///|
/// The amount that the view is scaled in y around the pivot point, as a proportion of the view's unscaled height.
/// Docs: <https://developer.android.com/reference/android/view/View#getScaleY()>
pub fn AlertController_RecycleListView::scale_y(
  self : AlertController_RecycleListView,
) -> Float {
  self.as_view().scale_y()
}

///|
/// Sets the amount that the view is scaled in Y around the pivot point, as a proportion of the view's unscaled width.
/// Docs: <https://developer.android.com/reference/android/view/View#setScaleY(float)>
pub fn AlertController_RecycleListView::set_scale_y(
  self : AlertController_RecycleListView,
  scale_y : Float,
) -> Unit {
  self.as_view().set_scale_y(scale_y)
}

///|
/// The x location of the point around which the view is `#setRotation(float) rotated` and `#setScaleX(float) scaled`.
/// Docs: <https://developer.android.com/reference/android/view/View#getPivotX()>
pub fn AlertController_RecycleListView::pivot_x(
  self : AlertController_RecycleListView,
) -> Float {
  self.as_view().pivot_x()
}

///|
/// Sets the x location of the point around which the view is `#setRotation(float) rotated` and `#setScaleX(float) scaled`.
/// Docs: <https://developer.android.com/reference/android/view/View#setPivotX(float)>
pub fn AlertController_RecycleListView::set_pivot_x(
  self : AlertController_RecycleListView,
  pivot_x : Float,
) -> Unit {
  self.as_view().set_pivot_x(pivot_x)
}

///|
/// The y location of the point around which the view is `#setRotation(float) rotated` and `#setScaleY(float) scaled`.
/// Docs: <https://developer.android.com/reference/android/view/View#getPivotY()>
pub fn AlertController_RecycleListView::pivot_y(
  self : AlertController_RecycleListView,
) -> Float {
  self.as_view().pivot_y()
}

///|
/// Sets the y location of the point around which the view is `#setRotation(float) rotated` and `#setScaleY(float) scaled`.
/// Docs: <https://developer.android.com/reference/android/view/View#setPivotY(float)>
pub fn AlertController_RecycleListView::set_pivot_y(
  self : AlertController_RecycleListView,
  pivot_y : Float,
) -> Unit {
  self.as_view().set_pivot_y(pivot_y)
}

///|
/// Returns whether or not a pivot has been set by a call to `#setPivotX(float)` or `#setPivotY(float)`.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isPivotSet()>
pub fn AlertController_RecycleListView::is_pivot_set(
  self : AlertController_RecycleListView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_pivot_set()
}

///|
/// Clears any pivot previously set by a call to `#setPivotX(float)` or `#setPivotY(float)`.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#resetPivot()>
pub fn AlertController_RecycleListView::reset_pivot(
  self : AlertController_RecycleListView,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().reset_pivot()
}

///|
/// The opacity of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getAlpha()>
pub fn AlertController_RecycleListView::alpha(
  self : AlertController_RecycleListView,
) -> Float {
  self.as_view().alpha()
}

///|
/// Sets the behavior for overlapping rendering for this view (see #hasOverlappingRendering()} for more details on this behavior).
/// Docs: <https://developer.android.com/reference/android/view/View#forceHasOverlappingRendering(boolean)>
pub fn AlertController_RecycleListView::force_has_overlapping_rendering(
  self : AlertController_RecycleListView,
  has_overlapping_rendering : Bool,
) -> Unit {
  self.as_view().force_has_overlapping_rendering(has_overlapping_rendering)
}

///|
/// Returns the value for overlapping rendering that is used internally.
/// Docs: <https://developer.android.com/reference/android/view/View#getHasOverlappingRendering()>
pub fn AlertController_RecycleListView::get_has_overlapping_rendering(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_view().get_has_overlapping_rendering()
}

///|
/// Returns whether this View has content which overlaps.
/// Docs: <https://developer.android.com/reference/android/view/View#hasOverlappingRendering()>
pub fn AlertController_RecycleListView::has_overlapping_rendering(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_view().has_overlapping_rendering()
}

///|
/// Sets the opacity of the view to a value from 0 to 1, where 0 means the view is completely transparent and 1 means the view is completely opaque.
/// Docs: <https://developer.android.com/reference/android/view/View#setAlpha(float)>
pub fn AlertController_RecycleListView::set_alpha(
  self : AlertController_RecycleListView,
  alpha : Float,
) -> Unit {
  self.as_view().set_alpha(alpha)
}

///|
/// This property is intended only for use by the Fade transition, which animates it to produce a visual translucency that does not side-effect (or get affected by) the real alpha property.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setTransitionAlpha(float)>
pub fn AlertController_RecycleListView::set_transition_alpha(
  self : AlertController_RecycleListView,
  alpha : Float,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_transition_alpha(alpha)
}

///|
/// This property is intended only for use by the Fade transition, which animates it to produce a visual translucency that does not side-effect (or get affected by) the real alpha property.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getTransitionAlpha()>
pub fn AlertController_RecycleListView::transition_alpha(
  self : AlertController_RecycleListView,
) -> Float raise @JniRuntime.JniError {
  self.as_view().transition_alpha()
}

///|
/// Sets whether or not to allow force dark to apply to this view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setForceDarkAllowed(boolean)>
pub fn AlertController_RecycleListView::set_force_dark_allowed(
  self : AlertController_RecycleListView,
  allow : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_force_dark_allowed(allow)
}

///|
/// See `#setForceDarkAllowed(boolean)`
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isForceDarkAllowed()>
pub fn AlertController_RecycleListView::is_force_dark_allowed(
  self : AlertController_RecycleListView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_force_dark_allowed()
}

///|
/// Top position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#getTop()>
pub fn AlertController_RecycleListView::top(
  self : AlertController_RecycleListView,
) -> Int32 {
  self.as_view().top()
}

///|
/// Sets the top position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#setTop(int)>
pub fn AlertController_RecycleListView::set_top(
  self : AlertController_RecycleListView,
  top : Int32,
) -> Unit {
  self.as_view().set_top(top)
}

///|
/// Bottom position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#getBottom()>
pub fn AlertController_RecycleListView::bottom(
  self : AlertController_RecycleListView,
) -> Int32 {
  self.as_view().bottom()
}

///|
/// True if this view has changed since the last time being drawn.
/// Docs: <https://developer.android.com/reference/android/view/View#isDirty()>
pub fn AlertController_RecycleListView::is_dirty(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_view().is_dirty()
}

///|
/// Sets the bottom position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#setBottom(int)>
pub fn AlertController_RecycleListView::set_bottom(
  self : AlertController_RecycleListView,
  bottom : Int32,
) -> Unit {
  self.as_view().set_bottom(bottom)
}

///|
/// Left position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#getLeft()>
pub fn AlertController_RecycleListView::left(
  self : AlertController_RecycleListView,
) -> Int32 {
  self.as_view().left()
}

///|
/// Sets the left position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#setLeft(int)>
pub fn AlertController_RecycleListView::set_left(
  self : AlertController_RecycleListView,
  left : Int32,
) -> Unit {
  self.as_view().set_left(left)
}

///|
/// Right position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#getRight()>
pub fn AlertController_RecycleListView::right(
  self : AlertController_RecycleListView,
) -> Int32 {
  self.as_view().right()
}

///|
/// Sets the right position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#setRight(int)>
pub fn AlertController_RecycleListView::set_right(
  self : AlertController_RecycleListView,
  right : Int32,
) -> Unit {
  self.as_view().set_right(right)
}

///|
/// The visual x position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#getX()>
pub fn AlertController_RecycleListView::x(
  self : AlertController_RecycleListView,
) -> Float {
  self.as_view().x()
}

///|
/// Sets the visual x position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#setX(float)>
pub fn AlertController_RecycleListView::set_x(
  self : AlertController_RecycleListView,
  x : Float,
) -> Unit {
  self.as_view().set_x(x)
}

///|
/// The visual y position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#getY()>
pub fn AlertController_RecycleListView::y(
  self : AlertController_RecycleListView,
) -> Float {
  self.as_view().y()
}

///|
/// Sets the visual y position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#setY(float)>
pub fn AlertController_RecycleListView::set_y(
  self : AlertController_RecycleListView,
  y : Float,
) -> Unit {
  self.as_view().set_y(y)
}

///|
/// The visual z position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#getZ()>
pub fn AlertController_RecycleListView::z(
  self : AlertController_RecycleListView,
) -> Float {
  self.as_view().z()
}

///|
/// Sets the visual z position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#setZ(float)>
pub fn AlertController_RecycleListView::set_z(
  self : AlertController_RecycleListView,
  z : Float,
) -> Unit {
  self.as_view().set_z(z)
}

///|
/// The base elevation of this view relative to its parent, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#getElevation()>
pub fn AlertController_RecycleListView::elevation(
  self : AlertController_RecycleListView,
) -> Float {
  self.as_view().elevation()
}

///|
/// Sets the base elevation of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#setElevation(float)>
pub fn AlertController_RecycleListView::set_elevation(
  self : AlertController_RecycleListView,
  elevation : Float,
) -> Unit {
  self.as_view().set_elevation(elevation)
}

///|
/// The horizontal location of this view relative to its `#getLeft() left` position.
/// Docs: <https://developer.android.com/reference/android/view/View#getTranslationX()>
pub fn AlertController_RecycleListView::translation_x(
  self : AlertController_RecycleListView,
) -> Float {
  self.as_view().translation_x()
}

///|
/// Sets the horizontal location of this view relative to its `#getLeft() left` position.
/// Docs: <https://developer.android.com/reference/android/view/View#setTranslationX(float)>
pub fn AlertController_RecycleListView::set_translation_x(
  self : AlertController_RecycleListView,
  translation_x : Float,
) -> Unit {
  self.as_view().set_translation_x(translation_x)
}

///|
/// The vertical location of this view relative to its `#getTop() top` position.
/// Docs: <https://developer.android.com/reference/android/view/View#getTranslationY()>
pub fn AlertController_RecycleListView::translation_y(
  self : AlertController_RecycleListView,
) -> Float {
  self.as_view().translation_y()
}

///|
/// Sets the vertical location of this view relative to its `#getTop() top` position.
/// Docs: <https://developer.android.com/reference/android/view/View#setTranslationY(float)>
pub fn AlertController_RecycleListView::set_translation_y(
  self : AlertController_RecycleListView,
  translation_y : Float,
) -> Unit {
  self.as_view().set_translation_y(translation_y)
}

///|
/// The depth location of this view relative to its `#getElevation() elevation`.
/// Docs: <https://developer.android.com/reference/android/view/View#getTranslationZ()>
pub fn AlertController_RecycleListView::translation_z(
  self : AlertController_RecycleListView,
) -> Float {
  self.as_view().translation_z()
}

///|
/// Sets the depth location of this view relative to its `#getElevation() elevation`.
/// Docs: <https://developer.android.com/reference/android/view/View#setTranslationZ(float)>
pub fn AlertController_RecycleListView::set_translation_z(
  self : AlertController_RecycleListView,
  translation_z : Float,
) -> Unit {
  self.as_view().set_translation_z(translation_z)
}

///|
/// Changes the transformation matrix on the view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAnimationMatrix(android.graphics.Matrix)>
pub fn[T : @AndroidGraphics.IsMatrix] AlertController_RecycleListView::set_animation_matrix(
  self : AlertController_RecycleListView,
  matrix : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_animation_matrix(matrix)
}

///|
/// Return the current transformation matrix of the view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAnimationMatrix()>
pub fn AlertController_RecycleListView::animation_matrix(
  self : AlertController_RecycleListView,
) -> @AndroidGraphics.Matrix? raise @JniRuntime.JniError {
  self.as_view().animation_matrix()
}

///|
/// Returns whether the Outline should be used to clip the contents of the View.
/// Docs: <https://developer.android.com/reference/android/view/View#getClipToOutline()>
pub fn AlertController_RecycleListView::clip_to_outline(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_view().clip_to_outline()
}

///|
/// Sets whether the View's Outline should be used to clip the contents of the View.
/// Docs: <https://developer.android.com/reference/android/view/View#setClipToOutline(boolean)>
pub fn AlertController_RecycleListView::set_clip_to_outline(
  self : AlertController_RecycleListView,
  clip_to_outline : Bool,
) -> Unit {
  self.as_view().set_clip_to_outline(clip_to_outline)
}

///|
/// Sets the `ViewOutlineProvider` of the view, which generates the Outline that defines the shape of the shadow it casts, and enables outline clipping.
/// Docs: <https://developer.android.com/reference/android/view/View#setOutlineProvider(android.view.ViewOutlineProvider)>
pub fn[T : @AndroidView.IsViewOutlineProvider] AlertController_RecycleListView::set_outline_provider(
  self : AlertController_RecycleListView,
  provider : T,
) -> Unit {
  self.as_view().set_outline_provider(provider)
}

///|
/// Returns the current `ViewOutlineProvider` of the view, which generates the Outline that defines the shape of the shadow it casts, and enables outline clipping.
/// Docs: <https://developer.android.com/reference/android/view/View#getOutlineProvider()>
pub fn AlertController_RecycleListView::outline_provider(
  self : AlertController_RecycleListView,
) -> @AndroidView.ViewOutlineProvider? {
  self.as_view().outline_provider()
}

///|
/// Called to rebuild this View's Outline from its `ViewOutlineProvider outline provider`
/// Docs: <https://developer.android.com/reference/android/view/View#invalidateOutline()>
pub fn AlertController_RecycleListView::invalidate_outline(
  self : AlertController_RecycleListView,
) -> Unit {
  self.as_view().invalidate_outline()
}

///|
/// Sets the color of the spot shadow that is drawn when the view has a positive Z or elevation value.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setOutlineSpotShadowColor(int)>
pub fn AlertController_RecycleListView::set_outline_spot_shadow_color(
  self : AlertController_RecycleListView,
  color : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_outline_spot_shadow_color(color)
}

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getOutlineSpotShadowColor()>
pub fn AlertController_RecycleListView::outline_spot_shadow_color(
  self : AlertController_RecycleListView,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().outline_spot_shadow_color()
}

///|
/// Sets the color of the ambient shadow that is drawn when the view has a positive Z or elevation value.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setOutlineAmbientShadowColor(int)>
pub fn AlertController_RecycleListView::set_outline_ambient_shadow_color(
  self : AlertController_RecycleListView,
  color : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_outline_ambient_shadow_color(color)
}

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getOutlineAmbientShadowColor()>
pub fn AlertController_RecycleListView::outline_ambient_shadow_color(
  self : AlertController_RecycleListView,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().outline_ambient_shadow_color()
}

///|
/// Hit rectangle in parent's coordinates
/// Docs: <https://developer.android.com/reference/android/view/View#getHitRect(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] AlertController_RecycleListView::get_hit_rect(
  self : AlertController_RecycleListView,
  out_rect : T,
) -> Unit {
  self.as_view().get_hit_rect(out_rect)
}

///|
/// Sets `r` to the coordinates of the non-clipped area of this view in the coordinate space of the view's root view.
/// Docs: <https://developer.android.com/reference/android/view/View#getGlobalVisibleRect(android.graphics.Rect,%20android.graphics.Point)>
pub fn[T0 : @AndroidGraphics.IsRect, T1 : @AndroidGraphics.IsPoint] AlertController_RecycleListView::get_global_visible_rect_point(
  self : AlertController_RecycleListView,
  r : T0,
  global_offset : T1,
) -> Bool {
  self.as_view().get_global_visible_rect_point(r, global_offset)
}

///|
/// Sets `r` to the coordinates of the non-clipped area of this view in the coordinate space of the view's root view.
/// Docs: <https://developer.android.com/reference/android/view/View#getGlobalVisibleRect(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] AlertController_RecycleListView::get_global_visible_rect(
  self : AlertController_RecycleListView,
  r : T,
) -> Bool {
  self.as_view().get_global_visible_rect(r)
}

///|
/// Sets `r` to the coordinates of the non-clipped area of this view relative to the top left corner of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getLocalVisibleRect(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] AlertController_RecycleListView::get_local_visible_rect(
  self : AlertController_RecycleListView,
  r : T,
) -> Bool {
  self.as_view().get_local_visible_rect(r)
}

///|
/// Offset this view's vertical location by the specified number of pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#offsetTopAndBottom(int)>
pub fn AlertController_RecycleListView::offset_top_and_bottom(
  self : AlertController_RecycleListView,
  offset : Int32,
) -> Unit {
  self.as_view().offset_top_and_bottom(offset)
}

///|
/// Offset this view's horizontal location by the specified amount of pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#offsetLeftAndRight(int)>
pub fn AlertController_RecycleListView::offset_left_and_right(
  self : AlertController_RecycleListView,
  offset : Int32,
) -> Unit {
  self.as_view().offset_left_and_right(offset)
}

///|
/// Get the LayoutParams associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getLayoutParams()>
pub fn AlertController_RecycleListView::layout_params(
  self : AlertController_RecycleListView,
) -> @AndroidView.ViewGroup_LayoutParams? {
  self.as_view().layout_params()
}

///|
/// Set the layout parameters associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setLayoutParams(android.view.ViewGroup.LayoutParams)>
pub fn[T : @AndroidView.IsViewGroup_LayoutParams] AlertController_RecycleListView::set_layout_params(
  self : AlertController_RecycleListView,
  params : T,
) -> Unit {
  self.as_view().set_layout_params(params)
}

///|
/// Set the scrolled position of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#scrollTo(int,%20int)>
pub fn AlertController_RecycleListView::scroll_to(
  self : AlertController_RecycleListView,
  x : Int32,
  y : Int32,
) -> Unit {
  self.as_view().scroll_to(x, y)
}

///|
/// Move the scrolled position of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#scrollBy(int,%20int)>
pub fn AlertController_RecycleListView::scroll_by(
  self : AlertController_RecycleListView,
  x : Int32,
  y : Int32,
) -> Unit {
  self.as_view().scroll_by(x, y)
}

///|
/// Trigger the scrollbars to draw.
/// Docs: <https://developer.android.com/reference/android/view/View#awakenScrollBars()>
pub fn AlertController_RecycleListView::awaken_scroll_bars(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_view().awaken_scroll_bars()
}

///|
/// Trigger the scrollbars to draw.
/// Docs: <https://developer.android.com/reference/android/view/View#awakenScrollBars(int)>
pub fn AlertController_RecycleListView::awaken_scroll_bars_int(
  self : AlertController_RecycleListView,
  start_delay : Int32,
) -> Bool {
  self.as_view().awaken_scroll_bars_int(start_delay)
}

///|
/// Trigger the scrollbars to draw.
/// Docs: <https://developer.android.com/reference/android/view/View#awakenScrollBars(int,%20boolean)>
pub fn AlertController_RecycleListView::awaken_scroll_bars_int_bool(
  self : AlertController_RecycleListView,
  start_delay : Int32,
  invalidate : Bool,
) -> Bool {
  self.as_view().awaken_scroll_bars_int_bool(start_delay, invalidate)
}

///|
/// Mark the area defined by dirty as needing to be drawn.
/// Docs: <https://developer.android.com/reference/android/view/View#invalidate(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] AlertController_RecycleListView::invalidate_rect(
  self : AlertController_RecycleListView,
  dirty : T,
) -> Unit {
  self.as_view().invalidate_rect(dirty)
}

///|
/// Mark the area defined by the rect (l,t,r,b) as needing to be drawn.
/// Docs: <https://developer.android.com/reference/android/view/View#invalidate(int,%20int,%20int,%20int)>
pub fn AlertController_RecycleListView::invalidate_int_int_int_int(
  self : AlertController_RecycleListView,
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
pub fn AlertController_RecycleListView::invalidate(
  self : AlertController_RecycleListView,
) -> Unit {
  self.as_view().invalidate()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#getHandler()>
pub fn AlertController_RecycleListView::handler(
  self : AlertController_RecycleListView,
) -> @AndroidOs.Handler? {
  self.as_view().handler()
}

///|
/// Causes the Runnable to be added to the message queue.
/// Docs: <https://developer.android.com/reference/android/view/View#post(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] AlertController_RecycleListView::post(
  self : AlertController_RecycleListView,
  action : T,
) -> Bool {
  self.as_view().post(action)
}

///|
/// Causes the Runnable to be added to the message queue, to be run after the specified amount of time elapses.
/// Docs: <https://developer.android.com/reference/android/view/View#postDelayed(java.lang.Runnable,%20long)>
pub fn[T : @JavaLang.IsRunnable] AlertController_RecycleListView::post_delayed(
  self : AlertController_RecycleListView,
  action : T,
  delay_millis : Int64,
) -> Bool {
  self.as_view().post_delayed(action, delay_millis)
}

///|
/// Causes the Runnable to execute on the next animation time step.
/// Docs: <https://developer.android.com/reference/android/view/View#postOnAnimation(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] AlertController_RecycleListView::post_on_animation(
  self : AlertController_RecycleListView,
  action : T,
) -> Unit {
  self.as_view().post_on_animation(action)
}

///|
/// Causes the Runnable to execute on the next animation time step, after the specified amount of time elapses.
/// Docs: <https://developer.android.com/reference/android/view/View#postOnAnimationDelayed(java.lang.Runnable,%20long)>
pub fn[T : @JavaLang.IsRunnable] AlertController_RecycleListView::post_on_animation_delayed(
  self : AlertController_RecycleListView,
  action : T,
  delay_millis : Int64,
) -> Unit {
  self.as_view().post_on_animation_delayed(action, delay_millis)
}

///|
/// Removes the specified Runnable from the message queue.
/// Docs: <https://developer.android.com/reference/android/view/View#removeCallbacks(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] AlertController_RecycleListView::remove_callbacks(
  self : AlertController_RecycleListView,
  action : T,
) -> Bool {
  self.as_view().remove_callbacks(action)
}

///|
/// Cause an invalidate to happen on a subsequent cycle through the event loop.
/// Docs: <https://developer.android.com/reference/android/view/View#postInvalidate()>
pub fn AlertController_RecycleListView::post_invalidate(
  self : AlertController_RecycleListView,
) -> Unit {
  self.as_view().post_invalidate()
}

///|
/// Cause an invalidate of the specified area to happen on a subsequent cycle through the event loop.
/// Docs: <https://developer.android.com/reference/android/view/View#postInvalidate(int,%20int,%20int,%20int)>
pub fn AlertController_RecycleListView::post_invalidate_int_int_int_int(
  self : AlertController_RecycleListView,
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
pub fn AlertController_RecycleListView::post_invalidate_delayed(
  self : AlertController_RecycleListView,
  delay_milliseconds : Int64,
) -> Unit {
  self.as_view().post_invalidate_delayed(delay_milliseconds)
}

///|
/// Cause an invalidate of the specified area to happen on a subsequent cycle through the event loop.
/// Docs: <https://developer.android.com/reference/android/view/View#postInvalidateDelayed(long,%20int,%20int,%20int,%20int)>
pub fn AlertController_RecycleListView::post_invalidate_delayed_int_int_int_int(
  self : AlertController_RecycleListView,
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
pub fn AlertController_RecycleListView::post_invalidate_on_animation(
  self : AlertController_RecycleListView,
) -> Unit {
  self.as_view().post_invalidate_on_animation()
}

///|
/// Cause an invalidate of the specified area to happen on the next animation time step, typically the next display frame.
/// Docs: <https://developer.android.com/reference/android/view/View#postInvalidateOnAnimation(int,%20int,%20int,%20int)>
pub fn AlertController_RecycleListView::post_invalidate_on_animation_int_int_int_int(
  self : AlertController_RecycleListView,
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
pub fn AlertController_RecycleListView::compute_scroll(
  self : AlertController_RecycleListView,
) -> Unit {
  self.as_view().compute_scroll()
}

///|
/// Indicate whether the horizontal edges are faded when the view is scrolled horizontally.
/// Docs: <https://developer.android.com/reference/android/view/View#isHorizontalFadingEdgeEnabled()>
pub fn AlertController_RecycleListView::is_horizontal_fading_edge_enabled(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_view().is_horizontal_fading_edge_enabled()
}

///|
/// Define whether the horizontal edges should be faded when this view is scrolled horizontally.
/// Docs: <https://developer.android.com/reference/android/view/View#setHorizontalFadingEdgeEnabled(boolean)>
pub fn AlertController_RecycleListView::set_horizontal_fading_edge_enabled(
  self : AlertController_RecycleListView,
  horizontal_fading_edge_enabled : Bool,
) -> Unit {
  self
  .as_view()
  .set_horizontal_fading_edge_enabled(horizontal_fading_edge_enabled)
}

///|
/// Indicate whether the vertical edges are faded when the view is scrolled horizontally.
/// Docs: <https://developer.android.com/reference/android/view/View#isVerticalFadingEdgeEnabled()>
pub fn AlertController_RecycleListView::is_vertical_fading_edge_enabled(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_view().is_vertical_fading_edge_enabled()
}

///|
/// Define whether the vertical edges should be faded when this view is scrolled vertically.
/// Docs: <https://developer.android.com/reference/android/view/View#setVerticalFadingEdgeEnabled(boolean)>
pub fn AlertController_RecycleListView::set_vertical_fading_edge_enabled(
  self : AlertController_RecycleListView,
  vertical_fading_edge_enabled : Bool,
) -> Unit {
  self.as_view().set_vertical_fading_edge_enabled(vertical_fading_edge_enabled)
}

///|
/// Returns the strength, or intensity, of the left faded edge.
/// Docs: <https://developer.android.com/reference/android/view/View#getLeftFadingEdgeStrength()>
pub fn AlertController_RecycleListView::left_fading_edge_strength(
  self : AlertController_RecycleListView,
) -> Float {
  self.as_view().left_fading_edge_strength()
}

///|
/// Returns the strength, or intensity, of the right faded edge.
/// Docs: <https://developer.android.com/reference/android/view/View#getRightFadingEdgeStrength()>
pub fn AlertController_RecycleListView::right_fading_edge_strength(
  self : AlertController_RecycleListView,
) -> Float {
  self.as_view().right_fading_edge_strength()
}

///|
/// Indicate whether the horizontal scrollbar should be drawn or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isHorizontalScrollBarEnabled()>
pub fn AlertController_RecycleListView::is_horizontal_scroll_bar_enabled(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_view().is_horizontal_scroll_bar_enabled()
}

///|
/// Define whether the horizontal scrollbar should be drawn or not.
/// Docs: <https://developer.android.com/reference/android/view/View#setHorizontalScrollBarEnabled(boolean)>
pub fn AlertController_RecycleListView::set_horizontal_scroll_bar_enabled(
  self : AlertController_RecycleListView,
  horizontal_scroll_bar_enabled : Bool,
) -> Unit {
  self
  .as_view()
  .set_horizontal_scroll_bar_enabled(horizontal_scroll_bar_enabled)
}

///|
/// Indicate whether the vertical scrollbar should be drawn or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isVerticalScrollBarEnabled()>
pub fn AlertController_RecycleListView::is_vertical_scroll_bar_enabled(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_view().is_vertical_scroll_bar_enabled()
}

///|
/// Define whether the vertical scrollbar should be drawn or not.
/// Docs: <https://developer.android.com/reference/android/view/View#setVerticalScrollBarEnabled(boolean)>
pub fn AlertController_RecycleListView::set_vertical_scroll_bar_enabled(
  self : AlertController_RecycleListView,
  vertical_scroll_bar_enabled : Bool,
) -> Unit {
  self.as_view().set_vertical_scroll_bar_enabled(vertical_scroll_bar_enabled)
}

///|
/// Define whether scrollbars will fade when the view is not scrolling.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollbarFadingEnabled(boolean)>
pub fn AlertController_RecycleListView::set_scrollbar_fading_enabled(
  self : AlertController_RecycleListView,
  fade_scrollbars : Bool,
) -> Unit {
  self.as_view().set_scrollbar_fading_enabled(fade_scrollbars)
}

///|
/// Returns true if scrollbars will fade when this view is not scrolling
/// Docs: <https://developer.android.com/reference/android/view/View#isScrollbarFadingEnabled()>
pub fn AlertController_RecycleListView::is_scrollbar_fading_enabled(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_view().is_scrollbar_fading_enabled()
}

///|
/// Returns the delay before scrollbars fade.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollBarDefaultDelayBeforeFade()>
pub fn AlertController_RecycleListView::scroll_bar_default_delay_before_fade(
  self : AlertController_RecycleListView,
) -> Int32 {
  self.as_view().scroll_bar_default_delay_before_fade()
}

///|
/// Define the delay before scrollbars fade.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollBarDefaultDelayBeforeFade(int)>
pub fn AlertController_RecycleListView::set_scroll_bar_default_delay_before_fade(
  self : AlertController_RecycleListView,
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
pub fn AlertController_RecycleListView::scroll_bar_fade_duration(
  self : AlertController_RecycleListView,
) -> Int32 {
  self.as_view().scroll_bar_fade_duration()
}

///|
/// Define the scrollbar fade duration.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollBarFadeDuration(int)>
pub fn AlertController_RecycleListView::set_scroll_bar_fade_duration(
  self : AlertController_RecycleListView,
  scroll_bar_fade_duration : Int32,
) -> Unit {
  self.as_view().set_scroll_bar_fade_duration(scroll_bar_fade_duration)
}

///|
/// Returns the scrollbar size.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollBarSize()>
pub fn AlertController_RecycleListView::scroll_bar_size(
  self : AlertController_RecycleListView,
) -> Int32 {
  self.as_view().scroll_bar_size()
}

///|
/// Define the scrollbar size.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollBarSize(int)>
pub fn AlertController_RecycleListView::set_scroll_bar_size(
  self : AlertController_RecycleListView,
  scroll_bar_size : Int32,
) -> Unit {
  self.as_view().set_scroll_bar_size(scroll_bar_size)
}

///|
/// Returns the current scrollbar style.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollBarStyle()>
pub fn AlertController_RecycleListView::scroll_bar_style(
  self : AlertController_RecycleListView,
) -> Int32 {
  self.as_view().scroll_bar_style()
}

///|
/// Compute the horizontal range that the horizontal scrollbar represents.
/// Docs: <https://developer.android.com/reference/android/view/View#computeHorizontalScrollRange()>
pub fn AlertController_RecycleListView::compute_horizontal_scroll_range(
  self : AlertController_RecycleListView,
) -> Int32 {
  self.as_view().compute_horizontal_scroll_range()
}

///|
/// Compute the horizontal offset of the horizontal scrollbar's thumb within the horizontal range.
/// Docs: <https://developer.android.com/reference/android/view/View#computeHorizontalScrollOffset()>
pub fn AlertController_RecycleListView::compute_horizontal_scroll_offset(
  self : AlertController_RecycleListView,
) -> Int32 {
  self.as_view().compute_horizontal_scroll_offset()
}

///|
/// Compute the horizontal extent of the horizontal scrollbar's thumb within the horizontal range.
/// Docs: <https://developer.android.com/reference/android/view/View#computeHorizontalScrollExtent()>
pub fn AlertController_RecycleListView::compute_horizontal_scroll_extent(
  self : AlertController_RecycleListView,
) -> Int32 {
  self.as_view().compute_horizontal_scroll_extent()
}

///|
/// Check if this view can be scrolled horizontally in a certain direction.
/// Docs: <https://developer.android.com/reference/android/view/View#canScrollHorizontally(int)>
pub fn AlertController_RecycleListView::can_scroll_horizontally(
  self : AlertController_RecycleListView,
  direction : Int32,
) -> Bool {
  self.as_view().can_scroll_horizontally(direction)
}

///|
/// Check if this view can be scrolled vertically in a certain direction.
/// Docs: <https://developer.android.com/reference/android/view/View#canScrollVertically(int)>
pub fn AlertController_RecycleListView::can_scroll_vertically(
  self : AlertController_RecycleListView,
  direction : Int32,
) -> Bool {
  self.as_view().can_scroll_vertically(direction)
}

///|
/// Request the drawing of the horizontal and the vertical scrollbar.
/// Docs: <https://developer.android.com/reference/android/view/View#onDrawScrollBars(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] AlertController_RecycleListView::on_draw_scroll_bars(
  self : AlertController_RecycleListView,
  canvas : T,
) -> Unit {
  self.as_view().on_draw_scroll_bars(canvas)
}

///|
/// Implement this to do your drawing.
/// Docs: <https://developer.android.com/reference/android/view/View#onDraw(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] AlertController_RecycleListView::on_draw(
  self : AlertController_RecycleListView,
  canvas : T,
) -> Unit {
  self.as_view().on_draw(canvas)
}

///|
/// This method is called whenever the state of the screen this view is attached to changes.
/// Docs: <https://developer.android.com/reference/android/view/View#onScreenStateChanged(int)>
pub fn AlertController_RecycleListView::on_screen_state_changed(
  self : AlertController_RecycleListView,
  screen_state : Int32,
) -> Unit {
  self.as_view().on_screen_state_changed(screen_state)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowAttachCount()>
pub fn AlertController_RecycleListView::window_attach_count(
  self : AlertController_RecycleListView,
) -> Int32 {
  self.as_view().window_attach_count()
}

///|
/// Retrieve a unique token identifying the window this view is attached to.
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowToken()>
pub fn AlertController_RecycleListView::window_token(
  self : AlertController_RecycleListView,
) -> @AndroidOs.IBinder? {
  self.as_view().window_token()
}

///|
/// Retrieve the `WindowId` for the window this view is currently attached to.
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowId()>
pub fn AlertController_RecycleListView::window_id(
  self : AlertController_RecycleListView,
) -> @AndroidView.WindowId? {
  self.as_view().window_id()
}

///|
/// Retrieve a unique token identifying the top-level "real" window of the window that this view is attached to.
/// Docs: <https://developer.android.com/reference/android/view/View#getApplicationWindowToken()>
pub fn AlertController_RecycleListView::application_window_token(
  self : AlertController_RecycleListView,
) -> @AndroidOs.IBinder? {
  self.as_view().application_window_token()
}

///|
/// Gets the logical display to which the view's window has been attached.
/// Docs: <https://developer.android.com/reference/android/view/View#getDisplay()>
pub fn AlertController_RecycleListView::display(
  self : AlertController_RecycleListView,
) -> @AndroidView.Display? {
  self.as_view().display()
}

///|
/// Cancel any deferred high-level input events that were previously posted to the event queue.
/// Docs: <https://developer.android.com/reference/android/view/View#cancelPendingInputEvents()>
pub fn AlertController_RecycleListView::cancel_pending_input_events(
  self : AlertController_RecycleListView,
) -> Unit {
  self.as_view().cancel_pending_input_events()
}

///|
/// Store this view hierarchy's frozen state into the given container.
/// signature: (Landroid/util/SparseArray<Landroid/os/Parcelable;>;)V
/// Docs: <https://developer.android.com/reference/android/view/View#saveHierarchyState(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] AlertController_RecycleListView::save_hierarchy_state(
  self : AlertController_RecycleListView,
  container : T,
) -> Unit {
  self.as_view().save_hierarchy_state(container)
}

///|
/// Restore this view hierarchy's frozen state from the given container.
/// signature: (Landroid/util/SparseArray<Landroid/os/Parcelable;>;)V
/// Docs: <https://developer.android.com/reference/android/view/View#restoreHierarchyState(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] AlertController_RecycleListView::restore_hierarchy_state(
  self : AlertController_RecycleListView,
  container : T,
) -> Unit {
  self.as_view().restore_hierarchy_state(container)
}

///|
/// Return the time at which the drawing of the view hierarchy started.
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingTime()>
pub fn AlertController_RecycleListView::drawing_time(
  self : AlertController_RecycleListView,
) -> Int64 {
  self.as_view().drawing_time()
}

///|
/// Enables or disables the duplication of the parent's state into this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setDuplicateParentStateEnabled(boolean)>
pub fn AlertController_RecycleListView::set_duplicate_parent_state_enabled(
  self : AlertController_RecycleListView,
  enabled : Bool,
) -> Unit {
  self.as_view().set_duplicate_parent_state_enabled(enabled)
}

///|
/// Indicates whether this duplicates its drawable state from its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#isDuplicateParentStateEnabled()>
pub fn AlertController_RecycleListView::is_duplicate_parent_state_enabled(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_view().is_duplicate_parent_state_enabled()
}

///|
/// Specifies the type of layer backing this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setLayerType(int,%20android.graphics.Paint)>
pub fn[T : @AndroidGraphics.IsPaint] AlertController_RecycleListView::set_layer_type(
  self : AlertController_RecycleListView,
  layer_type : Int32,
  paint : T?,
) -> Unit {
  self.as_view().set_layer_type(layer_type, paint)
}

///|
/// Configure the `android.graphics.RenderEffect` to apply to this View.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setRenderEffect(android.graphics.RenderEffect)>
pub fn[T : @AndroidGraphics.IsRenderEffect] AlertController_RecycleListView::set_render_effect(
  self : AlertController_RecycleListView,
  render_effect : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_render_effect(render_effect)
}

///|
/// Updates the `Paint` object used with the current layer (used only if the current layer type is not set to `#LAYER_TYPE_NONE`).
/// Docs: <https://developer.android.com/reference/android/view/View#setLayerPaint(android.graphics.Paint)>
pub fn[T : @AndroidGraphics.IsPaint] AlertController_RecycleListView::set_layer_paint(
  self : AlertController_RecycleListView,
  paint : T?,
) -> Unit {
  self.as_view().set_layer_paint(paint)
}

///|
/// Indicates what type of layer is currently associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getLayerType()>
pub fn AlertController_RecycleListView::layer_type(
  self : AlertController_RecycleListView,
) -> Int32 {
  self.as_view().layer_type()
}

///|
/// Forces this view's layer to be created and this view to be rendered into its layer.
/// Docs: <https://developer.android.com/reference/android/view/View#buildLayer()>
pub fn AlertController_RecycleListView::build_layer(
  self : AlertController_RecycleListView,
) -> Unit {
  self.as_view().build_layer()
}

///|
/// Enables or disables the drawing cache.
/// Docs: <https://developer.android.com/reference/android/view/View#setDrawingCacheEnabled(boolean)>
pub fn AlertController_RecycleListView::set_drawing_cache_enabled(
  self : AlertController_RecycleListView,
  enabled : Bool,
) -> Unit {
  self.as_view().set_drawing_cache_enabled(enabled)
}

///|
/// Indicates whether the drawing cache is enabled for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isDrawingCacheEnabled()>
pub fn AlertController_RecycleListView::is_drawing_cache_enabled(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_view().is_drawing_cache_enabled()
}

///|
/// Calling this method is equivalent to calling getDrawingCache(false).
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingCache()>
pub fn AlertController_RecycleListView::drawing_cache(
  self : AlertController_RecycleListView,
) -> @AndroidGraphics.Bitmap? {
  self.as_view().drawing_cache()
}

///|
/// Returns the bitmap in which this view drawing is cached.
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingCache(boolean)>
pub fn AlertController_RecycleListView::get_drawing_cache(
  self : AlertController_RecycleListView,
  auto_scale : Bool,
) -> @AndroidGraphics.Bitmap? {
  self.as_view().get_drawing_cache(auto_scale)
}

///|
/// Frees the resources used by the drawing cache.
/// Docs: <https://developer.android.com/reference/android/view/View#destroyDrawingCache()>
pub fn AlertController_RecycleListView::destroy_drawing_cache(
  self : AlertController_RecycleListView,
) -> Unit {
  self.as_view().destroy_drawing_cache()
}

///|
/// Setting a solid background color for the drawing cache's bitmaps will improve performance and memory usage.
/// Docs: <https://developer.android.com/reference/android/view/View#setDrawingCacheBackgroundColor(int)>
pub fn AlertController_RecycleListView::set_drawing_cache_background_color(
  self : AlertController_RecycleListView,
  color : Int32,
) -> Unit {
  self.as_view().set_drawing_cache_background_color(color)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingCacheBackgroundColor()>
pub fn AlertController_RecycleListView::drawing_cache_background_color(
  self : AlertController_RecycleListView,
) -> Int32 {
  self.as_view().drawing_cache_background_color()
}

///|
/// Calling this method is equivalent to calling buildDrawingCache(false).
/// Docs: <https://developer.android.com/reference/android/view/View#buildDrawingCache()>
pub fn AlertController_RecycleListView::build_drawing_cache(
  self : AlertController_RecycleListView,
) -> Unit {
  self.as_view().build_drawing_cache()
}

///|
/// Forces the drawing cache to be built if the drawing cache is invalid.
/// Docs: <https://developer.android.com/reference/android/view/View#buildDrawingCache(boolean)>
pub fn AlertController_RecycleListView::build_drawing_cache_bool(
  self : AlertController_RecycleListView,
  auto_scale : Bool,
) -> Unit {
  self.as_view().build_drawing_cache_bool(auto_scale)
}

///|
/// Indicates whether this View is currently in edit mode.
/// Docs: <https://developer.android.com/reference/android/view/View#isInEditMode()>
pub fn AlertController_RecycleListView::is_in_edit_mode(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_view().is_in_edit_mode()
}

///|
/// Indicates whether this view is attached to a hardware accelerated window or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isHardwareAccelerated()>
pub fn AlertController_RecycleListView::is_hardware_accelerated(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_view().is_hardware_accelerated()
}

///|
/// Sets a rectangular area on this view to which the view will be clipped when it is drawn.
/// Docs: <https://developer.android.com/reference/android/view/View#setClipBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] AlertController_RecycleListView::set_clip_bounds(
  self : AlertController_RecycleListView,
  clip_bounds : T,
) -> Unit {
  self.as_view().set_clip_bounds(clip_bounds)
}

///|
/// Returns a copy of the current `#setClipBounds(Rect) clipBounds`.
/// Docs: <https://developer.android.com/reference/android/view/View#getClipBounds()>
pub fn AlertController_RecycleListView::clip_bounds(
  self : AlertController_RecycleListView,
) -> @AndroidGraphics.Rect? {
  self.as_view().clip_bounds()
}

///|
/// Populates an output rectangle with the clip bounds of the view, returning `true` if successful or `false` if the view's clip bounds are `null`.
/// Docs: <https://developer.android.com/reference/android/view/View#getClipBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] AlertController_RecycleListView::get_clip_bounds(
  self : AlertController_RecycleListView,
  out_rect : T,
) -> Bool {
  self.as_view().get_clip_bounds(out_rect)
}

///|
/// Assign a size and position to this view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setLeftTopRightBottom(int,%20int,%20int,%20int)>
pub fn AlertController_RecycleListView::set_left_top_right_bottom(
  self : AlertController_RecycleListView,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_left_top_right_bottom(left, top, right, bottom)
}

///|
/// Returns the resources associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getResources()>
pub fn AlertController_RecycleListView::resources(
  self : AlertController_RecycleListView,
) -> @AndroidContentRes.Resources {
  self.as_view().resources()
}

///|
/// Invalidates the specified Drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#invalidateDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] AlertController_RecycleListView::invalidate_drawable(
  self : AlertController_RecycleListView,
  drawable : T,
) -> Unit {
  self.as_view().invalidate_drawable(drawable)
}

///|
/// Schedules an action on a drawable to occur at a specified time.
/// Docs: <https://developer.android.com/reference/android/view/View#scheduleDrawable(android.graphics.drawable.Drawable,%20java.lang.Runnable,%20long)>
pub fn[T0 : @AndroidGraphicsDrawable.IsDrawable, T1 : @JavaLang.IsRunnable] AlertController_RecycleListView::schedule_drawable(
  self : AlertController_RecycleListView,
  who : T0,
  what : T1,
  when : Int64,
) -> Unit {
  self.as_view().schedule_drawable(who, what, when)
}

///|
/// Cancels a scheduled action on a drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#unscheduleDrawable(android.graphics.drawable.Drawable,%20java.lang.Runnable)>
pub fn[T0 : @AndroidGraphicsDrawable.IsDrawable, T1 : @JavaLang.IsRunnable] AlertController_RecycleListView::unschedule_drawable_runnable(
  self : AlertController_RecycleListView,
  who : T0,
  what : T1,
) -> Unit {
  self.as_view().unschedule_drawable_runnable(who, what)
}

///|
/// Unschedule any events associated with the given Drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#unscheduleDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] AlertController_RecycleListView::unschedule_drawable(
  self : AlertController_RecycleListView,
  who : T,
) -> Unit {
  self.as_view().unschedule_drawable(who)
}

///|
/// This function is called whenever the view hotspot changes and needs to be propagated to drawables or child views managed by the view.
/// Docs: <https://developer.android.com/reference/android/view/View#drawableHotspotChanged(float,%20float)>
pub fn AlertController_RecycleListView::drawable_hotspot_changed(
  self : AlertController_RecycleListView,
  x : Float,
  y : Float,
) -> Unit {
  self.as_view().drawable_hotspot_changed(x, y)
}

///|
/// Call this to force a view to update its drawable state.
/// Docs: <https://developer.android.com/reference/android/view/View#refreshDrawableState()>
pub fn AlertController_RecycleListView::refresh_drawable_state(
  self : AlertController_RecycleListView,
) -> Unit {
  self.as_view().refresh_drawable_state()
}

///|
/// Return an array of resource IDs of the drawable states representing the current state of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawableState()>
pub fn AlertController_RecycleListView::drawable_state(
  self : AlertController_RecycleListView,
) -> @JniRuntime.JIntArray? {
  self.as_view().drawable_state()
}

///|
/// Sets the background color for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setBackgroundColor(int)>
pub fn AlertController_RecycleListView::set_background_color(
  self : AlertController_RecycleListView,
  color : Int32,
) -> Unit {
  self.as_view().set_background_color(color)
}

///|
/// Set the background to a given resource.
/// Docs: <https://developer.android.com/reference/android/view/View#setBackgroundResource(int)>
pub fn AlertController_RecycleListView::set_background_resource(
  self : AlertController_RecycleListView,
  resid : Int32,
) -> Unit {
  self.as_view().set_background_resource(resid)
}

///|
/// Set the background to a given Drawable, or remove the background.
/// Docs: <https://developer.android.com/reference/android/view/View#setBackground(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] AlertController_RecycleListView::set_background(
  self : AlertController_RecycleListView,
  background : T,
) -> Unit {
  self.as_view().set_background(background)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#setBackgroundDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] AlertController_RecycleListView::set_background_drawable(
  self : AlertController_RecycleListView,
  background : T,
) -> Unit {
  self.as_view().set_background_drawable(background)
}

///|
/// Gets the background drawable
/// Docs: <https://developer.android.com/reference/android/view/View#getBackground()>
pub fn AlertController_RecycleListView::background(
  self : AlertController_RecycleListView,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_view().background()
}

///|
/// Applies a tint to the background drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#setBackgroundTintList(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] AlertController_RecycleListView::set_background_tint_list(
  self : AlertController_RecycleListView,
  tint : T?,
) -> Unit {
  self.as_view().set_background_tint_list(tint)
}

///|
/// Return the tint applied to the background drawable, if specified.
/// Docs: <https://developer.android.com/reference/android/view/View#getBackgroundTintList()>
pub fn AlertController_RecycleListView::background_tint_list(
  self : AlertController_RecycleListView,
) -> @AndroidContentRes.ColorStateList? {
  self.as_view().background_tint_list()
}

///|
/// Specifies the blending mode used to apply the tint specified by `#setBackgroundTintList(ColorStateList)`} to the background drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#setBackgroundTintMode(android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] AlertController_RecycleListView::set_background_tint_mode(
  self : AlertController_RecycleListView,
  tint_mode : T?,
) -> Unit {
  self.as_view().set_background_tint_mode(tint_mode)
}

///|
/// Specifies the blending mode used to apply the tint specified by `#setBackgroundTintList(ColorStateList)`} to the background drawable.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setBackgroundTintBlendMode(android.graphics.BlendMode)>
pub fn[T : @AndroidGraphics.IsBlendMode] AlertController_RecycleListView::set_background_tint_blend_mode(
  self : AlertController_RecycleListView,
  blend_mode : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_background_tint_blend_mode(blend_mode)
}

///|
/// Return the blending mode used to apply the tint to the background drawable, if specified.
/// Docs: <https://developer.android.com/reference/android/view/View#getBackgroundTintMode()>
pub fn AlertController_RecycleListView::background_tint_mode(
  self : AlertController_RecycleListView,
) -> @AndroidGraphics.PorterDuff_Mode? {
  self.as_view().background_tint_mode()
}

///|
/// Return the blending mode used to apply the tint to the background drawable, if specified.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getBackgroundTintBlendMode()>
pub fn AlertController_RecycleListView::background_tint_blend_mode(
  self : AlertController_RecycleListView,
) -> @AndroidGraphics.BlendMode? raise @JniRuntime.JniError {
  self.as_view().background_tint_blend_mode()
}

///|
/// Returns the drawable used as the foreground of this View.
/// Docs: <https://developer.android.com/reference/android/view/View#getForeground()>
pub fn AlertController_RecycleListView::foreground(
  self : AlertController_RecycleListView,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_view().foreground()
}

///|
/// Supply a Drawable that is to be rendered on top of all of the content in the view.
/// Docs: <https://developer.android.com/reference/android/view/View#setForeground(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] AlertController_RecycleListView::set_foreground(
  self : AlertController_RecycleListView,
  foreground : T,
) -> Unit {
  self.as_view().set_foreground(foreground)
}

///|
/// Describes how the foreground is positioned.
/// Docs: <https://developer.android.com/reference/android/view/View#getForegroundGravity()>
pub fn AlertController_RecycleListView::foreground_gravity(
  self : AlertController_RecycleListView,
) -> Int32 {
  self.as_view().foreground_gravity()
}

///|
/// Describes how the foreground is positioned.
/// Docs: <https://developer.android.com/reference/android/view/View#setForegroundGravity(int)>
pub fn AlertController_RecycleListView::set_foreground_gravity(
  self : AlertController_RecycleListView,
  gravity : Int32,
) -> Unit {
  self.as_view().set_foreground_gravity(gravity)
}

///|
/// Applies a tint to the foreground drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#setForegroundTintList(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] AlertController_RecycleListView::set_foreground_tint_list(
  self : AlertController_RecycleListView,
  tint : T?,
) -> Unit {
  self.as_view().set_foreground_tint_list(tint)
}

///|
/// Return the tint applied to the foreground drawable, if specified.
/// Docs: <https://developer.android.com/reference/android/view/View#getForegroundTintList()>
pub fn AlertController_RecycleListView::foreground_tint_list(
  self : AlertController_RecycleListView,
) -> @AndroidContentRes.ColorStateList? {
  self.as_view().foreground_tint_list()
}

///|
/// Specifies the blending mode used to apply the tint specified by `#setForegroundTintList(ColorStateList)`} to the background drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#setForegroundTintMode(android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] AlertController_RecycleListView::set_foreground_tint_mode(
  self : AlertController_RecycleListView,
  tint_mode : T?,
) -> Unit {
  self.as_view().set_foreground_tint_mode(tint_mode)
}

///|
/// Specifies the blending mode used to apply the tint specified by `#setForegroundTintList(ColorStateList)`} to the background drawable.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setForegroundTintBlendMode(android.graphics.BlendMode)>
pub fn[T : @AndroidGraphics.IsBlendMode] AlertController_RecycleListView::set_foreground_tint_blend_mode(
  self : AlertController_RecycleListView,
  blend_mode : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_foreground_tint_blend_mode(blend_mode)
}

///|
/// Return the blending mode used to apply the tint to the foreground drawable, if specified.
/// Docs: <https://developer.android.com/reference/android/view/View#getForegroundTintMode()>
pub fn AlertController_RecycleListView::foreground_tint_mode(
  self : AlertController_RecycleListView,
) -> @AndroidGraphics.PorterDuff_Mode? {
  self.as_view().foreground_tint_mode()
}

///|
/// Return the blending mode used to apply the tint to the foreground drawable, if specified.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getForegroundTintBlendMode()>
pub fn AlertController_RecycleListView::foreground_tint_blend_mode(
  self : AlertController_RecycleListView,
) -> @AndroidGraphics.BlendMode? raise @JniRuntime.JniError {
  self.as_view().foreground_tint_blend_mode()
}

///|
/// Draw any foreground content for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#onDrawForeground(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] AlertController_RecycleListView::on_draw_foreground(
  self : AlertController_RecycleListView,
  canvas : T,
) -> Unit {
  self.as_view().on_draw_foreground(canvas)
}

///|
/// Sets the padding. The view may add on the space required to display the scrollbars, depending on the style and visibility of the scrollbars.
/// Docs: <https://developer.android.com/reference/android/view/View#setPadding(int,%20int,%20int,%20int)>
pub fn AlertController_RecycleListView::set_padding(
  self : AlertController_RecycleListView,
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
pub fn AlertController_RecycleListView::set_padding_relative(
  self : AlertController_RecycleListView,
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
pub fn AlertController_RecycleListView::source_layout_res_id(
  self : AlertController_RecycleListView,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().source_layout_res_id()
}

///|
/// Returns the top padding of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingTop()>
pub fn AlertController_RecycleListView::padding_top(
  self : AlertController_RecycleListView,
) -> Int32 {
  self.as_view().padding_top()
}

///|
/// Returns the bottom padding of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingBottom()>
pub fn AlertController_RecycleListView::padding_bottom(
  self : AlertController_RecycleListView,
) -> Int32 {
  self.as_view().padding_bottom()
}

///|
/// Returns the left padding of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingLeft()>
pub fn AlertController_RecycleListView::padding_left(
  self : AlertController_RecycleListView,
) -> Int32 {
  self.as_view().padding_left()
}

///|
/// Returns the start padding of this view depending on its resolved layout direction.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingStart()>
pub fn AlertController_RecycleListView::padding_start(
  self : AlertController_RecycleListView,
) -> Int32 {
  self.as_view().padding_start()
}

///|
/// Returns the right padding of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingRight()>
pub fn AlertController_RecycleListView::padding_right(
  self : AlertController_RecycleListView,
) -> Int32 {
  self.as_view().padding_right()
}

///|
/// Returns the end padding of this view depending on its resolved layout direction.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingEnd()>
pub fn AlertController_RecycleListView::padding_end(
  self : AlertController_RecycleListView,
) -> Int32 {
  self.as_view().padding_end()
}

///|
/// Return if the padding has been set through relative values `#setPaddingRelative(int, int, int, int)` or through
/// Docs: <https://developer.android.com/reference/android/view/View#isPaddingRelative()>
pub fn AlertController_RecycleListView::is_padding_relative(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_view().is_padding_relative()
}

///|
/// Changes the selection state of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setSelected(boolean)>
pub fn AlertController_RecycleListView::set_selected(
  self : AlertController_RecycleListView,
  selected : Bool,
) -> Unit {
  self.as_view().set_selected(selected)
}

///|
/// Indicates the selection state of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isSelected()>
pub fn AlertController_RecycleListView::is_selected(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_view().is_selected()
}

///|
/// Changes the activated state of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setActivated(boolean)>
pub fn AlertController_RecycleListView::set_activated(
  self : AlertController_RecycleListView,
  activated : Bool,
) -> Unit {
  self.as_view().set_activated(activated)
}

///|
/// Indicates the activation state of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isActivated()>
pub fn AlertController_RecycleListView::is_activated(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_view().is_activated()
}

///|
/// Returns the ViewTreeObserver for this view's hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#getViewTreeObserver()>
pub fn AlertController_RecycleListView::view_tree_observer(
  self : AlertController_RecycleListView,
) -> @AndroidView.ViewTreeObserver? {
  self.as_view().view_tree_observer()
}

///|
/// Finds the topmost view in the current view hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#getRootView()>
pub fn AlertController_RecycleListView::root_view(
  self : AlertController_RecycleListView,
) -> @AndroidView.View? {
  self.as_view().root_view()
}

///|
/// Modifies the input matrix such that it maps view-local coordinates to on-screen coordinates.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#transformMatrixToGlobal(android.graphics.Matrix)>
pub fn[T : @AndroidGraphics.IsMatrix] AlertController_RecycleListView::transform_matrix_to_global(
  self : AlertController_RecycleListView,
  matrix : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().transform_matrix_to_global(matrix)
}

///|
/// Modifies the input matrix such that it maps on-screen coordinates to view-local coordinates.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#transformMatrixToLocal(android.graphics.Matrix)>
pub fn[T : @AndroidGraphics.IsMatrix] AlertController_RecycleListView::transform_matrix_to_local(
  self : AlertController_RecycleListView,
  matrix : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().transform_matrix_to_local(matrix)
}

///|
/// Gets the coordinates of this view in the coordinate space of the device screen, irrespective of system decorations and whether the system is in multi-window mode.
/// Docs: <https://developer.android.com/reference/android/view/View#getLocationOnScreen(int[])>
pub fn AlertController_RecycleListView::get_location_on_screen(
  self : AlertController_RecycleListView,
  out_location : @JniRuntime.JIntArray,
) -> Unit {
  self.as_view().get_location_on_screen(out_location)
}

///|
/// Gets the coordinates of this view in the coordinate space of the window that contains the view, irrespective of system decorations.
/// Docs: <https://developer.android.com/reference/android/view/View#getLocationInWindow(int[])>
pub fn AlertController_RecycleListView::get_location_in_window(
  self : AlertController_RecycleListView,
  out_location : @JniRuntime.JIntArray,
) -> Unit {
  self.as_view().get_location_in_window(out_location)
}

///|
/// Finds the first descendant view with the given ID, the view itself if the ID matches `#getId()`, or `null` if the ID is invalid (< 0) or there is no matching view in the hierarchy.
/// signature: <T:Landroid/view/View;>(I)TT;
/// Docs: <https://developer.android.com/reference/android/view/View#findViewById(int)>
pub fn AlertController_RecycleListView::find_view_by_id(
  self : AlertController_RecycleListView,
  id : Int32,
) -> @AndroidView.View? {
  self.as_view().find_view_by_id(id)
}

///|
/// Finds the first descendant view with the given ID, the view itself if the ID matches `#getId()`, or throws an IllegalArgumentException if the ID is invalid or there is no matching view
/// signature: <T:Landroid/view/View;>(I)TT;
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#requireViewById(int)>
pub fn AlertController_RecycleListView::require_view_by_id(
  self : AlertController_RecycleListView,
  id : Int32,
) -> @AndroidView.View raise @JniRuntime.JniError {
  self.as_view().require_view_by_id(id)
}

///|
/// Look for a child view with the given tag.
/// signature: <T:Landroid/view/View;>(Ljava/lang/Object;)TT;
/// Docs: <https://developer.android.com/reference/android/view/View#findViewWithTag(java.lang.Object)>
pub fn[W : @JavaLang.IsObject] AlertController_RecycleListView::find_view_with_tag(
  self : AlertController_RecycleListView,
  tag : W,
) -> @AndroidView.View? {
  self.as_view().find_view_with_tag(tag)
}

///|
/// Sets the identifier for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setId(int)>
pub fn AlertController_RecycleListView::set_id(
  self : AlertController_RecycleListView,
  id : Int32,
) -> Unit {
  self.as_view().set_id(id)
}

///|
/// Returns this view's identifier.
/// Docs: <https://developer.android.com/reference/android/view/View#getId()>
pub fn AlertController_RecycleListView::id(
  self : AlertController_RecycleListView,
) -> Int32 {
  self.as_view().id()
}

///|
/// Get the identifier used for this view by the drawing system.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getUniqueDrawingId()>
pub fn AlertController_RecycleListView::unique_drawing_id(
  self : AlertController_RecycleListView,
) -> Int64 raise @JniRuntime.JniError {
  self.as_view().unique_drawing_id()
}

///|
/// Returns this view's tag.
/// Docs: <https://developer.android.com/reference/android/view/View#getTag()>
pub fn AlertController_RecycleListView::tag(
  self : AlertController_RecycleListView,
) -> @JavaLang.Object? {
  self.as_view().tag()
}

///|
/// Sets the tag associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setTag(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] AlertController_RecycleListView::set_tag(
  self : AlertController_RecycleListView,
  tag : T,
) -> Unit {
  self.as_view().set_tag(tag)
}

///|
/// Returns the tag associated with this view and the specified key.
/// Docs: <https://developer.android.com/reference/android/view/View#getTag(int)>
pub fn AlertController_RecycleListView::get_tag(
  self : AlertController_RecycleListView,
  key : Int32,
) -> @JavaLang.Object? {
  self.as_view().get_tag(key)
}

///|
/// Sets a tag associated with this view and a key.
/// Docs: <https://developer.android.com/reference/android/view/View#setTag(int,%20java.lang.Object)>
pub fn[T : @JavaLang.IsObject] AlertController_RecycleListView::set_tag_int_object(
  self : AlertController_RecycleListView,
  key : Int32,
  tag : T,
) -> Unit {
  self.as_view().set_tag_int_object(key, tag)
}

///|
/// Return the offset of the widget's text baseline from the widget's top boundary.
/// Docs: <https://developer.android.com/reference/android/view/View#getBaseline()>
pub fn AlertController_RecycleListView::baseline(
  self : AlertController_RecycleListView,
) -> Int32 {
  self.as_view().baseline()
}

///|
/// Returns whether the view hierarchy is currently undergoing a layout pass.
/// Docs: <https://developer.android.com/reference/android/view/View#isInLayout()>
pub fn AlertController_RecycleListView::is_in_layout(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_view().is_in_layout()
}

///|
/// Forces this view to be laid out during the next layout pass.
/// Docs: <https://developer.android.com/reference/android/view/View#forceLayout()>
pub fn AlertController_RecycleListView::force_layout(
  self : AlertController_RecycleListView,
) -> Unit {
  self.as_view().force_layout()
}

///|
/// This is called to find out how big a view should be.
/// Docs: <https://developer.android.com/reference/android/view/View#measure(int,%20int)>
pub fn AlertController_RecycleListView::measure(
  self : AlertController_RecycleListView,
  width_measure_spec : Int32,
  height_measure_spec : Int32,
) -> Unit {
  self.as_view().measure(width_measure_spec, height_measure_spec)
}

///|
/// This method must be called by `#onMeasure(int, int)` to store the measured width and measured height.
/// Docs: <https://developer.android.com/reference/android/view/View#setMeasuredDimension(int,%20int)>
pub fn AlertController_RecycleListView::set_measured_dimension(
  self : AlertController_RecycleListView,
  measured_width : Int32,
  measured_height : Int32,
) -> Unit {
  self.as_view().set_measured_dimension(measured_width, measured_height)
}

///|
/// Returns the suggested minimum height that the view should use.
/// Docs: <https://developer.android.com/reference/android/view/View#getSuggestedMinimumHeight()>
pub fn AlertController_RecycleListView::suggested_minimum_height(
  self : AlertController_RecycleListView,
) -> Int32 {
  self.as_view().suggested_minimum_height()
}

///|
/// Returns the suggested minimum width that the view should use.
/// Docs: <https://developer.android.com/reference/android/view/View#getSuggestedMinimumWidth()>
pub fn AlertController_RecycleListView::suggested_minimum_width(
  self : AlertController_RecycleListView,
) -> Int32 {
  self.as_view().suggested_minimum_width()
}

///|
/// Returns the minimum height of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getMinimumHeight()>
pub fn AlertController_RecycleListView::minimum_height(
  self : AlertController_RecycleListView,
) -> Int32 {
  self.as_view().minimum_height()
}

///|
/// Sets the minimum height of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#setMinimumHeight(int)>
pub fn AlertController_RecycleListView::set_minimum_height(
  self : AlertController_RecycleListView,
  min_height : Int32,
) -> Unit {
  self.as_view().set_minimum_height(min_height)
}

///|
/// Returns the minimum width of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getMinimumWidth()>
pub fn AlertController_RecycleListView::minimum_width(
  self : AlertController_RecycleListView,
) -> Int32 {
  self.as_view().minimum_width()
}

///|
/// Sets the minimum width of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#setMinimumWidth(int)>
pub fn AlertController_RecycleListView::set_minimum_width(
  self : AlertController_RecycleListView,
  min_width : Int32,
) -> Unit {
  self.as_view().set_minimum_width(min_width)
}

///|
/// Cancels any animations for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#clearAnimation()>
pub fn AlertController_RecycleListView::clear_animation(
  self : AlertController_RecycleListView,
) -> Unit {
  self.as_view().clear_animation()
}

///|
/// Invoked by a parent ViewGroup to notify the start of the animation currently associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#onAnimationStart()>
pub fn AlertController_RecycleListView::on_animation_start(
  self : AlertController_RecycleListView,
) -> Unit {
  self.as_view().on_animation_start()
}

///|
/// Invoked by a parent ViewGroup to notify the end of the animation currently associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#onAnimationEnd()>
pub fn AlertController_RecycleListView::on_animation_end(
  self : AlertController_RecycleListView,
) -> Unit {
  self.as_view().on_animation_end()
}

///|
/// Invoked if there is a Transform that involves alpha.
/// Docs: <https://developer.android.com/reference/android/view/View#onSetAlpha(int)>
pub fn AlertController_RecycleListView::on_set_alpha(
  self : AlertController_RecycleListView,
  alpha : Int32,
) -> Bool {
  self.as_view().on_set_alpha(alpha)
}

///|
/// Play a sound effect for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#playSoundEffect(int)>
pub fn AlertController_RecycleListView::play_sound_effect(
  self : AlertController_RecycleListView,
  sound_constant : Int32,
) -> Unit {
  self.as_view().play_sound_effect(sound_constant)
}

///|
/// BZZZTT!!1!
/// Docs: <https://developer.android.com/reference/android/view/View#performHapticFeedback(int)>
pub fn AlertController_RecycleListView::perform_haptic_feedback(
  self : AlertController_RecycleListView,
  feedback_constant : Int32,
) -> Bool {
  self.as_view().perform_haptic_feedback(feedback_constant)
}

///|
/// BZZZTT!!1!
/// Docs: <https://developer.android.com/reference/android/view/View#performHapticFeedback(int,%20int)>
pub fn AlertController_RecycleListView::perform_haptic_feedback_int(
  self : AlertController_RecycleListView,
  feedback_constant : Int32,
  flags : Int32,
) -> Bool {
  self.as_view().perform_haptic_feedback_int(feedback_constant, flags)
}

///|
/// Request that the visibility of the status bar or other screen/window decorations be changed.
/// Docs: <https://developer.android.com/reference/android/view/View#setSystemUiVisibility(int)>
pub fn AlertController_RecycleListView::set_system_ui_visibility(
  self : AlertController_RecycleListView,
  visibility : Int32,
) -> Unit {
  self.as_view().set_system_ui_visibility(visibility)
}

///|
/// Returns the last `#setSystemUiVisibility(int)` that this view has requested.
/// Docs: <https://developer.android.com/reference/android/view/View#getSystemUiVisibility()>
pub fn AlertController_RecycleListView::system_ui_visibility(
  self : AlertController_RecycleListView,
) -> Int32 {
  self.as_view().system_ui_visibility()
}

///|
/// Returns the current system UI visibility that is currently set for the entire window.
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowSystemUiVisibility()>
pub fn AlertController_RecycleListView::window_system_ui_visibility(
  self : AlertController_RecycleListView,
) -> Int32 {
  self.as_view().window_system_ui_visibility()
}

///|
/// Override to find out when the window's requested system UI visibility has changed, that is the value returned by `#getWindowSystemUiVisibility()`.
/// Docs: <https://developer.android.com/reference/android/view/View#onWindowSystemUiVisibilityChanged(int)>
pub fn AlertController_RecycleListView::on_window_system_ui_visibility_changed(
  self : AlertController_RecycleListView,
  visible : Int32,
) -> Unit {
  self.as_view().on_window_system_ui_visibility_changed(visible)
}

///|
/// Set a listener to receive callbacks when the visibility of the system bar changes.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnSystemUiVisibilityChangeListener(android.view.View.OnSystemUiVisibilityChangeListener)>
pub fn[T : @AndroidView.IsView_OnSystemUiVisibilityChangeListener] AlertController_RecycleListView::set_on_system_ui_visibility_change_listener(
  self : AlertController_RecycleListView,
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
] AlertController_RecycleListView::start_drag(
  self : AlertController_RecycleListView,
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
] AlertController_RecycleListView::start_drag_and_drop(
  self : AlertController_RecycleListView,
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
pub fn AlertController_RecycleListView::cancel_drag_and_drop(
  self : AlertController_RecycleListView,
) -> Unit {
  self.as_view().cancel_drag_and_drop()
}

///|
/// Updates the drag shadow for the ongoing drag and drop operation.
/// Docs: <https://developer.android.com/reference/android/view/View#updateDragShadow(android.view.View.DragShadowBuilder)>
pub fn[T : @AndroidView.IsView_DragShadowBuilder] AlertController_RecycleListView::update_drag_shadow(
  self : AlertController_RecycleListView,
  shadow_builder : T,
) -> Unit {
  self.as_view().update_drag_shadow(shadow_builder)
}

///|
/// Handles drag events sent by the system following a call to `android.view.View#startDragAndDrop(ClipData,DragShadowBuilder,Object,int)` startDragAndDrop()}.
/// Docs: <https://developer.android.com/reference/android/view/View#onDragEvent(android.view.DragEvent)>
pub fn[T : @AndroidView.IsDragEvent] AlertController_RecycleListView::on_drag_event(
  self : AlertController_RecycleListView,
  event : T,
) -> Bool {
  self.as_view().on_drag_event(event)
}

///|
/// Scroll the view with standard behavior for scrolling beyond the normal content boundaries.
/// Docs: <https://developer.android.com/reference/android/view/View#overScrollBy(int,%20int,%20int,%20int,%20int,%20int,%20int,%20int,%20boolean)>
pub fn AlertController_RecycleListView::over_scroll_by(
  self : AlertController_RecycleListView,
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
pub fn AlertController_RecycleListView::over_scroll_mode(
  self : AlertController_RecycleListView,
) -> Int32 {
  self.as_view().over_scroll_mode()
}

///|
/// Set the over-scroll mode for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOverScrollMode(int)>
pub fn AlertController_RecycleListView::set_over_scroll_mode(
  self : AlertController_RecycleListView,
  over_scroll_mode : Int32,
) -> Unit {
  self.as_view().set_over_scroll_mode(over_scroll_mode)
}

///|
/// Enable or disable nested scrolling for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setNestedScrollingEnabled(boolean)>
pub fn AlertController_RecycleListView::set_nested_scrolling_enabled(
  self : AlertController_RecycleListView,
  enabled : Bool,
) -> Unit {
  self.as_view().set_nested_scrolling_enabled(enabled)
}

///|
/// Returns true if nested scrolling is enabled for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isNestedScrollingEnabled()>
pub fn AlertController_RecycleListView::is_nested_scrolling_enabled(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_view().is_nested_scrolling_enabled()
}

///|
/// Begin a nestable scroll operation along the given axes.
/// Docs: <https://developer.android.com/reference/android/view/View#startNestedScroll(int)>
pub fn AlertController_RecycleListView::start_nested_scroll(
  self : AlertController_RecycleListView,
  axes : Int32,
) -> Bool {
  self.as_view().start_nested_scroll(axes)
}

///|
/// Stop a nested scroll in progress.
/// Docs: <https://developer.android.com/reference/android/view/View#stopNestedScroll()>
pub fn AlertController_RecycleListView::stop_nested_scroll(
  self : AlertController_RecycleListView,
) -> Unit {
  self.as_view().stop_nested_scroll()
}

///|
/// Returns true if this view has a nested scrolling parent.
/// Docs: <https://developer.android.com/reference/android/view/View#hasNestedScrollingParent()>
pub fn AlertController_RecycleListView::has_nested_scrolling_parent(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_view().has_nested_scrolling_parent()
}

///|
/// Dispatch one step of a nested scroll in progress.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchNestedScroll(int,%20int,%20int,%20int,%20int[])>
pub fn AlertController_RecycleListView::dispatch_nested_scroll(
  self : AlertController_RecycleListView,
  dx_consumed : Int32,
  dy_consumed : Int32,
  dx_unconsumed : Int32,
  dy_unconsumed : Int32,
  offset_in_window : @JniRuntime.JIntArray?,
) -> Bool {
  self
  .as_view()
  .dispatch_nested_scroll(
    dx_consumed, dy_consumed, dx_unconsumed, dy_unconsumed, offset_in_window,
  )
}

///|
/// Dispatch one step of a nested scroll in progress before this view consumes any portion of it.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchNestedPreScroll(int,%20int,%20int[],%20int[])>
pub fn AlertController_RecycleListView::dispatch_nested_pre_scroll(
  self : AlertController_RecycleListView,
  dx : Int32,
  dy : Int32,
  consumed : @JniRuntime.JIntArray?,
  offset_in_window : @JniRuntime.JIntArray?,
) -> Bool {
  self.as_view().dispatch_nested_pre_scroll(dx, dy, consumed, offset_in_window)
}

///|
/// Dispatch a fling to a nested scrolling parent.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchNestedFling(float,%20float,%20boolean)>
pub fn AlertController_RecycleListView::dispatch_nested_fling(
  self : AlertController_RecycleListView,
  velocity_x : Float,
  velocity_y : Float,
  consumed : Bool,
) -> Bool {
  self.as_view().dispatch_nested_fling(velocity_x, velocity_y, consumed)
}

///|
/// Dispatch a fling to a nested scrolling parent before it is processed by this view.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchNestedPreFling(float,%20float)>
pub fn AlertController_RecycleListView::dispatch_nested_pre_fling(
  self : AlertController_RecycleListView,
  velocity_x : Float,
  velocity_y : Float,
) -> Bool {
  self.as_view().dispatch_nested_pre_fling(velocity_x, velocity_y)
}

///|
/// Set the text direction.
/// Docs: <https://developer.android.com/reference/android/view/View#setTextDirection(int)>
pub fn AlertController_RecycleListView::set_text_direction(
  self : AlertController_RecycleListView,
  text_direction : Int32,
) -> Unit {
  self.as_view().set_text_direction(text_direction)
}

///|
/// Set the text alignment.
/// Docs: <https://developer.android.com/reference/android/view/View#setTextAlignment(int)>
pub fn AlertController_RecycleListView::set_text_alignment(
  self : AlertController_RecycleListView,
  text_alignment : Int32,
) -> Unit {
  self.as_view().set_text_alignment(text_alignment)
}

///|
/// Set the pointer icon to be used for a mouse pointer in the current view.
/// Docs: <https://developer.android.com/reference/android/view/View#setPointerIcon(android.view.PointerIcon)>
pub fn[T : @AndroidView.IsPointerIcon] AlertController_RecycleListView::set_pointer_icon(
  self : AlertController_RecycleListView,
  pointer_icon : T,
) -> Unit {
  self.as_view().set_pointer_icon(pointer_icon)
}

///|
/// Gets the mouse pointer icon for the current view.
/// Docs: <https://developer.android.com/reference/android/view/View#getPointerIcon()>
pub fn AlertController_RecycleListView::pointer_icon(
  self : AlertController_RecycleListView,
) -> @AndroidView.PointerIcon? {
  self.as_view().pointer_icon()
}

///|
/// Checks pointer capture status.
/// Docs: <https://developer.android.com/reference/android/view/View#hasPointerCapture()>
pub fn AlertController_RecycleListView::has_pointer_capture(
  self : AlertController_RecycleListView,
) -> Bool {
  self.as_view().has_pointer_capture()
}

///|
/// Requests pointer capture mode.
/// Docs: <https://developer.android.com/reference/android/view/View#requestPointerCapture()>
pub fn AlertController_RecycleListView::request_pointer_capture(
  self : AlertController_RecycleListView,
) -> Unit {
  self.as_view().request_pointer_capture()
}

///|
/// Releases the pointer capture.
/// Docs: <https://developer.android.com/reference/android/view/View#releasePointerCapture()>
pub fn AlertController_RecycleListView::release_pointer_capture(
  self : AlertController_RecycleListView,
) -> Unit {
  self.as_view().release_pointer_capture()
}

///|
/// Called when the window has just acquired or lost pointer capture.
/// Docs: <https://developer.android.com/reference/android/view/View#onPointerCaptureChange(boolean)>
pub fn AlertController_RecycleListView::on_pointer_capture_change(
  self : AlertController_RecycleListView,
  has_capture : Bool,
) -> Unit {
  self.as_view().on_pointer_capture_change(has_capture)
}

///|
/// Implement this method to handle captured pointer events
/// Docs: <https://developer.android.com/reference/android/view/View#onCapturedPointerEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] AlertController_RecycleListView::on_captured_pointer_event(
  self : AlertController_RecycleListView,
  event : T,
) -> Bool {
  self.as_view().on_captured_pointer_event(event)
}

///|
/// Set a listener to receive callbacks when the pointer capture state of a view changes.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnCapturedPointerListener(android.view.View.OnCapturedPointerListener)>
pub fn[T : @AndroidView.IsView_OnCapturedPointerListener] AlertController_RecycleListView::set_on_captured_pointer_listener(
  self : AlertController_RecycleListView,
  l : T,
) -> Unit {
  self.as_view().set_on_captured_pointer_listener(l)
}

///|
/// This method returns a ViewPropertyAnimator object, which can be used to animate specific properties on this View.
/// Docs: <https://developer.android.com/reference/android/view/View#animate()>
pub fn AlertController_RecycleListView::animate(
  self : AlertController_RecycleListView,
) -> @AndroidView.ViewPropertyAnimator? {
  self.as_view().animate()
}

///|
/// Sets the name of the View to be used to identify Views in Transitions.
/// Docs: <https://developer.android.com/reference/android/view/View#setTransitionName(java.lang.String)>
pub fn AlertController_RecycleListView::set_transition_name(
  self : AlertController_RecycleListView,
  transition_name : String,
) -> Unit {
  self.as_view().set_transition_name(transition_name)
}

///|
/// Returns the name of the View to be used to identify Views in Transitions.
/// Docs: <https://developer.android.com/reference/android/view/View#getTransitionName()>
pub fn AlertController_RecycleListView::transition_name(
  self : AlertController_RecycleListView,
) -> String? {
  self.as_view().transition_name()
}

///|
/// Returns the current scroll capture hint for this view.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollCaptureHint()>
pub fn AlertController_RecycleListView::scroll_capture_hint(
  self : AlertController_RecycleListView,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().scroll_capture_hint()
}

///|
/// Sets the scroll capture hint for this View.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollCaptureHint(int)>
pub fn AlertController_RecycleListView::set_scroll_capture_hint(
  self : AlertController_RecycleListView,
  hint : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_scroll_capture_hint(hint)
}

///|
/// Sets the callback to receive scroll capture requests.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollCaptureCallback(android.view.ScrollCaptureCallback)>
pub fn[T : @AndroidView.IsScrollCaptureCallback] AlertController_RecycleListView::set_scroll_capture_callback(
  self : AlertController_RecycleListView,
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
] AlertController_RecycleListView::on_scroll_capture_search(
  self : AlertController_RecycleListView,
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
pub fn[T : @JavaLang.ToCharSequence] AlertController_RecycleListView::set_tooltip_text(
  self : AlertController_RecycleListView,
  tooltip_text : T,
) -> Unit {
  self.as_view().set_tooltip_text(tooltip_text)
}

///|
/// Returns the view's tooltip text.
/// Docs: <https://developer.android.com/reference/android/view/View#getTooltipText()>
pub fn AlertController_RecycleListView::tooltip_text(
  self : AlertController_RecycleListView,
) -> @JavaLang.CharSequence? {
  self.as_view().tooltip_text()
}

///|
/// Adds a listener which will receive unhandled `KeyEvent`s.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#addOnUnhandledKeyEventListener(android.view.View.OnUnhandledKeyEventListener)>
pub fn[T : @AndroidView.IsView_OnUnhandledKeyEventListener] AlertController_RecycleListView::add_on_unhandled_key_event_listener(
  self : AlertController_RecycleListView,
  listener : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().add_on_unhandled_key_event_listener(listener)
}

///|
/// Removes a listener which will receive unhandled `KeyEvent`s.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#removeOnUnhandledKeyEventListener(android.view.View.OnUnhandledKeyEventListener)>
pub fn[T : @AndroidView.IsView_OnUnhandledKeyEventListener] AlertController_RecycleListView::remove_on_unhandled_key_event_listener(
  self : AlertController_RecycleListView,
  listener : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().remove_on_unhandled_key_event_listener(listener)
}

///|
/// Sets whether this view is a credential for Credential Manager purposes.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setIsCredential(boolean)>
pub fn AlertController_RecycleListView::set_is_credential(
  self : AlertController_RecycleListView,
  is_credential : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_is_credential(is_credential)
}

///|
/// Gets the mode for determining whether this view is a credential.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isCredential()>
pub fn AlertController_RecycleListView::is_credential(
  self : AlertController_RecycleListView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_credential()
}

///|
/// Set whether this view enables automatic handwriting initiation.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAutoHandwritingEnabled(boolean)>
pub fn AlertController_RecycleListView::set_auto_handwriting_enabled(
  self : AlertController_RecycleListView,
  enabled : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_auto_handwriting_enabled(enabled)
}

///|
/// Return whether the View allows automatic handwriting initiation.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isAutoHandwritingEnabled()>
pub fn AlertController_RecycleListView::is_auto_handwriting_enabled(
  self : AlertController_RecycleListView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_auto_handwriting_enabled()
}

///|
/// Collects a `ViewTranslationRequest` which represents the content to be translated in the view.
/// signature: ([ILjava/util/function/Consumer<Landroid/view/translation/ViewTranslationRequest;>;)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#onCreateViewTranslationRequest(int[],%20java.util.function.Consumer)>
pub fn[T : @JavaUtilFunction.IsConsumer] AlertController_RecycleListView::on_create_view_translation_request(
  self : AlertController_RecycleListView,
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
pub fn[T : @JavaUtilFunction.IsConsumer] AlertController_RecycleListView::on_create_virtual_view_translation_requests(
  self : AlertController_RecycleListView,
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
pub fn[T : @AndroidViewTranslation.IsViewTranslationCallback] AlertController_RecycleListView::set_view_translation_callback(
  self : AlertController_RecycleListView,
  callback : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_view_translation_callback(callback)
}

///|
/// Clear the `ViewTranslationCallback` from this view.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#clearViewTranslationCallback()>
pub fn AlertController_RecycleListView::clear_view_translation_callback(
  self : AlertController_RecycleListView,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().clear_view_translation_callback()
}

///|
/// Returns the `ViewTranslationResponse` associated with this view.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getViewTranslationResponse()>
pub fn AlertController_RecycleListView::view_translation_response(
  self : AlertController_RecycleListView,
) -> @AndroidViewTranslation.ViewTranslationResponse? raise @JniRuntime.JniError {
  self.as_view().view_translation_response()
}

///|
/// Called when the content from `View#onCreateViewTranslationRequest` had been translated by the TranslationService.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#onViewTranslationResponse(android.view.translation.ViewTranslationResponse)>
pub fn[T : @AndroidViewTranslation.IsViewTranslationResponse] AlertController_RecycleListView::on_view_translation_response(
  self : AlertController_RecycleListView,
  response : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().on_view_translation_response(response)
}

///|
/// Called when the content from `View#onCreateVirtualViewTranslationRequests` had been translated by the TranslationService.
/// signature: (Landroid/util/LongSparseArray<Landroid/view/translation/ViewTranslationResponse;>;)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#onVirtualViewTranslationResponses(android.util.LongSparseArray)>
pub fn[T : @AndroidUtil.IsLongSparseArray] AlertController_RecycleListView::on_virtual_view_translation_responses(
  self : AlertController_RecycleListView,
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
] AlertController_RecycleListView::generate_display_hash(
  self : AlertController_RecycleListView,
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
pub fn AlertController_RecycleListView::root_surface_control(
  self : AlertController_RecycleListView,
) -> @AndroidView.AttachedSurfaceControl? raise @JniRuntime.JniError {
  self.as_view().root_surface_control()
}

///|
/// Set the current velocity of the View, we only track positive value.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setFrameContentVelocity(float)>
pub fn AlertController_RecycleListView::set_frame_content_velocity(
  self : AlertController_RecycleListView,
  pixels_per_second : Float,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_frame_content_velocity(pixels_per_second)
}

///|
/// Get the current velocity of the View.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getFrameContentVelocity()>
pub fn AlertController_RecycleListView::frame_content_velocity(
  self : AlertController_RecycleListView,
) -> Float raise @JniRuntime.JniError {
  self.as_view().frame_content_velocity()
}

///|
/// You can set the preferred frame rate for a View using a positive number or by specifying the preferred frame rate category using constants, including REQUESTED_FRAME_RATE_CATEGORY_NO_PREFERENCE,
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setRequestedFrameRate(float)>
pub fn AlertController_RecycleListView::set_requested_frame_rate(
  self : AlertController_RecycleListView,
  frame_rate : Float,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_requested_frame_rate(frame_rate)
}

///|
/// Get the current preferred frame rate of the View.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getRequestedFrameRate()>
pub fn AlertController_RecycleListView::requested_frame_rate(
  self : AlertController_RecycleListView,
) -> Float raise @JniRuntime.JniError {
  self.as_view().requested_frame_rate()
}
